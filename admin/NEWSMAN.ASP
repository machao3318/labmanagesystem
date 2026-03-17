<%@ Language=VBScript %>
<% option explicit %>
<!--#include file="conn.asp"-->
<!--#include file="../style.asp"-->
<!--#include file="chkadmin.asp"-->

<% 
dim curaction, curid, bedit, founderr, errmsg
curaction = request("action")
curid = request("id")
bedit = false
founderr = false
if curaction = "edit" then
	bedit = true
end if

dim sql
'删除记录
if curaction = "delete" then
	sql = "DELETE FROM news WHERE id=" + cstr(curid)
	conn.execute sql
	if err.number <> 0 then
		response.write "数据库操作错误：" + err.description
		err.clear
	else
		response.write "记录已经删除。"
	end if
end if

'添加记录
if curaction = "newsave" then
	if trim(request("txttitle")) = "" then
		founderr = true
		errmsg = "<p>请输入标题！</p>"
	end if
	if founderr then
		response.write errmsg
	else
		sql = "INSERT INTO news(title,cateid,topicid,link,addtime,image,special,content,hits) VALUES('"
		sql = sql + htmlencode(request("txttitle")) + "',"
		sql = sql + request("selcate") + ","
		sql = sql + request("seltopic") + ",'"
		sql = sql + htmlencode(request("txtlink")) + "',#"
		sql = sql + request("txtaddtime") + "#,'"
		sql = sql + htmlencode(request("txtimage")) + "',"
		if request("chkspecial") = "checked" then
			sql = sql + "true,'"
		else
			sql = sql + "false,'"
		end if
		sql = sql + htmlencode(request("txtcontent")) + "',0)"
		'response.write sql
		conn.execute sql
		if err.number <> 0 then
			response.write "无法保存,数据库操作出错:" + err.description
		else
			response.write "记录已经添加到数据库。"
		end if
	end if
end if

'保存记录
if curaction = "editsave" then
	if trim(request("txttitle")) = "" then
		founderr = true
		errmsg = "<p>请输入标题！</p>"
	end if
	if founderr then
		response.write errmsg
	else
		sql = "UPDATE news SET "
		sql = sql + "title='" + htmlencode(request("txttitle")) + "',"
		sql = sql + "cateid=" + request("selcate") + ","
		sql = sql + "topicid=" + request("seltopic") + ","
		sql = sql + "link='" + htmlencode(request("txtlink")) + "',"
		sql = sql + "addtime=#" + htmlencode(request("txtaddtime")) + "#,"
		sql = sql + "image='" + htmlencode(request("txtimage")) + "',"
		if request("chkspecial") = "checked" then
			sql = sql + "special=true,"
		else
			sql = sql + "special=false,"
		end if
		sql = sql + "content='" + htmlencode(request("txtcontent")) + "'"
		sql = sql + " WHERE id = " + cstr(curid)
		conn.execute sql
		if err.number <> 0 then
			response.write "无法保存,数据库操作出错:" + err.description
		else
			response.write "记录已经更新到数据库。"
		end if
	end if

end if
 %>
<html>
<head>
	<title>站点更新管理</title>
<meta HTTP-EQUIV="Content-topic" content="text/html; charset=gb2312">
<link rel="stylesheet" href="../common.css">
<script language="javascript">
function confirmDel(id){
if ( confirm("你确定要删除吗？")) {
window.location.href = "newsman.asp?action=delete&id=" + id
  }
}

</script>
</head>

<body>
<% 

dim rs, rs1, sql1, strtype, strvalue
if request("cate") <> "" then
	strtype="cate"
	strvalue=request("cate")
end if
if request("topic") <> "" then
	strtype="topic"
	strvalue=request("topic")
end if

set rs = server.createobject("adodb.recordset")
set rs1 = server.createobject("adodb.recordset")
select case strtype
case "cate"
	sql = "SELECT * FROM news WHERE cateid=" + cstr(strvalue) + " ORDER BY addtime DESC"
	sql1 = "SELECT title FROM category WHERE id=" + cstr(strvalue)
	rs1.open sql1, conn, 1, 1
	response.write "<h3 align=center>类别：" + rs1("title") + "</h3>"
	rs1.close
case "topic"
	sql = "SELECT * FROM news WHERE topicid=" + cstr(strvalue) + " ORDER BY addtime DESC"
	sql1 = "SELECT title FROM topic WHERE id=" + cstr(strvalue)
	rs1.open sql1, conn, 1, 1
	response.write "<h3 align=center>专题：" + rs1("title") + "</h3>"
	rs1.close
case else
	sql = "SELECT * FROM news ORDER BY addtime DESC"
end select

rs.open sql, conn, 1, 1
if err.number <> 0 then
	response.write "数据库操作失败："&err.description
	else
		if rs.eof and rs.bof then
			response.write "没有记录"
		else
 %>

<table width="83%" border="1" cellspacing="0" align="CENTER" bordercolor=<%= TBCOLOR %>>
<tr bgcolor=<%= THCOLOR %>>
<td width="52%"><b>标题</b></td>
<td width="33%"><b>日期</b></td>
<td width="15%"><b>操作</b></td></tr>
<% 
dim curpage, i
if request("page")="" then
  	curpage = 1
else
	curpage = cint(request("page"))
end if

rs.pagesize = PERPAGE
rs.absolutepage = curpage
for i = 1 to rs.pagesize
dim tdcolor
tdcolor = TDCOLORL
if clng(rs("id")) = clng(curid) then
	tdcolor = TDCOLORD
end if%>
<tr bgcolor=<%= tdcolor %>><td><%= rs("title") %></td>
<td><%= cstr(rs("addtime")) %></td>
<td><a href='newsman.asp?<%= strtype %>=<%= strvalue %>&action=edit&id=<%= cstr(rs("id")) %>'>编辑</a> 
<a href='javascript:confirmDel(<%= rs("id") %>)'>删除</a></td></tr>
<% rs.movenext
if rs.eof then
	i = i + 1
	exit for
end if
next %>
</table>
<% 
		response.write "<hr><p align=center>"
		response.write "第" + cstr(curpage) + "页/总" + cstr(rs.pagecount) + "页 "
		response.write "本页" + cstr(i-1) + "条/总" + cstr(rs.recordcount) + "条 "
		if curpage = 1 then 
			response.write "首页 前页 "
		else
			response.write "<a href='newsman.asp?" + strtype + "=" + cstr(strvalue) + "&page=1'>首页</a> <a href='newsman.asp?" + strtype + "=" + cstr(strvalue) + "&page=" + cstr(curpage-1) + "'>前页</a> "
		end if
		if  curpage = rs.pagecount then
			response.write "后页 末页"
		else
			response.write "<a href='newsman.asp?" + strtype + "=" + cstr(strvalue) + "&page=" + cstr(curpage+1) + "'>后页</a> <a href='newsman.asp?" + strtype + "=" + cstr(strvalue) + "&page=" + cstr(rs.pagecount) + "'>末页</a>"
		end if
	End If
	rs.close
end if
 %>
<hr>
<% 
if bedit then
	sql = "SELECT * FROM news WHERE id = " + cstr(curid)
	rs.open sql, conn, 1, 1
end if
 %>
<form action="newsman.asp" method="POST">
<p align=center><b><% If bedit then %>编辑：<% Else  %>添加：<% End If %></b></p>
<table align=center cellspacing="0" cellpadding="2" border="1" bordercolor=<%= TBCOLOR %>>
<tr>
    <td width="10%" bgcolor=<%= TDCOLORD %>><b>标题：</b></td>
    <td width="90%" bgcolor=<%= TDCOLORL %>><input type="Text" name="txttitle" size="50" value='<% If bedit then
	response.write rs("title")
end if
 %>'></td>
</tr>
<tr>
    <td width="15%" bgcolor=<%= TDCOLORD %>><b>类别：</b></td>
    <td width="85%" bgcolor=<%= TDCOLORL %>><select  name="selcate">
<% 
sql1 = "SELECT * FROM category"
rs1.open sql1, conn, 1, 1
do while not rs1.eof
	response.write "<option value=" + cstr(rs1("id"))
	if bedit then
		if rs("cateid") = rs1("id") then
			response.write " selected"
		end if
	else
		if request("cate") <> "" then
			if rs1("id") = cint(request("cate")) then
				response.write " selected"
			end if
		end if
	end if
	response.write ">" + rs1("title")
	rs1.movenext
loop
rs1.close
 %>
</select>
</td>
</tr>
<tr>
    <td width="10%" bgcolor=<%= TDCOLORD %>><b>专题:</b></td>
    <td width="90%" bgcolor=<%= TDCOLORL %>><select  name="seltopic">
<option value="0">&lt;无专题&gt;
<% 
sql1 = "SELECT * FROM topic"
rs1.open sql1, conn, 1, 1
do while not rs1.eof
	response.write "<option value=" + cstr(rs1("id"))
	if bedit then
		if rs("topicid") = rs1("id") then
			response.write " selected"
		end if
	else
		if request("topic") <> "" then
			if rs1("id") = cint(request("topic")) then
				response.write " selected"
			end if
		end if
	end if
	response.write ">" + rs1("title")
	rs1.movenext
loop
rs1.close
 %>
</select>
</td>
</tr>
<tr>
    <td bgcolor=<%= TDCOLORD %>><b>连接：</b></td>
    <td bgcolor=<%= TDCOLORL %>><input type="Text" name="txtlink" size="50" value='<% If bedit then
	response.write rs("link")
	else
		response.write "http://"
end if
 %>'></td>
</tr>
<tr>
    <td bgcolor=<%= TDCOLORD %>><b>时间：</b></td>
    <td bgcolor=<%= TDCOLORL %>><input type="Text" name="txtaddtime" value='<% If bedit then
	response.write rs("addtime")
else
	response.write formatdatetime(now())
end if%>'></td>
</tr>
<tr>
    <td bgcolor=<%= TDCOLORD %>><b>图像：</b></td>
    <td bgcolor=<%= TDCOLORL %>><input type="Text" name="txtimage" size="50" value='<% If bedit then
	response.write rs("image")
end if
 %>'></td>
</tr>
<tr>
    <td width="10%" bgcolor=<%= TDCOLORD %>><b>特别新闻：</b></td>
    <td width="90%" bgcolor=<%= TDCOLORL %>>
	<input type="Checkbox" name="chkspecial" value="checked" <% if bedit then
	if rs("special") then
		response.write " checked"
	end if
end if %>>
</td>
</tr>

<tr>
    <td bgcolor=<%= TDCOLORD %>><b>内容：</b></td>
    <td  bgcolor=<%= TDCOLORL %>  >
	 <iframe name="upload" frameborder=0 width=530 height=40 scrolling=no src=upload.asp></iframe>
	
	 <div align="center">
          <textarea cols=70 name=txtcontent rows=10><% If bedit then
	response.write rs("content")
end if
 %>
          </textarea>
	 </div></td>
</tr>
<tr><td align=center colspan="2" bgcolor=<%= TDCOLORD %>>
<input type="Hidden" name="action" value='<% If bedit then%>editsave<% Else  %>newsave<% End If %>'>
<% If bedit then %>
<input type="Hidden" name="id" value='<%= cstr(curid) %>'>
<% End If %>
<input type="Hidden" name=<%= strtype %> value=<%= strvalue %>>
<input type="Submit" name="btnsave" value="保存">
<input type="Reset" value="取消"></td></tr>
</table>

</form>
<% 
set rs = nothing
call endconnection()
 %>
</body>
</html>
