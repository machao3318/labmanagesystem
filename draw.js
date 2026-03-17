function drawcoordinate(id)
{
var c=document.getElementById("canvas");
var ctx=c.getContext("2d");
ctx.lineWidth=1;
ctx.beginPath();

ctx.moveTo(100,50);
ctx.lineTo(100,500);
ctx.moveTo(100,50);
ctx.lineTo(110,60);
ctx.moveTo(100,50);
ctx.lineTo(90,60);
ctx.moveTo(100,100); 
ctx.lineTo(500,100);
ctx.moveTo(500,100); 
ctx.lineTo(500,500);
ctx.moveTo(100,500); 
ctx.lineTo(550,500);
ctx.moveTo(550,500); 
ctx.lineTo(540,490);
ctx.moveTo(550,500); 
ctx.lineTo(540,510);
ctx.moveTo(100,200); 
ctx.lineTo(500,200);
ctx.moveTo(100,300); 
ctx.lineTo(500,300);
ctx.moveTo(100,400); 
ctx.lineTo(500,400);
ctx.moveTo(200,100); 
ctx.lineTo(200,500);
ctx.moveTo(300,100); 
ctx.lineTo(300,500);
ctx.moveTo(400,100); 
ctx.lineTo(400,500);
ctx.fillText("0,0",90,510);
ctx.fillText("100,0",190,510);
ctx.fillText("200,0",290,510);
ctx.fillText("300,0",390,510);
ctx.fillText("400,0",490,510);

//y 
ctx.fillText("0,100",70,410);
ctx.fillText("0,200",70,310);
ctx.fillText("0,300",70,210);
ctx.fillText("0,400",70,110);
ctx.stroke();
ctx.strokeStyle="#FFFFFF";
ctx.lineWidth=1;

}
function draw(id) 
{ 
var canvas = document.getElementById(id); 
if (canvas == null) return false; 
var context = canvas.getContext('2d'); 
context.fillStyle = "#FF0000"; 
context.fillRect(375, 310, 4, 4); 
 context.fillStyle = "#FF0000"; 
context.fillRect(275, 310, 4, 4); 
context.fillStyle = "#FF0000"; 
context.fillRect(486, 410, 4, 4); 
}




function drawimage(id)
{
var c=document.getElementById("canvas");
var imgurl=c.toDataURL();
chatu.src=imgurl;
}