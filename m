Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A855606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 14:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oBZmSrbk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=VsuBvJjD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=udjJ7GLVa8LC0wRfUANk/Ym9VOQtqwZfFCsx0PTSxVs=; b=oBZmSrbkxVPlmVejhcJ+ti74F+
	OZiD4DfC7AYj1PTbZ1XqVK7oZv+pR8NbtZwCRYkzq8di8BhdAe1Ta5uA5+nvKBn83HByVM4KcpQyG
	rJfKDOeyJ4O4hs9EEhfuaiQOBQ2vwO69M+Ddvo4+pPhK2F+BNB8GH4Fr/1sry18JPUa0Hu1GTAQIu
	p1bm3RhBSroRmzWksyjKu7oo+gNm2ivQGEQPQseiyXL9qiR389heO19mK933TsfJ1rlTdl5G8+mKK
	z0FzOouqumEsntcWwHVPHggB3OJj/8s9jvFqz6rLRkNm+A4NRuIDOkoRv3CtxUd9JZLcLAy63Fd1X
	mwaoE6KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjxZ-0000000FIpJ-3poX;
	Thu, 24 Dec 2026 14:38:25 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjxW-0000000FIou-43Qt;
	Thu, 24 Dec 2026 14:38:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=8CZVvobQF3f6bsUGPPt8hoW4BqODPyebSSZeUQ3sfGE=; b=VsuBvJjD/86F5eRC+gf/rHFXvn
	0bwqzorX9bP/UaiIk7N1iyNb9MTOSZJmxDNGxsJUlfGtUHZbz8sNj3g1vOiE3w/qEOMbOye4xEj/O
	KnxQcCVecKuSVXpJ1X+ZOnekWp6YVzUWG4vYPJbidY4y7aQuU0ODmc7M/9ZzBrahM3YkvbNvvYsjN
	AcAEBvGBiWCMkeXeT3iCnwSIi0WYuAjF9rNFDtufEkuW76qqwuXFk036fOPMdGX1+gZhAEFl5Pfkx
	ZpelSJbvyz3sNjGm31eFHXleEjVHV6CPaRZGpwHUwYDepFk9D6nvlj4/PVDfogSft1U6iuWGNU4fd
	ryHX5KqQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>
Cc: linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 Marius Dinu <marius@psihoexpert.ro>, Coia Prant <coiaprant@gmail.com>,
 Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org,
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 15:38:19 +0100
Message-ID: <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
In-Reply-To: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_063823_059945_D44271A2 
X-CRM114-Status: GOOD (  21.18  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMjQuIERlemVtYmVyIDIwMjYsIDEyOjI3OjM3IE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgU2hhd24gTGluOgo+IFBDU19YUENTX1JPQ0tDSElQIHNl
bGVjdHMgUE1fR0VORVJJQ19ET01BSU5TIGlmIFBNLiBTaW5jZQo+IERXTUFDX1JPQ0tDSElQIG5v
dyBzZWxlY3RzIFBDU19YUENTX1JPQ0tDSElQIG9uIGFsbCBSb2NrY2hpcCBwbGF0Zm9ybXMsCj4g
ZW5hYmxpbmcgRFdNQUMgb24gMzItYml0IFJLMzI4OCB0dXJucyBvbiBQTV9HRU5FUklDX0RPTUFJ
TlMgYW5kCj4gUE1fR0VORVJJQ19ET01BSU5TX09GLgo+IAo+IFJLMzI4OCBoYXMgbm8gdXNhYmxl
IGdlbnBkIHByb3ZpZGVyIGJlY2F1c2UgUk9DS0NISVBfUE1fRE9NQUlOUyBkZXBlbmRzIG9uCj4g
SEFWRV9BUk1fU01DQ0NfRElTQ09WRVJZLCB3aGlsZSBSSzMyODggdXNlcyByb2NrY2hpcCxyazMw
NjYtc21wIGluc3RlYWQgb2YKPiBQU0NJLiBBbGwgZGV2aWNlcyB3aXRoIHBvd2VyLWRvbWFpbnMg
dGhlbiBmYWlsIHRvIGF0dGFjaCB0byBhIGRvbWFpbiBhbmQKPiBmYWlsIHByb2JlIHdoZW4gQ09O
RklHX01PRFVMRVM9bjoKPiAKPiAgIHJvY2tjaGlwLXJnYSBmZjkyMDAwMC5yZ2E6IGlnbm9yaW5n
IGRlcGVuZGVuY3kgZm9yIGRldmljZSwKPiAgIGFzc3VtaW5nIG5vIGRyaXZlcgo+ICAgLi4uCj4g
ICBwYW5mcm9zdCBmZmEzMDAwMC5ncHU6IGlnbm9yaW5nIGRlcGVuZGVuY3kgZm9yIGRldmljZSwK
PiAgIGFzc3VtaW5nIG5vIGRyaXZlcgo+IAo+IERyb3AgdGhlIHNlbGVjdCBmcm9tIFBDU19YUENT
X1JPQ0tDSElQIGluc3RlYWQgb2YgcHVsbGluZyBnZW5wZCBpbi4gVGhlCj4gZHJpdmVyIG9ubHkg
dXNlcyBkZXZfcG1fZ2VucGRfcnBtX2Fsd2F5c19vbigpLCB3aGljaCBoYXMgYSBzdHViIHJldHVy
bmluZwo+IC1FT1BOT1RTVVBQIHdoZW4gQ09ORklHX1BNX0dFTkVSSUNfRE9NQUlOUyBpcyBkaXNh
YmxlZCwgc28gbm8gS2NvbmZpZwo+IGRlcGVuZGVuY3kgaXMgbmVlZGVkLiBSSzM1Nnggc3RpbGwg
Z2V0cyBQTV9HRU5FUklDX0RPTUFJTlMgZnJvbQo+IFJPQ0tDSElQX1BNX0RPTUFJTlMsIHdoaWNo
IHByb3ZpZGVzIHRoZSBQRF9QSVBFIGRvbWFpbiB0aGUgWFBDUyByZXF1aXJlcy4KPiAKPiBPbiBS
SzMyODgsIERXTUFDX1JPQ0tDSElQIHN0aWxsIHNlbGVjdHMgUENTX1hQQ1NfUk9DS0NISVAgYW5k
IGJ1aWxkcyB0aGUKPiBnbHVlIGRyaXZlciwgYnV0IGl0IG5vIGxvbmdlciBmb3JjZXMgZ2VucGQg
b24uIElmIHRoZSBYUENTIGRldmljZSBpcyBuZXZlcgo+IGluc3RhbnRpYXRlZCB0aGUgZHJpdmVy
IHNpbXBseSBuZXZlciBwcm9iZXM7IGlmIGl0IGlzIHByb2JlZCB3aXRob3V0IGdlbnBkLAo+IGRl
dl9wbV9nZW5wZF9ycG1fYWx3YXlzX29uKCkgZmFpbHMgYW5kIHByb2JlIGV4aXRzIGNsZWFubHku
Cj4gCj4gRml4ZXM6IGI5ZTdjYjg5YWFjOCAoIm5ldDogcGNzOiB4cGNzOiBhZGQgUm9ja2NoaXAg
UkszNTY4IHBsYXRmb3JtIGdsdWUgZHJpdmVyIikKPiBSZXBvcnRlZC1ieTogTWFyaXVzIERpbnUg
PG1hcml1c0Bwc2lob2V4cGVydC5ybz4KPiBDbG9zZXM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2xpbnV4LXJvY2tjaGlwL2F5cW1PckFPUkVidHpnZFpAR1JBUEhSVC8KPiBTaWduZWQtb2ZmLWJ5
OiBTaGF3biBMaW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KPiAKPiAtLS0KPiAKPiBDaGFu
Z2VzIGluIHYyOgo+IC0gT25seSBkcm9wIHRoZSBQTV9HRU5FUklDX0RPTUFJTlMgc2VsZWN0IGZy
b20gUENTX1hQQ1NfUk9DS0NISVAgaW5zdGVhZCBvZgo+ICAgYWRkaW5nIGEgS2NvbmZpZyBkZXBl
bmRlbmN5LCBhIGNvbmRpdGlvbmFsIHNlbGVjdCBhbmQgYW4geHBjc19ya19jcmVhdGUoKQo+ICAg
c3R1Yi4KPiAKPiAgZHJpdmVycy9uZXQvcGNzL0tjb25maWcgfCAxIC0KPiAgMSBmaWxlIGNoYW5n
ZWQsIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvcGNzL0tjb25m
aWcgYi9kcml2ZXJzL25ldC9wY3MvS2NvbmZpZwo+IGluZGV4IDEwOGQ0NzI1N2JlZS4uMTlhZTVh
ZjIzMzVhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbmV0L3Bjcy9LY29uZmlnCj4gKysrIGIvZHJp
dmVycy9uZXQvcGNzL0tjb25maWcKPiBAQCAtMjcsNyArMjcsNiBAQCBjb25maWcgUENTX1hQQ1Nf
Uk9DS0NISVAKPiAgCXRyaXN0YXRlICJSb2NrY2hpcCBYUENTIGNvbnRyb2xsZXIgc3VwcG9ydCIK
PiAgCWRlcGVuZHMgb24gT0YgJiYgKEFSQ0hfUk9DS0NISVAgfHwgQ09NUElMRV9URVNUKQo+ICAJ
c2VsZWN0IEdFTkVSSUNfUEhZCj4gLQlzZWxlY3QgUE1fR0VORVJJQ19ET01BSU5TIGlmIFBNCj4g
IAloZWxwCj4gIAkgIFN1cHBvcnQgZm9yIFhQQ1MgY29udHJvbGxlciBvbiBSb2NrY2hpcCBSSzM1
NnggU29DLgoKaG1tLCBJJ2QgZGlzYWdyZWUgd2l0aCB0aGUgc29sdXRpb24gSSBndWVzcy4KClJL
MzI4OCBhbHNvIGhhcyBwb3dlci1kb21haW5zLCB3aGljaCBJIGd1ZXNzIGFyZSBjdXJyZW50bHkg
YnJva2VuIGR1ZQp0byB0aGUgSEFWRV9BUk1fU01DQ0NfRElTQ09WRVJZIHRoaW5nIHRoZXJlPwoo
c2FtZSBmb3IgcmszMTg4LCByazMwNjYsIGV0YykKCkRpc2FibGluZyBQTV9HRU5FUklDX0RPTUFJ
TlMgaXMganVzdCBoYWNraW5nIGFyb3VuZCB0aGUgYWN0dWFsIGlzc3VlCnRoYXQgdGhlIGFybTMy
IHBvd2VyLWRvbWFpbnMgYXJlIGN1cnJlbnRseSBicm9rZW4gSSBndWVzcz8KCgphcm1fc21jY2Nf
MV8xX2dldF9jb25kdWl0KCkgaGFzIHN0dWJzIGZvciB3aGVuIApDT05GSUdfSEFWRV9BUk1fU01D
Q0NfRElTQ09WRVJZIGlzIG5vdCBlbmFibGVkLgpTbyBJIGd1ZXNzIHRoZSBuaWNlciBvcHRpb24g
d291bGQgYmUgdG8ganVzdCBzZXQgCmRyaXZlcnMvcG1kb21haW4vcm9ja2NoaXAvS2NvbmZpZyB0
bwoKICAgIGRlcGVuZHMgb24gSEFWRV9BUk1fU01DQ0NfRElTQ09WRVJZIGlmIEFSTTY0CgpJIGd1
ZXNzLCBhcyB0aGUgQVJNMzIgU29DcyBkbyBub3QgY2FyZSBhYm91dCB0aGUgU0lQIGNhbGwgdG8K
dHJ1c3RlZC1maXJtd2FyZSBhdCBhbGwuCgoKSGVpa28KCgoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApM
aW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
