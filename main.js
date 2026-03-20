// main.js — shared utility functions

function createBookCard(book) {
  return `
    <div class="book-card">
      <div class="book-cover">${book.cover}</div>
      <div class="book-info">
        <span class="book-category">${book.category}</span>
        <h3 class="book-title">${book.title}</h3>
        <p class="book-author">by ${book.author}</p>
        <div class="book-footer">
          <span class="book-price">₹${book.price}</span>
          <button class="btn-add" onclick="addToCart(${book.id})">Add to Cart</button>
        </div>
      </div>
    </div>`;
}

function addToCart(bookId) {
  const book = booksData.find(b => b.id === bookId);
  if (!book) return;
  const cart = JSON.parse(localStorage.getItem('cart') || '[]');
  const existing = cart.find(item => item.id === bookId);
  if (existing) {
    existing.qty += 1;
  } else {
    cart.push({ id: book.id, title: book.title, author: book.author, price: book.price, qty: 1 });
  }
  localStorage.setItem('cart', JSON.stringify(cart));
  updateCartBadge();
  showToast(`"${book.title}" added to cart!`);
}

function updateCartBadge() {
  const cart = JSON.parse(localStorage.getItem('cart') || '[]');
  const total = cart.reduce((sum, item) => sum + item.qty, 0);
  const badges = document.querySelectorAll('#cart-count');
  badges.forEach(b => b.textContent = total);
}

function showToast(message) {
  const toast = document.createElement('div');
  toast.className = 'toast';
  toast.textContent = message;
  document.body.appendChild(toast);
  setTimeout(() => toast.classList.add('show'), 10);
  setTimeout(() => { toast.classList.remove('show'); setTimeout(() => toast.remove(), 300); }, 2500);
}
