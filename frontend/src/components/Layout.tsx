import { Link, Outlet } from 'react-router-dom';

export function Layout() {
  return (
    <>
      <header>
        <nav>
          <Link to="/" className="brand" data-testid="nav-home">
            ShopFlow
          </Link>
          <Link to="/cart" data-testid="nav-cart">
            Cart
          </Link>
          <Link to="/checkout" data-testid="nav-checkout">
            Checkout
          </Link>
          <Link to="/orders" data-testid="nav-orders">
            Orders
          </Link>
        </nav>
      </header>
      <main>
        <Outlet />
      </main>
    </>
  );
}
