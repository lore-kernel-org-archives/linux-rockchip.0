Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B41606A323
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 12:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JPsu7S3s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5NadCYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FyicrZcgMxWWzcLO4r2vZBUlORNx61h1zaSV9c0tVxU=; b=JPsu7S3sGjgAkFBOInDk7Yv76t
	HM56IZTqYdFSdR0kR/5DfpNTHTZO4olrTXJglT2bbYtHngWZK4g/eNndO8S+IJRf/ZpJrnxHI9ZjB
	T+xiXIXH2BT7D7dawJDw4csseU2LP5uxiwc5PLDO0qzZlNC5QlfDu+wI224x0FR1P5H/xHO2hGJlS
	O9rlJKVZ3GHoul6aBL48ysh0EP6SIhJAG2UgrFCWhOLolG7RHwdVeswFp5rkY6qq5fQndv8Jl8hq8
	GugsARpT8YgDlFYGCH/5e4VCur7KYyYp+svufGSC7km7mLB7uI6lrPR2F5a1uimWuSHinC1DN9228
	tDnV/UBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAfQ-0000000Gj3P-0ese;
	Thu, 17 Dec 2026 12:33:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAfO-0000000Gj2w-0uKm
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 12:33:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DAA945309
	for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA2A1F0156B
	for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510781;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=O5NadCYgUDSjQFqbiUZndaZp/p5MkTKgKhUoS9JXoVcCS9vm0w1J8nzY1W0h88n/J
	 paPV+obkxv8Tb78LJkxUPfGCzsvtfdA6O1/ikZoV5xRqLoKx1djsW2UyeQqXgC0TE9
	 1TvesIdiJvnCe7g1cCf/pV4YNY4kiAWmc5EecC9WQ5F/omgigeWdm9fmbEAXdHOLgH
	 2Y49Y6RevKvP2jTLk9XF0JmHqqMXKP5CunjJVFKLGvZdMnDfrD9Zd63Mhxj1dG7L54
	 +mEEBefun4R6xBXcWzb5ldPaQo9TCg+FIlHO+0eDk2DLqYGrjxIMHJqh0MGNNmnMrm
	 6YT3uzMeeyXQw==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso6355031fa.0
        for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 04:33:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFazET0oUTJi2kZ/yIjBkNVf0205dprEtPJo7WpNz416JYRwcjjOfTkIbl4kOdphrbS7f29IlyBSkpsUQri1Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGgAh41r827bZn+rQ8JipHQSkryifSxFU8eHhrp3twj2fJe5ryh
	IlC1snckDzyQEGR5AImtxiK9A6APc2Dmawfvw7eMPW1DqqiZWl8EbKvfHq8VXSJE2f3KFk/Cm1d
	H0MX8yPCxOtry1tvJB7LXmz3Qi/Gv7H4=
X-Received: by 2002:a05:651c:1613:b0:3ad:de02:e9a6 with SMTP id
 38308e7fff4ca-3bba5b02571mr4425921fa.16.1797510779529; Thu, 17 Dec 2026
 04:32:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com> <877bh8t9qe.fsf@pengutronix.de>
In-Reply-To: <877bh8t9qe.fsf@pengutronix.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 20:32:44 +0800
X-Gmail-Original-Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Gm-Features: Aa3M54peuw3gO8XWqbUsblUZ0Aq77Ir43ctq6LfP3tx-2MH-Pr7Pt8q4YlueeYY
Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgNzo0MeKAr1BNIEZyZWltdXQgRGllbmVyIDxmLmRpZW5l
ckBwZW5ndXRyb25peC5kZT4gd3JvdGU6Cj4KPiBPbiBNaSwgRGV6IDE2LCAyMDI2IGF0IDA0OjE5
OjEwICswODAwLCBDaGVuLVl1IFRzYWkgd3JvdGU6Cj4gPiBPbiBXZWQsIERlYyAxNiwgMjAyNiBh
dCA0OjA04oCvUE0gRnJlaW11dCBEaWVuZXIgPGYuZGllbmVyQHBlbmd1dHJvbml4LmRlPiB3cm90
ZToKPiA+Pgo+ID4+IFdvdWxkIGl0IG1ha2Ugc2Vuc2UgdG8gZGVtb3RlIHRoZSBjb25zb2xlIG1l
c3NhZ2UgdG8gaW5mbyBsZXZlbCB3aGlsZQo+ID4+IHJldGFpbmluZyB0aGUgd2FybmluZyBmb3Ig
RE1BIGNoYW5uZWwgYWNxdWlzaXRpb24gZmFpbHVyZXM/Cj4gPj4KPiA+PiBbLi4uXQo+ID4KPiA+
IEkgd291bGQgZ28gZnVydGhlciBhbmQgYWxzbyBkZW1vdGUgdGhlIERNQSBjaGFubmVsIGZhaWx1
cmUgbWVzc2FnZSB0bwo+ID4gaW5mbyBsZXZlbC4gVGhlcmUgYXJlIHBsYXRmb3JtcyB3aXRoIGR3
LWFicC11YXJ0IHRoYXQgc2hvdWxkIGhhdmUgRE1BCj4gPiBidXQgZG9uJ3QgaGF2ZSBpdCB3aXJl
ZCB1cCBkdWUgdG8gcmVhc29ucyAoKmNvdWdoKiBSSzMzOTkpLiBJdCBkb2Vzbid0Cj4gPiBpbXBh
Y3QgYWN0dWFsIHVzYWdlIHNvIGl0IHNob3VsZG4ndCBhbGFybSB0aGUgdXNlci4KPgo+IFJlZ2Fy
ZGluZyB0aGUgc2Vjb25kIHdhcm5pbmcsIGlmIHRoZSBSSzMzOTkgZXhhbXBsZSByZWZlcnMgdG8g
dGhlCj4gUEwzMzAgbGltaXRhdGlvbnMgZGlzY3Vzc2VkIGluIDIwMjEgWzFdLCBJIHdvbmRlciB3
aGV0aGVyIGEgY2hhbmdlCj4gYWxvbmcgdGhlIGxpbmVzIG9mIG15IDgyNTBfZHcgcGF0Y2ggY291
bGQgYWRkcmVzcyB0aGlzIGNhc2UgYXMgd2VsbC4KCkl0IGlzLCBidXQgSSB0aGluayBvcmRlcmlu
ZyBpcyB0aGUgaXNzdWUuIElmIHRoZSBVQVJUcyBjYW1lIHVwIGFuZApob2dnZWQgYWxsIHRoZSBE
TUEgY2hhbm5lbHMsIHRoZW4gdGhlIHNvdW5kIGRyaXZlciB3b3VsZG4ndCBwcm9iZS4KCj4gV2l0
aCBhIGZpcm13YXJlLWluZGVwZW5kZW50IHdheSB0byBjaGVjayBmb3IgbmFtZWQgRE1BIG1hcHBp
bmdzIHZpYQo+IGEgRE1BZW5naW5lIEFQSSBleHRlbnNpb24sIGFzIGRpc2N1c3NlZCB3aXRoIEFu
ZHkgWzJdLCB3ZSBjb3VsZCBhdm9pZAo+IHRoZSB3YXJuaW5nIG9uIHN5c3RlbXMgd2l0aG91dCBE
TUEgbWFwcGluZ3Mgd2hpbGUgcmV0YWluaW5nIGl0IGZvcgo+IGZhaWx1cmVzIHRvIGFjcXVpcmUg
ZGVzY3JpYmVkIGNoYW5uZWxzLgoKKENDLWluZyBETUEgZW5naW5lIGZvbGtzKQoKU2VlbXMgbGlr
ZSBhIGdvb2QgaWRlYSB0byBtZS4gRm9yIG1hbnkgcGVyaXBoZXJhbHMgRE1BIGhlbHBzIGxvd2Vy
IENQVQp1c2FnZSwgYnV0IGlzIG90aGVyd2lzZSBub3QgY3JpdGljYWwuIFVBUlQsIEkyQywgU1BJ
IGFyZSBhbW9uZyB0aGVzZS4KT24gdGhlIG90aGVyIGhhbmQgc291bmQgZHJpdmVycyBhbG1vc3Qg
bXVzdCBoYXZlIERNQSB0byBiZSBwcmFjdGljYWwuCgoKQ2hlbll1Cgo+IFdvdWxkIHRoYXQgYmUg
YSByZWFzb25hYmxlIGFwcHJvYWNoPwo+Cj4gWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LWtlcm5lbC8yMTYzNTE2LlhzNFh5dXVNN1NAcGhpbC8KPiBbMl0gaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvYWxsL2F5RXNmc2ZIS2drT2R2YUpAYXNoZXZjaGUtZGVzay5sb2NhbC8KPgo+IEZy
ZWltdXQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9j
a2NoaXAK
