/* Calendar dates, independent of DST. */
(function(root){
const valid=d=>typeof d==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(d)&&Number.isFinite(Date.parse(d))&&new Date(d).toISOString().slice(0,10)===d;
const iso=d=>d.toISOString().slice(0,10);
function add(d,n,u){if(!valid(d)||!Number.isInteger(n))return '';const a=new Date(d+'T00:00:00Z');if(u==='days'||u==='weeks')a.setUTCDate(a.getUTCDate()+n*(u==='weeks'?7:1));else{const day=a.getUTCDate();a.setUTCDate(1);a.setUTCMonth(a.getUTCMonth()+n*(u==='years'?12:1));a.setUTCDate(Math.min(day,new Date(Date.UTC(a.getUTCFullYear(),a.getUTCMonth()+1,0)).getUTCDate()))}return Number.isFinite(+a)?iso(a):''}
function interval(r){return ({weekly:[1,'weeks'],biweekly:[2,'weeks'],monthly:[1,'months'],quarterly:[3,'months'],halfyear:[6,'months'],yearly:[1,'years'],biennial:[2,'years'],once:[0,'days'],custom:[Number(r.customCount),r.customUnit]})[r.interval]}
function payments(r,from,to,price){if(!['active','trial','cancelled'].includes(r.status)||!valid(r.next)||!valid(from)||!valid(to)||from>to)return [];const iv=interval(r);if(!iv||!Number.isInteger(iv[0])||iv[0]<0||!['days','weeks','months','years'].includes(iv[1]))return [];let out=[];for(let i=0;i<100000;i++){const d=add(r.next,i*iv[0],iv[1]);if(!d||d>to||(r.end&&d>=r.end))break;if(d>=from&&(!r.trialEnd||d>r.trialEnd))out.push({date:d,amount:Math.round(price(r,d)*100)/100});if(!iv[0])break}return out}
function deadline(r,now){if(!valid(now)||!valid(r.end)||r.status==='ended'||r.noticeCount==null||r.noticeCount==='')return null;const n=Number(r.noticeCount),u=r.noticeUnit;if(!Number.isInteger(n)||n<0||!['days','weeks','months','years'].includes(u))return null;return {end:r.end,deadline:add(r.end,-n,u)}}
root.LMPlan={add,payments,deadline,valid};if(typeof module!=='undefined')module.exports=root.LMPlan;
})(globalThis);
