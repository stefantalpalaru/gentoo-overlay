# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic git-r3 xdg

DESCRIPTION="Free and open source hybrid synthesizer"
HOMEPAGE="https://surge-synth-team.org/surge-xt/
		https://github.com/surge-synthesizer/surge"
EGIT_REPO_URI="https://github.com/surge-synthesizer/surge.git"
EGIT_COMMIT="d7af439a12e3d15cec5948b5a4cea9698630f32f"
EGIT_SUBMODULES=(
	'*'
	'-libs/fmt'
	'-libs/simde'
	'-libs/zstd'
)
LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+alsa clap jack lto lv2 +standalone test vst3"
REQUIRED_USE="|| ( clap lv2 standalone vst3 )"
RESTRICT="!test? ( test )"

DEPEND="
	alsa? ( media-libs/alsa-lib:= )
	app-arch/zstd:=
	dev-db/sqlite:=
	dev-libs/libfmt:=
	dev-libs/simde
	media-libs/fontconfig:=
	media-libs/freetype:=
	x11-libs/libX11
	x11-libs/libXau
	x11-libs/libXcursor
	x11-libs/libXdmcp
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXinerama
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libxcb
"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}"/surge-xt-1.4.0-devendoring.patch
)

src_prepare() {
	cmake_src_prepare

	append-cppflags -DFMT_DEPRECATED_HEAVY_CORE
}

src_configure() {
	local mycmakeargs+=(
		-DBUILD_SHARED_LIBS=OFF # Will not build without this.
		-DENABLE_LTO=$(usex lto)
		-DSURGE_BUILD_CLAP=$(usex clap)
		-DSURGE_BUILD_LV2=$(usex lv2)
		-DSURGE_BUILD_PYTHON_BINDINGS=OFF
		-DSURGE_BUILD_RS=OFF
		-DSURGE_BUILD_RS_EXAMPLES=OFF
		-DSURGE_BUILD_TESTRUNNER=$(usex test)
		-DSURGE_RELIABLE_VERSION_INFO=OFF
		-DSURGE_SKIP_ALSA=$(usex !alsa)
		-DSURGE_SKIP_JACK=$(usex !jack)
		-DSURGE_SKIP_STANDALONE=$(usex !standalone)
		-DSURGE_SKIP_VST3=$(usex !vst3)
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install

	cp -a scripts/installer_linux/assets/* "${ED}/usr/share/" || die
}

pkg_preinst() {
	xdg_pkg_preinst
}

pkg_postinst() {
	xdg_pkg_postinst
}

pkg_postrm() {
	xdg_pkg_postrm
}
