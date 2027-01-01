Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19C5606A683
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCTeq0xq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkMvOr4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N4i4y4/FBQNkHFGjN5hk5r47ja/0oZNv75MQFuti5ak=; b=VCTeq0xqDHuYeCg8W/1rHL+NVf
	N6xGhUG9dimXfmwvcti+W2kuFKQF/CWif0x6FJQPDuqua53QH3233mXBRTLR9BB34nHlauuILYfPx
	UMUcQ3PIuoMz0v7u2Fr9OgH9osRsk+B1k96zDyvWdaMQK3Zmv+hLAUrlqM/UYhVllbhQGLP34ocwy
	ZDu8nhX59RNlxnVfmSFHPDUQ0CrPYxULCO0kmN0prxuI5KPkmEFXhvQzP9HppyRQlQoVVfPBaoQcf
	bN1oSXzh6lZpcNkqxtBmHthU++za/jNx9x+wWaK9zkElr5gp4UPp1ekxoC4Pr+TExzo88YBdzJx+/
	GL5fUI3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQfm-00000000kot-174x;
	Fri, 01 Jan 2027 00:39:10 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQfk-00000000knX-0Lgq
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:39:09 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso64329325e9.1
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763946; x=1799368746; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
        b=CkMvOr4UfL6yZ1bT3/8ZLiqUR3z9rLqycE00F+8Jkx5T44+rTe8OAbWSyPcaAq5I/C
         iG1dfULlmw3DxghWxMFv+wbTZ1u4VPpEO2JSCxnply0z7GHTolfoqpaFM5hrDiJD8Zjh
         4Q62xMXMFO6LyukO4QZ1Nh7BLEmJpfEv4ttBbTZIM+239BhtvFuSgzSPklMm92gYbMeQ
         Jm018dFHd1yJZTVu7hpmILeGSMv7epza1Xm4Jbv7Egcqz3rRR0V42GUoABR351XEcsKa
         ETME64XMM7pf560cm+NZ5TBljr1Ap0mHy9T0GqiFBlUzN+WCyk0qoQFEH6CPhKQw+31B
         Y4sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763946; x=1799368746;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lq+xqnCa3ddbz3I7Cz1QxA1MubYFvJv/GZ1KCuYrBS4=;
        b=HbpIg4cDdksYsjuPM9k5HU/f4XPSlINoOhW7DB1soAbGuMelasTuw1d000ZuiqjE3s
         GeJQJuPAgi+ZGus50j9UH1OTczec/C+O9CpORnwouOlj/XcYgrvHto643qggKm61VVws
         gblFprtv81mcBLfO1LSmXC11GU/6tPC4taJdg5lw6eu5jKKcp4+3UPgf/Pd5kD3eJswg
         Ufwfrta+Y00krFlKPXe9MX3IU4UQpdVamxui8mFmuGrQmPuEansZmI8U+6FEgH1Jwr/2
         BNmLDufqFOawV/zjIRbAXzFI4S9z2Nrp7fkv3YmR0pnVo7Tz07G8ZnFnNedq53LPj+A8
         ABGA==
X-Forwarded-Encrypted: i=1; AL+hErFADa8wXrnr4Buy22FcuaPOLPxy0N9xfOBHUBXrip5eyjanY3Yvc8rd+d9L7PK7dcjhhM3gYQj5ETrjZQAciA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGBdAPS2DY32MzLKNAZTkga/2u6icrUke0jvi9zrDdBoYS6SXYS
	ld904WiWDgAXFfyhZ+JyczrPcUjslJk+rVoLs+2hcU0GuwWVQzxL/d3N
X-Gm-Gg: AZFdTZe57Fe/HdWsPIt/nL+GWcdcu5Ukm6McN+BAtJL/Rqg+bEwFA3NRWXfVnDnwb+D
	YjQ2T3khnUuA36C6Ms6Pm6n32lP+tPq6JX1otmjzzL+fQIY9M2dvRoc7BufXO53DF1jzc9engEM
	d20oGUuhFECT4LeRjoYWQsdUntoL5saxrSZtS9ewKNfe+FQenL6IbtO2mz+TRussGmu4zfWmX9m
	ea1+LfgsdH58NyYjtbuNElUMbHGR8SQZuNgKbxhHzL2qklPv3x3CIDCMlg40OM1AUzq11BRDF5Y
	qdQv5T2TqaB4dhn1d84xpvINh7qde6yxTTrzUq45ppNkps2iA2jAwiBSHbpNXfaExZLmc5hO2fo
	v/UDqSB8B0NCttE8oKe45T6IAvi7Fcfh5IvB5h7oVmjNRFdGQsr8UZsUHoxb/QHD0iD2JZa9s0y
	Zte7KqSez6kM+UvlLy6AWL3/q+ocVYkQhr6rtcuCWmFC4F4+uAMnVVzRIkOaHPfYLZUvcM/sCY4
	yJn+dNrO6+wR+fHzIaQZdccxZ3PHFvtEYnTMsa5mJSko/oZQIvuIsxEdl6u+2C4B/msUlBZs4Mz
	ct69dt7g4e4E/G6iF7oAOKszMCPE2VcFCIhoAizJfm43tuYdBaGhj2tZ2y+EFJ5ue+tGmVH2E3R
	jWbrJF/yWCvN5I7H4tocv
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr456407935e9.14.1798763946074;
        Thu, 31 Dec 2026 16:39:06 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm907823515e9.8.2026.12.31.16.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:39:05 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND 4/4] media: verisilicon: hevc: Check the tile sizes buffer allocation
Date: Fri,  1 Jan 2027 03:39:02 +0300
Message-ID: <20270101-hantro-hevc-tile-bufs-v1-4-310481145de4@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763847; l=1373; i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id; bh=ziV+pa1KYAiTKs5TnGZ7cZj09J0+ZuSFhzLDNMylDFU=; b=oURm1P6MhGRWVi46Gc4230Tr8EwAZy7wVkuh+d4YqL1ZFLzFf2Yuiv+mGeVpStT8HV0RGqzT5 CGioEkEqeFDA/f1bg13KF6mcxicTvXTOtS4ToGcwxg9Znu/8WfyaEoV
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519; pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_163908_137245_2A7D3794 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aGFudHJvX2hldmNfZGVjX2luaXQoKSBvdmVyd3JpdGVzIHRoZSByZXN1bHQgb2YgdGhlIHRpbGVf
c2l6ZXMKYWxsb2NhdGlvbiB3aXRoIHRoZSBvbmUgb2YgdGhlIHNjYWxpbmdfbGlzdHMgYWxsb2Nh
dGlvbiwgc28gYSBmYWlsZWQKdGlsZV9zaXplcyBhbGxvY2F0aW9uIGdvZXMgdW5ub3RpY2VkIGFu
ZCBsZWF2ZXMgdGlsZV9zaXplcy5jcHUgTlVMTC4gVGhlCkcyIEhFVkMgY29kZSB0aGVuIHdyaXRl
cyB0aGUgdGlsZSBzaXplcyB0aHJvdWdoIHRoYXQgTlVMTCBwb2ludGVyIHdoZW4KdGhlIFBQUyBl
bmFibGVzIHRpbGVzLgoKQ2hlY2sgYm90aCBhbGxvY2F0aW9ucy4KCkZpeGVzOiBkN2ZlNDhlOGQ5
OWUgKCJtZWRpYTogdmVyaXNpbGljb246IGhldmM6IFVzZSBhbGxvYy9mcmVlIGhlbHBlcnMgZm9y
IGF1eGlsaWFyeSBidWZmZXJzIikKQXNzaXN0ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01LTUK
U2lnbmVkLW9mZi1ieTogT3JrdW4gRW1pbiBTYXLEsSA8c2FyaW9ya3VuZW1pbkBnbWFpbC5jb20+
Ci0tLQogZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2Yy5jIHwg
NCArKystCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2
Yy5jIGIvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9oYW50cm9faGV2Yy5jCmlu
ZGV4IGEzZDE2MWFlOTMuLmU1YmRmYmYzZTQgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWVkaWEvcGxh
dGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2hldmMuYworKysgYi9kcml2ZXJzL21lZGlhL3BsYXRm
b3JtL3ZlcmlzaWxpY29uL2hhbnRyb19oZXZjLmMKQEAgLTIyNCw4ICsyMjQsMTAgQEAgaW50IGhh
bnRyb19oZXZjX2RlY19pbml0KHN0cnVjdCBoYW50cm9fY3R4ICpjdHgpCiAJICovCiAJc2l6ZSA9
IHJvdW5kX3VwKE1BWF9USUxFX0NPTFMgKiBNQVhfVElMRV9ST1dTICogNCAqIHNpemVvZih1MTYp
ICsgMTYsIDE2KTsKIAlyZXQgPSBoYW50cm9fYWxsb2NhdGVfYXV4X2J1ZihjdHgsICZoZXZjX2Rl
Yy0+dGlsZV9zaXplcywgc2l6ZSk7Ci0JcmV0ID0gaGFudHJvX2FsbG9jYXRlX2F1eF9idWYoY3R4
LCAmaGV2Y19kZWMtPnNjYWxpbmdfbGlzdHMsIFNDQUxJTkdfTElTVF9TSVpFKTsKKwlpZiAocmV0
KQorCQlnb3RvIGVycm9yOwogCisJcmV0ID0gaGFudHJvX2FsbG9jYXRlX2F1eF9idWYoY3R4LCAm
aGV2Y19kZWMtPnNjYWxpbmdfbGlzdHMsIFNDQUxJTkdfTElTVF9TSVpFKTsKIAlpZiAocmV0KQog
CQlnb3RvIGVycm9yOwogCgotLSAKMi45OC4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
