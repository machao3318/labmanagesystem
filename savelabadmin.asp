<!--#include file="conn.asp"-->

<%
dim lname,llink,ltype
lname=request.form("lname")
llink=request.form("llink")
ltype=request.form("ltype")

Set Objrs = Server.CreateObject("ADODB.Recordset")
Objrs.Open "T_link",Conn,2,2
Objrs.Addnew()
Objrs("name")=lname
Objrs("link")=llink
Objrs("type")=ltype
Objrs.Update()
response.redirect "addlink.asp"
%>