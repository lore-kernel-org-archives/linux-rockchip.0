Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54980606A686
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 16:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IR+Ja801;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llhhAjme
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ugcttVqOy6MsVLs4iJHycOBONtiGwRiPhG4tgfCxEtk=; b=IR+Ja801HTeRuNUEWjku1TEv4Q
	zGv+fFONt9dowccbMWr+ABDTNMmDjsRBKxn3SX/pB/ToQzmbJ4FyAv0yZtmatXs+3JAmd3WQ626sx
	h22uZFRG/7HRKNR9iKVCQal66sLtFNbKlJte0rEqhAF7vI8Tf7kIfunFX9El6uL1I+7Tpv3OQgvUI
	r+Hg1pUcVHlWU71lgZDTi/pZ6XDHW+7DEsyVpZQBsA/sxFDijwm1eD4nic3E+41x4N/SxLnTcsTsN
	2xRG3O6wyf0ZVj6SihvuPJAuCrFwU+vk9rIb6pbmmB23IWDVLJHlGqpN5daAVTtCk6DZ3cLPvn6G7
	UwdfhwhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3TI-00000001Jgf-1l0E;
	Fri, 11 Dec 2026 16:27:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3TG-00000001Jfb-15dv;
	Fri, 11 Dec 2026 16:27:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 537AE6135B;
	Fri, 11 Dec 2026 16:27:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2861F01563;
	Fri, 11 Dec 2026 16:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006465;
	bh=fQutiI53fzDzWLOYYZ0NLdcf4R+mWKhC/UijnlYawjs=;
	h=From:To:Cc:Subject:Date;
	b=llhhAjmebl7xgcG1J4NYXFrshsmKEVBaX2Llr395/2iONIVDkm4JSSiKRPsYqO5+K
	 9oZJJDYrq/Xid4dacqmwRUl9zW594hyrF+rs5cGOUe7DhrdSJPqSFS9Dgh2jWk0wO3
	 mRM4A0uBqi0bc7bQH59E/cVvOFtqQTKfZKrT9i8WsfYwMBuwzoQWjal2rWhpZn+hkn
	 KGEb/sf3zyMZfiQgqcOCc9neu4MBg8yTQv9mravp5JQYcjxq883CUp27qYpuuoAAyI
	 gTs/zbud+CiAZn371DiJ+pF0Y/ShfNkYwR51ID63k+pi/pK2vU5JW17FVPpYyfAQk1
	 dOvDu/NZ2//tQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Alyssa Rosenzweig <alyssa@rosenzweig.io>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Dexuan Cui <decui@microsoft.com>,
	Frank Li <Frank.Li@kernel.org>,
	Gustavo Pimentel <gustavo.pimentel@synopsys.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Honghui Zhang <honghui.zhang@mediatek.com>,
	imx@lists.linux.dev,
	Jake Oshins <jakeo@microsoft.com>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Jon Derrick <jonathan.derrick@intel.com>,
	Jon Mason <jdmason@kudzu.us>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	Keith Busch <kbusch@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Mark Kettenis <kettenis@openbsd.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	ntb@lists.linux.dev,
	Peter Geis <pgwipeout@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simon Xue <xxm@rock-chips.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Liu <wei.liu@kernel.org>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and bounds issues
Date: Fri, 11 Dec 2026 16:26:09 +0000
Message-ID: <20261211162734.32596-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0ZWQgYnkgU2FzaGlrby4KClRoaXMgc2VyaWVzIGZpeGVz
IHR3ZWx2ZSBlbmRwb2ludCBOVEIvdk5UQiwgY2hhaW5lZC1JUlEgYW5kIGRvbWFpbgp0ZWFyZG93
biwgTVNJLVggU1JDVSBvcmRlcmluZywgYW5kIGJvdW5kcyBidWdzIGFjcm9zcyBQQ0kgY29yZSBh
bmQKY29udHJvbGxlciBkcml2ZXJzLgoKQ2M6ICJLcnp5c3p0b2YgV2lsY3p5xYRza2kiIDxrd2ls
Y3p5bnNraUBrZXJuZWwub3JnPgpDYzogQWppdCBLaGFwYXJkZSA8YWppdC5raGFwYXJkZUBicm9h
ZGNvbS5jb20+CkNjOiBBbGxlbiBIdWJiZSA8YWxsZW5iaEBnbWFpbC5jb20+CkNjOiBBbHlzc2Eg
Um9zZW56d2VpZyA8YWx5c3NhQHJvc2VuendlaWcuaW8+CkNjOiBBbmR5IEdvc3BvZGFyZWsgPGFu
ZHJldy5nb3Nwb2RhcmVrQGJyb2FkY29tLmNvbT4KQ2M6IEFuZ2Vsb0dpb2FjY2hpbm8gRGVsIFJl
Z25vIDxhbmdlbG9naW9hY2NoaW5vLmRlbHJlZ25vQGNvbGxhYm9yYS5jb20+CkNjOiBBcm5kIEJl
cmdtYW5uIDxhcm5kQGFybmRiLmRlPgpDYzogQmpvcm4gSGVsZ2FhcyA8YmhlbGdhYXNAZ29vZ2xl
LmNvbT4KQ2M6IERhdmUgSmlhbmcgPGRhdmUuamlhbmdAaW50ZWwuY29tPgpDYzogRGV4dWFuIEN1
aSA8ZGVjdWlAbWljcm9zb2Z0LmNvbT4KQ2M6IEZyYW5rIExpIDxGcmFuay5MaUBrZXJuZWwub3Jn
PgpDYzogR3VzdGF2byBQaW1lbnRlbCA8Z3VzdGF2by5waW1lbnRlbEBzeW5vcHN5cy5jb20+CkNj
OiBIYWl5YW5nIFpoYW5nIDxoYWl5YW5nekBtaWNyb3NvZnQuY29tPgpDYzogSGVpa28gU3R1ZWJu
ZXIgPGhlaWtvQHNudGVjaC5kZT4KQ2M6IEhvbmdodWkgWmhhbmcgPGhvbmdodWkuemhhbmdAbWVk
aWF0ZWsuY29tPgpDYzogaW14QGxpc3RzLmxpbnV4LmRldgpDYzogSmFrZSBPc2hpbnMgPGpha2Vv
QG1pY3Jvc29mdC5jb20+CkNjOiBKZWZmIEJhcm5lcyA8amVmZmJhcm5lc0BsaW51eC5taWNyb3Nv
ZnQuY29tPgpDYzogSmluZ29vIEhhbiA8amluZ29vaGFuMUBnbWFpbC5jb20+CkNjOiBKb24gRGVy
cmljayA8am9uYXRoYW4uZGVycmlja0BpbnRlbC5jb20+CkNjOiBKb24gTWFzb24gPGpkbWFzb25A
a3VkenUudXM+CkNjOiBKb25hdGhhbiBEZXJyaWNrIDxqb25hdGhhbi5kZXJyaWNrQGxpbnV4LmRl
dj4KQ2M6IEtlaXRoIEJ1c2NoIDxrYnVzY2hAa2VybmVsLm9yZz4KQ2M6IEtpc2hvbiBWaWpheSBB
YnJhaGFtIEkgPGtpc2hvbkBrZXJuZWwub3JnPgpDYzogS29pY2hpcm8gRGVuIDxkZW5AdmFsaW51
eC5jby5qcD4KQ2M6IEtyenlzenRvZiBLb3psb3dza2kgPGtyemtAa2VybmVsLm9yZz4KQ2M6IGxp
bnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogbGludXgtaHlwZXJ2QHZnZXIu
a2VybmVsLm9yZwpDYzogbGludXgtbWVkaWF0ZWtAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogbGlu
dXgtcGNpQHZnZXIua2VybmVsLm9yZwpDYzogbGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpDYzogbGludXhwcGMtZGV2QGxpc3RzLm96bGFicy5vcmcKQ2M6IExvcmVuem8gUGllcmFs
aXNpIDxscGllcmFsaXNpQGtlcm5lbC5vcmc+CkNjOiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1h
bmlAa2VybmVsLm9yZz4KQ2M6IE1hcmMgWnluZ2llciA8bWF6QGtlcm5lbC5vcmc+CkNjOiBNYXJr
IEtldHRlbmlzIDxrZXR0ZW5pc0BvcGVuYnNkLm9yZz4KQ2M6IE1hdHRoaWFzIEJydWdnZXIgPG1h
dHRoaWFzLmJnZ0BnbWFpbC5jb20+CkNjOiBNaWNoYWVsIEtlbGxleSA8bWhrbGludXhAb3V0bG9v
ay5jb20+CkNjOiBNaW5naHVhbiBMaWFuIDxtaW5naHVhbi5MaWFuQG54cC5jb20+CkNjOiBNaW5n
a2FpIEh1IDxtaW5na2FpLmh1QG54cC5jb20+CkNjOiBOaXJtYWwgUGF0ZWwgPG5pcm1hbC5wYXRl
bEBsaW51eC5pbnRlbC5jb20+CkNjOiBudGJAbGlzdHMubGludXguZGV2CkNjOiBQZXRlciBHZWlz
IDxwZ3dpcGVvdXRAZ21haWwuY29tPgpDYzogUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz4K
Q2M6IFJveSBaYW5nIDxyb3kuemFuZ0BueHAuY29tPgpDYzogUnlkZXIgTGVlIDxyeWRlci5sZWVA
bWVkaWF0ZWsuY29tPgpDYzogU2FzY2hhIEhhdWVyIDxzLmhhdWVyQHBlbmd1dHJvbml4LmRlPgpD
YzogU2ltb24gWHVlIDx4eG1Acm9jay1jaGlwcy5jb20+CkNjOiBTdW5pbCBNdXRodXN3YW15IDxz
dW5pbG11dEBtaWNyb3NvZnQuY29tPgpDYzogU3p5bW9uIER1cmF3YSA8c3p5bW9uLmR1cmF3YUBs
aW51eC5pbnRlbC5jb20+CkNjOiBWYW4gVGFzc2VsbCA8RXJpYy5WYW5UYXNzZWxsQGFtZC5jb20+
CkNjOiBXZWkgSHVhbmcgPHdlaS5odWFuZzJAYW1kLmNvbT4KQ2M6IFdlaSBMaXUgPHdlaS5saXVA
a2VybmVsLm9yZz4KQ2M6IFllIEJpbiA8eWViaW4xMEBodWF3ZWkuY29tPgoKTGVlIEpvbmVzICgx
Mik6CiAgUENJOiBlbmRwb2ludDogcGNpLWVwZi12bnRiOiBDYWNoZSBzcGFkX29mZnNldCBpbiBl
cGZfbnRiIGFuZAogICAgYm91bmRzLWNoZWNrIHNjcmF0Y2hwYWQgaW5kZXgKICBQQ0k6IGVuZHBv
aW50OiBwY2ktZXBmLXZudGI6IFByZXZlbnQgaW50ZWdlciBvdmVyZmxvdyBpbiBzY3JhdGNocGFk
CiAgICBCQVIgYWxsb2NhdGlvbgogIFBDSTogZW5kcG9pbnQ6IHBjaS1lcGYtbnRiOiBPcmRlciBj
bWRfaGFuZGxlciBzdGFydCBhbmQgc3RvcCBhY3Jvc3MKICAgIGJvdGggRVBDIGludGVyZmFjZXMK
ICBQQ0k6IGVuZHBvaW50OiBwY2ktZXBmLW50YjogR3VhcmQgZXBmX250Yl91bmJpbmQoKSBhZ2Fp
bnN0IHBhcnRpYWwgb3IKICAgIGR1cGxpY2F0ZSB1bmJpbmRzCiAgUENJOiBodjogUGFzcyBod2ly
cSB0byBodl9wY2lfdmVjX2lycV9mcmVlKCkgYW5kIHVud2luZCBwYXJlbnQgSVJRIG9uCiAgICBl
cnJvcgogIFBDSS9UUEg6IFVzZSB1bnNpZ25lZCBpbmRleCBpbiB3cml0ZV90YWdfdG9fc3RfdGFi
bGUoKQogIFBDSTogbGF5ZXJzY2FwZTogUmVhZCBwb3B1bGF0ZWQgcGhhbmRsZSBhcmd1bWVudCBp
bnN0ZWFkIG9mCiAgICB1bmluaXRpYWxpc2VkIHN0YWNrIHNsb3QKICBQQ0k6IGR3YzogU3luY2hy
b25pc2UgaW4tZmxpZ2h0IE1TSSBoYW5kbGVycyBhZnRlciBjbGVhcmluZyBjaGFpbmVkCiAgICBo
YW5kbGVycwogIFBDSTogcm9ja2NoaXAtZHdjOiBUZWFyIGRvd24gSU5UeCBoYW5kbGVyIGFuZCBJ
UlEgZG9tYWluIG9uIGhvc3QgaW5pdAogICAgZmFpbHVyZQogIFBDSTogYXBwbGU6IFJlbW92ZSBN
U0kgcGFyZW50IElSUSBkb21haW4gb24gcHJvYmUgZmFpbHVyZSBvciByZW1vdmFsCiAgUENJOiBt
ZWRpYXRlazogVGVhciBkb3duIHBvcnQgSVJRcyBhbmQgZG9tYWlucyBvbiBwcm9iZSBmYWlsdXJl
CiAgUENJOiB2bWQ6IEZyZWUgTVNJLVggSVJRcyBiZWZvcmUgY2xlYW5pbmcgdXAgU1JDVSBpbiB2
bWRfcmVtb3ZlKCkKCiBkcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2ktbGF5ZXJzY2FwZS5j
ICAgfCAgNiArLS0KIC4uLi9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kZXNpZ253YXJlLWhvc3Qu
YyB8IDEzICsrKysrLQogZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kdy1yb2NrY2hp
cC5jIHwgIDQgKysKIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvcGNpLWh5cGVydi5jICAgICAgICAg
ICB8IDIzICsrKysrKy0tLS0KIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvcGNpZS1hcHBsZS5jICAg
ICAgICAgICB8IDEzICsrKysrLQogZHJpdmVycy9wY2kvY29udHJvbGxlci9wY2llLW1lZGlhdGVr
LmMgICAgICAgIHwgNDEgKysrKysrKysrKysrLS0tLS0tCiBkcml2ZXJzL3BjaS9jb250cm9sbGVy
L3ZtZC5jICAgICAgICAgICAgICAgICAgfCAyMCArKysrKysrLS0KIGRyaXZlcnMvcGNpL2VuZHBv
aW50L2Z1bmN0aW9ucy9wY2ktZXBmLW50Yi5jICB8IDIzICsrKysrKysrKy0KIGRyaXZlcnMvcGNp
L2VuZHBvaW50L2Z1bmN0aW9ucy9wY2ktZXBmLXZudGIuYyB8IDQzICsrKysrKysrKysrKy0tLS0t
LS0KIGRyaXZlcnMvcGNpL3RwaC5jICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICA1ICsr
LQogMTAgZmlsZXMgY2hhbmdlZCwgMTQwIGluc2VydGlvbnMoKyksIDUxIGRlbGV0aW9ucygtKQoK
LS0gCjIuNTYuMS45ODcuZzJlYzBhYjQyNjAtZ29vZwoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51
eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
