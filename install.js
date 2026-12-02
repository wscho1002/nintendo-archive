(function installArchive(){
'use strict';
const $=s=>document.querySelector(s);
let deferredPrompt=null;
function installMode(nav=typeof navigator==='undefined'?{}:navigator,mq=typeof matchMedia==='function'?matchMedia:()=>({matches:false}),prompt=deferredPrompt){
 if(nav.standalone===true||mq('(display-mode: standalone)').matches||mq('(display-mode: fullscreen)').matches)return 'installed';
 if(prompt)return 'native';
 if(/iPhone|iPad|iPod/i.test(nav.userAgent||'')||(nav.platform==='MacIntel'&&nav.maxTouchPoints>1))return 'ios';
 return 'manual';
}
function installMarkup(mode){
 const head='<div class="install-app-head"><img class="install-app-icon" src="icon-180.png?v=2.1.2" alt=""><div><small class="eyebrow">MOBILE EDITION / 2.1.2</small><h3>Nintendo Archive</h3><small>나의 개인 게임 아카이브</small></div></div>';
 const steps=(xs)=>'<ol class="install-steps">'+xs.map((s,i)=>'<li><span>'+(i+1)+'</span><b>'+s+'</b></li>').join('')+'</ol>';
 let body=mode==='installed'?'<p>이미 홈 화면 앱 모드로 실행 중입니다.</p>':mode==='native'?'<p>브라우저의 앱 설치 창을 열어 홈 화면 또는 앱 목록에 추가할 수 있습니다.</p><button type="button" class="primary" data-install-action="prompt">앱 설치</button>':mode==='ios'?steps(['Safari에서 이 페이지를 엽니다.','공유 메뉴를 누릅니다.','홈 화면에 추가를 선택합니다.','추가한 Nintendo Archive 아이콘으로 실행합니다.']):steps(['브라우저 메뉴를 엽니다.','앱 설치 또는 홈 화면에 추가를 선택합니다.','해당 메뉴가 없다면 북마크로 이용할 수 있습니다.']);
 return head+body+'<p class="muted">개인 기록 조회·저장에는 인터넷 연결이 필요합니다. 설치는 별도 회원가입이나 데이터 이전을 요구하지 않습니다.</p><button type="button" data-install-action="close">닫기</button>'
}
function renderInstall(){const body=$('#install-content');if(body)body.innerHTML=installMarkup(installMode())}
function updateConnection(){const el=$('#connection-notice');if(el)el.hidden=navigator.onLine!==false}
function appInstalled(){deferredPrompt=null;if($('#install-dialog')?.open)renderInstall()}
async function promptInstall(){const p=deferredPrompt;if(!p){renderInstall();return}deferredPrompt=null;try{await p.prompt();await p.userChoice}catch{}finally{renderInstall()}}
function installClick(e){const button=e.target.closest?.('[data-install-action]');if(!button)return;const d=$('#install-dialog');if(!d)return;switch(button.dataset.installAction){case'open':if(document.querySelector('dialog[open]')&&!d.open)return;renderInstall();if(!d.open)d.showModal();break;case'close':if(d.open)d.close();break;case'prompt':button.disabled=true;void promptInstall();break}}
function registerOfflinePage(){if(!('serviceWorker' in navigator)||!window.isSecureContext)return;navigator.serviceWorker.register('./sw.js',{scope:'./'}).catch(()=>{/* normal online app remains available */})}
window.addEventListener('beforeinstallprompt',e=>{e.preventDefault();deferredPrompt=e;if($('#install-dialog')?.open)renderInstall()});
window.addEventListener('appinstalled',appInstalled);
window.addEventListener('online',updateConnection);window.addEventListener('offline',updateConnection);
document.addEventListener('click',installClick);
updateConnection();
if(document.readyState==='complete')registerOfflinePage();else window.addEventListener('load',registerOfflinePage,{once:true});
})();
