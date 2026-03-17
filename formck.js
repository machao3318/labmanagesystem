function formck(){
// 接收表单值
var containerweight=document.getElementById("1");
var wetweight=document.getElementById("2");
var dryweight=document.getElementById("3");

//判断表单值是否为空
if (containerweight[0] ==""){
alert("请输入铝土盒质量！");
return false;
}

if (wetweight[0]==""){
alert("请输入总质量！");
return false;
}

if(dryweight[0]==""){
alert("请输入烘干后质量！");
return false;
}
}