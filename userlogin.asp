<!--#include file="conn.asp"-->
<%
dim user,pwd
user=request.form("username")
pwd=request.form("password")

if user<>"" and pwd<>"" then
Set ObjCmd = Server.CreateObject("ADODB.Command")
ObjCmd.ActiveConnection=Conn

ObjCmd.CommandText= "select  password , usertype from T_users where username='"&user&"'"
set rs = ObjCmd.Execute
do while Not rs.eof
if rs("password")= pwd then 
session("passed")=true
session("username")=user
select case rs("usertype")

case "2" 
response.redirect "labcenter.asp"
case "1" 
response.redirect "admincenter.asp"
case else
response.redirect "usercenter.asp"
end select
response.end  
end if
rs.movenext
loop
end if
%>