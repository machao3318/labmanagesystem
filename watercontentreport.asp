<!--#include file="conn.asp"-->
<%
dim experimentid,id,username,chkbox,i
i=0
id=request.form("experimentid")
experimentid=CInt(id)
username=request.form("username")
chkbox=request("report")
chkboxlen=split(chkbox,",")
Set Objrs = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_users where username='"&username&"'"
Objrs.Open sql,Conn,2,2


Set Objrs2 = Server.CreateObject("ADODB.Recordset")
sql2= "select * from T_experiment where experimentid="&experimentid
Objrs2.Open sql2,Conn,2,2 
%>
<script language="javascript">
<!--
function showcontent()
{
var a=new Array();
<%for i=0 to ubound(chkboxlen)%>
a[<%=i%>]='<%=chkboxlen(i)%>';
alert(a[<%=i%>]);

<%next%>




}
-->
</script>
<head>
<title><% =Objrs("college") %><% =Objrs2("experimenttype") %>实验报告</title>
<link href="css/report.css" rel="stylesheet" type="text/css" />
</head>
<body onload="showcontent()">
<div align=center border=1px><p><% =Objrs("college") %><% =Objrs2("experimenttype") %>实验报告</p>

<div><table border=0px width=680px><tr>
<td>实验名称</td><td><% =Objrs2("experimentname") %></td>&nbsp;<td>姓名</td><td><% =Objrs("name") %></td></tr></table></div>
<div id="mudi" name="mudi" align=left>实验目的</div>
<div id="yuanli" name="yuanli" align=left>实验原理:烘干法测土的含水率是实验室内常用的测含水率的方法。通过称量烘干前后土试样的质量差，求得原土样所含水分质量，与原土样的比值即为该土样的含水率。</div>
<div id="qicai" name="qicai" align=left>实验器材：电子天平：称量200g，感量0.01g；称量1000g，感量0.1g；</br>
3、鼓风式干燥箱；</br>
4、其他：铝盒、干燥器、滤纸、切土刀、钢丝锯、毛玻璃和圆玻璃片等。</br>
</div>
<div id="buzhou" name="buzhou" align=left>烘干法测含水率操作步骤</br>
1、取一定量的土样，粘性土为15~30g，砂性土、有机质土为 50g，放入质量为 的铝盒内，立即盖上盒盖，称湿土加盒总质量 ，精确至0.1g。</br>
2、打开盒盖，将装有试样的铝盒放入干燥箱，在温度105~110℃的恒温下烘干。烘干时间与土的类别及取土数量有关。粘性土不得少于8小时；砂类土不得少于6小时。</br>
3、将烘干后的试样和盒取出，盖好盒盖放入干燥器内冷却至室温，称干土加铝盒质量为 ，精确至0.1g。</br>
</div>
<div id="jieguo" align=left>按下式计算土的含水率：
                   (1-2) </br>
烘干法测量土的含水率一组应进行2~3个试样的测量，取测量结果的算术平均值。</br>
</div>
<div id="jielun" align=left>实验结论</div>
<div id="xinde" align=left>实验心得</div>

</div>
<span><input type=button name=print value="打印本页面" onClick="javascript:window.print()">
<input type=button name=close value="关闭本页面" onClick="javascript:window.close()"></span>
</body>