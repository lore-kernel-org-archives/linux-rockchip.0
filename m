Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AA0606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 04:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CXfCMFAP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=hOWtRQDo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/z0QmEmhihSGltku3hCNbFEv8sjU/7mz3gbztXAR+hY=; b=CXfCMFAPYge6cu19Ns1R6bTkdz
	mUcHWGO11gZtIJXNnWYpNIJth/WKtrKYnCm3T1zorfEv0N4dX2rxIE3oiQ+M5+jyPFS2Huu/nWeqt
	EuLWtwGYKpFmODO/aT1c5j60eIXywAgY1IDckO9QYpSwvHLRXBpjD7tdSjeMyG2xqPLsyhnkKdC43
	MY0H25z95OZjZoAd5yvOq1UTbNvf8nwGfX6sNJ1j0hljD1XqZq1tAXo+rfcMPOPyXNle+5hO+4OKa
	rYM/sPJI5KbgGYZyjWQF6ZagzV++f61jYUnsyF7S800jeTsqPfgrk03VNd6Gy86J7nAJHvi/d21bi
	bdPNNFhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8Zk-00000005hdQ-40Hb;
	Sun, 20 Dec 2026 04:31:13 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8Zh-00000005hcj-0rKq
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 04:31:10 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c4d28f75d62so457966366b.0
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 20:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741067; cv=none;
        d=google.com; s=arc-20260327;
        b=LaElnyy+gwKPLju9n4XAOYN3YW0U7lg/hfioeekIQkDVMRlnHrQuSqDSlre3fWOEiF
         LHDVP5I3RbwUhMXIRLyECP7M8a5ZLh48czIVSZxTUSl0t3qq/ht35KQ9FL4jvFsMJDOO
         9yadlKUzslmcamI5Y1qNmipyJlTvYXT/Ny3KgugXSqqt0uuLFJl5IZCadlnjjjmgqdSd
         hzdHzYIZT02Pt7nYxIb/YE2o4zuTJpLg4ySkn5cjhjI1ByKl5hpxKqdR63LJyFz7QQhk
         LO3YIUmInf137PZQnyvF0SppghVLiPLAaVCqNqbilcvZoRIogTKiqKgcg/Y+7g17Oe72
         YILA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        fh=jhKb+Jhc/yfDVFj7ASq/yGoAgwBodRpiXXPHFE5eY+g=;
        b=M7pTQc/TEEZZWMAE3NctD/kfsdfjbvr0Yv06utloGafZx5Bb+oP9j9R0lj+F1kUpQS
         nvRUzZniqoUlM14vDTunGPicAeHstOO8OEKy27scT+guuFP1FrLDIgitrE/XE4pqouMJ
         GRKedGjP7EWx/SpsdSU6yvf2XF/MZDS7jJKksFCtmW0bnwswW6Wb+k7+skn/eFe4SXD0
         OSZYbdQB/BDXHALplRCqpKSYdw/NuoCH4hkvajMWkWRcizogzivnG9C4+PMallPuznFX
         k8OasAIsup3r2PHtpY558rwoBTz2fJ8Ye/hjgaQjosLwGHApR5HX/LY9TnLDiDv2EPOw
         s6tg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797741067; x=1798345867; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        b=hOWtRQDogIP1Qjgq2BEpl+Cj4Riy3TPz/+9w2Qzbed44LfQJRPr8lTgf4l9LPkliFf
         /zYUr3ofPYXryAKCnGHr6iMu7QNdjl+rgflqjVUqtEPlfMV1/qOAmn9HfVE8uI7nXRBq
         /zjhndF7GAI2mZtnmzN15tJDPWOISgOMiTm9FJpwdj+iqYytphsgpdpU0r1LZc6RQ08Y
         7m4sIkrBKv3lIUrkvbPTyVbVvUAZsgo7l5ZFUtu3GwtYSPB6ia34zF252i/ZwvxO/lv5
         mbshSuSfy3FeXs84Auy646UV3zLSyQ3WWfxIB7FmWrh8DZqZdghWxZLulsFVr4uOdrN9
         13Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741067; x=1798345867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cm/LxjMtNomm9kkNy+P7Qr6I8rH/yVMCXiw3e6guFs=;
        b=kErVp8PJr7+A4d3b83vTGy9573+hgEU7+XpqKRk1MXY3+kvPQBuD+1tgHP6kIuoSnc
         Mtf9DLULyY2i9RdqvdPwv0gxHwVGybOglicwdvwIIOf8N6c9YLgL2u9xt4EEY4BVYp+2
         iwhbk5Uw+DAd1fn5WyK6FNrDXlMAr78g6ZIUC/MGw+szOS9N77bl8giNnTy7WYy0Q0mF
         7R819TSKEWB8YICuqyhtwUx8ztglJbJelR0KBH6i7I/cUGnpKuZ+qJ3uessldJ2QmIMJ
         vR+gkqht9UxE5mGKqOtqRToDU4tBBRCbdwcyz9GnIA6wYq1jeiE6049/MuqbIY2WaK7W
         AOKw==
X-Forwarded-Encrypted: i=1; AL+hErEu8HJIZpDfF3I+khQgzTgs2rqzKulbgESezhOmBhdgoMqJGkvcP6EBjH5semG272cTS1RSWCVbujNWLkYApw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEIKpS8xKsgDQVAaqGPsshtyiDrcfHY1hny9aK8H3ufg2a9sWK2
	hXwRYrFefaMN9QPOoCIRBIGWDrM7hzfgpHMMfeN4khxlBy7g+WtzBsBvqrUIX5KKQDk37Xq5PK9
	EygqQrhViMkUdSs3ODUsL6/LqazyjDf63efYMIGyY3w==
X-Gm-Gg: AZFdTZekWAiWAJHPPkrH+fKszGO02KuYX7IxTAMg/oig9OnckJUww+8WYd4BglcHlJw
	O2wmVgksLi4g4JBAd+GTF4s4MnO0r9L3zmYagQibh8gJZYXzGAoZcRPedVdw7Q31p6CqsF7PGB+
	9bSeUT059escwlNpoa31JtAqvc8LJ450x2qTgrxqQ7IFIIGQiK5PSY77D/vKFc0p/VzR5nrX14N
	rJ3isYHy0w1j/JahP2w88KQpgzkERcnJe+8MR2PLVOwzQKhbUcfSXJksLPgRG7I4u2ze7vEPq2Y
	rFaXRsJ0GX/IJk7LwiSaBQwCyg1Fb5IxSr3Aq/SIiIC3Hkfef8VD3Ee2vvSIB2gl2TjxRALDMdj
	Nbegag0p2pR5LVCP5v/mPpR0ybRSrUAwiv+KR3iNRUKjhYdfemtGfpovHNx3NZMXrf35vycnZbp
	HzvZgaMd01dLq7
X-Received: by 2002:a17:907:3e1c:b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c599c70c8f0mr153216366b.41.1797741067264; Sat, 19 Dec 2026
 20:31:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:30:55 +0400
X-Gm-Features: Aa3M54o0SbpgqYCxJc5VRQQj9HyG5OIZFLRwc0bvrNk-mJaZ8UjsYhyEUZWKmXg
Message-ID: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_203109_258980_605A4D90 
X-CRM114-Status: GOOD (  14.23  )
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

SGkgQ2hhb3lpLAoKT24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMTE6MzPigK9BTSBDaGFveWkgQ2hl
biA8a2VybmVsQGFpcmt5aS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogQ2hhb3lpIENoZW4gPGNoYW95
aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+Cj4gTW92ZSB0aGUgSERNSSBQSFkgUExMIHBhcmVudCBz
ZWxlY3Rpb24gb3V0IG9mIHZvcDJfY3J0Y19hdG9taWNfZW5hYmxlKCkKPiBpbnRvIGEgaGVscGVy
IGZvciByZXVzZS4KPgo+IFNpZ25lZC1vZmYtYnk6IENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkBy
b2NrLWNoaXBzLmNvbT4KPiAtLS0KPiAgZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlw
X2RybV92b3AyLmMgfCA0NCArKysrKysrKysrKysrKysrKystLS0tLS0tLS0tCj4gIDEgZmlsZSBj
aGFuZ2VkLCAyOCBpbnNlcnRpb25zKCspLCAxNiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYyBiL2RyaXZlcnMv
Z3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4gaW5kZXggNzZkMTUxYjhiYzUy
Li5jN2U2ODk4MTcwN2QgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3Jv
Y2tjaGlwX2RybV92b3AyLmMKPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2No
aXBfZHJtX3ZvcDIuYwo+IEBAIC0xODE2LDYgKzE4MTYsMzMgQEAgc3RhdGljIGJvb2wgdm9wMl9o
ZG1pX3BoeV9wbGxfdXNhYmxlKHN0cnVjdCBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUsCj4gICAg
ICAgICByZXR1cm4gcmF0ZSAmJiByYXRlIDw9IEhETUlfMl8wX1RNRFNfQ0hBUl9SQVRFX01BWF9I
WjsKPiAgfQo+Cj4gK3N0YXRpYyBpbmxpbmUgc3RydWN0IGNsayAqdm9wMl9oZG1pX3BoeV9nZXRf
cGFyZW50KHN0cnVjdCB2b3AyICp2b3AyLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0YyAqY3J0YywKPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2F0b21p
Y19jb21taXQgKnN0YXRlLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSkKPiArewo+ICsg
ICAgICAgc3RydWN0IGNsayAqcGxsX2hkbWlwaHkgPSBOVUxMOwo+ICsgICAgICAgc3RydWN0IGRy
bV9lbmNvZGVyICplbmNvZGVyOwo+ICsKPiArICAgICAgIGRybV9mb3JfZWFjaF9lbmNvZGVyX21h
c2soZW5jb2RlciwgY3J0Yy0+ZGV2LCBjcnRjX3N0YXRlLT5lbmNvZGVyX21hc2spIHsKPiArICAg
ICAgICAgICAgICAgc3RydWN0IHJvY2tjaGlwX2VuY29kZXIgKnJrZW5jb2RlciA9IHRvX3JvY2tj
aGlwX2VuY29kZXIoZW5jb2Rlcik7Cj4gKwo+ICsgICAgICAgICAgICAgICBpZiAocmtlbmNvZGVy
LT5jcnRjX2VuZHBvaW50X2lkID09IFJPQ0tDSElQX1ZPUDJfRVBfSERNSTApCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgcGxsX2hkbWlwaHkgPSB2b3AyLT5wbGxfaGRtaXBoeTA7Cj4gKyAgICAg
ICAgICAgICAgIGVsc2UgaWYgKHJrZW5jb2Rlci0+Y3J0Y19lbmRwb2ludF9pZCA9PSBST0NLQ0hJ
UF9WT1AyX0VQX0hETUkxKQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHBsbF9oZG1pcGh5ID0g
dm9wMi0+cGxsX2hkbWlwaHkxOwo+ICsgICAgICAgICAgICAgICBlbHNlCj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgY29udGludWU7CgpJJ20gd29uZGVyaW5nIGlmIHRoaXMgY2xvY2sgc291cmNl
IGlzIGFsc28gYXBwbGljYWJsZSB0byBlRFA/CgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAg
bWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
