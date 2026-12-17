Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE20606A32E
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 21:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cb3L8UtG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=A3jlRmKq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SUtwI9eNFJCYPswyXQjyQQDQ8O3lxoLaH3k9Dheidbo=; b=Cb3L8UtGrNbJ2c56F/84wX6Bmh
	qTFaWXo62NlIqybCxkXCDIKOIrC7GoCN9IdNeqXFTsas1uzxKKFDqy9Fp3d/yfK7FkyAOB+lSDHEw
	HUD5cf5JL+3DWWgXAQDrRtbScv+k/b1lxg5e1SA8AyGKhhlWJUZkNv8hwwuokaIATa5+82udbJWAJ
	WK/4pDEjNtbvTXgkubRCDMWvssu4gQzLgv4AOF6R27VaRRU5kwAejbRnkXdVCElC06c/e92fmhi4e
	+g0PiHiSph0zdbHjY6b775cYs6VhMQytXVpfTK8G6r9tbtU+8mOMg3jveKRPQvXeJiZ/+Em2BE4M5
	ugaxKbfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJOC-00000000TwV-27h6;
	Thu, 17 Dec 2026 21:51:52 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJO9-00000000Tvv-1zTw;
	Thu, 17 Dec 2026 21:51:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Irc4u5I64bnhbq+e2BZRpBdWSWqrfg69Mq1DI5h5KMw=; b=A3jlRmKq78VYtVXoYOpuAosmR7
	0dWPDcTjPM2WTDPeSQp2zGrH6i4NJDC1OH4oLgZ21IwMs7ZzgYOUQecNpo1LU2krKqPTeeCFjKNbl
	wpCPSEvNUTPCrwPoVcA8pfMKww2BVmI4J2OO/eSBxpDZXXf+MF9KrB5iKZzyHM90Jo+YaN2CG3b3j
	IvVzFRT44NMQ1TZmqcipjJ1lA45xL45r4bbFXfbfPkrJ8VUYifEbXcu65ZzMPYqGZb1JCqre8glYL
	DjVXpHVduK8+Vv39SFyplri1HFyxl3dtJ7lPrXfOkR8N6I3L6ERnUTM/HckBbnGcmsKOIiAU3LVev
	lHLBokPw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Freimut Diener <f.diener@pengutronix.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
Date: Thu, 17 Dec 2026 22:51:40 +0100
Message-ID: <iCFGN2_mQBaEzxSldAuyBg@sntech.de>
In-Reply-To: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <877bh8t9qe.fsf@pengutronix.de>
 <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_135149_633819_9344D285 
X-CRM114-Status: GOOD (  24.25  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMTcuIERlemVtYmVyIDIwMjYsIDEzOjMyOjQ0IE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQ2hlbi1ZdSBUc2FpOgo+IE9uIFRodSwgRGVjIDE3LCAy
MDI2IGF0IDc6NDHigK9QTSBGcmVpbXV0IERpZW5lciA8Zi5kaWVuZXJAcGVuZ3V0cm9uaXguZGU+
IHdyb3RlOgo+ID4KPiA+IE9uIE1pLCBEZXogMTYsIDIwMjYgYXQgMDQ6MTk6MTAgKzA4MDAsIENo
ZW4tWXUgVHNhaSB3cm90ZToKPiA+ID4gT24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgNDowNOKAr1BN
IEZyZWltdXQgRGllbmVyIDxmLmRpZW5lckBwZW5ndXRyb25peC5kZT4gd3JvdGU6Cj4gPiA+Pgo+
ID4gPj4gV291bGQgaXQgbWFrZSBzZW5zZSB0byBkZW1vdGUgdGhlIGNvbnNvbGUgbWVzc2FnZSB0
byBpbmZvIGxldmVsIHdoaWxlCj4gPiA+PiByZXRhaW5pbmcgdGhlIHdhcm5pbmcgZm9yIERNQSBj
aGFubmVsIGFjcXVpc2l0aW9uIGZhaWx1cmVzPwo+ID4gPj4KPiA+ID4+IFsuLi5dCj4gPiA+Cj4g
PiA+IEkgd291bGQgZ28gZnVydGhlciBhbmQgYWxzbyBkZW1vdGUgdGhlIERNQSBjaGFubmVsIGZh
aWx1cmUgbWVzc2FnZSB0bwo+ID4gPiBpbmZvIGxldmVsLiBUaGVyZSBhcmUgcGxhdGZvcm1zIHdp
dGggZHctYWJwLXVhcnQgdGhhdCBzaG91bGQgaGF2ZSBETUEKPiA+ID4gYnV0IGRvbid0IGhhdmUg
aXQgd2lyZWQgdXAgZHVlIHRvIHJlYXNvbnMgKCpjb3VnaCogUkszMzk5KS4gSXQgZG9lc24ndAo+
ID4gPiBpbXBhY3QgYWN0dWFsIHVzYWdlIHNvIGl0IHNob3VsZG4ndCBhbGFybSB0aGUgdXNlci4K
PiA+Cj4gPiBSZWdhcmRpbmcgdGhlIHNlY29uZCB3YXJuaW5nLCBpZiB0aGUgUkszMzk5IGV4YW1w
bGUgcmVmZXJzIHRvIHRoZQo+ID4gUEwzMzAgbGltaXRhdGlvbnMgZGlzY3Vzc2VkIGluIDIwMjEg
WzFdLCBJIHdvbmRlciB3aGV0aGVyIGEgY2hhbmdlCj4gPiBhbG9uZyB0aGUgbGluZXMgb2YgbXkg
ODI1MF9kdyBwYXRjaCBjb3VsZCBhZGRyZXNzIHRoaXMgY2FzZSBhcyB3ZWxsLgo+IAo+IEl0IGlz
LCBidXQgSSB0aGluayBvcmRlcmluZyBpcyB0aGUgaXNzdWUuIElmIHRoZSBVQVJUcyBjYW1lIHVw
IGFuZAo+IGhvZ2dlZCBhbGwgdGhlIERNQSBjaGFubmVscywgdGhlbiB0aGUgc291bmQgZHJpdmVy
IHdvdWxkbid0IHByb2JlLgo+IAo+ID4gV2l0aCBhIGZpcm13YXJlLWluZGVwZW5kZW50IHdheSB0
byBjaGVjayBmb3IgbmFtZWQgRE1BIG1hcHBpbmdzIHZpYQo+ID4gYSBETUFlbmdpbmUgQVBJIGV4
dGVuc2lvbiwgYXMgZGlzY3Vzc2VkIHdpdGggQW5keSBbMl0sIHdlIGNvdWxkIGF2b2lkCj4gPiB0
aGUgd2FybmluZyBvbiBzeXN0ZW1zIHdpdGhvdXQgRE1BIG1hcHBpbmdzIHdoaWxlIHJldGFpbmlu
ZyBpdCBmb3IKPiA+IGZhaWx1cmVzIHRvIGFjcXVpcmUgZGVzY3JpYmVkIGNoYW5uZWxzLgo+IAo+
IChDQy1pbmcgRE1BIGVuZ2luZSBmb2xrcykKPiAKPiBTZWVtcyBsaWtlIGEgZ29vZCBpZGVhIHRv
IG1lLiBGb3IgbWFueSBwZXJpcGhlcmFscyBETUEgaGVscHMgbG93ZXIgQ1BVCj4gdXNhZ2UsIGJ1
dCBpcyBvdGhlcndpc2Ugbm90IGNyaXRpY2FsLiBVQVJULCBJMkMsIFNQSSBhcmUgYW1vbmcgdGhl
c2UuCj4gT24gdGhlIG90aGVyIGhhbmQgc291bmQgZHJpdmVycyBhbG1vc3QgbXVzdCBoYXZlIERN
QSB0byBiZSBwcmFjdGljYWwuCgp0aGUgcGwwODAgKGFuZCB0aGUgbm93IHJlbW92ZWQpIHMzYzI0
NDMgZG1hIGRyaXZlciBjYW4vY291bGQgbXVsdGlwbGV4Cml0cyBkbWEgY2hhbm5lbHMgaS5lLiBq
dXN0IGdpdmUgYSBkbWEtcmVxdWVzdCBhIGZyZWUgb25lLgoKVGhpcyB0b3BpYyBvZiBub3QgZW5v
dWdoIGRtYSBjaGFubmVscyBjYW1lIHVwIG11bHRpcGxlIHRpbWVzIGluIHRoZQpwYXN0IGFscmVh
ZHksIGFuZCBJIHJlbWVtYmVyIHNvbWVvbmUgc2F5aW5nIHRoYXQgbm9ib2R5IHNvIGZhciBuZWVk
ZWQKdGhhdCBtdWx0aXBsZXhpbmcgb24gdGhlIHBsMzMwLCBzbyBpdCB3YXNuJ3QgaW1wbGVtZW50
ZWQgdGhlcmUuClNlZSB0aGUgY29tbWVudCBhdCB0aGUgdG9wIG9mIGFtYmEtcGwwOHguYwoKCkhl
aWtvCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9j
a2NoaXAK
