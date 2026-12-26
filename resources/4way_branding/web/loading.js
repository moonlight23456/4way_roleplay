(() => {
 const bar=document.getElementById('progress'), pct=document.getElementById('percent'), status=document.getElementById('status');
 const labels=['A karaktered előkészítése...','A város betöltése...','A 4WAY világ összeállítása...','Mindjárt találkozunk...'];
 let value=0;
 const set=(n)=>{value=Math.max(value,Math.min(100,n));bar.style.width=value+'%';pct.textContent=Math.round(value)+'%';status.textContent=labels[Math.min(3,Math.floor(value/26))]};
 window.addEventListener('message',e=>{const d=e.data||{};if(d.eventName==='loadProgress'&&d.loadFraction!=null)set(d.loadFraction*100)});
 const timer=setInterval(()=>{if(value<92)set(value+Math.max(.15,(92-value)*.018));else clearInterval(timer)},500);
})();