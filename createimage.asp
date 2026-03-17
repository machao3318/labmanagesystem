<!DOCTYPE html>


<html   xmlns:wb=“http://open.weibo.com/wb”>

<head>

<title>draft experiment data image Test</title>
 
 <!--[if lt IE 9]><script language="javascript" type="text/javascript" src="excanvas.js"></script><![endif]-->
<script language="javascript" type="text/javascript" src="jquery-1.4.4.min.js"></script>
<script language="javascript" type="text/javascript" src="jquery.jqplot.min.js"></script>
<script language="javascript" type="text/javascript" src="src/plugins/jqplot.logAxisRenderer.js"></script>

<script language="javascript" type="text/javascript" src="src/plugins/jqplot.canvasTextRenderer.js"></script>
	
<script language="javascript" type="text/javascript" src="src/plugins/jqplot.canvasAxisLabelRenderer.js"></script>

<script language="javascript" type="text/javascript" src="src/plugins/jqplot.canvasAxisTickRenderer.js"></script>
  
<script language="javascript" type="text/javascript" src="src/plugins/jqplot.enhancedLegendRenderer.js"></script>
	
<script language="javascript" type="text/javascript" src="src/plugins/jqplot.dragable.js"></script>
 
 <script language="javascript" type="text/javascript" src="src/plugins/jqplot.trendline.js"></script>

<link rel="stylesheet" type="text/css" href="jquery.jqplot.css" />

 <link rel="stylesheet" href="js/jsxgraph.css" type="text/css">
<script src="js/jsxgraphcore.js" type="text/javascript"></script>
<script src="http://tjs.sjs.sinajs.cn/open/api/js/wb.js" type="text/javascript" charset="utf-8"></script>

</head>
 
 <body>

<div id="form"  align="center">
<table>
<form action="createimage.asp" method="post">
试样一含水率：<input name="m1" type=text size=10>圆锥如图深度：<input name="d1" type=text size=10></br>
试样二含水率：<input name="m2" type=text size=10>圆锥如图深度：<input name="d2" type=text size=10></br>
试样三含水率：<input name="m3" type=text size=10>圆锥如图深度：<input name="d3" type=text size=10></br>
<input type=submit value="提交数据"></form>
</table>
</div>

</br>
<% 
dim m1,m2,m3,d1,d2,d3
m1=request.form("m1")
m2=request.form("m2")
m3=request.form("m3")
d1=request.form("d1")
d2=request.form("d2")
d3=request.form("d3")
%></br></br>
<div id="data" align="left">
<table border="0 px">
<tr><td>试样编号</td><td>试样含水率</td><td>试样入土深度</td></tr>
<tr><td>试样一</td><td><% =m1 %></td><td><% =d1 %></td></tr>
<tr><td>试样二</td><td><% =m2 %></td><td><% =d2 %></td></tr>
<tr><td>试样三</td><td><% =m3 %></td><td><% =d3 %></td></tr>
</table></div>
<div id="moisturelimitationdiv"  class="jqplot" style="height:400px;width:400px; margin:10px;" align="center"></div>


<script language="javascript" type="text/javascript">
 $(document).ready(function(){
    $.jqplot.config.enablePlugins = true;

l1 = [[<% =m1 %>, <% =d1 %>], [<% =m3 %>, <% =d3 %>]];

l2 = [[<% =m2 %>, <% =d2 %>], [<% =m3 %>, <% =d3 %>]];

l3 = [[<% =m1 %>, <% =d1 %>], [<% =m2 %>, <% =d2 %>], [<% =m3 %>, <% =d3 %>]];
su = [[10, 2], [60, 2]];

ye = [[10, 10], [60, 10]];


$.jqplot('moisturelimitationdiv',  [l1,l2,su,ye],
{ title:'界限含水率',
  legend: {show:false},

 axesDefaults: {  
        base: 10,                   // 指数的底数  
        tickDistribution: 'power',   // 坐标轴显示方式：'even' or 'power'. 'even' 产生的是均匀分布于坐标  
                                  //轴上的坐标刻度值 。而'power' 则是根据不断增大的增数来确定坐标轴上的刻度  
    }, 

 axes:{ 
           xaxis:{   ticks: [10,12.5,15,20,25,30,35,40,50,60],renderer: $.jqplot.LogAxisRenderer,labelRenderer: $.jqplot.CanvasAxisLabelRenderer,
 label:'含水量w(%)',renderer: $.jqplot.LogAxisRenderer, }, 
           yaxis:{   ticks: [1,1.5,2,2.5,3,4,5,6,7,8,9,10,15,20,25,30],renderer: $.jqplot.LogAxisRenderer, labelRenderer: $.jqplot.CanvasAxisLabelRenderer,
 label:'圆锥入土深度h(mm)',renderer: $.jqplot.LogAxisRenderer,}
       },
series:[{
   isDragable: true }
,
 {
   isDragable: true }
,
{
   isDragable: true
,lineWidth:1, color:'#00ff00', showMarker:false },{
   isDragable: true
,lineWidth:1, color:'#00ff00', showMarker:false }
   ],
	
});



});
</script>


</br></br></br>
	

<script language="javascript">
function openprintwindow(x,y,z)
{
window.open("print.asp?experimentID="+x+"&act="+z,"newframe","top=200,width=635,height="+(230+27*y)+",menubar=no,location=no,toolbar=no,scrollbars=no,status=no");
}
</script>
<input type=button value="打印预览" onclick="javascript:openprintwindow('1','10','v')"〉</br></br></br>
<input type=button value="打印" onclick="javascript:openprintwindow('1','10','p')"〉</br></br></br>
<wb:share-button appkey="1mtwUe" addition="number" type="button" ralateUid="1226626101"></wb:share-button>
</body>

</html>