<!--#include file="conn.asp"-->
<%
set fs=Server.CreateObject("Scripting.FileSystemObject")
ForReading=1
ForAppending=8
TristateUseDefalault=-2
TristateTrue=-1
TristateFalse=0
temp="C:\inetpub\wwwroot\log\"
if Not fs.FolderExists(temp) then
fs.CreateFolder(temp)
end if
dim syslog
dim tempname
tempname=date
syslog=temp&tempname&".log"
li=ia&"&"&Now&"&"&Request.ServerVariables("REMOTE_ADDR")
//if fs.FileExists(syslog) then
//Set ss=fs.OpenTextFile(syslog,ForAppending,true)
//else
Set ss=fs.CreateTextFile(syslog,ForWriting,false)
//end if
ss.WriteLine(li)
ss.Close
%>