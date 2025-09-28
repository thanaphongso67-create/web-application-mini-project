<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Courier Chat</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
<style>
  .chat-box{height:320px; overflow:auto; background:#fff; border:1px solid #dee2e6; border-radius:10px; padding:12px}
  .msg{max-width:70%; padding:8px 12px; border-radius:12px; margin:6px 0; word-break:break-word}
  .buyer  {background:#e9f2ff; align-self:flex-start}
  .courier{background:#eaf7ea; align-self:flex-end}
  .meta{font-size:12px; color:#6c757d}
</style>
</head>
<body class="bg-light">
<div class="container py-4">
  <h3 class="mb-3">Courier Chat</h3>

  <div class="mb-2 text-secondary">
    Order ID: <span id="oid">-</span> · You are: <span id="roleLabel">-</span>
  </div>

  <div id="chat" class="chat-box d-flex flex-column">
    <!-- ถ้าไม่มี orderId จะค้างข้อความนี้ไว้เฉยๆ -->
    <div class="text-muted">Waiting for orderId…</div>
  </div>

  <form id="form" class="d-flex gap-2 mt-2" onsubmit="return sendMsg()">
    <input id="text" class="form-control" placeholder="Type a message..." />
    <button class="btn btn-primary" type="submit">Send</button>
  </form>
</div>

<script>
  // ---- params & base path ----
  var params  = new URLSearchParams(location.search);
  var orderId = params.get('orderId');                // ไม่มี default
  var role    = (params.get('role') || 'buyer').toLowerCase();
  role = role.indexOf('courier') >= 0 ? 'courier' : 'buyer';

  var chatEl = document.getElementById('chat');
  var ctx    = '<%= request.getContextPath() %>';

  // ถ้าไม่มี orderId: ไม่ทำอะไรต่อ (กัน alert กวนใจ)
  if (!orderId) {
    document.getElementById('roleLabel').textContent = role;
    // ปล่อยให้แสดง "Waiting for orderId…" เฉยๆ
  } else {
    document.getElementById('oid').textContent = orderId;
    document.getElementById('roleLabel').textContent = role;
    fetchMsgs();
    setInterval(fetchMsgs, 1500);
  }

  async function fetchMsgs(){
    try{
      var url = ctx + '/FetchMessagesServlet?orderId=' + encodeURIComponent(orderId);
      var res = await fetch(url);
      var data = await res.json();
      render(data);
    }catch(e){}
  }

  function render(list){
    chatEl.innerHTML = '';
    list.forEach(function(m){
      var who = (m.sender === 'buyer') ? 'buyer' : 'courier';
      var div = document.createElement('div');
      div.className = 'msg ' + who + ' align-self-' + (who === 'buyer' ? 'start' : 'end');
      var html = ''
        + '<div>' + escapeHtml(m.text) + '</div>'
        + '<div class="meta">' + who + ' • ' + new Date(m.ts).toLocaleTimeString() + '</div>';
      div.innerHTML = html;
      chatEl.appendChild(div);
    });
    chatEl.scrollTop = chatEl.scrollHeight;
  }

  async function sendMsg(){
    if (!orderId) return false; // กันกดตอนยังไม่มี orderId
    var text = document.getElementById('text').value.trim();
    if(!text) return false;

    var url  = ctx + '/SendMessageServlet';
    var body = new URLSearchParams({ orderId: orderId, sender: role, text: text });

    await fetch(url, {
      method:'POST',
      headers:{ 'Content-Type':'application/x-www-form-urlencoded;charset=UTF-8' },
      body: body
    });

    document.getElementById('text').value = '';
    fetchMsgs();
    return false;
  }

  function escapeHtml(s){
    return s.replace(/&/g,'&amp;')
            .replace(/</g,'&lt;')
            .replace(/>/g,'&gt;')
            .replace(/"/g,'&quot;')
            .replace(/'/g,'&#39;');
  }
</script>
</body>
</html>

