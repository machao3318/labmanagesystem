<head>
<link rel="stylesheet" href="js/jsxgraph.css" type="text/css">
<script src="js/jsxgraphcore.js" type="text/javascript"></script>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
</head>
<body>
<form id="axis" action="" method="post">
图片宽度：<input type="text" name="width" value="600">
图片高度：<input type="text" name="height" value="600"></br>
原点X坐标：<input type="text" name="x0">
原点Y坐标：<input type="text" name="y0"></br>
<input type=submit value="绘制图像">
</form>
<% dim width,height,x0,y0
width=request.form("width")
height=request.form("height")
x0=request.form("x0")
y0=request.form("y0")
%>
<div id="box" class="jxgbox" style="width:500px;height:500px;"  background-color: #ffffff>
<script language="javascript">
var board = JXG.JSXGraph.initBoard("box",{originX:50,originY:300,unitX:1,unitY:1,axis:true,grid:true});
// Create an arc out of three free points
var p1 = board.create('point', [200, 200]);
var p2 = board.create('point', [100, 50]);
var p3 = board.create('point', [350, 100]);

var a = board.create('arc', [p1, p2, p3]);
var p4 = board.create('point', [0.0, 20]);
var p5 = board.create('point', [20, 10]);
var p6 = board.create('point', [30, 30]);

var cc1 = board.create('circumcircle', [p4, p5, p6]);

</script>


 
</body>