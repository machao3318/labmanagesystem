<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id=content >
<div id=navigation><a href="index.asp">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a><a href="calculator.asp" target=_blank>计算器</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="userinfo.asp">编辑信息</a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="changepassword.asp">账户安全</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="usercenter.asp">用户中心</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="myproject.asp">勘察报告</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td><a href="myexperiment.asp">实验报告</a></td></tr>
<tr><td>我要分享</td></tr>

</table>
</div>

<%
Dim i
Set Objrs = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_experiment where username='"&session("username")&"'"
Objrs.Open sql,Conn,3,2

%>
<div id=right><table border=1 cellpadding=1 align=center>
<caption>我添加的实验</caption>
<tr>
<td>用户名</td>
<td>项目名称</td>
<td>项目负责人</td>
<td>实验名称</td>
<td>实验类别</td></tr>
<%
// do until Objrs.EOF
 execute ("dim adddata("&Objrs.recordcount&")")  
for i=0 To Objrs.recordcount-1
//redim adddata(i) as string
select case Objrs("experimenttype")
case "含水率实验"
adddata(i)="watercontent.asp"
case "密度实验"
adddata(i)="density.asp"
case "液塑限实验"
adddata(i)="waterlimitation.asp"
case "抗剪实验"
adddata(i)="sheartest.asp"
case "固结实验"
adddata(i)="gujie.asp"
case "三轴实验"
adddata(i)="sanzhou.asp"
end select
%>

<tr>
<td><% =Objrs("username") %></td>
<td><% =Objrs("projectname") %></td>
<td><% =Objrs("nameincharge") %></td>
<td><% =Objrs("experimentname") %></td>
<td><% =Objrs("experimenttype") %></td>
<td><form action="<% =adddata(i) %>" method="get"><input type="hidden" name="experimentid" value="<% =Objrs("experimentid") %>"><input type=submit value="添加数据"></form></td>
</tr>
<%
  Objrs.MoveNext
  next
 // Loop
%>
</table><br>
</div>


<span><input type=button name=print value="打印本页面" onClick="javascript:window.print()">
<input type=button name=close value="关闭本页面" onClick="javascript:window.close()"></span>
</div>
<% else 
response.redirect "index.asp" 
response.end
end if
%>

<div id=foot>
友情连接：<a href="http://jiangong.sqnc.edu.cn" target=_blank>建工学院</a>&nbsp;&nbsp;&nbsp;<a href="http://123.57.18.182/jingpinke/" target=_blank>建筑电气</a>&nbsp;&nbsp;&nbsp<a href=http://123.57.18.182/dybbs/ target=_blank>论坛</a>
</div>

</body>
