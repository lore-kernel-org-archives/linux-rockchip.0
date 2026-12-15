Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD12B606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 11:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M0BuECBq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wvytTm4s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OywcUoOZVrwXeLz3ldbZOo0bZTs2GeAyIvTDGbyTCcY=; b=M0BuECBq+HVdkqSdnOqDtu7lhP
	s2AxNDrLP2R9+4xxbDP3zx8hliB8wjAxiBIEZyGeqXYnkwyA09M7/2Yj2O455uY5nBmeRqCWR3ae8
	D3dVxTl0RlGfFne6rM0jxQ8MHku5+auMNhrjBicO6rFg2X6ej1g7bYfzc3ZU83HQcreXDT7d7Czpz
	2rTaIIS3dpk1J3B0+AwrTUGeE4JsFNRvQw28L09SgizdkZ3KZejImFXS9NeOXqRMAyMymzCVEhFaq
	lbUCBDt2xYzYDj4SgvWFzryWys1xJcGUX3ObayvFHhDIXvmKgejLRuq0hBxY9z848Xm2yAuT1/mSD
	3gyDfymw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR0d-0000000AM1T-2w1p;
	Tue, 15 Dec 2026 11:47:55 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR0a-0000000AM0M-2RLk;
	Tue, 15 Dec 2026 11:47:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=mKnTGqcUFZtGc1h56HnIKkFU3M0wmJ0ch4E+wrbq8XE=; b=wvytTm4sBc6Y/uzuehnW4FuRfs
	g45VI9opLJOloC/2NdjBlxqMvQQJ1zYLVaAOo2jDetZNiRwwVenjaU9E29WknM7OHxOd7di1l+967
	yVY1e/P5JEp4S6AbBcG/HYrrGnocpM/sw8FcRKUw1/yny1AXTmQ0RRuzr7FPBjOq2TaBRKovdoYH8
	Lf0TTZRcUTIhQ/mefDyJU3dQ4lK575OVt+a1ROwsF7XYcJapcCFJMtmFNmzU2YWIJQuDddKJariso
	J/TghPOawFE17WZH1Rlh66b1JBXotK12jFZoeWmjJy2EduzlaLON2M/U5GacJAC22dHuATAD0x03q
	DA5uzVng==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Freimut Diener <f.diener@pengutronix.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
Date: Tue, 15 Dec 2026 12:47:43 +0100
Message-ID: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_034753_258742_246C6426 
X-CRM114-Status: GOOD (  14.80  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDE1LiBEZXplbWJlciAyMDI2LCAxMjoyMzoxMiBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIENoZW4tWXUgVHNhaToKPiBPbiBUdWUsIERlYyAxNSwgMjAy
NiBhdCA3OjE34oCvUE0gRnJlaW11dCBEaWVuZXIgPGYuZGllbmVyQHBlbmd1dHJvbml4LmRlPiB3
cm90ZToKPiA+Cj4gPiBSZW1vdmUgdGhlIERNQSBwcm9wZXJ0aWVzIGluaGVyaXRlZCBmcm9tIHRo
ZSBTb0MgZGV2aWNlIHRyZWUKPiA+IHRvIGF2b2lkIHVubmVjZXNzYXJ5IERNQSBzZXR1cCBmb3Ig
dGhlIGRlc2lnbmF0ZWQgc2VyaWFsIGNvbnNvbGUuCj4gPgo+ID4gVUFSVDIgaXMgcm91dGVkIHRv
IHRoZSBkZWJ1ZyBVQVJUIHBpbnMgb24gdGhlIEdQSU8gaGVhZGVyIG9mCj4gPiB0aGVzZSBib2Fy
ZHMgYW5kIHNlbGVjdGVkIGFzIHRoZSBzZXJpYWwgY29uc29sZSB2aWEgdGhlCj4gPiBzdGRvdXQt
cGF0aCBwcm9wZXJ0eSBpbiB0aGUgY2hvc2VuIG5vZGUuCj4gPgo+ID4gVGhlIDgyNTAgZHJpdmVy
IGRlbGliZXJhdGVseSBkaXNhYmxlcyBETUEgZm9yIGtlcm5lbCBjb25zb2xlCj4gPiBwb3J0cywg
cmVzdWx0aW5nIGluIHRoZSBmb2xsb3dpbmcgd2FybmluZyBkdXJpbmcgYm9vdCBvbiB0aGUKPiA+
IFJPQ0sgNVQ6Cj4gPgo+ID4gICBkdy1hcGItdWFydCBmZWI1MDAwMC5zZXJpYWw6IGZvcmJpZCBE
TUEgZm9yIGtlcm5lbCBjb25zb2xlCj4gCj4gWW91IGFyZSBwdXNoaW5nIHRoZSBvcGVyYXRpbmcg
c3lzdGVtJ3MgZGVjaXNpb24gaW50byB0aGUgZGV2aWNlIHRyZWUuCj4gRG9lc24ndCBzZWVtIHJp
Z2h0LgoKWWVhaCwgdGhlIGRlc2NyaXB0aW9uIGlzIGFib3V0IGEga2VybmVsLWlzc3VlIHRoYXQg
aXMgbm90IGhhcmR3YXJlCnJlbGF0ZWQuCgpBbHNvIGl0IHNlZW1zIG5vYm9keSBoYXMgcmVwb3J0
ZWQgdGhhdCBVQVJUL0RNQS9mbG93LWNvbnRyb2wgaXNzdWUgIFswXQpmb3IgdGhlIFJLMzU4OCwg
c28gaXQgc2VlbXMgdGhleSBhbHNvIGZpeGVkIHRoYXQgbm93YWRheXM/CgoKSGVpa28KClswXSBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1hcm0ta2VybmVsL0NBTWRZellwWHRNb2NDdENw
WkxVX3h1V21PcDJKYV92MEFqMGU2WUZOUkEteVY3dTE0Z0BtYWlsLmdtYWlsLmNvbS8KCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
