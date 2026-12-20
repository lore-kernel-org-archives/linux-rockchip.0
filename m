Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14507606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 04:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HCkeB+5d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NFhLiFER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fgTLmjRNLO8Ye2CkNITKvwvhacpEnw2rfP7AXxgn9BQ=; b=HCkeB+5d+PCPM4SitMm6XvLaPk
	YbEiP/kHpdKDluhHjWxHJH0xw8zeYLPsy81sEeM4Q9CXIdJtMmUZTn89l01/+Kmeba3g9/94mwrTU
	OwyvIyFXhgbWnBFrBVldaUPw6k6vsSsNDARUwS1Yh31Pq+yuVHQj0WnrhyhyqyDSVRHmaA4uxQw1M
	x3v+iwDuofkiIepHwIKNsId7MClfxTNH76Fp5BGclw/XoJwMPzcekxJJYLS3L6OjGok6GaXz+xDN9
	0pJ3fPyC10qe0WIadqweVCUMIXJ6W6Ox7sDv86ZZ+wLDfv6VuMyeeoVEMt7yp3om7fV11x2Yh202g
	ZN9UKUSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8mc-00000005hy5-0cSJ;
	Sun, 20 Dec 2026 04:44:30 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8mZ-00000005hxN-0o5f
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 04:44:28 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c5678b92ac1so473682266b.0
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 20:44:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741865; cv=none;
        d=google.com; s=arc-20260327;
        b=IQz4jmPwYYhqnBXcpUE4O1slgP3VtP4ypcUtcpO0PVesTPqa8jgdzEzM1gyM3gvvmR
         3lXAKYBlM4TZ34ebbSHC7WAmRi7yi6z77VfxEjhelIZM8XXOl2lOosyrwZfEOTzyAiqy
         UyuVIMQbGb7o7v6M+KzYCfjMr6DXOxZnnmkGWKbOKdAz+GNyUAN4Ni5Sm8wl/s/2R3tT
         TPJmBzDN6OvLUDaNgn2nK8aQ1pIonjrJnxhQIBs/cpNnRAKY8IyPr4Yvi9fxwDOqhDsr
         onM/MNo7Y9xnmEqDpWJOqPhNCEN5fItH8wXWjG8LdugBRPYTZNoiEZszk5WAWD3ZPGMD
         Ir/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        fh=FiH1n+NNhc1KH41SYwNm9Jcn3n6EiikGg7HN405cSPw=;
        b=QdKkxeK7vPTy8ZUfIWq6GDC/kwD+hkBS+Nz6igQPyY5Azd6nxpd9m4JO1FT+FpPJ4I
         ARW0va7ZX6wBcW1XUL/mID/uotxVVs2/2T4WdV7xr6+O2uH1n3zitJqTtAuEt6fHrzJe
         0seXrSNuXDliB19EefXsJQP+lxDlSNSUaFkcP6Oj4wK2+wjCjbsB/y5if1orxjt4wXBa
         jmHyneLwT0XVXlRKa8qv2YdkE06P6zyGPbX6mN/fE+wjDh7bMQVbOPrkvc4KSw/2ZWM9
         NekUSHiQdUyt/Dx91ghl4/SLjnA1XQ1o29nQHh5O/o+XrlPv8FKC7346uzxRVh+yLGH+
         b/Nw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797741865; x=1798346665; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        b=NFhLiFERnykq1AIAhSlGON9Dz/Af9S8xmmvz3pRZMjRewnFJ4eY3Ddz3/mNlwpaAac
         HEmTS1CTyI0uNs4o5/abg2C9VCke+ntW6SFTDbXo8XD7htOomO5h/mz07wH4VQaHdLsp
         cTp/MqvVKSFc2gjQkgFiDgQvZS++9AgqjQN87fjxheL7CmaBHkyXP6P6JHAdgCohq5Ai
         yF0TNIr5n5zsYj71nozzP/UjZMfXDFVewaAhKxpBJ1Hd+/Hrb4GSluIdI+SYZAwHPm6y
         wE5YEGWk0Bic5Mm2SzCLmNz5bTf7/mjC4jfz0VmeNqCmHS9ZyWyhbJ+Z4sIu9qsvL34Q
         LnDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741865; x=1798346665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        b=asXF4K2PYdv88jlQkcIhv8O9ujvxSsPeLlc1/hX35YTLB0txLcL1RQFKK0G0j5YnKo
         s2rD45UtVx3T7Gw/9HRaJ5FAkhxQipefpZT7LtJL+zUIGXENac6eWSV0WlDxxjmAJtQh
         dyDcqYoGIFeTWOseYUnBZQDipjV+HPdcey4KLfp8H6l7flrx3lwYiODYxNvQYTxfID6z
         mq4PNl1jc/pVlMXUbilSFSDp2EFf1uBSpR7t665cQ5+s0olBo7EAsTsXnVudbw1nPdrA
         gZCmz7xADPIRzORlk8PW6JBKWSYTTfCESPmnq83iJ8A80m58Z1B6YSo3Urg+v5YMLx2H
         ta/w==
X-Forwarded-Encrypted: i=1; AL+hErEMNYyxjQGvLHZL7RTCA1D2Enj5sDBszf+or/HLfd6PSd/W9aIoFAFmLYMY8uEbP16Nkq/TeN71G54Dg+Stnw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGAH5BeceizT/pU2/MIewLgm39Tap07s7eE6XSocVNWnd35tsWj
	GIzrNjmmJ6APCzEKppb4ox4tZBUV4R8UDqOzSzjpQEgfuJmG3tKkuMqmbY18IFJv9+3lKnMtARU
	SJIPBe7UEi34noAdCtp7MW1Ntz7Ug0KCh5ONW1SujDA==
X-Gm-Gg: AZFdTZeySSlqu+WPE2BIbzMpQgNhf+atcVKryVLSB3B0SUELjyhHH9toFG7l6HKdnSF
	Hrze7GOW5n3fK577i0mpMbSnGWe29lwAUlZuCicjWZpEjscHeUHC33AkBUEgtQ3oqO9rDEILYGH
	wyqsFhzUG3PPOvwTEznPoAGE1HQPfgqa0XUN1NHEp2Ys2Itq9Cro2w1yz5UC6VQT6/rTZ1DlF5Q
	fXRKy0C+VF96cAlifTb/DcNSw1xAHPZmnnYWyLFPIVJyOdlwkDXzMmU5mQlnAEkcr8fjzONHNi8
	tij5QehW5n79MUtmMwUYotEmpT8E+ajpoGRe5iCex8tjUPg98YJLKnM0vPTwiA7bPWc8XO7QqBH
	3lH+9i3sc9hap8c0nOKWoLkDsg5G32fAxL7J1411FU0ICqd+MqNLtJGrHx1zRbLEGvdbavT60pG
	IqXXgqLv9v3dIu
X-Received: by 2002:a17:907:e8e:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c599c725361mr177332166b.43.1797741865101; Sat, 19 Dec 2026
 20:44:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:44:13 +0400
X-Gm-Features: Aa3M54rinowF4g49XruMOBJ6P-cRWqhdqrp2Od4U56JbnsBgICNi2WmSxJyNheY
Message-ID: <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_204427_266847_D3748E71 
X-CRM114-Status: GOOD (  22.16  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2hhb3lpLAoKT24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMTE6MzTigK9BTSBDaGFveWkgQ2hl
biA8a2VybmVsQGFpcmt5aS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogQ2hhb3lpIENoZW4gPGNoYW95
aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+Cj4gSERNSSBhbmQgRFAgZ2VuZXJhbGx5IHJlcXVpcmUg
YW4gYWNjdXJhdGUgcGl4ZWwgY2xvY2ssIG90aGVyd2lzZSBpdAo+IG1heSBjYXVzZSBkaXNwbGF5
IGdsaXRjaGVzLgo+Cj4gTGV0J3MgY2hlY2sgaXQgaW4gdm9wMl9jcnRjX2F0b21pY19jaGVjaygp
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogQ2hhb3lpIENoZW4gPGNoYW95aS5jaGVuQHJvY2stY2hpcHMu
Y29tPgo+IC0tLQo+IENoYW5nZXMgaW4gdjI6Cj4gLSBSZWxheCB0aGUgZnJlcXVlbmN5IHRvbGVy
YW5jZSB0byAwLjUlKEFsZXhleSkuCj4gLSBUcnkgdG8gZ2V0IHJlYWwgZnJlcXVlbmN5IG9mIGRj
bGsoc2FzaGlrbykuCj4gLSBVc2UgZHJtX2RiZygpIGluc3RlYWQgb2YgZHJtX3dhcm4oKShzYXNo
aWtvKS4KPiAtLS0KPiAgZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3Ay
LmMgfCA1OSArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA1
OSBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2RybV92b3AyLmMgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBf
ZHJtX3ZvcDIuYwo+IGluZGV4IGM3ZTY4OTgxNzA3ZC4uNzUzODliMTkwYWY1IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPiBAQCAtMjA2NSw2
ICsyMDY1LDYxIEBAIHN0YXRpYyBpbnQgdm9wMl9jcnRjX2F0b21pY19jaGVja19nYW1tYShzdHJ1
Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwKPiAgICAgICAgIHJldHVybiAwOwo+ICB9Cj4KPiArc3Rh
dGljIGludCB2b3AyX2NydGNfYXRvbWljX2NoZWNrX2RjbGsoc3RydWN0IHZvcDJfdmlkZW9fcG9y
dCAqdnAsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGRy
bV9jcnRjICpjcnRjLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0
cnVjdCBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUsCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgc3RydWN0IGRybV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKQo+ICt7Cj4g
KyAgICAgICBzdHJ1Y3Qgdm9wMiAqdm9wMiA9IHZwLT52b3AyOwo+ICsgICAgICAgc3RydWN0IHJv
Y2tjaGlwX2NydGNfc3RhdGUgKnZjc3RhdGUgPSB0b19yb2NrY2hpcF9jcnRjX3N0YXRlKGNydGNf
c3RhdGUpOwo+ICsgICAgICAgc3RydWN0IGRybV9lbmNvZGVyICplbmNvZGVyOwo+ICsgICAgICAg
bG9uZyByZXF1ZXN0X3JhdGUgPSAwLCByb3VuZF9yYXRlOwo+ICsKPiArICAgICAgIGlmICghY3J0
Y19zdGF0ZS0+ZW5hYmxlIHx8ICFkcm1fYXRvbWljX2NydGNfbmVlZHNfbW9kZXNldChjcnRjX3N0
YXRlKSkKPiArICAgICAgICAgICAgICAgcmV0dXJuIDA7Cj4gKwo+ICsgICAgICAgaWYgKHZjc3Rh
dGUtPm91dHB1dF90eXBlICE9IERSTV9NT0RFX0NPTk5FQ1RPUl9IRE1JQSAmJgo+ICsgICAgICAg
ICAgIHZjc3RhdGUtPm91dHB1dF90eXBlICE9IERSTV9NT0RFX0NPTk5FQ1RPUl9EaXNwbGF5UG9y
dCkKPiArICAgICAgICAgICAgICAgcmV0dXJuIDA7CgpEb2VzIHRoZSBzYW1lIGxvZ2ljIGFwcGx5
IHRvIGVEUCwgdG9vLCBlc3BlY2lhbGx5IGdpdmVuIHRoYXQgaXQgY2FuCmRyaXZlIGEgcmVndWxh
ciBEUCBjb25uZWN0b3IgdmlhIGFuIG9uYm9hcmQgYWRhcHRlciwgYXMgSSBiZWxpZXZlIHNvbWUK
Q2hlcnJ5IGNhcnJpZXIgYm9hcmQgZG9lcz8KCj4gKyAgICAgICAvKgo+ICsgICAgICAgICogV2hl
biB0aGUgSERNSSBQTEwgaXMgYXZhaWxhYmxlLCB3ZSBhc3N1bWVkIHRoYXQgYW55IGZyZXF1ZW5j
aWVzIGNhbiBiZSBvYnRhaW5lZC4KPiArICAgICAgICAqIE90aGVyd2lzZSwgdXNlIHRoZSBzeXN0
ZW0gQ1JVIGFuZCBjaGVjayBpZiB0aGUgZnJlcXVlbmN5IGlzIGF2YWlsYWJsZS4KPiArICAgICAg
ICAqLwo+ICsgICAgICAgaWYgKHZvcDItPnBsbF9oZG1pcGh5MCB8fCB2b3AyLT5wbGxfaGRtaXBo
eTEpIHsKCkNhbiB3ZSBhbHNvIGNoZWNrIHRoZSBsaW5rIHR5cGUsIHNvIHRoYXQgdGhlIGxvZ2lj
IGRvZXNuJ3QgYnJlYWsgb25jZQpGUkwgaXMgaW50cm9kdWNlZCwgd2hpY2ggdXNlcyB0aGUgUEhZ
IFBMTCBmb3IgdGhlIGxpbmsgY2xvY2sgaW5zdGVhZApvZiB0aGUgcGl4ZWwgY2xvY2s/Cgo+ICsg
ICAgICAgICAgICAgICBzdHJ1Y3QgY2xrICpwbGxfaGRtaXBoeTsKPiArCj4gKyAgICAgICAgICAg
ICAgIHBsbF9oZG1pcGh5ID0gdm9wMl9oZG1pX3BoeV9nZXRfcGFyZW50KHZvcDIsIGNydGMsIHN0
YXRlLCBjcnRjX3N0YXRlKTsKPiArICAgICAgICAgICAgICAgaWYgKHBsbF9oZG1pcGh5KQo+ICsg
ICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAwOwo+ICsgICAgICAgfQo+ICsKPiArICAgICAg
IGRybV9mb3JfZWFjaF9lbmNvZGVyX21hc2soZW5jb2RlciwgY3J0Yy0+ZGV2LCBjcnRjX3N0YXRl
LT5lbmNvZGVyX21hc2spIHsKPiArICAgICAgICAgICAgICAgc3RydWN0IHJvY2tjaGlwX2VuY29k
ZXIgKnJrZW5jb2RlciA9IHRvX3JvY2tjaGlwX2VuY29kZXIoZW5jb2Rlcik7Cj4gKwo+ICsgICAg
ICAgICAgICAgICByZXF1ZXN0X3JhdGUgPSB2b3AyLT5vcHMtPmdldF9kY2xrX3JhdGUodnAsIHJr
ZW5jb2Rlci0+Y3J0Y19lbmRwb2ludF9pZCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNydGNfc3RhdGUpOwo+ICsgICAgICAgfQo+ICsK
PiArICAgICAgIGlmIChjcnRjX3N0YXRlLT5hZGp1c3RlZF9tb2RlLmZsYWdzICYgRFJNX01PREVf
RkxBR19EQkxDTEspCj4gKyAgICAgICAgICAgICAgIHJlcXVlc3RfcmF0ZSAqPSAyOwo+ICsKPiAr
ICAgICAgIGlmICghcmVxdWVzdF9yYXRlKQo+ICsgICAgICAgICAgICAgICByZXR1cm4gLUVJTlZB
TDsKPiArCj4gKyAgICAgICByb3VuZF9yYXRlID0gY2xrX3JvdW5kX3JhdGUodnAtPmRjbGssIHJl
cXVlc3RfcmF0ZSk7Cj4gKyAgICAgICBpZiAocm91bmRfcmF0ZSA8IDApCj4gKyAgICAgICAgICAg
ICAgIHJldHVybiAtRUlOVkFMOwo+ICsgICAgICAgaWYgKGFicyhyb3VuZF9yYXRlIC0gcmVxdWVz
dF9yYXRlKSA+IHJlcXVlc3RfcmF0ZSAvIDIwMCkgewoKQ2FuIHRoaXMgdHJ1bmNhdGluZyBkaXZp
c2lvbiBtaXNmaXJlIGZvciBhbnkgbm9uLXJvdW5kIHJhdGVzPyBJdCdzCnBlcmhhcHMgdW5saWtl
bHksIGJ1dCBzd2FwcGluZyB0aGUgZXhwcmVzc2lvbiBhcm91bmQgdG8gbWFrZSB0aGUgMjAwIGEK
bXVsdGlwbGllciBpbnN0ZWFkIG9mIGEgZGl2aXNvciBtaWdodCBiZSBnb29kIHJlZ2FyZGxlc3Ms
IGdpdmVuIHRoYXQKdGhpcyBvbmx5IHJ1bnMgb24gQUFyY2g2NCBhbmQgdGh1cyB3b24ndCBvdmVy
ZmxvdyB0aGUgbG9uZyB0eXBlLgoKQmVzdCByZWdhcmRzLApBbGV4ZXkKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcg
bGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
