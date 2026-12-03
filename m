Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95923606A322
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 09:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qyp88ygC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=KOo5JNcE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6gFu1Wne4ySKygPevZPFabp+F23/KGiWu/FXn3Czy9g=; b=Qyp88ygCAzE1ANtopSHLgSQJCe
	1QHAVrihO8slCgPbomrMguhp43MU2H2MEXhYFeH9G5nksGIwjPNgNLrYzMhAOKzeDprTXco9ShClW
	HeEtRStKQcTHp5vWnOWnjwUAphxiLssrAKz6R5xlM+TLkrI5fWfEdK47ZQP5A9DH7lHkiOJHNqnIV
	JXO8lef7lMtsOHi5gGvFmu7l5S7Yvxj1utPCqEjB4LLGMlr2j1X5yDC6TF1eDSxsKaH4aCktlZ+V4
	e5+H5cw4UtMTWcYpSdWr8fSKApCvnL7XmcyDMx9Oy7hpimMKreZnX05VN9J8fXy7Nv7OPloLeWweY
	cIxJ7f8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2oy-0000000Dwvy-2GOQ;
	Thu, 03 Dec 2026 09:09:44 +0000
Received: from mout-p-102.mailbox.org ([80.241.56.152])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2ov-0000000Dwut-0LRU
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 09:09:43 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jg82k55S2zKnCL;
	Thu, 03 Dec 2026 10:09:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796288974; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VmcSP2CP0Gyw8YOpqG74VnAMcyM5bXTG/WJjyrIh/lQ=;
	b=KOo5JNcE7dT2SSNHPEnBSNan7hz6o0Ue8yMT4UELjkWMcs0V9bL1rMGKwdz7iBBugJqrmI
	oRWjGV7dZ7tfvauAHoZ7F/HxX3tvl0qj5cdmH539hd7fWHLK0FyeAhUdJTR0hM2ajQWBNe
	HTAlSF6QeLkM5Yi+jlmsLWzJ2wtrKUExhSz4sPmD+JZoTt+Xmzbl0pMbub78A9BJdtQrRr
	npdo/fVCPHv3PaHwbxQuIN1q59lQJlFwfjjSLE7lqHVhiltbYVCLpiKyt9Wx/9Nm+o/HN6
	D63QLeKAX3Mj+m6U5IwplB9jDcagWpH0hPn/6Jax3vxAzsLV+/g6rGd5mND8sg==
Message-ID: <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
From: Philipp Stanner <phasta@mailbox.org>
To: Gyeyoung Baek <gye976@gmail.com>, Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Heiko Stuebner	 <heiko@sntech.de>, David Airlie <airlied@gmail.com>, Simona
 Vetter	 <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, Philipp
 Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>
Date: Thu, 03 Dec 2026 10:09:31 +0100
In-Reply-To: <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
References: <20261202100555.3122236-1-gye976@gmail.com>
	 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
	 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
	 <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: c44bb118151934b02b0
X-MBO-RS-META: bde373gwpeoi3mh6bjbyet3cddb8y19d
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_010941_276550_FC55796F 
X-CRM114-Status: GOOD (  20.87  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: phasta@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K0NjIENocmlzdGlhbgoKT24gVGh1LCAyMDI2LTEyLTAzIGF0IDEzOjEyICswOTAwLCBHeWV5b3Vu
ZyBCYWVrIHdyb3RlOgo+ID4gPiBJbiBnZW5lcmFsLCB0aGUgcHJvYmxlbSB3aXRoIHdoeSBhIHNp
bmdsZSBlbnRpdHkgZG9lcyBub3Qgd29yayByZWFsbHkgaXMKPiA+ID4gdGhhdCBkcm1fc2NoZWRf
ZW50aXR5X3NlbGVjdF9ycSgpIGhhcyB0aGlzIGFydGlmaWNpYWwgY291cGxpbmcKPiA+ID4gcHJl
dmVudGluZyBydW4gcXVldWUgLyBzY2hlZHVsZXIgY2hhbmdlcyB3aGlsZSB0aGVyZSBhcmUgcXVl
dWVkIG9yCj4gPiA+IGFjdGl2ZSBqb2JzIGluIHRoZSBlbnRpdHkuIEluIHRoZSBpZGVhbCB3b3Js
ZCBpdCBzaG91bGQgd29yay4KPiA+IAo+ID4gU2NyYXRjaCB0aGlzLCBJIGdvdCBjb25mdXNlZCBk
dWUgY29udGV4dCBzd2l0Y2hpbmcuIE9uZSBlbnRpdHkgc2hvdWxkbid0Cj4gPiBleGVjdXRlIGlu
IHBhcmFsbGVsIHRvIGl0c2VsZiBpcyBmdW5kYW1lbnRhbC4KPiAKPiBZZXMuIFNvIGFuIGVudGl0
eSBhbG9uZSBjYW4ndCBydW4gam9icyB0aGF0IGRvbid0IGRlcGVuZCBvbiBlYWNoIG90aGVyCj4g
Y29uY3VycmVudGx5IG9uIHRoZSBjb3JlcyBvZiBoYXJkd2FyZSBsaWtlIHJvY2tldC4KPiAKPiBJ
IHRoaW5rIGRybV9zY2hlZCBuZWVkcyBhIG5ldyBxdWV1ZSBvYmplY3QsIHNlcGFyYXRlIGZyb20g
dGhlIGVudGl0eSwKPiB0aGF0IG9yZGVycyBqb2JzIG9ubHkgYnkgdGhlaXIgZGVwZW5kZW5jaWVz
Ogo+IAo+IC0gQW4gZW50aXR5IG9yZGVycyBpdHMgam9icyBpbiB0d28gd2F5czoKPiDCoCAxLiB0
aGUgZGVwZW5kZW5jeSBmZW5jZXMgb2YgZWFjaCBqb2IKPiDCoCAyLiB0aGUgb3JkZXIgaW4gd2hp
Y2ggdGhlIGpvYnMgd2VyZSBxdWV1ZWQKCkkgZG9uJ3QgdGhpbmsgdGhhdCdzIGEgZm9ybWFsbHkg
Y29ycmVjdCBkZXNjcmlwdGlvbi4gam9icyB3aXRoaW4gYW4KZW50aXR5IGFyZSBhbHdheXMgb3Jk
ZXJlZCBhcyBGSUZPLCBoZW5jZSBwb2ludCAyIGZyb20geW91ciBsaXN0LgoKRGVwZW5kZW5jeSBm
ZW5jZXMgbWVyZWx5IGRldGVybWluZSB3aGljaCBlbnRpdHkgaXMgcnVubmFibGUuCgo+IAo+IC0g
VGhlIHByb2JsZW0gaXMgMi4gQmVjYXVzZSBvZiBpdCwgYSBqb2Igd2FpdHMgZm9yIHRoZSBqb2Ig
cXVldWVkIGJlZm9yZQo+IMKgIGl0IGV2ZW4gd2l0aG91dCBhIGRlcGVuZGVuY3ksIHNvIHJvY2tl
dCBoYWQgdG8gd29yayBhcm91bmQgaXQgd2l0aCBvbmUKPiDCoCBlbnRpdHkgcGVyIGNvcmUuCgpD
YW4geW91IGVsYWJvcmF0ZSBhIGJpdCBtb3JlIGhvdyB5b3VyIGhhcmR3YXJlIHdvcmtzLiBTbyB3
aGF0IG90aGVyCmRyaXZlcnMgY2FsbCB0aGVpciByaW5nLCBmb3IgeW91IGNvbnNpc3RzIG9mIG11
bHRpcGxlIGNvcmVzLCBhbmQgZWFjaApjb3JlIGNhbiBwcm9jZXNzIDEgam9iIGluIHBhcmFsbGVs
PwoKSWYgbXkgZGVzY3JpcHRpb24gYWJvdmUgaXMgY29ycmVjdCwgdGhlbiBpdCB3b3VsZCBzZWVt
IHRoYXQgaGF2aW5nIG9uZQplbnRpdHkgcGVyIGNvcmUgaXMgdGhlIHJpZ2h0IHRoaW5nIHRvIGRv
LiBPciBkbyB0aGV5IHRoZW4gbm90IG1hdGNoIHRoZQp1c2VyKHNwYWNlKSBxdWV1ZXM/Cgo+IC0g
MSBjYW4gZXhwcmVzcyAyOiBpZiBlYWNoIGpvYiBkZXBlbmRzIG9uIHRoZSBwcmV2aW91cyBvbmUs
IHdlIGdldCAyLgo+IMKgIFNvIGFuIGludGVyZmFjZSB0aGF0IG9yZGVycyBqb2JzIGJ5IDEgYWxv
bmUgaXMgdGhlIG1vcmUgZ2VuZXJhbCBvbmUuCj4gCj4gSSBhbHNvIHRoaW5rIGRybV9zY2hlZCBz
aG91bGQgcHJvdmlkZSB0aGlzLCBhcyBvdGhlciBtdWx0aS1jb3JlCj4gYWNjZWxlcmF0b3JzIG5l
ZWQgdGhlIHNhbWUgKGUuZy4gdGhlIHRoYW1lcyBkcml2ZXIpLiBJIG9ubHkgZGlkIGl0IGluCj4g
cm9ja2V0IHRvIHN0YXJ0IHNtYWxsLgo+IAo+IFBsZWFzZSBsZXQgbWUga25vdyBpZiBJIGdvdCBh
bnl0aGluZyB3cm9uZyBzbyBmYXIuIE90aGVyd2lzZSBJJ2xsIHNlbmQKPiBhbiBSRkMuCgpkcm1f
c2NoZWQgaXMgdW5mb3J0dW5hdGVseSBub3QgYSB2ZXJ5IHN0YWJsZSBjb2RlIGJhc2UsIHNvIGlm
IHdlIGNhbgphdm9pZCBhIGJpZyByZXdvcmsgY29tcGxldGVseSByZS1jb25jZXB0dWFsaXppbmcg
dGhlIGNvbmNlcHQgb2YgYW4KZW50aXR5LCB0aGF0IHdvdWxkIGJlIGtpbmQgb2YgbmljZSA6KAoK
ClRoeApQaGlsaXBwCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJvY2tjaGlwCg==
