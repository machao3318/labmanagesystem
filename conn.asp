<%
Dim ConnStr
Const DBFileName = "\..\DATA\experimentdata.mdb"   
ConnStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" & Server.MapPath(DBFileName)
Set Conn = Server.CreateObject("ADODB.Connection")
Conn.open ConnStr
%>