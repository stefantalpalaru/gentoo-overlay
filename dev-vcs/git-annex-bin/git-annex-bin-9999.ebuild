# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit bash-completion-r1 desktop rpm

# Binary only distribution
QA_PREBUILT="*"

DESCRIPTION="manage files with Git, without checking their contents into Git"
HOMEPAGE="https://git-annex.branchable.com/"
S=${WORKDIR}
LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"
RESTRICT="mirror network-sandbox"

DEPEND="
	!dev-vcs/git-annex
"

src_unpack() {
	local archive=${WORKDIR}/${P}.tar.gz

	local my_src_uri
	if use amd64; then
		my_src_uri="https://downloads.kitenet.net/git-annex/linux/current/git-annex-standalone-amd64.tar.gz"
	elif use arm64; then
		my_src_uri="https://downloads.kitenet.net/git-annex/linux/current/git-annex-standalone-arm64.tar.gz"
	elif use x86; then
		my_src_uri="https://downloads.kitenet.net/git-annex/linux/current/git-annex-standalone-i386.tar.gz"
	fi

	wget -O "${archive}" "${my_src_uri}" || die
	unpack "${archive}" || die
}

src_install() {
	insinto /usr/lib
	# "doins" strips executable permissions
	cp -a git-annex.linux "${ED}"/usr/lib || die

	newbashcomp "${FILESDIR}"/git-annex.bash git-annex

	doicon "${FILESDIR}"/git-annex.xpm
	make_desktop_entry "git-annex webapp" "git-annex" git-annex.linux/git-annex.xpm "Office"

	dosym ../lib/git-annex.linux/git-annex /usr/bin/git-annex
	dosym ../lib/git-annex.linux/git-annex-shell /usr/bin/git-annex-shell
}
