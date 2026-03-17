<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
</head>
<%
Set Objrs2 = Server.CreateObject("ADODB.Recordset")
sql2= "select * from T_experiment where username='"&session("username")&"'"
Objrs2.Open sql2,Conn,2,2 
%>

<body>
<div id=content >
<div id=head>土的密度实验报告</div>
<div id=navigation><a href="#">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a><a href="calculator.asp" target=_blank>计算器</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="userinfo.asp">个人信息</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td>我要分享</td></tr>

</table>
</div>

<div id=right> 
<div>

<p>当前实验</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>工程名</td>
<td>实验名称</td>
<td>实验人员</td>
<td>实验种类</td>
<td><input type=button value="修改"></td></tr>
<%
  do until Objrs2.EOF
%>

<tr>
<td><% =Objrs2("username") %></td>
<td><% =Objrs2("projectname") %></td>
<td><% =Objrs2("experimentname") %></td>
<td><% =Objrs2("nameincharge") %></td>
<td><% =Objrs2("experimenttype") %></td>
<td><input type=button value="修改"></td></tr>
<%
  Objrs2.MoveNext
  Loop
%>
</table><br>
<table>
<caption fontsize=32>土力学密度实验数据处理</caption>
<form action="density1.asp" method="post" name="density" onSubmit="return checkdensitydata()">
<tr><td>环刀质量：</td><td><input type="text" name="hdzl"></td><td><select name="zldw"><option value="g">g</option><option value="kg">kg</option></select></td>
<td>环刀和土样质量：</td><td><input type="text" name="zzl"></td><td><select name="zldw"><option value="g">g</option><option value="kg">kg</option></select></td></tr>
<tr><td>环刀直径：</td><td><input type="text" name="hdzj"></td><td><select name="zldw"><option value="mm">mm</option><option value="cm">cm</option></select></td>
<td>环刀高度：</td><td><input type="text" name="hdgd"></td><td><select name="zldw"><option value="mm">mm</option><option value="cm">cm</option></select></td></tr>
<tr><td><input type="submit" value="提交计算"></td><td><input type="button" value="形成计算书文件" onclick=javascript:createfile()></td></tr>
</form>
</table></div>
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
