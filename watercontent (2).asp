<!--#include file="conn.asp"-->
<!DOCTYPE html>
<html>
<head>
<title>商丘师范学院试验数据辅助处理系统</title>
<script type="text/javascript" src="formck.js"></script>
<script language=javascript type="text/javascript" src="draw.js"> </script>
</head>
<body>
<div align=center>
<table>
<tr><td><caption>实验数据辅助处理计算</caption></td></tr>
<form action=watercontent.asp  method=post name=moisturecontent onsubmit="javascript:return formck(this)">
<tr><td>项目名称</td> <td><input type=text  name=ProNo id=ProNo></td></tr>
<tr><td>试样编号</td> <td><input type=text  name=TestNo id=TestNo></td></tr>
<tr><td>铝土盒质量：</td> <td><input type=text  name=1 id=1></td></tr>
<tr><td>铝土盒+湿土总质量：</td> <td><input type=text  name=2 id=2></td></tr>
<tr><td>铝土盒+烘干后干土质量：</td> <td><input type=text name=3 id=3></td></tr>
<tr><td><input type=submit value=计算></td><td><input type=button value=绘制坐标系 onclick="drawcoordinate('canvas')"></td></tr>
</form>
</table>
</div>

<br>
<div align=center>
<!-- <input type=button value=绘图 onclick="draw('canvas')"></br>-->
<canvas id="canvas" width="600" height="600">浏览器不支持canvas</canvas>
</div>
---------------------------------------------------------------------
</br>
Links:<a href="yesuxian.html" target=_blank>液限塑限测量</a>|<a href="calculator.asp" target=_blank>在线计算器</a>|
</body>
</html>