const el=id=>document.getElementById(id);
window.addEventListener('message',event=>{
 const d=event.data||{};
 if(d.action==='update'){
  el('hud').style.display=d.visible===false?'none':'block';
  el('player').textContent=d.name||'Játékos';
  el('serverid').textContent=d.id??'--';
  el('job').textContent=d.job||'Civil';
  el('cash').textContent=Number(d.cash||0).toLocaleString('hu-HU');
  el('health').style.width=Math.max(0,Math.min(100,d.health||0))+'%';
  el('armor').style.width=Math.max(0,Math.min(100,d.armor||0))+'%';
 }
 if(d.action==='notify')notify(d.title,d.description,d.type);
});
function notify(title,description,type){
 const host=el('notifications'),node=document.createElement('div');node.className='toast '+(type||'inform');
 const logo=document.createElement('img');logo.src='logo.svg';
 const body=document.createElement('div'),heading=document.createElement('strong'),text=document.createElement('p');
 heading.textContent=title||'4WAY ROLEPLAY';text.textContent=description||'';
 body.append(heading,text);node.append(logo,body);host.append(node);
 setTimeout(()=>{node.style.opacity='0';node.style.transform='translateX(15px)';setTimeout(()=>node.remove(),250)},5000);
}
