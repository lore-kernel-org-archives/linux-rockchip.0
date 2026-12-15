Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954BA606A321
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ydDfrSTY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3lNdZp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p3rICcrwKwUnwjyZISDd1VOaCNTC3NRIVMfREvkwe6w=; b=ydDfrSTYM1iLT1BBGwYhs1s1Pt
	wSJTupYtl4EB1o1LRTUexaDAeJsmKOh102H2mB0aPtST6lEAHkrlBlgf1D+Pp2w/+V2vJbdWN3QwA
	UhPmFO/6aJlQLIAxzSqDpm7ArzVnBG9SJEufF7Amt04GuuVyAzaaaI27dclHdluKUG2zjTfnHHNCd
	to0Rv4rxdKoycF0z6sJo+2hi85gscdq9a3pNcwW5rg5JFuasE+e/dTQApGOqOcFpQfU3lKk65KQkR
	SBb++Y9JQor0131ttQP237QryCyl6Kzn263+yVQRKBCfGs0EYXRLkAsTZFTxkrgHY2L9qEHQKeY17
	IFQkNP/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4Z-0000000AMmv-0sI1;
	Tue, 15 Dec 2026 11:51:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4X-0000000AMmQ-2nru
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 11:51:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22EB961222
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 11:51:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF30E1F01568
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335516;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=b+3lNdZpgs8wR09N5EOnpATpf0EK4dfdVXsOUhQIa0vRo3mF7N0F4wEhFLb2paDDg
	 4oZGWXz878c/JGjH3qzQoIjmc6faBF+6KfH06TOt2RWBYncpwfepSLkL7DpGQSD4Oe
	 47zSNW+/IBstFwpYK8I+vPclNOzozzqCYQ+7eVw+rBZksRonxIn0Ktgfc+hlF3NYL0
	 vTGEV9ehcUkz5gd1T2u0F3ekzgbyLBDEcad5mN4IEVdvVHl08H6v3zAO9QJHV9Nsn7
	 9bw+TSq58TP9Rj8Ik+ISk0TL/MvpzN4IMRJiTXrYLaNBl34AgeXIAQjBixrpDE2+MZ
	 wsb9Kz9jwKafw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so421803e87.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 03:51:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHgAi1QnWMo/KeWpX/rDmjRNfv9dXb9zQymZCH22pmpUfI/EJeC113C9k9eL+hKUR2K7nj+16glnFOc4HhZYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE5vrScWkys15CvtK6RkUTYSBm/fhucMuRIZ9BHmz9ckrpYrnMA
	z00zCOScdIANEX5impoiii4dCx+XGX6loPRMLEdDj9ib/1mylaOtwnIXSPU+km4W+3+8dCeuWZy
	s9M/v2wWRFzY0OuNTPsbBSJptno3Xqkc=
X-Received: by 2002:a05:6512:3d94:b0:5be:5222:5611 with SMTP id
 2adb3069b0e04-5c5189659bfmr2510018e87.39.1797335515273; Tue, 15 Dec 2026
 03:51:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:51:43 +0800
X-Gmail-Original-Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
X-Gm-Features: Aa3M54psUsmJWBVsI66DLz0Ddcxhaz3iLPui1IXIlQ0z_uIyjDpC6F7sqs7zNjc
Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Freimut Diener <f.diener@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgNzo0N+KAr1BNIEhlaWtvIFN0w7xibmVyIDxoZWlrb0Bz
bnRlY2guZGU+IHdyb3RlOgo+Cj4gQW0gRGllbnN0YWcsIDE1LiBEZXplbWJlciAyMDI2LCAxMjoy
MzoxMiBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVpdCBzY2hyaWViIENoZW4tWXUgVHNhaToK
PiA+IE9uIFR1ZSwgRGVjIDE1LCAyMDI2IGF0IDc6MTfigK9QTSBGcmVpbXV0IERpZW5lciA8Zi5k
aWVuZXJAcGVuZ3V0cm9uaXguZGU+IHdyb3RlOgo+ID4gPgo+ID4gPiBSZW1vdmUgdGhlIERNQSBw
cm9wZXJ0aWVzIGluaGVyaXRlZCBmcm9tIHRoZSBTb0MgZGV2aWNlIHRyZWUKPiA+ID4gdG8gYXZv
aWQgdW5uZWNlc3NhcnkgRE1BIHNldHVwIGZvciB0aGUgZGVzaWduYXRlZCBzZXJpYWwgY29uc29s
ZS4KPiA+ID4KPiA+ID4gVUFSVDIgaXMgcm91dGVkIHRvIHRoZSBkZWJ1ZyBVQVJUIHBpbnMgb24g
dGhlIEdQSU8gaGVhZGVyIG9mCj4gPiA+IHRoZXNlIGJvYXJkcyBhbmQgc2VsZWN0ZWQgYXMgdGhl
IHNlcmlhbCBjb25zb2xlIHZpYSB0aGUKPiA+ID4gc3Rkb3V0LXBhdGggcHJvcGVydHkgaW4gdGhl
IGNob3NlbiBub2RlLgo+ID4gPgo+ID4gPiBUaGUgODI1MCBkcml2ZXIgZGVsaWJlcmF0ZWx5IGRp
c2FibGVzIERNQSBmb3Iga2VybmVsIGNvbnNvbGUKPiA+ID4gcG9ydHMsIHJlc3VsdGluZyBpbiB0
aGUgZm9sbG93aW5nIHdhcm5pbmcgZHVyaW5nIGJvb3Qgb24gdGhlCj4gPiA+IFJPQ0sgNVQ6Cj4g
PiA+Cj4gPiA+ICAgZHctYXBiLXVhcnQgZmViNTAwMDAuc2VyaWFsOiBmb3JiaWQgRE1BIGZvciBr
ZXJuZWwgY29uc29sZQo+ID4KPiA+IFlvdSBhcmUgcHVzaGluZyB0aGUgb3BlcmF0aW5nIHN5c3Rl
bSdzIGRlY2lzaW9uIGludG8gdGhlIGRldmljZSB0cmVlLgo+ID4gRG9lc24ndCBzZWVtIHJpZ2h0
Lgo+Cj4gWWVhaCwgdGhlIGRlc2NyaXB0aW9uIGlzIGFib3V0IGEga2VybmVsLWlzc3VlIHRoYXQg
aXMgbm90IGhhcmR3YXJlCj4gcmVsYXRlZC4KPgo+IEFsc28gaXQgc2VlbXMgbm9ib2R5IGhhcyBy
ZXBvcnRlZCB0aGF0IFVBUlQvRE1BL2Zsb3ctY29udHJvbCBpc3N1ZSAgWzBdCj4gZm9yIHRoZSBS
SzM1ODgsIHNvIGl0IHNlZW1zIHRoZXkgYWxzbyBmaXhlZCB0aGF0IG5vd2FkYXlzPwoKVGhlcmUn
cyBhbHNvIGEgY3JhenkgdG9uIG9mIDgyNTAgcGF0Y2hlcyBvbiB0aGUgbGlzdC4gSSdtIHN1cmUg
aWYgaXQKaGFzbid0IGJlZW4gZml4ZWQgeWV0LCBpdCB3aWxsIGJlLgoKPiBIZWlrbwo+Cj4gWzBd
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LWFybS1rZXJuZWwvQ0FNZFl6WXBYdE1vY0N0
Q3BaTFVfeHVXbU9wMkphX3YwQWowZTZZRk5SQS15Vjd1MTRnQG1haWwuZ21haWwuY29tLwo+Cj4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJv
Y2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
