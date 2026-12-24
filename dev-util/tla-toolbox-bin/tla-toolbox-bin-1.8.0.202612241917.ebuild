# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
MY_PN="tla-toolbox"
MY_PV="$(ver_cut 1-3)"

DESCRIPTION="IDE for TLA+"
HOMEPAGE="https://lamport.azurewebsites.net/tla/toolbox.html
	https://github.com/tlaplus/tlaplus"
SRC_URI="https://github.com/tlaplus/tlaplus/releases/download/v${MY_PV}/TLAToolbox-${MY_PV}-linux.gtk.x86_64.zip -> ${P}.zip"
S="${WORKDIR}/toolbox"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

RDEPEND="${DEPEND}
	x11-libs/gtk+:3
"
BDEPEND="app-arch/unzip"

src_install() {
	find plugins/com.sun.jna_*/com/sun/jna/ -mindepth 1 -type d -not -name linux-x86-64 -execdir rm -rf '{}' \+ || die
	dodir "/opt/${MY_PN}"
	cp -a * "${ED}/opt/${MY_PN}" || die
	dosym "../../opt/${MY_PN}/toolbox" "/usr/bin/${MY_PN}"
}
