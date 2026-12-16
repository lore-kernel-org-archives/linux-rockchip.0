Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE93606A336
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w8CsPKYj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqeMg48n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lHbNF274rV8kfIZzhN/qokbuR23+tds8SsWulElSAZc=; b=w8CsPKYj/WkaQh6WJ1h/yF08pM
	utO+AqW1/kcI8lt7ZOBQ4vsb+4OnZ3NyZNNolEqhvKkjszW1gEw5u30ejxwLO2hsHpSQjpyn0K3Cu
	mW3qGwqgLOj38rkLaLA2/bbXb7UV/0bulTe0/+MkEJ7EGMoctzTqFiWMUabmwzTIXRgEspfIg6R1q
	RTszXniAVuHfumZPOvjvwd2a0UX4nq+JxrUlgP5HYeskeescOHAiUyeila/EV79jM5wzhrXtAMM4m
	X43LdAEPWtd6LmseBptuYxDq3VZyo6k8NxItZxgyqhXmtSqqDNyqYnOs7P+DQmkuwU2nrQlpr4U4l
	sVD2JSpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkEP-0000000CwDG-2Zhu;
	Wed, 16 Dec 2026 08:19:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkEO-0000000CwD8-3fC5
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:19:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 457014572F
	for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD7A1F0156C
	for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409164;
	bh=SCCd7PX2+zW6ngJd45TjAlg4f9Jui2tbX0QhJm2uEfY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=MqeMg48npLClWpHHOp0ULhBmXJgvnbBP4Nz0hcIrwhv4po9POd6vUDiNC/wFx9PMX
	 8bpuvK1mV2ryETLHrF05CEHRX0e0GoVDp7elV8mC6QKJV/ehqkej+jus/1xU0URaCX
	 x3dE8TQka2aMcU9UJPF/w6aWcDZyg1sRhI76TQ2xZZRwz90pJcduITxjDk4NwLMuPJ
	 gPVHOkMrOl1sqGMSnkCmrRB/2RtljjGUaA4D2PEe3vYgjxL0JeS6VkF4Qa1nSF8qvH
	 ar7mLSGwaDj+mkO4ldUCVGeoRc2zHs96XpaPPcKyU26ziQaztzHs3D+XGT5vTZzl9y
	 aGAus44Fw2jkQ==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so17425671fa.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:19:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF1+61lNjId+JnfOiAY+T+5tgCeLeBVXKv3El30Hqxkm+rfWMq0lFhN/g4SgVKcQt+o/mnWFYP91Dgh4tchhA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHobO9Qcttw0jGwirEgm3pHt2jNf+jEJDltiob4hdAvsIQdyn0d
	gW2PI2mpqmB1JvD8hx+Mk/pUnORpln11J0/4MMqIusKfEOSJZ7TZCpVDZ23jXH8q8uzZ5ANu8tN
	hilHuaQ18aQzTOcQKdIpcit5EAOkweJU=
X-Received: by 2002:a2e:bd06:0:b0:3b0:2b43:9671 with SMTP id
 38308e7fff4ca-3ba0d4082a6mr2968611fa.12.1797409162319; Wed, 16 Dec 2026
 00:19:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
In-Reply-To: <87a4m5tzwy.fsf@pengutronix.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 16 Dec 2026 16:19:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
X-Gm-Features: Aa3M54ovIAnqvac52ToxJnfxIkzQUv2RI2ra-M3_kUqdO7MT9YIgS8W4_X6C2js
Message-ID: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgNDowNOKAr1BNIEZyZWltdXQgRGllbmVyIDxmLmRpZW5l
ckBwZW5ndXRyb25peC5kZT4gd3JvdGU6Cj4KPiBPbiBEaSwgRGV6IDE1LCAyMDI2IGF0IDEyOjQ3
OjQzICswMTAwLCBIZWlrbyBTdMO8Ym5lciB3cm90ZToKPiA+IEFtIERpZW5zdGFnLCAxNS4gRGV6
ZW1iZXIgMjAyNiwgMTI6MjM6MTIgTWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2Nocmll
YiBDaGVuLVl1IFRzYWk6Cj4gPj4gT24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgNzoxN+KAr1BNIEZy
ZWltdXQgRGllbmVyIDxmLmRpZW5lckBwZW5ndXRyb25peC5kZT4gd3JvdGU6Cj4gPj4gPgo+ID4+
ID4gUmVtb3ZlIHRoZSBETUEgcHJvcGVydGllcyBpbmhlcml0ZWQgZnJvbSB0aGUgU29DIGRldmlj
ZSB0cmVlCj4gPj4gPiB0byBhdm9pZCB1bm5lY2Vzc2FyeSBETUEgc2V0dXAgZm9yIHRoZSBkZXNp
Z25hdGVkIHNlcmlhbCBjb25zb2xlLgo+ID4+ID4KPiA+PiA+IFVBUlQyIGlzIHJvdXRlZCB0byB0
aGUgZGVidWcgVUFSVCBwaW5zIG9uIHRoZSBHUElPIGhlYWRlciBvZgo+ID4+ID4gdGhlc2UgYm9h
cmRzIGFuZCBzZWxlY3RlZCBhcyB0aGUgc2VyaWFsIGNvbnNvbGUgdmlhIHRoZQo+ID4+ID4gc3Rk
b3V0LXBhdGggcHJvcGVydHkgaW4gdGhlIGNob3NlbiBub2RlLgo+ID4+ID4KPiA+PiA+IFRoZSA4
MjUwIGRyaXZlciBkZWxpYmVyYXRlbHkgZGlzYWJsZXMgRE1BIGZvciBrZXJuZWwgY29uc29sZQo+
ID4+ID4gcG9ydHMsIHJlc3VsdGluZyBpbiB0aGUgZm9sbG93aW5nIHdhcm5pbmcgZHVyaW5nIGJv
b3Qgb24gdGhlCj4gPj4gPiBST0NLIDVUOgo+ID4+ID4KPiA+PiA+ICAgZHctYXBiLXVhcnQgZmVi
NTAwMDAuc2VyaWFsOiBmb3JiaWQgRE1BIGZvciBrZXJuZWwgY29uc29sZQo+ID4+Cj4gPj4gWW91
IGFyZSBwdXNoaW5nIHRoZSBvcGVyYXRpbmcgc3lzdGVtJ3MgZGVjaXNpb24gaW50byB0aGUgZGV2
aWNlIHRyZWUuCj4gPj4gRG9lc24ndCBzZWVtIHJpZ2h0Lgo+ID4KPiA+IFllYWgsIHRoZSBkZXNj
cmlwdGlvbiBpcyBhYm91dCBhIGtlcm5lbC1pc3N1ZSB0aGF0IGlzIG5vdCBoYXJkd2FyZQo+ID4g
cmVsYXRlZC4KPgo+IFRoYW5rcyBmb3IgdGhlIGZlZWRiYWNrLgo+Cj4gSWYgc2VyaWFsODI1MF9k
b19zdGFydHVwKCkgaXMgdGhlIGFwcHJvcHJpYXRlIHBsYWNlIHRvIGRlY2lkZSBhZ2FpbnN0Cj4g
dXNpbmcgRE1BIGZvciBjb25zb2xlIHBvcnRzLCB0aGlzIHNlZW1zIHRvIGJlIGV4cGVjdGVkIGRy
aXZlciBiZWhhdmlvdXIKPiBhbmQgbm90IGFuIGluZGljYXRpb24gb2YgYSBwcm9ibGVtIG9yIG1p
c2NvbmZpZ3VyYXRpb24uCj4KPiBXb3VsZCBpdCBtYWtlIHNlbnNlIHRvIGRlbW90ZSB0aGUgY29u
c29sZSBtZXNzYWdlIHRvIGluZm8gbGV2ZWwgd2hpbGUKPiByZXRhaW5pbmcgdGhlIHdhcm5pbmcg
Zm9yIERNQSBjaGFubmVsIGFjcXVpc2l0aW9uIGZhaWx1cmVzPwo+Cj4gVGhpcyB3b3VsZCBzdGls
bCBpbmZvcm0gdGhlIHVzZXIgb2YgdGhlIGRlbGliZXJhdGUgZGVjaXNpb24gdG8KPiBkaXNhYmxl
IERNQSB3aXRob3V0IGVtaXR0aW5nIGEgd2FybmluZyBvbiBhIGNvcnJlY3RseSBjb25maWd1cmVk
Cj4gc3lzdGVtLgoKSSB3b3VsZCBnbyBmdXJ0aGVyIGFuZCBhbHNvIGRlbW90ZSB0aGUgRE1BIGNo
YW5uZWwgZmFpbHVyZSBtZXNzYWdlIHRvCmluZm8gbGV2ZWwuIFRoZXJlIGFyZSBwbGF0Zm9ybXMg
d2l0aCBkdy1hYnAtdWFydCB0aGF0IHNob3VsZCBoYXZlIERNQQpidXQgZG9uJ3QgaGF2ZSBpdCB3
aXJlZCB1cCBkdWUgdG8gcmVhc29ucyAoKmNvdWdoKiBSSzMzOTkpLiBJdCBkb2Vzbid0CmltcGFj
dCBhY3R1YWwgdXNhZ2Ugc28gaXQgc2hvdWxkbid0IGFsYXJtIHRoZSB1c2VyLgoKCkNoZW5ZdQoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9j
a2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
