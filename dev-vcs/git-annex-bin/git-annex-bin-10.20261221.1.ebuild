# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit bash-completion-r1 desktop rpm

# Binary only distribution
QA_PREBUILT="*"
MY_PV="$(ver_rs 2 -)"

DESCRIPTION="manage files with Git, without checking their contents into Git"
HOMEPAGE="https://git-annex.branchable.com/"
# (updated / links broken - every Monday evening, around 18:00 UTC)
SRC_URI="
	amd64? ( https://downloads.kitenet.net/git-annex/linux/current/rpms/git-annex-standalone-${MY_PV}.x86_64.rpm )
	arm64? ( https://downloads.kitenet.net/git-annex/linux/current/rpms/git-annex-standalone-${MY_PV}.aarch64.rpm )
	x86? ( https://downloads.kitenet.net/git-annex/linux/current/rpms/git-annex-standalone-${MY_PV}.i386.rpm )
"
S=${WORKDIR}
LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"
RESTRICT="mirror"

DEPEND="
	!dev-vcs/git-annex
"

src_install() {
	insinto /usr/lib
	# "doins" strips executable permissions
	cp -a usr/lib/git-annex.linux "${ED}"/usr/lib

	newbashcomp "${FILESDIR}"/git-annex.bash git-annex

	doicon "${FILESDIR}"/git-annex.xpm
	make_desktop_entry "git-annex webapp" "git-annex" git-annex.xpm "Office"

	dosym ../lib/git-annex.linux/git-annex /usr/bin/git-annex
	dosym ../lib/git-annex.linux/git-annex-shell /usr/bin/git-annex-shell
}
