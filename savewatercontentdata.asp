<%@ language=vbscript%>
<!--#include file="Conn.asp"-->
<% dim a,b,c,ia,ib,ic,no,id
dim s2 
id=request.form("experimentid")
no=request.form("sampleNo")
a=request.form("boxweight")
b=request.form("totalweight")
c=request.form("dryweight")

if a= "" or b= "" or c= "" then 
 response.redirect("watercontent.asp")
 response.end
else
iid=CInt(id)
ia=CSng(a)
ib=CSng(b)
ic=CSng(c)
s2=FormatNumber((ib-ic)/(ic-ia),2)
end if
%>
<%
set Objrs=Server.CreateObject("adodb.recordset")
Objrs.open "T_watercontent",Conn,2,2
Objrs.Addnew()
Objrs("experimentid")=iid
Objrs("sampleNO")=no
Objrs("containerweight")=ia
Objrs("totalweight")=ib
Objrs("dryweight")=ic
Objrs("watercontent")=s2
Objrs.update()
set Objrs=Nothing
Conn.Close
response.redirect "watercontent.asp?experimentid="&iid
%>