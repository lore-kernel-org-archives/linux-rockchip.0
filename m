Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014DD606A31D
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 14:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RAJysrRR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyMJ+Ycv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w2i5NWDPoLJPWp+hGYf6FUi8bNSTTcXodcPDz9xBPno=; b=RAJysrRRmVDeVfejxtcIioGNfk
	dAzYUq/7SQCi/cGlfG+mh24TmIoo2r2AZbEwFQbVsim2eH+obcp+1CZTYceEW+Xj/UtfY6Lq5Bdu2
	6g4SuSkZg5055acCVdKAqC51dVJBc/5MBL4LSqTna36C1BuJeDbzdnKb7CpvUPQupqZmBA7qFHigT
	OT8PMY+MYJPhDMWM1whX615R85SUyCL2sbxO8hkyI4Rf7ENoBb/O1wy/WPlU4pQw1HvcvThwdDQJY
	GvbrTmRaSq5WIv3dzTbzuB6cwg4fL3r4ibtGHSkaOZNPuJ1ugUJcEtMN3Mt4Yk1XUc+Ju1vtgaodp
	whJkOhHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNht-000000039QY-31kZ;
	Sat, 12 Dec 2026 14:04:13 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNho-000000039Q3-3qDL;
	Sat, 12 Dec 2026 14:04:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yMcZOz4dDSWevj5pX32VbFuqaKl4jEMA5p65C5Izqnk=; b=ZyMJ+YcvyDi5ugvdJ/NxvQDl44
	VD5VSpkcttCDoy7rP68Jzj2zurs7jW9d/bKt2APIJmbLpF8lVG5v9Js7EB/91rqUYeEmUutYF21+s
	mFtHZ742M9XiyIVWhihFFwndPgdgIon0CQjOIlwlcc3vdMmXRilGObh56B8Y6Q+GyeXU6wpVQyIQ0
	mFyfPCOnPmWVJYcrqHk1JROYqPPHsSRAAxihTewLprPwLVzxyFBWX07LKKD+OTOVzAuCrWa/AxEhq
	+W1hEUFpU6gp6eJYHNNhrFELFOwRFnkMm5v4/9Xs6d/2v25Y52As2UVn+oKkOeh/zY73f8jnYDrAq
	v88MmLMA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>,
 Jensen Huang <jensenhuang@friendlyarm.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-i2c@vger.kernel.org, kernel@collabora.com, stable@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
Date: Sat, 12 Dec 2026 15:04:03 +0100
Message-ID: <aZYiAefEQvKtD_JOlM14bQ@sntech.de>
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_060409_066922_FF1221E7 
X-CRM114-Status: GOOD (  11.52  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgaTJjIG1haW50YWluZXJzLAoKQW0gRnJlaXRhZywgMjcuIE5vdmVtYmVyIDIwMjYsIDEzOjMz
OjA1IE1pdHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgU2ViYXN0aWFuIFJlaWNo
ZWw6Cj4gT24gdGhlIFJLMzU3NiBTaWdlNSBkdXJpbmcgc2h1dGRvd24gdGhlIGZvbGxvd2luZyB0
cmFjZSBhcHBlYXJzIG9uCj4ga2VybmVscyB3aXRoIG11bHRpLWNvcmUgc3VwcG9ydCBhbmQgbG9j
a2RlcCBlbmFibGVkOgo+IAo+IFsgIDE2Ny45NjE5NDZdIFdBUk5JTkc6IGtlcm5lbC9pcnFfd29y
ay5jOjI5NiBhdCBpcnFfd29ya19zeW5jCj4gLi4uCj4gWyAgMTY3Ljk2MzkwMl0gSGFyZHdhcmUg
bmFtZTogQXJtU29NIFNpZ2U1IChEVCkKPiAuLi4KPiBbICAxNjcuOTcyMjI4XSBDYWxsIHRyYWNl
Ogo+IFsgIDE2Ny45NzI0NDVdICBpcnFfd29ya19zeW5jKzB4ZTgvMHhmOCAoUCkKPiBbICAxNjcu
OTcyNzk2XSAgZGlzYWJsZV9pcnErMHg0NC8weDYwCj4gWyAgMTY3Ljk3MzEwMV0gIHJrM3hfaTJj
X3hmZXJfY29tbW9uLmlzcmEuMCsweDI1NC8weDcwOAo+IFsgIDE2Ny45NzM1NDRdICByazN4X2ky
Y194ZmVyX3BvbGxpbmcrMHgyMC8weGEwCj4gWyAgMTY3Ljk3MzkyNV0gIF9faTJjX3RyYW5zZmVy
KzB4MTgwLzB4OWQ4Cj4gWyAgMTY3Ljk3NDI2OV0gIGkyY190cmFuc2ZlcisweGM0LzB4MTgwCj4g
WyAgMTY3Ljk3NDU4OV0gIHJlZ21hcF9pMmNfcmVhZCsweDY0LzB4YzAKPiBbICAxNjcuOTc0OTI0
XSAgX3JlZ21hcF9yYXdfcmVhZCsweDEyMC8weDQ2OAo+IFsgIDE2Ny45NzUyODNdICBfcmVnbWFw
X2J1c19yZWFkKzB4NGMvMHhhOAo+IFsgIDE2Ny45NzU2MjZdICBfcmVnbWFwX3JlYWQrMHg2Yy8w
eDI2MAo+IFsgIDE2Ny45NzU5NDVdICBfcmVnbWFwX3VwZGF0ZV9iaXRzKzB4MTA0LzB4MTYwCj4g
WyAgMTY3Ljk3NjMyNV0gIHJlZ21hcF91cGRhdGVfYml0c19iYXNlKzB4NWMvMHg5MAo+IFsgIDE2
Ny45NzY3MjBdICByazgwOF9wb3dlcl9vZmYrMHg3MC8weDExMAo+IC4uLgo+IAo+IEF2b2lkIHdh
aXRpbmcgZm9yIGEgaGFuZGxlciBmcm9tIGFub3RoZXIgQ1BVIHRvIGZpbmlzaCB0byBmaXggdGhl
Cj4gcHJvYmxlbS4gQXQgc2h1dGRvd24gdGltZSB0aGlzIHdvbid0IGhhcHBlbiBhcyB0aGUgb3Ro
ZXIgQ1BVcyBhcmUKPiBhbHJlYWR5IHN0b3BwZWQuIEFwYXJ0IGZyb20gdGhhdCBkaXNhYmxlX2ly
cV9ub3N5bmMoKSBzdGlsbCBwcmV2ZW50cyBuZXcKPiBpbnZvY2F0aW9ucyBvZiB0aGUgaGFuZGxl
ciwgd2hpY2ggaXMgd2hhdCBhdm9pZHMgdGhlIHNwaW5sb2NrIHJlY3Vyc2lvbi4KPiBBIGhhbmRs
ZXIgYWxyZWFkeSBydW5uaW5nIG9uIGFub3RoZXIgQ1BVIGlzIHNlcmlhbGl6ZWQgYWdhaW5zdCB0
aGUgcG9sbAo+IGxvb3AgdmlhIGkyYy0+bG9jay4KPiAKPiBDYzogc3RhYmxlQHZnZXIua2VybmVs
Lm9yZwo+IEZpeGVzOiAxOWNkZTljOTJiOGQgKCJpMmM6IHJrM3g6IGZpeCBwb3RlbnRpYWwgc3Bp
bmxvY2sgcmVjdXJzaW9uIG9uIHBvbGwiKQo+IFNpZ25lZC1vZmYtYnk6IFNlYmFzdGlhbiBSZWlj
aGVsIDxzZWJhc3RpYW4ucmVpY2hlbEBjb2xsYWJvcmEuY29tPgoKY291bGQgd2UgZ2V0IHRoaXMg
bWVyZ2VkLCBwbGVhc2UgYXMgaXQgZml4ZXMgYSBzb21ld2hhdCBzZXJpb3VzIGlzc3VlPwpFc3Bl
Y2lhbGx5IGFzIHN1Y2ggYSBzbGVlcCBtaWdodCBhY3R1YWxseSBhZmZlY3Qgc2h1dGluZyBkb3du
IGEgZGV2aWNlPwoKClRoYW5rcyBhIGxvdApIZWlrbwoKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGlu
dXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
