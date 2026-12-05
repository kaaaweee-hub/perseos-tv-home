package org.perseos.tv;
import android.app.*;
import android.content.*;
import android.content.pm.*;
import android.net.Uri;
import android.os.*;
import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;

final class UpdateCenter {
 private final Home home;
 private static final String REPO="kaaaweee-hub/perseos-tv-home";
 private static final String API="https://api.github.com/repos/"+REPO+"/releases/latest";
 private static final String PREFIX="https://github.com/"+REPO+"/releases/download/";
 private static final int MAX=8*1024*1024;
 UpdateCenter(Home h){home=h;}
 private void ui(Runnable r){home.runOnUiThread(()->{if(!home.isFinishing()&&!home.isDestroyed())r.run();});}
 private void message(String s){ui(()->new AlertDialog.Builder(home).setTitle("PerseOS Update").setMessage(s).setPositiveButton("Cerrar",null).show());}
 private byte[] fetch(String url,int limit,boolean asset)throws Exception{
  for(int i=0;i<5;i++){
   URL u=new URL(url);
   String host=u.getHost();
   if(!"https".equals(u.getProtocol())||u.getUserInfo()!=null||!(asset?("github.com".equals(host)||"release-assets.githubusercontent.com".equals(host)||"objects.githubusercontent.com".equals(host)):"api.github.com".equals(host)))throw new IOException("Origen no permitido");
   HttpURLConnection c=(HttpURLConnection)u.openConnection();
   c.setConnectTimeout(10000);c.setReadTimeout(15000);c.setInstanceFollowRedirects(false);
   c.setRequestProperty("User-Agent","PerseOS-TV");try{
    int status=c.getResponseCode();
    if(status>=300&&status<400&&asset){String loc=c.getHeaderField("Location");if(loc==null)throw new IOException("Redirección inválida");url=new URL(u,loc).toString();continue;}
    if(status!=200)throw new IOException("HTTP "+status);
    try(InputStream in=c.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] buf=new byte[16384];int n;while((n=in.read(buf))!=-1){if(out.size()+n>limit)throw new IOException("Tamaño excedido");out.write(buf,0,n);}return out.toByteArray();}
   }finally{c.disconnect();}
  }throw new IOException("Demasiadas redirecciones");
 }
 void check(){new Thread(()->{try{
  JSONObject release=new JSONObject(new String(fetch(API,262144,false),"UTF-8"));
  if(release.optBoolean("draft")||release.optBoolean("prerelease"))throw new IOException("No es una publicación estable");
  JSONArray assets=release.getJSONArray("assets");JSONObject selected=null;
  for(int i=0;i<assets.length();i++){JSONObject a=assets.getJSONObject(i);if("PerseOS-TV.apk".equals(a.optString("name"))){if(selected!=null)throw new IOException("APK ambiguo");selected=a;}}
  if(selected==null)throw new IOException("No existe APK oficial");
  final String url=selected.getString("browser_download_url"),digest=selected.optString("digest");
  if(!url.startsWith(PREFIX)||!digest.matches("sha256:[a-f0-9]{64}")||selected.optLong("size",0)<=0||selected.optLong("size",0)>MAX)throw new IOException("Metadatos de distribución incompletos");
  final String tag=release.getString("tag_name");
  ui(()->new AlertDialog.Builder(home).setTitle("Publicación disponible: "+tag).setMessage("Descargar para comprobar integridad, paquete, versión y firma. No se instalará automáticamente.").setPositiveButton("Verificar APK",(d,n)->verifyDownload(url,digest)).setNegativeButton("Cancelar",null).show());
 }catch(Exception e){message("No se pudo comprobar una publicación pública compatible. El repositorio privado no requiere ni admite tokens en la TV. "+e.getMessage());}}).start();}
 private void verifyDownload(String url,String digest){new Thread(()->{File tmp=null;try{
  byte[] data=fetch(url,MAX,true);byte[] hash=MessageDigest.getInstance("SHA-256").digest(data);StringBuilder hex=new StringBuilder();for(byte b:hash)hex.append(String.format(Locale.ROOT,"%02x",b&255));if(!digest.equals("sha256:"+hex))throw new IOException("SHA-256 distinto");
  tmp=File.createTempFile("update-", ".apk",home.getCacheDir());try(FileOutputStream out=new FileOutputStream(tmp)){out.write(data);}
  PackageManager pm=home.getPackageManager();PackageInfo installed=pm.getPackageInfo(home.getPackageName(),PackageManager.GET_SIGNATURES);PackageInfo candidate=pm.getPackageArchiveInfo(tmp.getPath(),PackageManager.GET_SIGNATURES);
  if(candidate==null||!home.getPackageName().equals(candidate.packageName)||candidate.applicationInfo==null||candidate.applicationInfo.minSdkVersion>Build.VERSION.SDK_INT)throw new IOException("Paquete o SDK incompatible");
  if(candidate.versionCode<=installed.versionCode)throw new IOException("No es una versión posterior");
  if(installed.signatures==null||candidate.signatures==null||installed.signatures.length==0||!new HashSet<android.content.pm.Signature>(Arrays.asList(installed.signatures)).equals(new HashSet<android.content.pm.Signature>(Arrays.asList(candidate.signatures))))throw new IOException("Firma diferente");
  // Deliberately no installation: Android's installer and content-provider flow remain a separate acceptance gate.
  message("APK verificado: "+candidate.versionName+" · código "+candidate.versionCode+". Coinciden SHA-256, paquete y certificados reportados por Android. La instalación autónoma aún no está habilitada; usa el método local autorizado.");
 }catch(Exception e){message("Actualización rechazada: "+e.getMessage());}finally{if(tmp!=null)tmp.delete();}}).start();}
}
