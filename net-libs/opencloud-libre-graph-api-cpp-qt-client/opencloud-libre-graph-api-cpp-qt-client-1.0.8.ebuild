# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_P="libre-graph-api-cpp-qt-client-${PV}"

DESCRIPTION="OpenCloud fork of the Libre Graph API Qt client"
HOMEPAGE="https://github.com/opencloud-eu/libre-graph-api-cpp-qt-client/"
SRC_URI="https://github.com/opencloud-eu/libre-graph-api-cpp-qt-client/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/${MY_P}/client"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

DEPEND="
	dev-qt/qtbase:6[gui,ssl]
	virtual/zlib
"

RDEPEND="
	${DEPEND}
	!!net-libs/libre-graph-api-cpp-qt-client
"

src_prepare() {
	# Do not look for Qt5
	sed -e "s/Qt5//" -i CMakeLists.txt || die

	cmake_src_prepare
}
