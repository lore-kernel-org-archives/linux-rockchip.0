Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E3606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 11:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WpSxDJpd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=oOzy477P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hKH/I2OiriTwtbANSKGUEPExCZzys9r+C8zWCBRrqFA=; b=WpSxDJpdm+U2eZdfRPfGrVefyY
	O2sy5vqgOmvICjB363KVmtgOOEsGwkqrrRHHLoYyOJydXtyJMVeDYAvp2hcBru+S82drjsaD2dft0
	1icIAChW/fdV/e1/TUgxRcU8f5ZB8bF534oAo0l/fOosz1BPpYq8/X2z1X0LBQhHNUXDKrqKxng82
	0tzzIoCAyCwttyvaW1mheKawieWDZnpJPVrtExIO9FBMFZk0FXdUQSzsKvP4r1PRdt9syAJB304Pj
	pbnUvHGDnWyMvegdD/mAkJOOm7pO8h0fBoCM/HHqllGH8q9p90lsSDozXpMvDexu07oPvNfTL0hpi
	zJm5V60g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM6V-00000007bmm-11Qg;
	Tue, 01 Dec 2026 11:32:59 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM6T-00000007bla-07ke
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 11:32:58 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c521de65d01so228067766b.1
        for <linux-rockchip@lists.infradead.org>; Tue, 01 Dec 2026 03:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124775; cv=none;
        d=google.com; s=arc-20260327;
        b=aC3Bz+YVwYGcbnpATdwBr39mHv6QzrqRuKAHqJ8W+Y9PybAu2qoqyuTa01DA+RFxLb
         OTK1vuf1XKJLDh7EPv4scxBxGnDVxIwq7QXQR6QE3rPnOulYNINnrUp/rxO5xnosD5cV
         p1yQKjA/s2xxxcIx/aVhmrM7+W/hwqQKjOSii/ej+O0OVmPUIeSKQ0H8Rdf19/a3mpLQ
         tb+rubGKeY1sdJKeh3D2uAPu93vIJke6Ahf+GNmYPgGZBN4g03ox6aqSI2o9FKXNpksa
         Q8X8bWBh28PD9WxA+7ZO15DyTm5sX7C21Y6AgqU40RSkIOaOQM2oGsBQHR8OWddIz2b3
         HgmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        fh=86VaDrtR4h5biKaG3v5wH4wUQBIwGh1Mp09wveArWsA=;
        b=CsuY/w6f5DYhggadrXqAhxKL3yxe5KMJ6HT46RbA+etZYgEjC0RQ7xbXMmK5E0IKYp
         kIQnw0nDKei2JlMdH7yPOt6nEZQIWqezxF7CNK32p2aWnhifgDoBFmMXcIgLMyiilX1X
         YCZB5Va9g7gMgJ4upQU1wsH5zIjYUjmFvd26X0SGgmceJmCctRxgwCwjSJOpbhdx60rs
         ooKDgwPpwKBCwssiniS1Xs6jzvAxnVXlmmWhWDxnTHQ6VOQa3B5b2rgkqNB0AP6CiP4G
         FVd4mmniXHD6KzC3n7GSMwcZW8kamOyhvbRf3aGNdFg/59B4Egi3oiJ5ce1XN+sa4FVU
         8iGQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796124775; x=1796729575; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        b=oOzy477PknBNNYnbvBoaaEKOzodjjMJwkePHC0swj1MdJRGBJadClqWoPaRwY+Wtck
         Z23u1KbzeMrvTdMiC8UCa+cgWoCtzlDzso7kjpQzd3AMKw3LwBHjjMWz0C1XFJ33T9HS
         SMTlHSpg1Z4c7OQeVyr0L2j/PzZy/upRF/V8oAnXNb/xg4OBJo2FTD+9wVdS9HTiE7ew
         OJZ0Mo6wWt71wPTeZ+4rq7CNjKpfYkqDz2fnQWqcloFhtgGxJ6cQmpTcQ+hNlKXuEDop
         0sH3R0xBCETR0vrVOndVQ2/ihWJWqL/locTxni8CAw88KWja7jndjLeG/ZnioOF3fQvQ
         LskQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124775; x=1796729575;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        b=d+oUt9UvQS7j6RRl2LH5EM+/bTpXRk89u5bvYcfAQrlzvTekYkYW6IgaWBFzjlSuCh
         FFBqR03kes16UZK4Ol5R6VNLz58zTFmvjr3kOk9lMPXX4IHb90YjJcYF/Dtv4v00ic4B
         pDo9tAXLvMXgAGfVzrR+ZnLni9cqQBG6CRFf0/psDzNbf7FwlzA1oMJM66CIOqJ+n3+o
         /KRhBxJDe46iugz0j8q1d7cxlodI1NMA8nBzJUETSMUkcodMilC0pRWfZvpn1xknj068
         HCczBBCcgLPLZJmBYylImytTiSUcozEDXdHhAbsk4/03zLuGlEcMH13PfVi3ZHcpXGl0
         gHqg==
X-Forwarded-Encrypted: i=1; AL+hErE3k60piwe9jMr+Up3HeHCTcN8GxImIodhz09MVHtzrTXEGQkcGjwiq2kYvGIVWq7jX9A/ornlecTzlS7e8iw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9rvWd7YmT04yXgf1bz8UW1dUak6DaB4weKPtCPngzvR010+XDJ
	RtIYKgrqr3AdOwf9GJ/82LFMuvtP/Wbe13u3z866GHX0J8ufo6S5CCA79+856H7MGf6d1h9GLe9
	z1RiURI2La4csVlU2sLihFmb6yLeLxgO3WPzoMg+qkvvzPBonynpW0i+RTw==
X-Gm-Gg: AZFdTZf4425rh5E46RMPNPL7+54oKqAsv0yX098QP2X05YEdan4WGqN2sPzBD5cc32v
	EABKB/5JalHdqk0eBZuhOYU1bqLd0gKuMCQi9AdA46QKJcPpINI2D49m/jQYXVcAZcyNLkhnPDJ
	EVr2axwpJ90X68M66qBWZimUs6MixJFDAgbsI29yQ4wtnDGVAYxYA8Wg//FPihKxN+CdsOYTY2x
	sJ2lusuOKZgEgoOzRKg9Xw8x2xSHrlTZ2uNSOn3f1W8kfKFKtb/67W9tF8aDjfziK2PCrJnlYL5
	Hm/pEpWcq1eAH4kwrIQDnJBFVKy5M2mvszY0NXeqCJpAFsRJuyUjvTHU++S3zgJdqjye9/2nSa4
	8tW6muRRfzr2hCmiR8uOPQbdTZSH7pLsW5RETNQZo0dp1eWJPHE6M2aRwGHtZDRE0/aOGAw==
X-Received: by 2002:a17:907:e98a:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c519ab1d4ccmr1628609266b.47.1796124774716; Tue, 01 Dec 2026
 03:32:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121-orange-pi-5-sdcard-v1-1-e431e7c46ba0@mainlining.org> <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de>
In-Reply-To: <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 15:32:37 +0400
X-Gm-Features: Aa3M54oPQVkuJYaxNqJ_mW1QW-zLU4AbaAukvoMuv9ws_a-vfI9uFKbQU1c_OYo
Message-ID: <CAKTNdwH_QMdQAhMQpyAOuyJjsdSHMO44-82faSNAvPOv5y=hdA@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Dang Huynh <dang.huynh@mainlining.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033257_100171_2A8ABACC 
X-CRM114-Status: GOOD (  24.52  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMTo1NuKAr1BNIFF1ZW50aW4gU2NodWx6IDxxdWVudGlu
LnNjaHVsekBjaGVycnkuZGU+IHdyb3RlOgo+Cj4gSGkgRGFuZywKPgo+IE9uIDExLzIxLzI2IDg6
MDMgQU0sIERhbmcgSHV5bmggd3JvdGU6Cj4gPiBDRCBHUElPIGlzIGN1cnJlbnRseSBub3QgZGVm
aW5lZCBpbiBPcmFuZ2UgUGkgNSwgdGhpcyBicmVha3MKPiA+IFNEIGNhcmQgaG90cGx1Z2dpbmcu
Cj4KPiBUaGF0J3Mgbm90IHRoZSBpc3N1ZS4gVGhlIGlzc3VlIGlzIHRoYXQgdGhlIGNhcmQgZGV0
ZWN0IHNpZ25hbCBpcyBtdXhlZAo+IGluIHRoZSBTRE1NQ19ERVQgZnVuY3Rpb24gKGMuZi4gc2Rt
bWNfZGV0IGluIHJrMzU4OC1iYXNlLmR0c2kpIGFuZCB0aGF0Cj4gcmVsaWVzIG9uIHRoZSBTRE1N
QyBjb250cm9sbGVyIGJlaW5nIHBvd2VyZWQgb24gdG8gZGV0ZWN0IHN1Y2ggYW4gZXZlbnQuCj4g
VGhpcyBjYW5ub3Qgd29yayB3aGVuIHRoZSBjb250cm9sbGVyIGlzIGluIHJ1bnRpbWUgc3VzcGVu
ZCwgc28gd2UgaGF2ZSBhCj4gY2hpY2tlbiBhbmQgdGhlIGVnZyBwcm9ibGVtLiBUaGUgY2FyZCBk
ZXRlY3Qgc2hvdWxkIHJlc3VtZSB0aGUKPiBjb250cm9sbGVyLCBidXQgaXQgY2FuIG9ubHkgd29y
ayB3aGVuIHRoZSBjb250cm9sbGVyIGlzIHJ1bm5pbmcuIEhlbmNlCj4gd2h5IHdlIG5vdyBnbyBm
b3IgdGhlIGdwaW8gZnVuY3Rpb24gKHZpYSBjZC1ncGlvcykgaW5zdGVhZC4gU2VlCj4gYzdhOTU0
OWNlNDZlICgiYXJtNjQ6IGR0czogcm9ja2NoaXA6IFN3aXRjaCBtaWNyb1NEIGNhcmQgZGV0ZWN0
IHRvIGdwaW8KPiBvbiBSYWR4YSBST0NLIDUgSVRYLzVDIikgZm9yIGFuIGV4YW1wbGUuPiA+IFRo
ZSBTRE1NQ19ERVRfTCBwaW4gaXMKPiBjb25uZWN0ZWQgdG8gR1BJTzBfQTQgb24gYm90aCBPUGkg
NVswXSwKCkZXSVcsIEkndmUgZG9uZSBzb21lIHRlc3Rpbmcgb24gUkszNTc2LCB3aGljaCBJIGJl
bGlldmUgdXNlcyB0aGUgc2FtZQpJUCBibG9jayBmb3IgdGhlIFNETU1DIGNvbnRyb2xsZXIuIExv
bmcgc3Rvcnkgc2hvcnQ6CgotIE5hdGl2ZSBjYXJkIGRldGVjdGlvbiB2aWEgdGhlIGNvbnRyb2xs
ZXIgaXRzZWxmIHdvcmtzIG9ubHkgYXMgbG9uZwphcyB0aGUgUERfU0RHTUFDIHBvd2VyIGRvbWFp
biBpcyBvbiAob24gUkszNTc2IGVpdGhlciBvZiB0aGUgdHdvIEdNQUNzCmtlZXAgaXQgb24sIHNv
IGl0IG9ubHkgY2FuIGdvIG9mZiBpZiBib3RoIG9mIHRoZW0gYXJlIGRpc2FibGVkIGFuZCB0aGUK
U0RNTUMgY29udHJvbGxlciBpcyBydW50aW1lIHN1c3BlbmRlZCkKLSBUbyBoYXZlIHRoZSBjb250
cm9sbGVyIGVudW1lcmF0ZSB0aGUgY2FyZCBhZnRlciBkZXRlY3Rpb24sIEkgbmVlZGVkCnRvIGFk
ZCBgY2FyZC1kZXRlY3QtZGVsYXlgIG9mIDIwMG1zLCBpbiBsaW5lIHdpdGggd2hhdCBjZC1ncGlv
cyBkb2VzCm9uIExpbnV4LiBXaXRob3V0IGl0IHRoZSBkZXRlY3Rpb24gYml0IGlzIGxhdGNoZWQg
YnV0IHRoZSBjYXJkIGRvZXNuJ3QKc2hvdyB1cCBpbiB0aGUgc3lzdGVtCi0gSWYgdGhlIHBvd2Vy
IGRvbWFpbiBpcyBvZmYsIHRoZSBjb250cm9sbGVyIGRvZXNuJ3QgZ2V0IENEIGV2ZW50cywKYW5k
IGFmdGVyIFBEX1NER01BQyBpcyBwb3dlcmVkIGJhY2sgb24gaXRzIElOVE1BU0ssIENUUkwgYW5k
IFBXRU4gY29tZQpiYWNrIGFzIGFsbCB6ZXJvcwotIFRoZSBUUk0gc3BlY2lmaWVzIGFub3RoZXIg
Y2FyZCBkZXRlY3Rpb24gbWVjaGFuaXNtICgibWV0aG9kIDMiKSB2aWEKdGhlIGFsd2F5cy1vbiBQ
TVUxX0dSRiAoU0RfREVURUNUX0NPTi9TVFMvQ0xSL0NOVCBhdCAweDI2MDI2MTEw4oCTMHgxMWMs
CklSUSAyODIgaXJxX3NkbW1jX2RldGVjdG5fZ3JmKSwgYW5kIGl0IGxhdGNoZXMganVzdCBmaW5l
IHdoZW4gdGhlCmNvbnRyb2xsZXIgaXMgc3VzcGVuZGVkIHdpdGggaXRzIHBvd2VyIGRvbWFpbiBv
ZmYuIEJ1dCBmcmFua2x5IEkgZG9uJ3QKc2VlIGFueSBiZW5lZml0IGluIHVzaW5nIHRoaXMgbWV0
aG9kIG92ZXIgY2QtZ3Bpb3MsIGdpdmVuIHRoYXQgYXQKbGVhc3Qgb24gUkszNTc2IHRoZSBwaW4g
aW4gcXVlc3Rpb24gaXMgcGFydCBvZiB0aGUgR1BJTzAgZG9tYWluLCB3aGljaAppcyBhbHdheXMt
b24ganVzdCBhcyB3ZWxsLgoKU28gY2QtZ3Bpb3Mgd2l0aCBtYXRjaGluZyBwaW5jdHJsIHNvdW5k
cyBsaWtlIHRoZSByaWdodCB3YXkgdG8gZ28gZm9yCmFsbCBib2FyZHMuCgpCZXN0IHJlZ2FyZHMs
CkFsZXhleQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
b2NrY2hpcAo=
