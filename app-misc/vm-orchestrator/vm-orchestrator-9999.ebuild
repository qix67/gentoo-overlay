# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Libvirt VM lifecycle orchestrator"
HOMEPAGE=""

EGIT_REPO_URI="http://devrev.ula:8181/dev-eric/vm-orchestrator.git"
EGIT_BRANCH="master"

inherit git-r3

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	app-emulation/libvirt
"
RDEPEND="${DEPEND}"

src_install()
{
	dosbin vm-orchestrator
	newinitd init.d/vm-orchestrator vm-orchestrator
}
