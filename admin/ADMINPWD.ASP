<%@ LANGUAGE="VBSCRIPT" %>
<% option explicit%>
<!--#include file="./conn.asp"-->
<% 
if request("action") = "确认修改" then

dim rs, sql
dim OldPassword  
dim newPassword  
dim newPassword1
dim ErrMsg
dim FoundError

ErrMsg = ""
FoundError=false

oldPassword=request("oldpasswd")
newPassword=request("newpasswd")
newPassword1=request("newpasswd1")
  
if newPassword="" or len(newPassword)>10 then
	FoundError=True
	ErrMsg=ErrMsg & "<li>新的口令不能为空并且长度不能大于10!</li>"
else
	if newPassword<>newPassword1 then
		FoundError=true
		ErrMsg=ErrMsg & "<li>两次输入的口令不符!</li>"
	else
set rs=server.createobject("adodb.recordset")
sql="select * from siteman where pwd ='"&OldPassword&"'"
rs.open sql,conn,1,1
if err.number<>0 then 
	response.write "数据库操作失败："&err.description
	err.clear
else
	if rs.bof and rs.eof then
		FoundError=true
		ErrMsg=ErrMsg & "<li>密码错误!</li>"
	else
		sql = "UPDATE siteman SET pwd = '" + newPassword + "'"
		conn.execute sql
		if not err.number<>0 then 
			response.write "<p align=center>密码修改成功</p>"+chr(13)+chr(10)
		else 
		FoundError=true
		ErrMsg=ErrMsg & "<li>数据库操作失败，请以后再试!<br>"
		ErrMsg = ErrMsg + err.Description + "</li>"
		err.clear
		end if
	end if		
end if
	end if	'if newPassword<>newPassword1 then
end if	'if newPassword="" or len(newPassword)>10 then
if FoundError then
	response.write "<ul>"
	response.write ErrMsg
	response.write "</ul>"
end if
end if	'if request("action") = "确 定" then
 %>
<html>
<head>
	<title>管理密码</title>
<meta HTTP-EQUIV="Content-Type" content="text/html; charset=gb2312">
<link rel="stylesheet" type="text/css" href="./common.css">
</head>

<body>

<form method="POST" name="frmChangePass" action="./adminpwd.asp">

<table width="506" border="0" align="center">
    <tr>
      <td colspan="2" bgcolor="#FFFFFF">&nbsp;</td>
    </tr>
    <tr>
      <td colspan="2"><div align="center"><img src="../IMAGES/AquaNewtLogo.jpg" width="128" height="128"></div></td>
    </tr>
    <tr bgcolor="EBF0FA">
      <td colspan="2"><br>
      <br></td>
    </tr>
    <tr>
      <td width="204" bgcolor="f5f5f5"><div align="right"><strong>过去的密码：</strong></div></td>
      <td width="292" bgcolor="#f5f5f5"><input name="oldpasswd" type="password" size="16" maxlength="32" value></td>
    </tr>
    <tr>
      <td bgcolor="f5f5f5"><div align="right"><strong>现在的密码：</strong></div></td>
      <td bgcolor="f5f5f5"><input name="newpasswd" type="password"   size="16" maxlength="32" value></td>
    </tr>
    <tr>
      <td bgcolor="f5f5f5"><div align="right"><strong>再输入一次：</strong></div></td>
      <td bgcolor="f5f5f5"><input name="newpasswd1" type="password"  size="16" maxlength="32" value></td>
    </tr>
    <tr>
      <td bgcolor="f5f5f5"><div align="right">
        <input type="submit" name="action" value="确认修改">
</div></td>
      <td bgcolor="f5f5f5"><input type="reset" name="action" value="清除重置"></td>
    </tr>
    <tr bgcolor="EBF0FA">
      <td colspan="2"><br>
      <br></td>
    </tr>
  </table>
</form>
</p>

</body>
</html>
