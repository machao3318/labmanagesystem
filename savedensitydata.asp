<!--#include file="conn.asp"-->
<%
dim height,diamiter,volume,hdzl,zzl,tyzl,density,id
id=request.form("experimentid")
height=request.form("hdgd")
diamiter=request.form("hdzj")
volume=3.1415926*(diamiter/2)*(diamiter/2)*height
hdzl=request.form("hdzl")
zzl=request.form("zzl")
tyzl=zzl- hdzl
density=tyzl/volume
//response.write "<table>"
//response.write "<tr><td>环刀质量：</td><td>"&hdzl&"</td></tr>"
//response.write "<tr><td>环刀和土样总质量：</td><td>"&zzl&"</td></tr>"
//response.write "<tr><td>土样质量：</td><td>"&tyzl&"</td></tr>"
//response.write "<tr><td>环刀直径：</td><td>"&hdzj&"</td></tr>"
//response.write "<tr><td>环刀高度：</td><td>"&hdgd&"</td></tr>"
//response.write "<tr><td>环刀容积：</td><td>"&hdzl&"</td></tr>"
//response.write "</table>"

%>
<table>
<tr><td>环刀质量：</td><td><%=hdzl %></td></tr>
<tr><td>环刀和土样总质量：</td><td><%=zzl %></td></tr>
<tr><td>土样质量：</td><td><%=tyzl %></td></tr>
<tr><td>环刀直径：</td><td><%=hdzj %></td></tr>
<tr><td>环刀高度：</td><td><%=hdgd %></td></tr>
<tr><td>环刀容积：</td><td><%=volume %></td></tr>
<tr><td>土样体积：</td><td><%=volume %></td></tr>
<tr><td>土样密度：</td><td><%=density %></td></tr>
<tr><td><>形成文件</td><td><%=volume %></td></tr>
</table>
