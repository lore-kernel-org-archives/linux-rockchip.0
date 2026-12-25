Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FF4606A320
	for <linux-rockchip@archiver.kernel.org>; Fri, 25 Dec 2026 23:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCW9eK3j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=O1kfX/cd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eGNA831mNGzyYmsh11nUnWIbeLp1DujK+tx7XPZNMqU=; b=CCW9eK3jThqQa/5aKkFv99sFXp
	zJpNJ3f6ngG9/05/RM/TjhGwglwRaX2Dp5Bz6bpT4ABzJNyY5O1RGYP2km+OsUu7HXDQQaHoqxosl
	TOnH1YIJ6VJFSN0Z1NKFFJRphiOBNp3KjvKdvP1m4dpx+tMCsglqccLOf4WicU9oPIbltiS4gxdjJ
	dpEnER81q9kKUBj29f4/CNL+IBpfBw21TtKfOoWfW44MB37yqrgvQ+xx+wNibmEui9+ONrm3gk+Cu
	OC5qiBn488g9QrJNhENmdMBb9k7yd1S3DdVN46fmAb4HZnDSsOf4qWKiDxpz0kldW4lqQKFjCSTCi
	RDPZGk1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF5B-0000000Gp1N-0AGv;
	Fri, 25 Dec 2026 23:52:21 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF58-0000000Gp05-0PMt;
	Fri, 25 Dec 2026 23:52:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=p7tMMPNzMlMoPS1UFcW1dp2Jr9BVoe6mXBxYHYJY9Xo=; b=O1kfX/cdfHiUfOSwaIw5ojsWlu
	urSK90QbZ5QoHtkCJnCNclOYkH4GPxHDaF4peePx8xHxp8YKuDclCamjIJ4Klgy2AbTSpllMmMbt7
	vsNP9hYJkANzFGdJr34NglACWKJ6h8UnaJQRZsh0lydSmauaLjqEcm/iNO0gIrY0KjrdSANUQEqy8
	o0DqXVI90cIzxLJo/yxcO3lxmSSm5IQauxx0t8q/pozIr+LfcUGJIzc1dyXIZVKyO68mBee9mJ85V
	9NdsyW0x+Xec/i52Va/es5P8oE0ntWeDE61zkDl+WzzixpiShHkGr/IuKccG+ORj+X46/fFWxG++L
	2E8trZmQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Coia Prant <coiaprant@gmail.com>
Cc: andrew@lunn.ch, bigfoot@classfun.cn, coiaprant@gmail.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, frank-w@public-files.de,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 pgwipeout@gmail.com, robh@kernel.org
Subject: Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG
 power on RK3568 boards
Date: Sat, 26 Dec 2026 00:52:08 +0100
Message-ID: <Pc6WhaPjRKStqq7HIjogjw@sntech.de>
In-Reply-To: <20261225145649.3883587-2-coiaprant@gmail.com>
References: <179538782477.3150822.9311810146574826911.b4-ty@b4>
 <20261225145649.3883587-2-coiaprant@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_155218_194204_909DB51B 
X-CRM114-Status: UNSURE (   9.58  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpBbSBGcmVpdGFnLCAyNS4gRGV6ZW1iZXIgMjAyNiwgMTU6NTY6NTAgTWl0dGVsZXVyb3DD
pGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBDb2lhIFByYW50Ogo+IFRoYW5rcyBmb3IgYXBwbHlp
bmcgdGhlIHNlcmllcy4KPiAKPiBJIG5vdGljZWQgdGhhdCBwYXRjaCA1ICgiYXJtNjQ6IGR0czog
cm9ja2NoaXA6IGZpeCBVU0IgT1RHIHBvd2VyIG9uIFBob3RvbmljYXQgaW4gYmF0dGVyeSBtb2Rl
Iikgd2FzIG5vdCBpbmNsdWRlZCBpbiB0aGUgYXBwbGllZCBzdWJzZXQuCj4gCj4gQ291bGQgeW91
IHNoYXJlIHlvdXIgdGhvdWdodHMgb24gdGhhdCBwYXRjaD8gSWYgdGhlcmUgYXJlIGFueSBjb25j
ZXJucyBvciBjaGFuZ2VzIHlvdSdkIGxpa2UgdG8gc2VlLCBJJ2QgYmUgaGFwcHkgdG8gdXBkYXRl
IGl0IGFjY29yZGluZ2x5LgoKdGhlIGRpc2N1c3Npb24gaW4gcGF0Y2ggNSBbMF0gd2l0aCB0aGUg
cmVtYXJrIGFib3V0IG5vbi1jb250cm9sbGVkCnJlZ3VsYXRvcnMgd2FzIG5vdCBjb25jbHVkZWQu
CgoKSGVpa28KCgpbMF0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcm9ja2NoaXAvMjAy
NjExMTMxMTUwNTAuMzYyNjgzLTEtYW1hZGV1c0BqbXUuZWR1LmNuLwoKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5n
IGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
