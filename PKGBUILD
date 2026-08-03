pkgname=catos-xfce-settings
pkgver=2.0
pkgrel=2
pkgdesc="Default XFCE settings for CatOS"
arch=('any')
depends=('catos-branding' 'tela-circle-icon-theme-standard')
url="https://example.com/catos-xfce-settings"
license=('GPL')
source=("$pkgname::git+file://$PWD")
sha256sums=('SKIP')

build() {
    cd "$srcdir/$pkgname"
}

package() {
   cd "$srcdir/$pkgname"

    # 安装calamares配置文件
    install -d "$pkgdir/etc"

    # 复制配置文件（根据实际文件结构调整）
    if [ -d "etc" ]; then
        cp -r etc/* "$pkgdir/etc/"
    fi
}
