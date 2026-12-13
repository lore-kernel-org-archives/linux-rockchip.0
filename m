Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739B4606A33A
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 16:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLUWIRgp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7OX+Zj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gFv5lVNOj012zEmO7Vid6dKmRitl13frl/7AsR+P5Yw=; b=jLUWIRgpqte0MMBIVp19w2PA/J
	PYB8V6Zk9XapRJi9RpPurb/qHm/fqbq3PWmcVn2hB45BJF/xJWCjjjpUNXyZwv2nc0O/uAlnAfQnN
	YlxYJeshQau5oIzUn7M6+jCcUe3B3eY0Jz6XV+rCV9C2I7xLmuSEGpZwpfB/Gqk/8PJ3iJj5GTq2C
	wL8kGkpQmWToGFuL8sztGAiGGER8SKNuRJHGn8JvkTNrfo8cFTtwPcHvimeapsgdARg9MVRFB9nQ1
	r99lKxlqvVFUkAM9t85S5HOI15KKe/MgcBG68X0iYbvdji078ybR7+3n4cZQxoCw+KKj4+hyV1iy0
	KAh2r+JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmPI-00000005Iyp-2x8d;
	Sun, 13 Dec 2026 16:26:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmPF-00000005IyB-3sJh;
	Sun, 13 Dec 2026 16:26:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82CB94002D;
	Sun, 13 Dec 2026 16:26:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF5A1F01562;
	Sun, 13 Dec 2026 16:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179197;
	bh=Pu9kcNlQ55o5/8brccg7+yaa5yfXnrwNO4BlEbjdvo8=;
	h=From:To:Cc:Subject:Date;
	b=Bg7OX+ZjSVswHEbGWjiWN2qrnXmQjtifNCAvktWCditz7KYN5VvdhtY5vXE9KHN3g
	 ZWOyg5BTTulRGIeSKSehlmW2M11QB7kxL2gA032ekEMFfMVkaezgHbd29QyeyBdGuQ
	 39kw/xxnKyGEXSqxFalZLU0UDFxZxRnuOg29VxKQ6dKWzS3MmDb1/TMDn1hK8EzH68
	 gpfAP/ujXpKyqrfMaxjB7/Nq30WiFN+QVeiljr+PborEBKxHv7jEnU3r5dxV3VjAyZ
	 H19ZLQiMMGf+Q/ldKbzGURz0UzIF/YnFDx2rYtjf/wEYMrnnn0IruFEzgVRAPrr5hg
	 iaXvADeKywrUQ==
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
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Liu <wei.liu@kernel.org>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v2 00/11] PCI: Fix IRQ domain, endpoint lifecycle, overflow, and teardown bugs
Date: Sun, 13 Dec 2026 16:24:56 +0000
Message-ID: <20261213162627.3282537-1-lee@kernel.org>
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

VGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0ZWQgYnkgU2FzaGlrby4KClRoaXMgc2VyaWVzIGFkZHJl
c3NlcyBlbGV2ZW4gQ3JpdGljYWwgYW5kIEhpZ2ggc2V2ZXJpdHkgcmVwb3J0cyBhY3Jvc3MKUENJ
IGNvcmUsIGhvc3QgY29udHJvbGxlciwgYW5kIGVuZHBvaW50IGZ1bmN0aW9uIGRyaXZlcnMsIHJl
YmFzZWQgb250bwpsaW51eC1uZXh0LiAgVGhlIGZpeGVzIGNvdmVyIHNjcmF0Y2hwYWQgYm91bmRz
IGFuZCBCQVIgYWxsb2NhdGlvbgpvdmVyZmxvdyBpbiBwY2ktZXBmLXZudGIsIGNtZF9oYW5kbGVy
IG9yZGVyaW5nIGFuZCB1bmJpbmQgZ3VhcmRzIGluCnBjaS1lcGYtbnRiLCBod2lycSB0ZWFyZG93
biBpbiBwY2ktaHlwZXJ2LCB1bnNpZ25lZCBpbmRleCBjaGVja3MgaW4KUENJL1RQSCwgT0YgcGhh
bmRsZSBwYXJzaW5nIGluIGxheWVyc2NhcGUsIE1TSSBjaGFpbmVkIGhhbmRsZXIKc3luY2hyb25p
c2F0aW9uIGluIHBjaWUtZGVzaWdud2FyZS1ob3N0LCBNU0kgcGFyZW50IElSUSBkb21haW4gZXJy
b3IKdW53aW5kIGluIHBjaWUtYXBwbGUsIHBvcnQgSVJRIHRlYXJkb3duIGluIHBjaWUtbWVkaWF0
ZWssIGFuZCBNU0ktWC9TUkNVCnRlYXJkb3duIG9yZGVyIGluIHZtZC4KCnYxID0+IHYyOgogLSBS
ZWJhc2Ugb250byBsYXRlc3QgbGludXgtbmV4dAogLSBEcm9wIHBjaWUtZHctcm9ja2NoaXAgcGF0
Y2ggKGFscmVhZHkgZml4ZWQgdXBzdHJlYW0gaW4gY29tbWl0CiAgIGNjNzQ0YWE4MjlmYSAoIlBD
STogcm9ja2NoaXAtZHc6IEZpeCBwb3RlbnRpYWwgc3RhbGUgSU5UeCBoYW5kbGVyIG9uCiAgIHBy
b2JlIGZhaWx1cmUiKSkKIC0gcGNpLWVwZi1udGIgKHBhdGNoIDMpOiByZW1vdmUgcmVkdW5kYW50
IGNhbmNlbF9kZWxheWVkX3dvcmtfc3luYygpIGluCiAgIGVwZl9udGJfZXBjX2NsZWFudXBfaW50
ZXJmYWNlKCkgYW5kIHVwZGF0ZSBzdGFsZSBrZXJuZWwtZG9jIG9uCiAgIGVwZl9udGJfZXBjX2lu
aXRfaW50ZXJmYWNlKCkKIC0gUENJOiBodiAocGF0Y2ggNSk6IGZvbGQgUmV2aWV3ZWQtYnkgYW5k
IFRlc3RlZC1ieSBmcm9tIE1pY2hhZWwgS2VsbGV5CiAtIHBjaWUtYXBwbGUgKHBhdGNoIDkpOiBz
dG9yZSBtc2lfZG9tYWluIGluIHN0cnVjdCBhcHBsZV9wY2llIGFuZCBjYWxsCiAgIGlycV9kb21h
aW5fcmVtb3ZlKCkgZXhwbGljaXRseSBvbmx5IG9uIHBjaV9ob3N0X2NvbW1vbl9pbml0KCkgZmFp
bHVyZQogICByYXRoZXIgdGhhbiB2aWEgZGV2bSwga2VlcGluZyBvbGRlciBTdGFibGUgdHJlZXMg
c2FmZSBmcm9tIHVubG9hZCBVQUYKCkNjOiAiS3J6eXN6dG9mIFdpbGN6ecWEc2tpIiA8a3dpbGN6
eW5za2lAa2VybmVsLm9yZz4KQ2M6IEFsbGVuIEh1YmJlIDxhbGxlbmJoQGdtYWlsLmNvbT4KQ2M6
IEFseXNzYSBSb3Nlbnp3ZWlnIDxhbHlzc2FAcm9zZW56d2VpZy5pbz4KQ2M6IEFuZHkgR29zcG9k
YXJlayA8YW5kcmV3Lmdvc3BvZGFyZWtAYnJvYWRjb20uY29tPgpDYzogQW5nZWxvR2lvYWNjaGlu
byBEZWwgUmVnbm8gPGFuZ2Vsb2dpb2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4KQ2M6
IEFybmQgQmVyZ21hbm4gPGFybmRAYXJuZGIuZGU+CkNjOiBCam9ybiBIZWxnYWFzIDxiaGVsZ2Fh
c0Bnb29nbGUuY29tPgpDYzogRGF2ZSBKaWFuZyA8ZGF2ZS5qaWFuZ0BpbnRlbC5jb20+CkNjOiBE
ZXh1YW4gQ3VpIDxkZWN1aUBtaWNyb3NvZnQuY29tPgpDYzogRnJhbmsgTGkgPEZyYW5rLkxpQGtl
cm5lbC5vcmc+CkNjOiBHdXN0YXZvIFBpbWVudGVsIDxndXN0YXZvLnBpbWVudGVsQHN5bm9wc3lz
LmNvbT4KQ2M6IEhhaXlhbmcgWmhhbmcgPGhhaXlhbmd6QG1pY3Jvc29mdC5jb20+CkNjOiBIb25n
aHVpIFpoYW5nIDxob25naHVpLnpoYW5nQG1lZGlhdGVrLmNvbT4KQ2M6IGlteEBsaXN0cy5saW51
eC5kZXYKQ2M6IEpha2UgT3NoaW5zIDxqYWtlb0BtaWNyb3NvZnQuY29tPgpDYzogSmluZ29vIEhh
biA8amluZ29vaGFuMUBnbWFpbC5jb20+CkNjOiBKb24gRGVycmljayA8am9uYXRoYW4uZGVycmlj
a0BpbnRlbC5jb20+CkNjOiBKb24gTWFzb24gPGpkbWFzb25Aa3VkenUudXM+CkNjOiBKb25hdGhh
biBEZXJyaWNrIDxqb25hdGhhbi5kZXJyaWNrQGxpbnV4LmRldj4KQ2M6IEtlaXRoIEJ1c2NoIDxr
YnVzY2hAa2VybmVsLm9yZz4KQ2M6IEtpc2hvbiBWaWpheSBBYnJhaGFtIEkgPGtpc2hvbkBrZXJu
ZWwub3JnPgpDYzogS29pY2hpcm8gRGVuIDxkZW5AdmFsaW51eC5jby5qcD4KQ2M6IEtyenlzenRv
ZiBLb3psb3dza2kgPGtyemtAa2VybmVsLm9yZz4KQ2M6IGxpbnV4LWFybS1rZXJuZWxAbGlzdHMu
aW5mcmFkZWFkLm9yZwpDYzogbGludXgtaHlwZXJ2QHZnZXIua2VybmVsLm9yZwpDYzogbGludXgt
bWVkaWF0ZWtAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogbGludXgtcGNpQHZnZXIua2VybmVsLm9y
ZwpDYzogbGludXhwcGMtZGV2QGxpc3RzLm96bGFicy5vcmcKQ2M6IExvcmVuem8gUGllcmFsaXNp
IDxscGllcmFsaXNpQGtlcm5lbC5vcmc+CkNjOiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbmlA
a2VybmVsLm9yZz4KQ2M6IE1hcmMgWnluZ2llciA8bWF6QGtlcm5lbC5vcmc+CkNjOiBNYXJrIEtl
dHRlbmlzIDxrZXR0ZW5pc0BvcGVuYnNkLm9yZz4KQ2M6IE1hdHRoaWFzIEJydWdnZXIgPG1hdHRo
aWFzLmJnZ0BnbWFpbC5jb20+CkNjOiBNaWNoYWVsIEtlbGxleSA8bWhrbGludXhAb3V0bG9vay5j
b20+CkNjOiBNaW5naHVhbiBMaWFuIDxtaW5naHVhbi5MaWFuQG54cC5jb20+CkNjOiBNaW5na2Fp
IEh1IDxtaW5na2FpLmh1QG54cC5jb20+CkNjOiBOaXJtYWwgUGF0ZWwgPG5pcm1hbC5wYXRlbEBs
aW51eC5pbnRlbC5jb20+CkNjOiBudGJAbGlzdHMubGludXguZGV2CkNjOiBSb2IgSGVycmluZyA8
cm9iaEBrZXJuZWwub3JnPgpDYzogUm95IFphbmcgPHJveS56YW5nQG54cC5jb20+CkNjOiBSeWRl
ciBMZWUgPHJ5ZGVyLmxlZUBtZWRpYXRlay5jb20+CkNjOiBTb21uYXRoIEtvdHVyIDxzb21uYXRo
LmtvdHVyQGJyb2FkY29tLmNvbT4KQ2M6IFN1bmlsIE11dGh1c3dhbXkgPHN1bmlsbXV0QG1pY3Jv
c29mdC5jb20+CkNjOiBTenltb24gRHVyYXdhIDxzenltb24uZHVyYXdhQGxpbnV4LmludGVsLmNv
bT4KQ2M6IFZhbiBUYXNzZWxsIDxFcmljLlZhblRhc3NlbGxAYW1kLmNvbT4KQ2M6IFdlaSBIdWFu
ZyA8d2VpLmh1YW5nMkBhbWQuY29tPgpDYzogV2VpIExpdSA8d2VpLmxpdUBrZXJuZWwub3JnPgpD
YzogWWUgQmluIDx5ZWJpbjEwQGh1YXdlaS5jb20+CgpMZWUgSm9uZXMgKDExKToKICBQQ0k6IGVu
ZHBvaW50OiBwY2ktZXBmLXZudGI6IENhY2hlIHNwYWRfb2Zmc2V0IGluIGVwZl9udGIgYW5kCiAg
ICBib3VuZHMtY2hlY2sgc2NyYXRjaHBhZCBpbmRleAogIFBDSTogZW5kcG9pbnQ6IHBjaS1lcGYt
dm50YjogUHJldmVudCBpbnRlZ2VyIG92ZXJmbG93IGluIHNjcmF0Y2hwYWQKICAgIEJBUiBhbGxv
Y2F0aW9uCiAgUENJOiBlbmRwb2ludDogcGNpLWVwZi1udGI6IE9yZGVyIGNtZF9oYW5kbGVyIHN0
YXJ0IGFuZCBzdG9wIGFjcm9zcwogICAgYm90aCBFUEMgaW50ZXJmYWNlcwogIFBDSTogZW5kcG9p
bnQ6IHBjaS1lcGYtbnRiOiBHdWFyZCBlcGZfbnRiX3VuYmluZCgpIGFnYWluc3QgcGFydGlhbCBv
cgogICAgZHVwbGljYXRlIHVuYmluZHMKICBQQ0k6IGh2OiBQYXNzIGh3aXJxIHRvIGh2X3BjaV92
ZWNfaXJxX2ZyZWUoKSBhbmQgdW53aW5kIHBhcmVudCBJUlEgb24KICAgIGVycm9yCiAgUENJL1RQ
SDogVXNlIHVuc2lnbmVkIGluZGV4IGluIHdyaXRlX3RhZ190b19zdF90YWJsZSgpCiAgUENJOiBs
YXllcnNjYXBlOiBSZWFkIHBvcHVsYXRlZCBwaGFuZGxlIGFyZ3VtZW50IGluc3RlYWQgb2YKICAg
IHVuaW5pdGlhbGlzZWQgc3RhY2sgc2xvdAogIFBDSTogZHdjOiBTeW5jaHJvbmlzZSBpbi1mbGln
aHQgTVNJIGhhbmRsZXJzIGFmdGVyIGNsZWFyaW5nIGNoYWluZWQKICAgIGhhbmRsZXJzCiAgUENJ
OiBhcHBsZTogUmVtb3ZlIE1TSSBwYXJlbnQgSVJRIGRvbWFpbiBvbiBwcm9iZSBmYWlsdXJlCiAg
UENJOiBtZWRpYXRlazogVGVhciBkb3duIHBvcnQgSVJRcyBhbmQgZG9tYWlucyBvbiBwcm9iZSBm
YWlsdXJlCiAgUENJOiB2bWQ6IEZyZWUgTVNJLVggSVJRcyBiZWZvcmUgY2xlYW5pbmcgdXAgU1JD
VSBpbiB2bWRfcmVtb3ZlKCkKCiBkcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2ktbGF5ZXJz
Y2FwZS5jICAgfCAgNiArLS0KIC4uLi9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kZXNpZ253YXJl
LWhvc3QuYyB8IDEzICsrKysrLQogZHJpdmVycy9wY2kvY29udHJvbGxlci9wY2ktaHlwZXJ2LmMg
ICAgICAgICAgIHwgMjMgKysrKysrLS0tLQogZHJpdmVycy9wY2kvY29udHJvbGxlci9wY2llLWFw
cGxlLmMgICAgICAgICAgIHwgMTEgKysrKy0KIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvcGNpZS1t
ZWRpYXRlay5jICAgICAgICB8IDQxICsrKysrKysrKysrKy0tLS0tLQogZHJpdmVycy9wY2kvY29u
dHJvbGxlci92bWQuYyAgICAgICAgICAgICAgICAgIHwgMjAgKysrKysrKy0tCiBkcml2ZXJzL3Bj
aS9lbmRwb2ludC9mdW5jdGlvbnMvcGNpLWVwZi1udGIuYyAgfCAyOCArKysrKysrKystLS0KIGRy
aXZlcnMvcGNpL2VuZHBvaW50L2Z1bmN0aW9ucy9wY2ktZXBmLXZudGIuYyB8IDQzICsrKysrKysr
KysrKy0tLS0tLS0KIGRyaXZlcnMvcGNpL3RwaC5jICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB8ICA1ICsrLQogOSBmaWxlcyBjaGFuZ2VkLCAxMzYgaW5zZXJ0aW9ucygrKSwgNTQgZGVsZXRp
b25zKC0pCgotLSAKMi41Ni4xLjk4Ny5nMmVjMGFiNDI2MC1nb29nCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
