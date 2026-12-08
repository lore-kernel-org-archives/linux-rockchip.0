Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1E4606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 13:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BEvUWHur;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QBcAjPtE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=baBj1LGkleyMuK8La91Vy4Hsofpnpox8xItZERLON20=; b=BEvUWHurXgqcEX64HhIEq7Auh4
	QYmVNWlYzDTC2zlBWvh4ANspBg5IkcpstN2ChCU+vR81X9Ny0Kqj1jOC8ZUQ5woDF3AudJ7IcQo5B
	DuHTM+5Wsj1ZzPZecyTlfNNx8WSg8CV8HgWFGeGofCuOUcVWPGblvjM5PDG3a8C+1+neEORPc1Ef0
	BSrbmBHkkIEZFi/AXpG9W9ECwbdLkIiYqZZdy5Gu34dCEjIgV9qWtGVwYAE1s5bE9yGC1Ud/zs9jv
	NdbVpQi1sI8ljoTle4DWFcecIklH5KxTio3ypS8lTn+9/jWMQPGiYSfyX0c9hTdW6wqjtGCh0iLJv
	t9ftEk7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavGk-0000000951J-0twK;
	Tue, 08 Dec 2026 13:30:10 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavGf-0000000950g-0Pre;
	Tue, 08 Dec 2026 13:30:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=d3SnnfUEuVknBZVI4dK4LMTzsqd3SmeK5kCWbFIqSCQ=; b=QBcAjPtETpuQ38GrYsz7hHagLe
	NVSwrszgbmRMREcdP6Y9qqiqw6neulZxhQobZDzK1DwmX+aoEg4Hkr5cJNuBYxXTVhGdkLssuvRlp
	+qkHlc/lfjL8bhSgYob99bjlOAcstBkzH4z3PB9P/IQEXCGJwp2ypAd/YIq4pos/G6vX4W3npU/Yu
	WWuGsNBEuWoy43CwyKJBVRf8PogRP1s80gr8/eU/xSWB7oQPwBSOXu0OhHON4T4EfFDJ9ExX4pBwH
	jWOsh94NbNuFAkoYG2lInr2dXlJOyrnbquWJ+ElpKrtoDf0oNEU9kn5hlReSV7+Lew0WYx8GQiJzT
	Gd29oFoA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: founder@crepuse.com
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, robh@kernel.org
Subject: Re: [PATCH v2 RESEND 1/1] arm64: dts: rockchip: Enable I2C2 on UNIHIKER M10
 V1.2
Date: Tue, 08 Dec 2026 14:29:56 +0100
Message-ID: <HVay8IgeRRCIP6PwgxTrcQ@sntech.de>
In-Reply-To: <179439927406.86676.11920437995901310527.i2c2-v2-resend-1@crepuse.com>
References: <179439927405.86676.18160135777424812496.i2c2-v2-resend-0@crepuse.com>
 <179439927406.86676.11920437995901310527.i2c2-v2-resend-1@crepuse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_053005_166957_153BDFC4 
X-CRM114-Status: GOOD (  10.36  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gTWl0dHdvY2gsIDExLiBOb3ZlbWJlciAyMDI2LCAxMzoxNDozNCBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIE1penVubyBNaW90c3VraSB2aWEgQjQgUmVsYXk6Cj4gRnJv
bTogTWl6dW5vIE1pb3RzdWtpIDxmb3VuZGVyQGNyZXB1c2UuY29tPgo+IAo+IFRoZSBvbmJvYXJk
IHJlc2lzdGl2ZSB0b3VjaHNjcmVlbiBjb250cm9sbGVyIGlzIGNvbm5lY3RlZCB0byBJMkMyLgo+
IEVuYWJsZSB0aGUgY29udHJvbGxlciBhdCB0aGUgdGVzdGVkIDQwMCBrSHogYnVzIGZyZXF1ZW5j
eS4gSXRzIEdQSU8yX0EyCj4gYW5kIEdQSU8yX0EzIHBpbm11eCBpcyBwcm92aWRlZCBieSByazMz
MDguZHRzaS4KPiAKPiBLZWVwIHRoZSBidXMgZW5hYmxlbWVudCBzZXBhcmF0ZSBmcm9tIHRoZSB0
b3VjaHNjcmVlbiBkZXZpY2Ugbm9kZSBzbwo+IGl0IGNhbiBiZSByZXZpZXdlZCB3aXRob3V0IGRl
cGVuZGluZyBvbiB0aGUgcGVuZGluZyBOUzIwMDkgYmluZGluZwo+IGFuZCBkcml2ZXIuIFRoZSBj
b250cm9sbGVyLW9ubHkgY29uZmlndXJhdGlvbiB3YXMgYm9vdGVkIG9uIE0xMCBWMS4yCj4gd2l0
aCBubyBOUzIwMDkgZGV2aWNlIGluc3RhbnRpYXRlZC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNaXp1
bm8gTWlvdHN1a2kgPGZvdW5kZXJAY3JlcHVzZS5jb20+CgpwbGVhc2UgY29tYmluZSB0aGF0IHdp
dGggdGhlIHRvdWNoc2NyZWVuIGFkZGl0aW9uIGl0c2VsZiBvbmNlIHRoYXQKdG91Y2hzY3JlZW4g
aXMgcmVhZHkuCgpJIGRvbid0IHNlZSB0aGUgdmFsdWUgaW4gYWRkaW5nIGFuIGVtcHR5IGkyYyBi
dXMuCgoKSGVpa28KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yb2NrY2hpcAo=
