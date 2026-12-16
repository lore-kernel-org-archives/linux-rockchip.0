Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBB9606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xiAEuizT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=MtPME94m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zstbrQjL7JuYk+PN6S53jFBaSprRHKqLOTr5yBr/Ans=; b=xiAEuizTYl9Z6h9FEf3zVNm9MG
	gS6nFWS1iDkGegyFvLQRTd6s8KC+N05ngGMG61r31xgTbZw7zImkHeGYLN5uYpTDUTMufFwj9qfCg
	EjBONVsWkvlGPUYawS7bqC5DoZhFSjuazrvCyj+CJUAysYMPOmpO550lVEhBSvFFY0orQejPNr5GU
	/i8CGLga2ckKbpZfeBWkCfISTq0lcNI93iWaIk+LPsQftqq5mHRMbTLePVwSAf/htSbxMbMPa7JNl
	rR3hn01VvswSaUMVToJ90goVVSe6YHkWbrkPHBqALLDL43xkygd8qDc1pwXMVOmZc4pACVaAU/JqJ
	pMzzhomg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkJm-0000000CweZ-2JpF;
	Wed, 16 Dec 2026 08:24:58 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkJj-0000000Cwdc-1fHg
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:24:56 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so602039a12.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409493; cv=none;
        d=google.com; s=arc-20260327;
        b=r6nBxCdz6riBIGlSbb7FCTrCX7jvEkR9WEtIwy0NtvQgOEBN0qHAXMfh+prMpmkfQP
         EDgZSmF7C/ujavBrCZPXOm/0P9f7L57g9CJhMgqwqmTI3ukGAfu7X9ApkZEwKzTXerrF
         Ivczc57QpAPkDFt3g7JJZdm7akTy0+1+nQDrZt9RLWlXImHL6bFBtbT2mshmtzODkQME
         hmMVoBHkQ6WIQfSBRrDKhwxJzV+KezD1/13tOKf+C3b4mfipK4y14A3/gmugZokHgOlE
         NXZtbToB90JtrcvdMW85fQ70hsKLgYArDYkd399N3VT7eW6GGP9SwSyozEHrZyU1FRK0
         xwzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        fh=rXwijQ7hdzdtoQSi/W6/WbbZTyp7qHymeSE64DmhdCo=;
        b=Ejl8UrBYhyEAKrG3TiQL7QqiiWMvWStFnTWQGcxMI+cBudlfEPGPHkxBvVUt9f3QGM
         Dk87cbgQyAr4xwCuu7JxPNE+9Tvl2Ty6dkKbk4rx97Kn3ZKDf0L1kpfatOPxMXdA9ZMA
         O+qKLYupdmo7tRjKi0h70ghocSdwk2eqb14MpYYRviMB2iH2xh7+vp4mld4NooS0o0o/
         mqVFUznL5peTZV2BBpgeyw2Trc6W/nYUSKladWpi5/hsd+lQ3D+sf2hSlcvUYYUHkZn0
         0CK2vdMNiVjR9/eAZb1GszNBtzcKxRuYm7Z4ehhx6bIB7Gkcr/JV04dGnQ7+Po3c5JRJ
         Jl/Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409493; x=1798014293; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        b=MtPME94mO/q4GbX26FyKI4KhvLDVBcIop/HdFTSicTynGM2ZOvoQXd5mfwQYELS9UV
         xyFlnDljsFl+Ua9gNqIViltQNoEP664SGsaXbuQd8DQnV+//U7Y5FR47yz9pWz1EWVoT
         /5mZ3YRaNttHS41Gxf3rKo8h9tiG/d3tTxkzM02p4/j79hmc2gu8b6D5PH2OaiDtQ1/L
         GckSRhOVlm9/244ijQkcVupO8ssw0Q6X9J9j1te8uEu+T54eRsW4ePse4v/qwmgMJ2aS
         to5u0I0hh0YnMyY0YWSe4qW2r70uWhgd1tbLf7BJeDVHX2+/1kSD+ELctdbY4OiTVBzk
         ianQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409493; x=1798014293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        b=fLkvTRbzMexBBuIRfi5qdhP6GrC5WldQhPYhSY1XhAKYu2j/rXIXA83zSt2tzQHLPM
         qASzhKPLKJJKWaY5g/jw8uPqHMmhWTs0IBJ+J9xgmE1quC61OT5EbGs277lQDkdoyBSN
         xdfF9mMMHM8hIqwWMM5ZQ06DlCL7VULKjYtMsRdidQubRStAmdknEGLKomHvw7CQcvAI
         GHwRr4iMCuWtnkFHfaaej7f5hdLdXX1UGJNuou8e2uYAOTp5jq9qbIMtZtDTG9Lnjuv2
         M5kXBhCN5pM3CF7wiq5tpzdOkxthrFkhaxLsZRS3wlzXSlc/7EmSTBFzJatmhQW1G0go
         2S1A==
X-Forwarded-Encrypted: i=1; AL+hErG8omnnyfyD8dho+3YVdzabPZC9fCgHJKqz32BWIDcb9EZz4wv6vkxUHXYRrghnaPcsq44zCX9ytlsYMOwzBQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGHG29z3bEBOPBe/q3V9uoaB//gf0TOe4HliLFzzgILqEslcnR6
	77rGSEAYsDI0ekJsqb3Bq0kBi2DDfvD5AXL3ZAYrHjTYnuZ1KZMBArsAPNPK7C7gPaO78zxXcpW
	fSct1WBchk6qY4lEYIb79V0mLfc3e0Vn/GkYiFS9sNw==
X-Gm-Gg: AZFdTZe5UoaoU/GSpSYelK+PGLmCu0YRhOT3fR1blSEDW/HtEKbF3YEnpwCxLq2doHz
	RYAKocePp3VctFeg7qX5kcWrltH2BrHRbgotAV162e1qzQgqFRKBvpbBig4EGDio20jl0ApJsvh
	n75wtUyTRJ6uDdOrF4XG3y717/vnNxNSXv5e5jj5dTtLExjpmsI8cUwjEDCn/TUIWT5yeGeU1Nj
	hBoqNsMNXyfz3rHg7g1wPbvjVg9NOCgp6YodSU2VrINVt3sxljsTEphkas+wRuoWzm9xPll3JtB
	Q0WYh/iQHTwdSLz4c8gOubJstvkz0wM4SsX89mQsOXEQ/OY6vp9MO+zG3UJNX3S6u6rMauZtMYp
	1esh71bp7FAiiKykA2PO8X114jK7CqB5YKsws0WLsRaznRO1v+C8tpvNHZXG7N+RWkyQUbzLiiY
	HGqdHqh6Baig8myA==
X-Received: by 2002:a17:907:3f1a:b0:c55:71c3:b7a0 with SMTP id
 a640c23a62f3a-c566e24b59cmr169895666b.6.1797409493394; Wed, 16 Dec 2026
 00:24:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
In-Reply-To: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:24:45 +0400
X-Gm-Features: Aa3M54rLVE78ndIVKSvXva_pfhalDGT1S_P0EQ-xbWG9L9ExO-Pu2rdgmBDl1Kg
Message-ID: <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_002455_467904_5BB80E67 
X-CRM114-Status: GOOD (  16.79  )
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

SGkgQ2hhb3lpLAoKT24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMzo0NOKAr1BNIENoYW95aSBDaGVu
IDxrZXJuZWxAYWlya3lpLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBDaGFveWkgQ2hlbiA8Y2hhb3lp
LmNoZW5Acm9jay1jaGlwcy5jb20+Cj4KPiBIRE1JIGFuZCBEUCBnZW5lcmFsbHkgcmVxdWlyZSBh
biBhY2N1cmF0ZSBwaXhlbCBjbG9jaywgb3RoZXJ3aXNlIGl0Cj4gbWF5IGNhdXNlIGRpc3BsYXkg
Z2xpdGNoZXMuCj4KPiBMZXQncyBjaGVjayBpdCBpbiB2b3AyX2NydGNfYXRvbWljX2NoZWNrKCku
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNoZW5Acm9jay1jaGlwcy5j
b20+Cj4gLS0tCj4gIGRyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5j
IHwgMjkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMjkg
aW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9y
b2NrY2hpcF9kcm1fdm9wMi5jIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2Ry
bV92b3AyLmMKPiBpbmRleCA3NmQxNTFiOGJjNTIuLjE2YzBlNGFlMjRkMSAxMDA2NDQKPiAtLS0g
YS9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4gQEAgLTIwNTMsNiAr
MjA1MywzMSBAQCBzdGF0aWMgaW50IHZvcDJfY3J0Y19hdG9taWNfY2hlY2tfZ2FtbWEoc3RydWN0
IHZvcDJfdmlkZW9fcG9ydCAqdnAsCj4gICAgICAgICByZXR1cm4gMDsKPiAgfQo+Cj4gK3N0YXRp
YyBpbnQgdm9wMl9jcnRjX2F0b21pY19jaGVja19kY2xrKHN0cnVjdCB2b3AyX3ZpZGVvX3BvcnQg
KnZwLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJt
X2NydGMgKmNydGMsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0
cnVjdCBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUsCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSkKPiArewo+
ICsgICAgICAgc3RydWN0IHJvY2tjaGlwX2NydGNfc3RhdGUgKnZjc3RhdGUgPSB0b19yb2NrY2hp
cF9jcnRjX3N0YXRlKGNydGNfc3RhdGUpOwo+ICsgICAgICAgdW5zaWduZWQgbG9uZyByZXF1ZXN0
X3JhdGUsIHJvdW5kX3JhdGU7Cj4gKwo+ICsgICAgICAgaWYgKGNydGNfc3RhdGUtPmFjdGl2ZSAm
Jgo+ICsgICAgICAgICAgIGRybV9hdG9taWNfY3J0Y19uZWVkc19tb2Rlc2V0KGNydGNfc3RhdGUp
ICYmCj4gKyAgICAgICAgICAgKHZjc3RhdGUtPm91dHB1dF90eXBlID09IERSTV9NT0RFX0NPTk5F
Q1RPUl9IRE1JQSB8fAo+ICsgICAgICAgICAgICB2Y3N0YXRlLT5vdXRwdXRfdHlwZSA9PSBEUk1f
TU9ERV9DT05ORUNUT1JfRGlzcGxheVBvcnQpKSB7Cj4gKyAgICAgICAgICAgICAgIHJlcXVlc3Rf
cmF0ZSA9IGNydGNfc3RhdGUtPm1vZGUuY2xvY2s7Cj4gKyAgICAgICAgICAgICAgIHJvdW5kX3Jh
dGUgPSBjbGtfcm91bmRfcmF0ZSh2cC0+ZGNsaywgcmVxdWVzdF9yYXRlICogMTAwMCkgLyAxMDAw
Owo+ICsgICAgICAgICAgICAgICBpZiAocm91bmRfcmF0ZSAhPSByZXF1ZXN0X3JhdGUpIHsKClRo
aXMgbG9va3Mgb3Zlcmx5IHN0cmljdC4gSSdtIHByZXR0eSBzdXJlIHRoZSBWRVNBIHNwZWMgYWxs
b3dzIGZvciBhCn4wLjUlIHRvbGVyYW5jZSBhcm91bmQgdGhlIHJlcXVlc3RlZCByYXRlLCBzbyB0
aGlzIGNoZWNrIHdpbGwgZmFpbCBvbgpwZXJmZWN0bHkgd29ya2FibGUgcGl4ZWwgY2xvY2tzIGZv
ciB3ZWlyZCBkaXNwbGF5IG1vZGVzIChpLmUuIG5vdCA1OTQsCm5vdCAxMTg4IGJ1dCBzb21lIG9i
c2N1cmUgbm9uLXJvdW5kIHJhdGUgLSBJJ3ZlIHJ1biBpbnRvIGEgbG90IG9mCnRob3NlIHdoZW4g
c2FtcGxpbmcgYSBkb3plbiBvZiBkaWZmZXJlbnQgbW9uaXRvcnMgbXkgY29sbGVhZ3VlcyBoYWQK
YWNjZXNzIHRvKS4KClNob3VsZCB0aGUgY2hlY2sgYmUgb24gYSByYW5nZSBhcm91bmQgdGhlIHJl
cXVlc3RlZCByYXRlIGluc3RlYWQ/IEluCm15IHRlc3RpbmcsIHVwIHRvIH4wLjIlIGRldmlhdGlv
biB3b3JrZWQgZmluZSwgYnV0IG5vdCBuZWNlc3NhcmlseQowLjUlLiBUaGlzIGlzIGltcG9ydGFu
dCBiZWNhdXNlIHdlIG9ubHkgdXNlIGEgdGFibGUgbG9va3VwIGZvciBQTEwKcmF0ZXMgaW4gTGlu
dXgsIGxhY2tpbmcgdGhlIGF1dG9tYXRpYyBwYXJhbWV0ZXIgY2FsY3VsYXRpb24gdGhhdCB0aGUK
dmVuZG9yIGtlcm5lbCBhbmQgVS1Cb290IHVzZS4gV2UgY2Fubm90IHJlYWxpc3RpY2FsbHkgYW50
aWNpcGF0ZSB0aGUKcGFyYW1ldGVycyBmb3IgZXZlcnkgc2luZ2xlIG9ic2N1cmUgZGNsayByYXRl
IHRoYXQgZXZlcnkgZGlzcGxheQp2ZW5kb3IgZGVjaWRlZCB0byBpbmNsdWRlIGluIHRoZWlyIEVE
SUQuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tj
aGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
