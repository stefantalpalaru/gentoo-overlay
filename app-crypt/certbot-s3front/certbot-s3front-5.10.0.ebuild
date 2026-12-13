# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
PYTHON_COMPAT=( python3_{10..15} )

inherit distutils-r1

DESCRIPTION="S3/CloudFront plugin for Let's Encrypt client"
HOMEPAGE="https://github.com/visibilityspots/dockerfile-certbot-s3front"
SRC_URI="https://github.com/visibilityspots/dockerfile-certbot-s3front/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/dockerfile-${P}"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"
RESTRICT="mirror"

RDEPEND="
	>=app-crypt/certbot-2.8.0:0[${PYTHON_USEDEP}]
	dev-python/boto3:0[${PYTHON_USEDEP}]
	dev-python/mock:0[${PYTHON_USEDEP}]
	dev-python/pyopenssl:0[${PYTHON_USEDEP}]
	dev-python/zope-interface:0[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}
	dev-python/setuptools[${PYTHON_USEDEP}]
"
