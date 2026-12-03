Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class WC {
 [StructLayout(LayoutKind.Sequential)] public struct CRED {
  public int Flags; public int Type; public IntPtr TargetName; public IntPtr Comment;
  public long LastWritten; public int CredentialBlobSize; public IntPtr CredentialBlob;
  public int Persist; public int AttributeCount; public IntPtr Attributes;
  public IntPtr TargetAlias; public IntPtr UserName;
 }
 [DllImport("advapi32",SetLastError=true,CharSet=CharSet.Unicode)] public static extern bool CredRead(string t,int ty,int f,out IntPtr p);
 [DllImport("advapi32")] public static extern void CredFree(IntPtr p);
 public static byte[] Get(string target){
  IntPtr p; if(!CredRead(target,1,0,out p)) return null;
  var c=(CRED)Marshal.PtrToStructure(p,typeof(CRED));
  var b=new byte[c.CredentialBlobSize]; Marshal.Copy(c.CredentialBlob,b,0,c.CredentialBlobSize);
  CredFree(p); return b;
 }
}
'@
function Get-GHToken {
  $b = [WC]::Get('git:https://github.com')
  if (-not $b) { return $null }
  if ($b.Length -ge 2 -and $b[1] -eq 0) { $s = [System.Text.Encoding]::Unicode.GetString($b) }
  else { $s = [System.Text.Encoding]::UTF8.GetString($b) }
  return ($s -replace "`0",'').Trim()
}
