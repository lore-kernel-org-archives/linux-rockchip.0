Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC16606A326
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wgPtzckB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Lgal7RbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kNP6qKTT2oeIOc4Ho25NXkRZRawVLh9Nz90D+gbjHgI=; b=wgPtzckBakigfi7qYuBcO9Q4cl
	YwpKSH7I7ZzuJN3o02r3stDhuhxkP0Loc6kZnVz58bta00hJR/0cuIoGUqNUZNu2Kj/G7x1elOp52
	NeCWhntz0vu+FACGnbO6UNN00U89t+3o71aVduiNV4LmGuRgmVKcfo+ZVutI/gSBLVOsio2ezatnI
	5QEZdekHPydblirDm8FLKp+kKNDFJDPLe6wur3XWupLeExz8qm55ferhjCOpP79Ys1hDqGDnwDyTd
	H1dPm0i7PPKH8kTU6q3LH+5jiVyLO/DecUBl0b6tL+GA1w8NekHR7DUVN3ExXJqPJ0VEqVypwt0LM
	PvhEIFzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlyQ-0000000DKK2-49kD;
	Wed, 16 Dec 2026 10:11:02 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlyO-0000000DKJF-21vo
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 10:11:01 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c566b9e2899so143946266b.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 02:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415858; cv=none;
        d=google.com; s=arc-20260327;
        b=ZfwYb1KiNOqSTBaV4Xa6DewuhzYe1V+V+vHB9riOXuG7S9bwsfqlstormUwcVc/xjH
         UENkeGDXu8cQpXRTqZNfEIt6DQjYvwEolpQm4neKwevLry+g00bITfRliR0P+p2lb7rd
         NTD/3QeThxuixzvoEggFbKP260ATP72iOWc8Qg68ZFqkHvr/A83E1YVregW99PSAYWff
         pT1cJw4ak4CsGuz+inZjLgWMtn4ECKgO+OUosoWUEAFCRC1vDVjQzBDbBAEYIfi9eu2Y
         NVc5kqvtHOkASB3bbqzEt0CeLlVost3XeecpLoshX8f3DknQ5kxo7GZDnuNM6r/2IV7w
         YFAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        fh=+HaZWklJpVctCvK68jMeM1bB9muVmBHZxZXsvXV3qWY=;
        b=Kf+hs/soayqSpNxxVRQfKOH2aarDYQh/RyHM2VtVm46PsCwwXmc0v5eg7zkla0868W
         Xq+8LAzYR2/PQUn/w+4a6McMY9iZBJZ2fjGqwkoUj9GKWZvWxH1Qf1d5MnT4vnCMGkK4
         cxPfHKBalry8c4VLqMRs/YNHxK+/5EDV9D7JoLQ0EiJhjjw5qguGYtidkuba3+lY1r0W
         3+TAIH9Gw+jGTLLyj7bYh22c7ExxP/wgr/hiqYnHSQfWeTIvlSMrzL4nYSCn+OdtbhEz
         GtbKuJq0aWNkAkd3oZinue639DUZrVhkzo9p1AsHKd9bMuM3ZODjE4SADS4epvhBIrk6
         NDuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797415858; x=1798020658; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        b=Lgal7RbOAVvurEzaggJX6mxUU6krSfaJgGLyofw+Puouq8jchnNpqzD4h6ln8JP7s0
         54EF+WpUeSOQk2BLJuxDjUhKBAH2sWbCpP4t1xIYky65AF5waeDigKi1eDavj/mSV9Px
         5VBMDLS185NjJViBg19SwyIdTrlJhaF4VpQUnOVzzUC2TQ8GUERIhzk76D5o6ZwXRd2l
         INGMnvX79K17dnMYlMsBlQtmHyelvF4oIAVDJ1kXrvabK8fLHowZj23PN3SoWq1LcTNA
         o9dS2BvkYeHPNp2Eu4FVLW7xZ3p1ytieeCAd0cpK/Z85p/JUtUb5X/OVYUIk1djqJBcP
         LPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415858; x=1798020658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        b=qB3WHmC5UUUzqonK33P52tvfw4LDlIMdxAC5CVcUI6kzK8vdN1msoIt3UF8At5n9OA
         ThlXCfeVAm19PR1Uzc379IJOXDJrgQkq0Nuyre9CYs7zVTbzmCwaqi28b0Nj+DB5GXxI
         nbODjE+ZDtqAZ0c92kcKP+YyMnIghIKx2QFIs1pn28TSsV5AdtXBd7XzkifeQ2mdSHn7
         brsnpocze40wx3x+fddsy1kKoLZrT6Lgbcz4ypRFY5FMRSwrdH19/P9DgWjvSYfPpFWG
         tPWMU8J9DZ1B2ujmf4FHJkVwNzq1SUK/aTQrNaGnyIgywuRjIQHXKOgF/kQwh01quLof
         q1sQ==
X-Forwarded-Encrypted: i=1; AL+hErGN3sKfGOt9Jizx46ZYFtUEitOo/j6X3tWTPMcXc/4PMNGKW86YSridTYPwyRosVAH+ghtSw6XgOsdo2I8Pog==@lists.infradead.org
X-Gm-Message-State: AB4q+uF/KtM+W2vCr9OLqrF+Odc6DOZwRGGBMsaB9CKNaXY3rbm+0l9z
	f1jMvuzrhkaJlXGQbzBp46MmlaumUpKINuCGzSO4yvgYfnRaLlCRPRix7QK7b8sGIjye9AqYhR/
	nvua2CbYpdqdvqDq2VCe00Y4jG98VSBTgO/N0Pe7REg==
X-Gm-Gg: AZFdTZfoYCCcCx+Ebpgr7pr425Br/rou0jDxEA7C+JanLbFONxRLVrE8dinN/zkpSsW
	Q9+/IOd+ElMFOe2xHn348cV6yU18Ntg/0tB9FvRCwdUl+6scywIz1i0P2g5T7krtaJ42p/yBuWe
	RVNoIS1XW50ebU8D3k5etfoFWmPOHFrj0BlFfGl7G2FbLzz3wYWQEsIoSpMPruTnV/Se0dRuiB9
	RS0UACGaMMnewOH+xzQo7mxn3t3pZWf5YF7/NQqUncxrDAcq8GewwdZN/7YvScBzL2+JsrcjQ7B
	tO6NeKrCP5u8XdeaYlpuImU+Mo2/dKDZPZqR1yZGpwrkgZfc/NR8yt0UwZySOI09LitDr1EWuXW
	p1b+QAvC6mSJfMDcodrLnSDAtbfDYZTaRB7eq+IVowDD53yFFqz75GpW8+2y9/unXnxPtGC8L92
	9+sjg1SDyDwu1/8g==
X-Received: by 2002:a17:906:b356:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c566e6080a0mr148309266b.44.1797415857973; Wed, 16 Dec 2026
 02:10:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com> <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com> <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
In-Reply-To: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 14:10:50 +0400
X-Gm-Features: Aa3M54qclheJgG9-Dt0P2ba8sukzopI1T1zaAk5cg5dlAI551v4EgmkAZ-PWf0M
Message-ID: <CAKTNdwGOCTWej3BOZ_Qgi+L3xWwdfRaY5QmxcfZm2NX0nN0tAA@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021100_567597_BCAAD1E2 
X-CRM114-Status: GOOD (  31.67  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMToxOOKAr1BNIENoYW95aSBDaGVuIDxjaGFveWkuY2hl
bkByb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4KPiBPbiAxMi8xNi8yMDI2IDQ6NTUgUE0sIENoYW95
aSBDaGVuIHdyb3RlOgo+ID4gT24gMTIvMTYvMjAyNiA0OjQxIFBNLCBBbGV4ZXkgQ2hhcmtvdiB3
cm90ZToKPiA+PiBPbiBXZWQsIERlYyAxNiwgMjAyNiBhdCAxMjozMuKAr1BNIENoYW95aSBDaGVu
IDxjaGFveWkuY2hlbkByb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4gPj4+Cj4gPj4+IEhpIEFsZXhl
eSwKPiA+Pj4KPiA+Pj4gT24gMTIvMTYvMjAyNiA0OjI0IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90
ZToKPiA+Pj4+IEhpIENoYW95aSwKPiA+Pj4+Cj4gPj4+PiBPbiBUdWUsIERlYyAxNSwgMjAyNiBh
dCAzOjQ04oCvUE0gQ2hhb3lpIENoZW4gPGtlcm5lbEBhaXJreWkuY29tPiB3cm90ZToKPiA+Pj4+
Pgo+ID4+Pj4+IEZyb206IENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkByb2NrLWNoaXBzLmNvbT4K
PiA+Pj4+Pgo+ID4+Pj4+IEhETUkgYW5kIERQIGdlbmVyYWxseSByZXF1aXJlIGFuIGFjY3VyYXRl
IHBpeGVsIGNsb2NrLCBvdGhlcndpc2UgaXQKPiA+Pj4+PiBtYXkgY2F1c2UgZGlzcGxheSBnbGl0
Y2hlcy4KPiA+Pj4+Pgo+ID4+Pj4+IExldCdzIGNoZWNrIGl0IGluIHZvcDJfY3J0Y19hdG9taWNf
Y2hlY2soKS4KPiA+Pj4+Pgo+ID4+Pj4+IFNpZ25lZC1vZmYtYnk6IENoYW95aSBDaGVuIDxjaGFv
eWkuY2hlbkByb2NrLWNoaXBzLmNvbT4KPiA+Pj4+PiAtLS0KPiA+Pj4+PiAgZHJpdmVycy9ncHUv
ZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMgfCAyOSArKysrKysrKysrKysrKysrKysr
KysrKysrKysrCj4gPj4+Pj4gIDEgZmlsZSBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspCj4gPj4+
Pj4KPiA+Pj4+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlw
X2RybV92b3AyLmMgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIu
Ywo+ID4+Pj4+IGluZGV4IDc2ZDE1MWI4YmM1Mi4uMTZjMGU0YWUyNGQxIDEwMDY0NAo+ID4+Pj4+
IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4gPj4+
Pj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPiA+
Pj4+PiBAQCAtMjA1Myw2ICsyMDUzLDMxIEBAIHN0YXRpYyBpbnQgdm9wMl9jcnRjX2F0b21pY19j
aGVja19nYW1tYShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwKPiA+Pj4+PiAgICAgICAgIHJl
dHVybiAwOwo+ID4+Pj4+ICB9Cj4gPj4+Pj4KPiA+Pj4+PiArc3RhdGljIGludCB2b3AyX2NydGNf
YXRvbWljX2NoZWNrX2RjbGsoc3RydWN0IHZvcDJfdmlkZW9fcG9ydCAqdnAsCj4gPj4+Pj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0YyAqY3J0
YywKPiA+Pj4+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0
IGRybV9hdG9taWNfY29tbWl0ICpzdGF0ZSwKPiA+Pj4+PiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgc3RydWN0IGRybV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKQo+ID4+
Pj4+ICt7Cj4gPj4+Pj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAqdmNzdGF0
ZSA9IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4gPj4+Pj4gKyAgICAgICB1
bnNpZ25lZCBsb25nIHJlcXVlc3RfcmF0ZSwgcm91bmRfcmF0ZTsKPiA+Pj4+PiArCj4gPj4+Pj4g
KyAgICAgICBpZiAoY3J0Y19zdGF0ZS0+YWN0aXZlICYmCj4gPj4+Pj4gKyAgICAgICAgICAgZHJt
X2F0b21pY19jcnRjX25lZWRzX21vZGVzZXQoY3J0Y19zdGF0ZSkgJiYKPiA+Pj4+PiArICAgICAg
ICAgICAodmNzdGF0ZS0+b3V0cHV0X3R5cGUgPT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBIHx8
Cj4gPj4+Pj4gKyAgICAgICAgICAgIHZjc3RhdGUtPm91dHB1dF90eXBlID09IERSTV9NT0RFX0NP
Tk5FQ1RPUl9EaXNwbGF5UG9ydCkpIHsKPiA+Pj4+PiArICAgICAgICAgICAgICAgcmVxdWVzdF9y
YXRlID0gY3J0Y19zdGF0ZS0+bW9kZS5jbG9jazsKPiA+Pj4+PiArICAgICAgICAgICAgICAgcm91
bmRfcmF0ZSA9IGNsa19yb3VuZF9yYXRlKHZwLT5kY2xrLCByZXF1ZXN0X3JhdGUgKiAxMDAwKSAv
IDEwMDA7Cj4gPj4+Pj4gKyAgICAgICAgICAgICAgIGlmIChyb3VuZF9yYXRlICE9IHJlcXVlc3Rf
cmF0ZSkgewo+ID4+Pj4KPiA+Pj4+IFRoaXMgbG9va3Mgb3Zlcmx5IHN0cmljdC4gSSdtIHByZXR0
eSBzdXJlIHRoZSBWRVNBIHNwZWMgYWxsb3dzIGZvciBhCj4gPj4+PiB+MC41JSB0b2xlcmFuY2Ug
YXJvdW5kIHRoZSByZXF1ZXN0ZWQgcmF0ZSwgc28gdGhpcyBjaGVjayB3aWxsIGZhaWwgb24KPiA+
Pj4+IHBlcmZlY3RseSB3b3JrYWJsZSBwaXhlbCBjbG9ja3MgZm9yIHdlaXJkIGRpc3BsYXkgbW9k
ZXMgKGkuZS4gbm90IDU5NCwKPiA+Pj4+IG5vdCAxMTg4IGJ1dCBzb21lIG9ic2N1cmUgbm9uLXJv
dW5kIHJhdGUgLSBJJ3ZlIHJ1biBpbnRvIGEgbG90IG9mCj4gPj4+PiB0aG9zZSB3aGVuIHNhbXBs
aW5nIGEgZG96ZW4gb2YgZGlmZmVyZW50IG1vbml0b3JzIG15IGNvbGxlYWd1ZXMgaGFkCj4gPj4+
PiBhY2Nlc3MgdG8pLgo+ID4+Pj4KPiA+Pj4+IFNob3VsZCB0aGUgY2hlY2sgYmUgb24gYSByYW5n
ZSBhcm91bmQgdGhlIHJlcXVlc3RlZCByYXRlIGluc3RlYWQ/IEluCj4gPj4+PiBteSB0ZXN0aW5n
LCB1cCB0byB+MC4yJSBkZXZpYXRpb24gd29ya2VkIGZpbmUsIGJ1dCBub3QgbmVjZXNzYXJpbHkK
PiA+Pj4+IDAuNSUuIFRoaXMgaXMgaW1wb3J0YW50IGJlY2F1c2Ugd2Ugb25seSB1c2UgYSB0YWJs
ZSBsb29rdXAgZm9yIFBMTAo+ID4+Pj4gcmF0ZXMgaW4gTGludXgsIGxhY2tpbmcgdGhlIGF1dG9t
YXRpYyBwYXJhbWV0ZXIgY2FsY3VsYXRpb24gdGhhdCB0aGUKPiA+Pj4+IHZlbmRvciBrZXJuZWwg
YW5kIFUtQm9vdCB1c2UuIFdlIGNhbm5vdCByZWFsaXN0aWNhbGx5IGFudGljaXBhdGUgdGhlCj4g
Pj4+PiBwYXJhbWV0ZXJzIGZvciBldmVyeSBzaW5nbGUgb2JzY3VyZSBkY2xrIHJhdGUgdGhhdCBl
dmVyeSBkaXNwbGF5Cj4gPj4+PiB2ZW5kb3IgZGVjaWRlZCB0byBpbmNsdWRlIGluIHRoZWlyIEVE
SUQuCj4gPj4+Pgo+ID4+Pgo+ID4+PiBZZXMsIHRoZSBjdXJyZW50IGltcGxlbWVudGF0aW9uIGlz
IHN0aWxsIHF1aXRlIHJvdWdoLiBUaGUgbWFpbiByZWFzb24KPiA+Pj4gSSBkaWQgdGhpcyBpcyB0
aGF0IHRoZSBIRE1JIFBMTCBjYW4gYmFzaWNhbGx5IGdlbmVyYXRlIGFueSBmcmVxdWVuY2llcwo+
ID4+PiB3ZSB3YW50IC4gSSB3aWxsIHJlbGF4IHRoZSByZXF1aXJlbWVudHMgaW4gdGhlIG5leHQg
dmVyc2lvbi4KPiA+Pgo+ID4+IEhETUkgeWVzLCBidXQgRFAgbGVzcyBzbywgYXMgaXQgcmVsaWVz
IG9uIGEgc3lzdGVtIFBMTCBmb3IgaXRzIGRjbGsKPiA+PiBzb3VyY2luZy4gRnVydGhlcm1vcmUs
IG91ciBjdXJyZW50IGRlZmF1bHRzIGxlYXZlIHRoZSBkY2xrIHBhcmVudHMgYXQKPiA+PiBhIHNo
YXJlZCBzeXN0ZW0gUExMIHJhdGhlciB0aGFuIGEgZGVkaWNhdGVkIGZyYWN0aW9uYWwgUExMLCB3
aGljaAo+ID4+IGZ1cnRoZXIgY29tcGxpY2F0ZXMgdGhpbmdzIGZvciBEUC4gSW4gbXkgbG9jYWwg
RmxpcHBlciB0cmVlIEknbQo+ID4+IHJlcGFyZW50aW5nIFJLMzU3NiBWUDAvVlAxIGRjbGtzIG9u
dG8gVlBMTC4gVGhpcyBoYXMgYmVlbiB3b3JraW5nIGZpbmUKPiA+PiBmb3Igc29tZSBtb250aHMg
aW4gb3VyIHRlc3RpbmcsIHNvIEknbGwgcHJvYmFibHkgc2VuZCBwYXRjaGVzIGZvciB0aGF0Cj4g
Pj4gYWZ0ZXIgdGhlIG1lcmdlIHdpbmRvdyAodGhvdWdoIEkgY2FuJ3Qgdm91Y2ggZm9yIG90aGVy
IFNvQ3MpLgo+ID4+Cj4gPgo+ID4gV2hhdCBwYXRjaCBhcmUgeW91IHJlZmVycmluZyB0bz8gRG8g
eW91IG1lYW4gYWRkaW5nIHNvbWUgc3BlY2lhbAo+ID4gZnJlcXVlbmN5IHBvaW50cyB0byB0aGUg
UExMIHRhYmxlPwoKUmVwYXJlbnRpbmcgZGNsayBvbnRvIFZQTEwsIGFsbG93aW5nIGRjbGsgdG8g
c2V0IHBhcmVudCByYXRlLCBhbmQKYWRkaW5nIGV4dHJhIFBMTCB0YWJsZSBlbnRyaWVzIGZvciB0
aGUgZGlzcGxheSBtb2RlcyBJIHJhbiBpbnRvIHdoaWNoCndlcmUgbm90IGhhbmRsZWQgYnkgdGhl
IGV4aXN0aW5nIHRhYmxlLgoKPiA+PiBGb3IgSERNSSBJIHdvdWxkIGV4cGVjdCB0aGF0IHRoaXMg
Y2hlY2sgYWx3YXlzIHBhc3NlcyBhbnl3YXkgLSBkb2Vzbid0IGl0Pwo+ID4+Cj4gPgo+ID4gQmFz
aWNhbGx5IHllcy4gTW9yZSBnZW5lcmFsbHksIGl0IGRlcGVuZHMgb24gd2hldGhlciB0aGUgcGFy
ZW50IGNsb2NrIGNhbiBiZQo+ID4gYXNzaWduZWQgdG8gdGhlIEhETUkgUExMLgo+ID4KPgo+IEFu
ZCBuby4uIElmIHBpeGVsIGNsb2NrID4gNjAwTUh677yMdGhlIEhETUkgUExMIHdpbGwgYmUgdXNl
ZCBieSBGUkwsCj4gc28gaW4gdGhhdCBjYXNlIHdlIGhhdmUgdG8gdXNlIHRoZSBDUlUgbGlrZSBW
UExMLgoKUmlnaHQsIEkgYWxtb3N0IGZvcmdvdC4gQWx0aG91Z2ggaW4gbXkgZXhwZXJpZW5jZSBG
UkwgaGFzIGJlZW4gdmVyeQpmb3JnaXZpbmcgb2YgZGlzcGxheSBjbG9ja3M6IGZvciBhIHdoaWxl
IG15IG1vbml0b3Igd2FzIHJ1bm5pbmcgYXQKIjE2MEh6IiBvdmVyIEhETUkgZnJvbSBSSzM1NzYs
IHdoaWxlIGluIGZhY3QgdGhlIHBpeGVsIGNsb2NrIHByb3ZpZGVkCm9ubHkgMTI5SHouIFNhbWUg
bW9uaXRvciBvdmVyIERQIHJlZnVzZWQgdG8gZGlzcGxheSBhbnl0aGluZyBiYWNrCnRoZW4uCgpC
ZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yb2NrY2hpcAo=
