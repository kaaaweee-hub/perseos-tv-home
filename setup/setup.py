#!/usr/bin/env python3
"""PerseOS Setup: servidor local sin dependencias externas."""
import hashlib, http.server, json, os, pathlib, re, secrets, shutil, subprocess, tempfile, threading, urllib.request, urllib.parse, webbrowser
ROOT=pathlib.Path(__file__).resolve().parent
CAT={m["id"]:m for m in json.loads((ROOT/"catalog.json").read_text())["modules"]}
TOKEN=secrets.token_urlsafe(32)
LOCK=threading.Lock()
STATE={"running":False,"events":[]}
PADS={"Xbox","PS4","PS5","PS3","Nintendo Switch","Bluetooth genérico","Teclado USB","Teclado Bluetooth","Mouse USB","Mouse Bluetooth","Receptor 2.4 GHz","Air Mouse"}
def run(args,timeout=30):
    return subprocess.check_output(args,stderr=subprocess.STDOUT,text=True,timeout=timeout).strip()
def adb(serial,*args,timeout=30):
    return run(["adb","-s",serial,*args],timeout)
def devices():
    return [l.split()[0] for l in run(["adb","devices"]).splitlines()[1:] if len(l.split())>=2 and l.split()[1]=="device"]
def get(url):
    return urllib.request.urlopen(urllib.request.Request(url,headers={"User-Agent":"PerseOS-Setup/2.0","Accept":"application/vnd.github+json"}),timeout=20)
def internet():
    try:
        with get("https://api.github.com/rate_limit") as r: return r.status==200
    except Exception: return False
def event(message):
    with LOCK: STATE["events"].append(message)
def findtool(name):
    p=shutil.which(name)
    if p:return p
    for sdk in [os.environ.get("ANDROID_HOME"),os.environ.get("ANDROID_SDK_ROOT"),str(pathlib.Path.home()/"Library/Android/sdk"),str(pathlib.Path.home()/"Android/Sdk")]:
        if sdk:
            for d in sorted((pathlib.Path(sdk)/"build-tools").glob("*"),reverse=True):
                for ext in ("",".exe",".bat"):
                    f=d/(name+ext)
                    if f.is_file():return str(f)
    return None
def auto(serial,m,api):
    aapt,signer=findtool("aapt"),findtool("apksigner")
    if not aapt or not signer: raise ValueError("Faltan aapt/apksigner; usa tienda oficial")
    with get("https://api.github.com/repos/"+m["repo"]+"/releases/latest") as r: rel=json.load(r)
    matches=[a for a in rel.get("assets",[]) if re.fullmatch(m["assetPattern"],a["name"],re.I)]
    if len(matches)!=1:raise ValueError("No hay un APK único verificable")
    a=matches[0]; digest=a.get("digest") or ""
    if not re.fullmatch(r"sha256:[0-9a-fA-F]{64}",digest):raise ValueError("La publicación no ofrece SHA-256")
    url=a["browser_download_url"]
    if not url.startswith("https://github.com/"+m["repo"]+"/releases/download/"):raise ValueError("Origen no reconocido")
    size=int(a["size"])
    if not 0<size<=250*1024*1024:raise ValueError("Tamaño fuera del límite")
    with tempfile.TemporaryDirectory(prefix="perseos-") as temp:
        apk=pathlib.Path(temp)/"module.apk"; h=hashlib.sha256(); n=0
        with get(url) as r,apk.open("wb") as f:
            while True:
                b=r.read(262144)
                if not b:break
                n+=len(b)
                if n>size:raise ValueError("Tamaño inesperado")
                h.update(b);f.write(b)
        if n!=size or h.hexdigest()!=digest[7:].lower():raise ValueError("Integridad incorrecta")
        info=run([aapt,"dump","badging",str(apk)])
        if "package: name='"+m["package"]+"'" not in info:raise ValueError("Paquete incorrecto")
        sdk=re.search(r"sdkVersion:'(\d+)'",info)
        if not sdk or int(sdk.group(1))>api:raise ValueError("API incompatible o desconocida")
        native=re.search(r"native-code:(.*)",info)
        if native:
            abis=adb(serial,"shell","getprop","ro.product.cpu.abilist").split(",")
            if not any("'"+x+"'" in native.group(1) for x in abis if x):raise ValueError("ABI incompatible")
        run([signer,"verify","--min-sdk-version",str(api),str(apk)],60)
        event(m["name"]+": APK verificado; instalando")
        result=adb(serial,"install",str(apk),timeout=180)
        if "Success" not in result:raise ValueError(result)
def worker(serial,ids,pads):
    try:
        if serial not in devices():raise ValueError("ADB no autorizado")
        if not internet():raise ValueError("Sin acceso a GitHub desde el computador")
        api=int(adb(serial,"shell","getprop","ro.build.version.sdk"))
        features=adb(serial,"shell","pm","list","features")
        if api<26 or not ("android.software.leanback" in features or "android.hardware.type.television" in features):raise ValueError("Dispositivo fuera del objetivo Android TV API 26+")
        event("Android API "+str(api)+"; ABI "+adb(serial,"shell","getprop","ro.product.cpu.abilist"))
        event("Red ADB conectada. Wi-Fi guardado se conserva.")
        event("Periféricos elegidos: "+(", ".join(pads) or "ninguno"))
        event("Diagnóstico de entrada: "+adb(serial,"shell","dumpsys","input")[:12000] if pads else "Sin diagnóstico solicitado")
        for ident in ids:
            m=CAT[ident]
            try:
                if adb(serial,"shell","pm","path",m["package"]).startswith("package:"):event(m["name"]+": ya instalado");continue
            except subprocess.CalledProcessError:pass
            try:
                if m["mode"]!="github":raise ValueError("Instalación requiere tienda oficial")
                auto(serial,m,api);event(m["name"]+": instalado")
            except Exception as ex:event(m["name"]+": pendiente — "+str(ex)+" | https://play.google.com/store/apps/details?id="+m["package"])
        event("Plan finalizado. Revisa los pendientes. Home no fue modificado.")
    except Exception as ex:event("ERROR: "+str(ex))
    finally:
        with LOCK:STATE["running"]=False
class Handler(http.server.BaseHTTPRequestHandler):
    def reply(self,obj,status=200):
        b=json.dumps(obj,ensure_ascii=False).encode();self.send_response(status);self.send_header("Content-Type","application/json; charset=utf-8");self.send_header("Content-Length",str(len(b)));self.end_headers();self.wfile.write(b)
    def do_GET(self):
        if self.path=="/":
            b=(ROOT/"index.html").read_text().replace("__TOKEN__",TOKEN).encode();self.send_response(200);self.send_header("Content-Type","text/html; charset=utf-8");self.send_header("Content-Length",str(len(b)));self.end_headers();self.wfile.write(b)
        elif self.path=="/status":
            with LOCK:self.reply(STATE)
        elif self.path=="/prepare":
            try:self.reply({"internet":internet(),"devices":devices(),"modules":list(CAT.values())})
            except Exception as ex:self.reply({"error":str(ex)},400)
        else:self.send_error(404)
    def do_POST(self):
        if self.path!="/start" or self.headers.get("X-PerseOS-Token")!=TOKEN:self.send_error(403);return
        try:
            length=int(self.headers.get("Content-Length","0"))
            if not 0<length<16384:raise ValueError("Solicitud inválida")
            d=json.loads(self.rfile.read(length));serial=d["serial"];ids=list(dict.fromkeys(d["modules"]));pads=list(dict.fromkeys(d["pads"]))
            if serial not in devices() or any(i not in CAT for i in ids) or any(p not in PADS for p in pads):raise ValueError("Selección inválida")
            with LOCK:
                if STATE["running"]:self.reply({"error":"Ya hay una instalación"},409);return
                STATE.update(running=True,events=["Plan confirmado"])
            threading.Thread(target=worker,args=(serial,ids,pads),daemon=True).start();self.reply({"ok":True})
        except Exception as ex:self.reply({"error":str(ex)},400)
if __name__=="__main__":
    if not shutil.which("adb"):raise SystemExit("Instala Android Platform Tools oficiales y conecta ADB primero.")
    server=http.server.ThreadingHTTPServer(("127.0.0.1",0),Handler)
    url="http://127.0.0.1:"+str(server.server_port)+"/"
    print("PerseOS Setup · "+url,flush=True)
    webbrowser.open(url)
    try:server.serve_forever()
    except KeyboardInterrupt:server.server_close()
