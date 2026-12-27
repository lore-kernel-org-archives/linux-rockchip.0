Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F70606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 00:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=od9RWSDj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H8dXAOE8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cijhMxImLEM4Ddkz0TbUk4tlqL0NGymuKogzvN4I4xA=; b=od9RWSDj5o88ew1c5vZK/XOVGi
	2XkZWWlnQyqVXrCxMJCm7x+IOkPcuDXjWpdDbyntBvOX7QVcZ8SBmsYl7qE/N3xEHuZ0e4zg5RHXp
	+3R5mSNojjSCZZgSnVXnvsUqexseUDbj3zzkWrRl28Z2I8uKyNC0m1OMu3ZeHb9BpBZqFsqXbjKNG
	qBPyb+E5rfNmPlbiVxDX48GK+0J9Bs1/LpFVax1BFxB3XX8LKTKKpCCQh5d5LM+qHMnXeQaGeHRVJ
	9DfoTI2uXrNC85k0RR8xoXaA8TcxTecq3UgXdkAnnsN1T/sOUuDWJX1tWYD4UCkKq0/OV/vDOq1J1
	vdgDdJIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhc1b-00000000MV3-45RV;
	Sun, 27 Dec 2026 00:22:11 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhc1Z-00000000MUU-26MC;
	Sun, 27 Dec 2026 00:22:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Un0+YNE8qF6KJka+dg+jrqVsIRjKD1OmedxtnopE4Hg=; b=H8dXAOE8DCPLj99OZb/P+bhzG2
	0RN8P8tBaF8FBdGsl2biVyQpNn5sSBjncMIredNnD+BTBF0Ig8z5ApfkONB1a5jeX/0mfGxz7XzWv
	UzWRAr0dD82bEWSkBFkMwK3vQueHqVzle6UTi5AuyoNdUqbkOiOQUSgZITZOP/4iYzpc8JMWC0n4G
	hfErAr8iBrxdcieBNS1GrrUbUOOxVm1uaWMbtanuhUTPNnEeXu/ge5hN3Cwl04PCR8F0Iw0dlvE0e
	H6bHOt9wNkVkZRa+EImw0IPTGBgMQd8i9okUxVgLrES8ZWGbYbcosepfV51kPEGrKessXS/b4DPuH
	v1yRjM1Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Shengfei Xu <xsf@rock-chips.com>, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
Date: Sun, 27 Dec 2026 01:22:01 +0100
Message-ID: <qCppsU-BS-m11u2Jwd8xcA@sntech.de>
In-Reply-To: <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
 <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_162209_540769_719C6B36 
X-CRM114-Status: GOOD (  20.91  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gU2Ftc3RhZywgMjYuIERlemVtYmVyIDIwMjYsIDA2OjMyOjI0IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgUnVpcWkgTGl1Ogo+IE9uIFNhdCwgRGVjIDI2LCAyMDI2IGF0
IDA4OjM5OjMxQU0gKzA0MDAsIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gQWdyZWVkOiBiZWZv
cmUgdGhlIGFmZmVjdGVkIGJvYXJkcyBnZXQgZml4ZWQsIGFwcGx5aW5nIHRoaXMgY2hhbmdlCj4g
PiB3b3VsZCBtYWtlIHRoZW0gdW51c2FibGUsIHNvIG15IHNlcmllcyAob3Igc29tZSB2YXJpYW50
IG9mIGl0KSBtdXN0Cj4gPiBsYW5kIGZpcnN0LCBhbmQgYmFja3BvcnRpbmcgc2hvdWxkIHByb2Jh
Ymx5IGJlIHNraXBwZWQgKHRoZQo+ID4gYWx0ZXJuYXRpdmUgaXMgdHJ5aW5nIHRvIG1ha2Ugc3Vy
ZSB0aGF0IERUIGFuZCB0aHJlZSBkaWZmZXJlbnQKPiA+IHN1YnN5c3RlbSBjaGFuZ2VzIGxhbmQg
YXMgb25lIGJsb2NrLCB3aGljaCBpcyBmcmFnaWxlKQo+IAo+IEhpIEFsZXhleSwKPiAKPiBBZ3Jl
ZWQgY29tcGxldGVseSAtLSBsZXQncyBob2xkIHRoZSBSSzgwNiBmaXggdW50aWwgeW91ciBSSzM1
NzYgSERNSQo+IHN1cHBsaWVzIHNlcmllcyBsYW5kcywgYW5kIGRyb3AgQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcuCj4gCj4gPiBGV0lXLCB0aGlzIFBNSUMgZml4IGlzIGV4YWN0bHkgd2hhdCBJ
IGRpZCBsb2NhbGx5LCBidXQgbm90ZSB0aGF0IG1vcmUKPiA+IHJrOHh4IHZhcmlhbnRzIGFyZSBh
ZmZlY3RlZCB0aGUgc2FtZSB3YXksIG5vdCBvbmx5IHJrODA2Lgo+IAo+IFRoYW5rcyBmb3IgdGhl
IHBvaW50ZXIuIEkgYXVkaXRlZCBhbGwgOCB2YXJpYW50cyBpbgo+IGRyaXZlcnMvcmVndWxhdG9y
L3JrODA4LXJlZ3VsYXRvci5jIGFuZCBmb3VuZCB0d28gbW9yZSBhZmZlY3RlZDoKPiAKPiAtIFJL
ODE2ICg0LzEwIHJhaWxzLCBGaXhlczogNWViMDY4ZGE3NGEwKTogYWxsIDQgRENEQ3MKPiAgIChy
azgxNl9idWNrMV8yX29wc19yYW5nZXMsIHJrODE2X2J1Y2s0X29wc19yYW5nZXMsIGFuZCBkY2Rj
MykgdXNlCj4gICByZWd1bGF0b3JfaXNfZW5hYmxlZF9yZWdtYXAoKSBvbiB2b2xhdGlsZSB3cml0
ZS1tYXNrZWQKPiAgIFJLODE2X0RDRENfRU5fUkVHMS4gTm90ZSB0aGF0IGRjZGMzIGN1cnJlbnRs
eSBzaGFyZXMgcms4MDhfc3dpdGNoX29wcwo+ICAgd2l0aCBub24td3JpdGUtbWFza2VkIFJLODA4
L1JLODE4IHN3aXRjaGVzLCBzbyBpdCBuZWVkcyBhIGRlZGljYXRlZAo+ICAgcms4MTZfc3dpdGNo
X29wcyAod2hpY2ggY2FuIGFsc28gd2lyZSByazgxNl9zZXRfc3VzcGVuZF97ZW5hYmxlLAo+ICAg
ZGlzYWJsZX0gdXNpbmcgdGhlIGFscmVhZHktZGVmaW5lZCByazgxNl9zdXNwZW5kX2JpdHNbUks4
MTZfSURfRENEQzNdCj4gICBpbnN0ZWFkIG9mIHJrODA4X3NldF9zdXNwZW5kXyopLgo+IAo+IC0g
Uks4MDEgKDcvNyByYWlscywgRml4ZXM6IDNlMTBiYmQ5YzhhNik6IHJrODAxX2J1Y2tfb3BzLAo+
ICAgcms4MDFfcmVnX29wcywgYW5kIHJrODAxX3N3aXRjaF9vcHMgYWxsIHVzZQo+ICAgcmVndWxh
dG9yX2lzX2VuYWJsZWRfcmVnbWFwKCkgd2l0aCBFTkFCTEVfTUFTSygpIG9uCj4gICBSSzgwMV9Q
T1dFUl9FTjBfUkVHIC8gUks4MDFfUE9XRVJfRU4xX1JFRy4KPiAKPiAoUks4MDkvUks4MTcgYWxy
ZWFkeSB1c2Ugcms4eHhfaXNfZW5hYmxlZF93bXNrX3JlZ21hcCgpIGV2ZXJ5d2hlcmU7Cj4gUks4
MDgvUks4MTggYXJlIG5vbi13cml0ZS1tYXNrZWQgYW5kIFJLODA1IHVzZXMgc2luZ2xlLWJpdCBl
bmFibGVfbWFzawo+IHdpdGggZW5hYmxlX3ZhbCA9IDAsIHNvIHRoZXkgYXJlIHVuYWZmZWN0ZWQg
Zm9yIGlzX2VuYWJsZWQuIFNlcGFyYXRlbHksCj4gZHJpdmVycy9tZmQvcms4eHgtaTJjLmMgYWxz
byBvbWl0cyBSSzgwMV9QT1dFUl9FTjAvMSBhbmQKPiBSSzgxNl9MRE9fRU5fUkVHMS8yIGZyb20g
dm9sYXRpbGVfcmVnLikKPiAKPiBJIG9ubHkgaGF2ZSBSSzgwNiBoYXJkd2FyZSBmb3IgdGVzdGlu
ZyAobm8gUks4MDEvUks4MTYgYm9hcmRzKSwgdGhvdWdoCj4gbmVpdGhlciBSSzgwMSBub3IgUks4
MTYgY3VycmVudGx5IGhhcyBhbnkgaW4tdHJlZSBEVCB1c2Vycy4gTWFyayBhbmQKPiBBbGV4ZXks
IGhvdyB3b3VsZCB5b3UgcHJlZmVyIHRvIHByb2NlZWQ6Cj4gCj4gMS4gU2VuZCBSSzgwMSBhbmQg
Uks4MTYgYXMgc2VwYXJhdGUgY29tcGlsZS10ZXN0ZWQtb25seSBwYXRjaGVzIG5vdwo+ICAgIChv
ciBsZXQgQWxleGV5IHNlbmQgdGhlbSBpZiBhbHJlYWR5IHF1ZXVlZCksIGFuZCByZXNlbmQgUks4
MDYgdjIKPiAgICAod2l0aG91dCBDYzogc3RhYmxlLCB3aXRoIFNlYmFzdGlhbidzIFJldmlld2Vk
LWJ5KSBvbmNlIHRoZSBSSzM1NzYKPiAgICBIRE1JIHN1cHBsaWVzIHNlcmllcyBpcyBtZXJnZWQ7
IG9yCgozLiBJIGd1ZXNzIGp1c3QgcHV0IGFsbCAzIGludG8gb25lIHBhdGNoIChyazgwMSwgcms4
MDgsIHJrODE2KQphbmQgbWVudGlvbiB0aGF0IHJrODA4IHdhcyB0ZXN0ZWQgb24gaGFyZHdhcmUs
IHdoaWxlIHRoZSBvdGhlcnMgd2VyZQpmaXhlZCBhY2NvcmRpbmcgdG8gdGhlaXIgbWFudWFsPwoK
CkhlaWtvCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cm9ja2NoaXAK
