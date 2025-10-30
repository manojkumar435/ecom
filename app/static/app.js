// Simple cart using localStorage
document.addEventListener('DOMContentLoaded', ()=>{
  document.querySelectorAll('.add-btn').forEach(btn=>btn.addEventListener('click', ()=>{
    const name = btn.dataset.name; const price = btn.dataset.price;
    const cart = JSON.parse(localStorage.getItem('cart')||'[]');
    cart.push({name,price}); localStorage.setItem('cart', JSON.stringify(cart));
    alert(name + ' added to cart');
  }));
  const list = document.getElementById('cart-list');
  if(list){
    const cart = JSON.parse(localStorage.getItem('cart')||'[]');
    if(cart.length===0){ document.getElementById('cart-empty').style.display='block'; }
    else{
      document.getElementById('cart-empty').style.display='none';
      cart.forEach(item=>{ const li=document.createElement('li'); li.textContent=`${item.name} - $${item.price}`; list.appendChild(li); });
    }
  }
});
