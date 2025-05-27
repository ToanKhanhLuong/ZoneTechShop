import './Login.scss';

const Login = () => {
  return (
    <div className="login-container">
      <div className="login-box">
        <div className="login-left">
          <img src="logomain.png" alt="logo" />
        </div>
        <div className="login-right">
          <h2>Đăng nhập vào ZoneTech</h2>
          <form>
            <div className="form-group">
              <label>Email</label>
              <input type="email" placeholder="Nhập email..." required />
            </div>
            <div className="form-group">
              <label>Mật khẩu</label>
              <input type="password" placeholder="Nhập mật khẩu..." required />
            </div>
            <button type="submit">Đăng nhập</button>
          </form>
        </div>
      </div>
    </div>
  );
};

export default Login;
