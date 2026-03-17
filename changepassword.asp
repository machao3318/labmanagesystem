<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
<script language="javascript">
<!--
function checkpassword(){
if(password.originalpwd.value=="")
{
alert("还没有填写原始密码！");
return false;
}
if(password.newpwd.value=="")
{
alert("还没有填写新密码！");
return false;
}
if(password.confirmpwd.value=="")
{alert("还没有填写确认密码！");
  return false;  }
if(password.confirmpwd.value!=password.newpwd.value)
{alert("两次输入密码不一致！");
  return false;  }

}
-->
</script>
</head>
<body>
<div id=content >
<div id=navigation><a href="#">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="userinfo.asp">编辑信息</a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="changepassword.asp">账户安全</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="usercenter.asp">个人信息</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td>我要充值</td></tr>

</table>
</div>
<%
Set Objrs = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_users where username='"&session("username")&"'"
Objrs.Open sql,Conn,2,2
%>

<div id=right> 
<p>账户安全设置</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>真实姓名</td>
<td>所在学校</td>
<td>电子邮箱</td>
</tr>
<%
  do until Objrs.EOF
%>

<tr>
<td><% =Objrs("username") %></td>
<td><% =Objrs("name") %></td>
<td><% =Objrs("college") %></td>
<td><% =Objrs("email") %></td>
</tr>
<%
  Objrs.MoveNext
  Loop
%>
</table><br>


<div>修改密码</div>
</br></br>
<table>
<form name="password" action="savepassword.asp" method="post" onSubmit="return checkpassword();" >
<tr><td>当前用户名：</td><td><% =session("username") %></td></tr>
<tr><td>原始密码：</td><td><input type=password size=15 name="originalpwd"></td></tr>
<tr><td>新密码：</td><td><input type=password size=15 name="newpwd"></td></tr>
<tr><td>确认密码：</td><td><input type=password size=15 name="confirmpwd"></td></tr>
<tr><td><input type=submit value="提交"></td></tr>

</form>
</table>
</div>

<% else 
response.redirect "index.asp" 
response.end
end if
%>
<br><br><br><br><br><br>
</div>
<div id=foot>
友情连接：<a href="http://jiangong.sqnc.edu.cn" target=_blank>建工学院</a>&nbsp;&nbsp;&nbsp;<a href="http://123.57.18.182/jingpinke/" target=_blank>建筑电气</a>&nbsp;&nbsp;&nbsp<a href=http://123.57.18.182/dybbs/ target=_blank>论坛</a>
</div>

</body>
