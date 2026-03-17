<%@ Language=VBScript %>
<% option explicit %>
<!--#include file="conn.asp"-->
<!--#include file="../style.asp"-->
<!--#include file="chkadmin.asp"-->
<% 
dim rs, sql
set rs = server.createobject("adodb.recordset")
 %>
<html>
<head>
	<title>新闻管理</title>
<meta HTTP-EQUIV="Content-topic" content="text/html; charset=gb2312">
<link rel="stylesheet" href="../common.css">
<base target="content">
</head>

<body>
<div align="center">
<p><a href="../index.asp" target="_top"><img src="../IMAGES/Home04.jpg" width="128" height="128" border="0"><br>
  首页</a><br>
<a href="adminpwd.asp">管理密码</a><br>
<a href="category.asp">类别</a><br>
<a href="topic.asp">专题</a><br>
</p>
<p><b>新闻</b><br>
按类别
<% 
sql = "SELECT * FROM category"
rs.open sql, conn, 1, 1
if err.number <> 0 then
	response.write "数据库出错"
else
	if rs.bof and rs.eof then
		rs.close
		response.write "没有类别"
	else
		response.write "<ul>"
		do while not rs.eof
			response.write "<li><a href='newsman.asp?cate=" + cstr(rs("id")) + "'>" + rs("title") + "</a>"
			rs.movenext
		loop
		response.write "</ul>"
		rs.close
	end if
end if
 %>
<br>
按专题
<% 
sql = "SELECT * FROM topic"
rs.open sql, conn, 1, 1
if err.number <> 0 then
	response.write "数据库出错"
else
	if rs.bof and rs.eof then
		rs.close
		response.write "没有专题"
	else
		response.write "<ul>"
		do while not rs.eof
			response.write "<li><a href='newsman.asp?topic=" + cstr(rs("id")) + "'>" + rs("title") + "</a>"
			rs.movenext
		loop
		response.write "</ul>"
		rs.close
	end if
end if

set rs=nothing
call endconnection()
 %>

</p>
</div>


</body>
</html>
