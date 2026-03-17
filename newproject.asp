<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id=content >
<div id=navigation><a href="#">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a><a href="calculator.asp" target=_blank>计算器</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="userinfo.asp">编辑信息</a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="changepassword.asp">账户安全</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="usercenter.asp">用户中心</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td>我要分享</td></tr>

</table>
</div>
<div id=right>
<form method=post name=newproject action="">
<table>
<caption>添加新工程</caption>
<tr><td>工程名称：</td><td><input type=text name=projectname id=projectname></td></tr>
<tr><td>工程地点：</td><td><input type=text name=projectlocation id=projectlocation></td></tr>
<tr><td>项目经理：</td><td><input type=text name=projectcharge id=projectlocation></td></tr>
<tr><td>指导老师：</td><td><input type=text name=projecttutor id=projectlocation></td></tr>
<tr><td><input type=submit value="创建"></td><td><input type=reset value="修改"></td></tr>
</table></form>
</div>
</div>

<%
dim pname,plocation,pcharge,ptutor
pname=request.form("projectname")
plocation=request.form("projectlocation")
pcharge=request.form("projectcharge")
ptutor=request.form("projecttutor")
response.write pname
response.write plocation
response.write pcharge
response.write ptutor

if session("username")<>"" then
if pname<>"" then
Set Objrs = Server.CreateObject("ADODB.Recordset")
Objrs.Open "T_project",Conn,2,2
Objrs.Addnew()
Objrs("username")=session("username")
Objrs("projectname")=pname
Objrs("location")=plocation
Objrs("nameincharge")=pcharge
Objrs("tutor")=ptutor
Objrs.Update()
end if
end if
%>



<% else 
response.redirect "index.asp" 
response.end
end if
%>
<div id=foot>
友情连接：<a href="http://jiangong.sqnc.edu.cn" target=_blank>建工学院</a>&nbsp;&nbsp;&nbsp;<a href="http://123.57.18.182/jingpinke/" target=_blank>建筑电气</a>&nbsp;&nbsp;&nbsp<a href=http://123.57.18.182/dybbs/ target=_blank>论坛</a>
</div>

</body>
