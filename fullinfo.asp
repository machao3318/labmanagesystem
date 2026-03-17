<!--#include file="conn.asp"-->
<%
dim name,college,email
name=request.form("name")
college=request.form("college")
email=request.form("email")


sqlCommandText= "select * from T_users where username='"&session("username")&"'"


set Objrs=Server.CreateObject("adodb.recordset")

Objrs.open sqlCommandText,Conn,2,2
Objrs("name")=name
Objrs("college")=college
Objrs("email")=email
Objrs.update()
Conn.Close
response.redirect "userinfo.asp"
response.end 

%>