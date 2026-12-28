# Copyright 2020-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake-multilib flag-o-matic

DESCRIPTION="Scalable Video Technology for AV2 (SVT-AV2 Encoder and Decoder)"
HOMEPAGE="https://github.com/AOMediaCodec/SVT-AV2"
SRC_URI="https://github.com/AOMediaCodec/SVT-AV2/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
		pgo? ( https://media.xiph.org/video/derf/y4m/stefan_sif.y4m )"
S="${WORKDIR}/SVT-AV2-${PV}"
# Also see "Alliance for Open Media Patent License 1.0"
LICENSE="BSD-2 Apache-2.0 BSD ISC LGPL-2.1+ MIT"
SLOT="0/1"
KEYWORDS="~amd64 ~arm64 ~hppa ~loong ~ppc ~ppc64 ~riscv ~sparc ~x86"
IUSE="+lto +pgo ssp cpu_flags_x86_avx512f"
RESTRICT="mirror"

BDEPEND="
	amd64? ( dev-lang/nasm )
"

PATCHES=(
	"${FILESDIR}"/svt-av1-4.0.0-fortify-no-override.patch
)

src_unpack() {
	for F in ${A}; do
		case "${F}" in
			*.y4m)
				cp -a "${DISTDIR}/${F}" . || die
				;;
			*)
				unpack "${F}"
				;;
		esac
	done

	if use pgo; then
		mkdir pgo_videos
		mv *.y4m pgo_videos/
	fi
}

multilib_src_configure() {
	append-ldflags -Wl,-z,noexecstack
	append-cflags -Wno-coverage-mismatch # for ccache

	local build_apps=OFF
	if multilib_is_native_abi; then
		build_apps=ON
	fi

	local mycmakeargs=(
		-DCMAKE_VERBOSE_MAKEFILE=ON
		-DBUILD_APPS="${build_apps}"
		-DBUILD_TESTING=OFF
		-DSVT_AV2_LTO=$(usex lto)
		-DSVT_AV2_PGO=$(multilib_native_usex pgo)
		-DSVT_AV2_PGO_CUSTOM_VIDEOS="${WORKDIR}/pgo_videos"
		-DCMAKE_OUTPUT_DIRECTORY="${BUILD_DIR}"
		-DENABLE_AVX512=$(usex cpu_flags_x86_avx512f)
		-DEXCLUDE_HASH=ON
		-DENABLE_STACK_PROTECTOR=$(usex ssp)
	)

	cmake_src_configure
}

multilib_src_compile() {
	if multilib_native_use pgo; then
		cmake_src_compile RunPGO
	else
		cmake_src_compile
	fi
}
