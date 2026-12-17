Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF640606A332
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l95oCBdo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxMgYG2s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hi4pJuVNGqDfHAlNAtDgkXgZhOFN3SY7+Gjiko7aros=; b=l95oCBdoGODQMZmnm5Bp7DcRzt
	hDGcgO/8Qmgx7Qqjf7cijTy/IeU6sW4bKv9PWVwnmTRY5FhNCS7J4GTtr+CiRz8UXuUv9KqV3m+C4
	WpsqGAuRZ3FBquy8SIkLv6qzkP4qHZG0HYkPB9XBTmUhd0LjEYvWoZoEF+AAylcrVtQJgHjh3a/rg
	Vl4FQB/l6aw78ish/m0vSBy05PlKtldG+AK/oIUInABgI1scv6KRgUKzxue9DBcGqUk014CNxC0VQ
	/PHg2i6GSk2oNTfyEAcsH3Td/DvGanO6ZPTk1Fk0LyaxSMYzxgfKALedA3hYku2uLP+POdDJdeEJ6
	1zikyt1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC05-0000000GxOu-1DPv;
	Thu, 17 Dec 2026 13:58:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC02-0000000GxMa-2azE;
	Thu, 17 Dec 2026 13:58:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E88F86252C;
	Thu, 17 Dec 2026 13:58:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E3B1F00936;
	Thu, 17 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515905;
	bh=iqehyZmBtmEzmeN0413dRVBgpFPPCmLUMNWneDq6Z+0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dxMgYG2s1pJCEf5W/CuLN6Wzcd5afbwyiyyrKb0uJl0D8pemQuuoViaetLiLpzldI
	 /uPq1QKWYN7K31fuXx4hZwn6AvE0sk3wv+z8sHwZ07PokEShwjRhrq3W4FCwNEtnnB
	 yEpUyoRYPPMhh4OHW1aXdpzmaHUROl1hOcxRn5tsvepyR4C6WxvV0Ba7UI1LyH5HXI
	 c+c7R6UZLAHBkYuNgi+CgUmi5TZLbn8Gsak5iW7VNVwh8II60+7AXDN9fnyADmxRbB
	 Pk/M4DNwwkfr1ZFh81bB0GQUCzVNolsZ5FxBi75oB2DPTQl98t+HDkAlXG8TwOvE62
	 ZvbLufgHh8cxw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Ajit Khaparde <ajit.khaparde@broadcom.com>, Allen Hubbe <allenbh@gmail.com>, 
 Alyssa Rosenzweig <alyssa@rosenzweig.io>, 
 Andy Gospodarek <andrew.gospodarek@broadcom.com>, 
 Arnd Bergmann <arnd@arndb.de>, Bjorn Helgaas <bhelgaas@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Dexuan Cui <decui@microsoft.com>, 
 Frank Li <Frank.Li@kernel.org>, 
 Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, 
 Honghui Zhang <honghui.zhang@mediatek.com>, imx@lists.linux.dev, 
 Jake Oshins <jakeo@microsoft.com>, 
 Jeff Barnes <jeffbarnes@linux.microsoft.com>, 
 Jingoo Han <jingoohan1@gmail.com>, Jon Derrick <jonathan.derrick@intel.com>, 
 Jon Mason <jdmason@kudzu.us>, Jonathan Derrick <jonathan.derrick@linux.dev>, 
 Keith Busch <kbusch@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
 Koichiro Den <den@valinux.co.jp>, Krzysztof Kozlowski <krzk@kernel.org>, 
 linux-hyperv@vger.kernel.org, linux-pci@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Marc Zyngier <maz@kernel.org>, Mark Kettenis <kettenis@openbsd.org>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Minghuan Lian <minghuan.Lian@nxp.com>, Mingkai Hu <mingkai.hu@nxp.com>, 
 Nirmal Patel <nirmal.patel@linux.intel.com>, ntb@lists.linux.dev, 
 Peter Geis <pgwipeout@gmail.com>, Rob Herring <robh@kernel.org>, 
 Roy Zang <roy.zang@nxp.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simon Xue <xxm@rock-chips.com>, 
 Sunil Muthuswamy <sunilmut@microsoft.com>, 
 Szymon Durawa <szymon.durawa@linux.intel.com>, 
 Van Tassell <Eric.VanTassell@amd.com>, Wei Huang <wei.huang2@amd.com>, 
 Wei Liu <wei.liu@kernel.org>, Ye Bin <yebin10@huawei.com>
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and
 bounds issues
Message-Id: <179751588800.107834.4784085495114646201.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:28:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIEZyaSwgMTEgRGVjIDIwMjYgMTY6MjY6MDkgKzAwMDAsIExlZSBKb25lcyB3cm90ZToKPiBU
aGVzZSBpc3N1ZXMgd2VyZSByZXBvcnRlZCBieSBTYXNoaWtvLgo+IAo+IFRoaXMgc2VyaWVzIGZp
eGVzIHR3ZWx2ZSBlbmRwb2ludCBOVEIvdk5UQiwgY2hhaW5lZC1JUlEgYW5kIGRvbWFpbgo+IHRl
YXJkb3duLCBNU0ktWCBTUkNVIG9yZGVyaW5nLCBhbmQgYm91bmRzIGJ1Z3MgYWNyb3NzIFBDSSBj
b3JlIGFuZAo+IGNvbnRyb2xsZXIgZHJpdmVycy4KPiAKPiBDYzogIktyenlzenRvZiBXaWxjennF
hHNraSIgPGt3aWxjenluc2tpQGtlcm5lbC5vcmc+Cj4gQ2M6IEFqaXQgS2hhcGFyZGUgPGFqaXQu
a2hhcGFyZGVAYnJvYWRjb20uY29tPgo+IENjOiBBbGxlbiBIdWJiZSA8YWxsZW5iaEBnbWFpbC5j
b20+Cj4gQ2M6IEFseXNzYSBSb3Nlbnp3ZWlnIDxhbHlzc2FAcm9zZW56d2VpZy5pbz4KPiBDYzog
QW5keSBHb3Nwb2RhcmVrIDxhbmRyZXcuZ29zcG9kYXJla0Bicm9hZGNvbS5jb20+Cj4gQ2M6IEFu
Z2Vsb0dpb2FjY2hpbm8gRGVsIFJlZ25vIDxhbmdlbG9naW9hY2NoaW5vLmRlbHJlZ25vQGNvbGxh
Ym9yYS5jb20+Cj4gQ2M6IEFybmQgQmVyZ21hbm4gPGFybmRAYXJuZGIuZGU+Cj4gQ2M6IEJqb3Ju
IEhlbGdhYXMgPGJoZWxnYWFzQGdvb2dsZS5jb20+Cj4gQ2M6IERhdmUgSmlhbmcgPGRhdmUuamlh
bmdAaW50ZWwuY29tPgo+IENjOiBEZXh1YW4gQ3VpIDxkZWN1aUBtaWNyb3NvZnQuY29tPgo+IENj
OiBGcmFuayBMaSA8RnJhbmsuTGlAa2VybmVsLm9yZz4KPiBDYzogR3VzdGF2byBQaW1lbnRlbCA8
Z3VzdGF2by5waW1lbnRlbEBzeW5vcHN5cy5jb20+Cj4gQ2M6IEhhaXlhbmcgWmhhbmcgPGhhaXlh
bmd6QG1pY3Jvc29mdC5jb20+Cj4gQ2M6IEhlaWtvIFN0dWVibmVyIDxoZWlrb0BzbnRlY2guZGU+
Cj4gQ2M6IEhvbmdodWkgWmhhbmcgPGhvbmdodWkuemhhbmdAbWVkaWF0ZWsuY29tPgo+IENjOiBp
bXhAbGlzdHMubGludXguZGV2Cj4gQ2M6IEpha2UgT3NoaW5zIDxqYWtlb0BtaWNyb3NvZnQuY29t
Pgo+IENjOiBKZWZmIEJhcm5lcyA8amVmZmJhcm5lc0BsaW51eC5taWNyb3NvZnQuY29tPgo+IENj
OiBKaW5nb28gSGFuIDxqaW5nb29oYW4xQGdtYWlsLmNvbT4KPiBDYzogSm9uIERlcnJpY2sgPGpv
bmF0aGFuLmRlcnJpY2tAaW50ZWwuY29tPgo+IENjOiBKb24gTWFzb24gPGpkbWFzb25Aa3VkenUu
dXM+Cj4gQ2M6IEpvbmF0aGFuIERlcnJpY2sgPGpvbmF0aGFuLmRlcnJpY2tAbGludXguZGV2Pgo+
IENjOiBLZWl0aCBCdXNjaCA8a2J1c2NoQGtlcm5lbC5vcmc+Cj4gQ2M6IEtpc2hvbiBWaWpheSBB
YnJhaGFtIEkgPGtpc2hvbkBrZXJuZWwub3JnPgo+IENjOiBLb2ljaGlybyBEZW4gPGRlbkB2YWxp
bnV4LmNvLmpwPgo+IENjOiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnprQGtlcm5lbC5vcmc+Cj4g
Q2M6IGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IENjOiBsaW51eC1oeXBl
cnZAdmdlci5rZXJuZWwub3JnCj4gQ2M6IGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5v
cmcKPiBDYzogbGludXgtcGNpQHZnZXIua2VybmVsLm9yZwo+IENjOiBsaW51eC1yb2NrY2hpcEBs
aXN0cy5pbmZyYWRlYWQub3JnCj4gQ2M6IGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnCj4g
Q2M6IExvcmVuem8gUGllcmFsaXNpIDxscGllcmFsaXNpQGtlcm5lbC5vcmc+Cj4gQ2M6IE1hbml2
YW5uYW4gU2FkaGFzaXZhbSA8bWFuaUBrZXJuZWwub3JnPgo+IENjOiBNYXJjIFp5bmdpZXIgPG1h
ekBrZXJuZWwub3JnPgo+IENjOiBNYXJrIEtldHRlbmlzIDxrZXR0ZW5pc0BvcGVuYnNkLm9yZz4K
PiBDYzogTWF0dGhpYXMgQnJ1Z2dlciA8bWF0dGhpYXMuYmdnQGdtYWlsLmNvbT4KPiBDYzogTWlj
aGFlbCBLZWxsZXkgPG1oa2xpbnV4QG91dGxvb2suY29tPgo+IENjOiBNaW5naHVhbiBMaWFuIDxt
aW5naHVhbi5MaWFuQG54cC5jb20+Cj4gQ2M6IE1pbmdrYWkgSHUgPG1pbmdrYWkuaHVAbnhwLmNv
bT4KPiBDYzogTmlybWFsIFBhdGVsIDxuaXJtYWwucGF0ZWxAbGludXguaW50ZWwuY29tPgo+IENj
OiBudGJAbGlzdHMubGludXguZGV2Cj4gQ2M6IFBldGVyIEdlaXMgPHBnd2lwZW91dEBnbWFpbC5j
b20+Cj4gQ2M6IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+Cj4gQ2M6IFJveSBaYW5nIDxy
b3kuemFuZ0BueHAuY29tPgo+IENjOiBSeWRlciBMZWUgPHJ5ZGVyLmxlZUBtZWRpYXRlay5jb20+
Cj4gQ2M6IFNhc2NoYSBIYXVlciA8cy5oYXVlckBwZW5ndXRyb25peC5kZT4KPiBDYzogU2ltb24g
WHVlIDx4eG1Acm9jay1jaGlwcy5jb20+Cj4gQ2M6IFN1bmlsIE11dGh1c3dhbXkgPHN1bmlsbXV0
QG1pY3Jvc29mdC5jb20+Cj4gQ2M6IFN6eW1vbiBEdXJhd2EgPHN6eW1vbi5kdXJhd2FAbGludXgu
aW50ZWwuY29tPgo+IENjOiBWYW4gVGFzc2VsbCA8RXJpYy5WYW5UYXNzZWxsQGFtZC5jb20+Cj4g
Q2M6IFdlaSBIdWFuZyA8d2VpLmh1YW5nMkBhbWQuY29tPgo+IENjOiBXZWkgTGl1IDx3ZWkubGl1
QGtlcm5lbC5vcmc+Cj4gQ2M6IFllIEJpbiA8eWViaW4xMEBodWF3ZWkuY29tPgo+IAo+IFsuLi5d
CgpBcHBsaWVkLCB0aGFua3MhCgpbMDIvMTJdIFBDSTogZW5kcG9pbnQ6IHBjaS1lcGYtdm50Yjog
UHJldmVudCBpbnRlZ2VyIG92ZXJmbG93IGluIHNjcmF0Y2hwYWQgQkFSIGFsbG9jYXRpb24KICAg
ICAgICBjb21taXQ6IDUzODlkNWFjYTNhNDBkMjc4ZTEwMWI4NGVhOWY1OWY4NmRkZmM2MjkKWzA0
LzEyXSBQQ0k6IGVuZHBvaW50OiBwY2ktZXBmLW50YjogR3VhcmQgZXBmX250Yl91bmJpbmQoKSBh
Z2FpbnN0IHBhcnRpYWwgb3IgZHVwbGljYXRlIHVuYmluZHMKICAgICAgICBjb21taXQ6IDFmNDY4
NTRhMzVhOTNmMDcyMmM3Zjg5MzdhNGU5MmYwMDMwYjg1MzkKWzA1LzEyXSBQQ0k6IGh2OiBQYXNz
IGh3aXJxIHRvIGh2X3BjaV92ZWNfaXJxX2ZyZWUoKSBhbmQgdW53aW5kIHBhcmVudCBJUlEgb24g
ZXJyb3IKICAgICAgICBjb21taXQ6IGU2ZDFmMzQ0OTQyM2VjZjlkMmU4NmY5MDk3NTRmZjhiZDM1
YjEzMzQKWzA4LzEyXSBQQ0k6IGR3YzogU3luY2hyb25pc2UgaW4tZmxpZ2h0IE1TSSBoYW5kbGVy
cyBhZnRlciBjbGVhcmluZyBjaGFpbmVkIGhhbmRsZXJzCiAgICAgICAgY29tbWl0OiBlYTE1MjNi
OTVhZWY4NDA3NmZjZDY3NGE2MjU0Y2ZhMjYyNmJhMWZlClsxMC8xMl0gUENJOiBhcHBsZTogUmVt
b3ZlIE1TSSBwYXJlbnQgSVJRIGRvbWFpbiBvbiBwcm9iZSBmYWlsdXJlIG9yIHJlbW92YWwKICAg
ICAgICBjb21taXQ6IDBjYTVkYzUxNWM3N2Q3MWIxN2M4ZTAyY2NhOGM0NzQ0ZTk2ZWM0NDQKWzEx
LzEyXSBQQ0k6IG1lZGlhdGVrOiBUZWFyIGRvd24gcG9ydCBJUlFzIGFuZCBkb21haW5zIG9uIHBy
b2JlIGZhaWx1cmUKICAgICAgICBjb21taXQ6IDA1MWY0MTg5MjRmNDcyZmY4MDA0MjU4Mjk4ODlm
NjNhZDRmZWM2OTQKWzEyLzEyXSBQQ0k6IHZtZDogRnJlZSBNU0ktWCBJUlFzIGJlZm9yZSBjbGVh
bmluZyB1cCBTUkNVIGluIHZtZF9yZW1vdmUoKQogICAgICAgIGNvbW1pdDogNzMzMzdmMjUxODE0
M2FkZTI1Zjk0YzYzYjQzMjlmZTJmMWYzMWQ0NQoKQmVzdCByZWdhcmRzLAotLSAK4K6u4K6j4K6/
4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWls
aW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
