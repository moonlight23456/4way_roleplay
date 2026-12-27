const app=document.getElementById('app'), list=document.getElementById('players'), search=document.getElementById('search');
let players=[];
function nui(name,data={}){return fetch(`https://4way_admin/${name}`,{method:'POST',headers:{'Content-Type':'application/json; charset=UTF-8'},body:JSON.stringify(data)}).catch(()=>{});}
function close(){app.classList.add('hidden');nui('close');}
function escapeHtml(v){return String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));}
function render(){
 const q=search.value.trim().toLowerCase();
 const filtered=players.filter(p=>String(p.id).includes(q)||String(p.name).toLowerCase().includes(q));
 list.innerHTML='';
 if(!filtered.length){list.innerHTML='<div class="empty">Nincs megjeleníthető játékos.</div>';return;}
 for(const p of filtered){
  const row=document.createElement('div');row.className='player';
  row.innerHTML=`<div class="pname">${escapeHtml(p.name)}<small>${escapeHtml(p.group||'user')}</small></div><div class="id">#${escapeHtml(p.id)}</div><div class="ping">${escapeHtml(p.ping)} ms</div><div class="job">${escapeHtml(p.job||'Civil')}</div><div class="actions"><button data-a="bring" data-id="${p.id}">Bring</button><button data-a="goto" data-id="${p.id}">Goto</button><button data-a="revive" data-id="${p.id}">Revive</button><button data-a="heal" data-id="${p.id}">Heal</button><button data-a="freeze" data-id="${p.id}">Freeze</button></div>`;
  list.appendChild(row);
 }
}
window.addEventListener('message',e=>{
 const d=e.data||{};
 if(d.action==='open'){
  const data=d.data||{};players=data.players||[];document.getElementById('rank').textContent=String(data.rank||'STAFF').toUpperCase();document.getElementById('online').textContent=data.online??players.length;search.value='';render();app.classList.remove('hidden');
 }else if(d.action==='close'){app.classList.add('hidden');}
});
list.addEventListener('click',e=>{const b=e.target.closest('button[data-a]');if(b)nui('action',{action:b.dataset.a,target:Number(b.dataset.id)});});
document.getElementById('close').addEventListener('click',close);
document.getElementById('refresh').addEventListener('click',()=>nui('refresh'));
search.addEventListener('input',render);
document.addEventListener('keydown',e=>{if(e.key==='Escape'||e.key.toLowerCase()==='o'){if(!app.classList.contains('hidden'))close();}});
