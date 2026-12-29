Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EF1606A683
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ryZ9Q1VM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pX7WIrfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0uJ2YxsZkS27gxSGcnNP5tavYWRmAduR076/KeszXW8=; b=ryZ9Q1VMUnuOEVTx7HUsLnd747
	xJEm10dvwQP0eZPIcKqo6ywA5vu8xc0p3tXccRScSThgMVXyUP6RLamL5vfWUwsDKF/XOeUrrXO4c
	yOGJi5uFz7taRZGJO5BoYcpLWSYScBkHcP55lmHhZmRXotSXFp7jodthalYLzrAKK6yrswjrlEnPg
	ZKr0U4Wd1eOMeYVPo7MKF6/h+JBzVGRnEYJpWtUkwhYZ7jOAwt2ymI3wwrcb6V8h7K/EKBqGqRTQQ
	FHZRUONgXA7z8hvlIbUPDTOQTRl3fFJKpA9xTGPq/0aFbQayZjw1O9xCG+zuPNyAm45/z8MabJwJh
	7Q73Sl5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9w-00000004Gth-0ZMP;
	Tue, 29 Dec 2026 16:34:48 +0000
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9p-00000004Gqb-413l
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 16:34:43 +0000
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-96409406075so277539785a.3
        for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562080; cv=none;
        d=google.com; s=arc-20260327;
        b=VmwVoIZMBmtpr/tcQhNRDmBGH/Mx/8HeUBHRTLDo89buU4MI4Wj68JyFo5GBpMxoOJ
         NZLZ68W8tWhyHEpDK8O9Fk6n+FVH+Xec/F+fpchLJctE5JGldAPgRBe4G8Z5cFCehFlk
         3R20RDT5Hu/iZdumGUUlmBY4GvObcWdKHSLV+NTIMkOGTAPJLuZCwgwtGgNtf3Sa5l7g
         ZhyQFU875CFaxEiynYJ/xuG/WFZUDnPxwmPvMS0zDfuYhoNcWPQR2QdMgTAGxFRlXBgu
         jO8ZAYS5EUIzlpjVbd4MfR2z/2BRFEjohOvO7OYTStOskl7NAEkn1L2+aJ7YXNxVZ7z8
         4jmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        fh=541K/oygZIL+OXOemVdjhciGKhivuvGZuyTbwalRvUY=;
        b=HsJ+Vn96giu5guppGcOtD2uGVjgk/X3tqkpS1U5miFsnKxjkkLL1f3K6hgh1I+QPDP
         TYxey5cfwW2lZE8S+Fhp2peg9guqVNs4t0AOVD0jyAM6/o25ymedp4fuZVTPq4OoJDWY
         TMXkTgfsyMD7WC6uQabVWh8CEj27/Jcvgdf27gdSTl7SpHtW2PVb/HpBmS6wwuXSfWqA
         ILXGgUutdt+lg67Uc9/a1ztnN6tVxlFpPB1F3KCRVP1mN6BTpejcrG/ohcitjGKj5PVD
         kGS7yIli2N1xDGnMjUkCmjbPTdzyGGlKGj+Q6NdJsCk1xAVS8pWbUrcHcCLgSRDHKgiB
         7C5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562080; x=1799166880; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        b=pX7WIrfkzZ3MqzZdFN8aUpCAaI3cctDzyIZI66p3KKY4pv0evJrrxAj2uY1Am93p/C
         L6l5/Lms5DauZhExinhDMfPVmEqaINohndUg3+18Uaa7ZoTsaD/YHtCswwTIxvoKeUC6
         BA6he0f8yk9Hz+1teLOD1JqT3Wer/i1JNrqVklVpe0+AP50Zdx1D1WuKcqHg9c/sWPq8
         oGRWEt63kJ8aBYLqqLQn6m557rabbNdoMyt9GiTvGrIU0aRxecas+LqPSmSEJrKgVzlb
         9eZAGEEMFHQQdYgNQRzY7kRGyiK9v2czkmTAWKVjhhsQhR4T2irnCxUyFTcNoIZ+84u6
         VIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562080; x=1799166880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        b=sj6LXOb8+ah0wyCmCt0YbUP3b2K48dh1EyCTpGviNomDQTPxPsNwmU7+hvPdRqtYvv
         JoSPLkC2TCVyri7CgY2I637347f+8WxfFbJHqrVD0OV3+f89npMFCMjJgxtUBKn98sll
         xk0Oek+kfe7T902YT2BOsv5ywG+RRcp6beKfGqgoPc/QcMMg1P3tds8T6L/JkspxGkcH
         IDsr5/aFwr2KnAbZ2VSrx2CJ+iYwHe81ZF3Y0Vj9ms1qoz/w3qgb27Q9N6y6SzfsFDd8
         ZrS1mqlmuLmez5BIrPlD3wg8hhVjjxhIj3Ms9Uq7HOMiepLENGlKUUyo+sWGxSz2w2Qf
         EP7g==
X-Forwarded-Encrypted: i=1; AL+hErHrZqDrqKd7vY8L+b5fL3nbMUiIQT2jiB9AAa1BxWv7VXryKwYAScfAnGnURm+K0Sf5Vl5BeCzR4+g/lvkCzA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGEO2gUkHvAMS5/czRE0AgSRr0fwjoRM1FT3eP5MATzx5IxDVw
	FdzrcwUtItNRX9u26aAyCE1acZ+mgPhmOUCew4ijq+s4UEY2OCKb2nIcmJR40kXsZAzYiGZHaGH
	vEbYcFnM15ouaUCy9EqC5D4l9+akKyIZR9OlvXkpF6AnoFY2y7lhd0b7t
X-Gm-Gg: AZFdTZddZOwCAA7aCYURpqMLwSCK0lZwOxLe0ZWKZ2wRFMF2AM3YTZ8NNh0I5ZjvSJ1
	5TJCkqRAJPKbmUPpsFEwGhfsQGebaw06KDYEjFneU895MJ4iq4J3V2YMCWvfsXFDVKjCzHjfUTO
	9Ceg3WHdCInW6hjngulrCt2wNuPV6MShN2t5vWcBJQYi9IzQT3AG1Kg3RW6JepHsUlukfnPOvua
	UjLZf4z6xDkPYrAU8MW5wUvPdZ5ysasrmYfKFUEN1aQ3zecsjGptK1dVIMMILkBqS1/tqzP+pd/
	1EJYl1Gsk44sbPbm9HT55uI42bX+YW5qKwwU4gL0oKNm56BUGMJTX6e59z4yESsqp9iwCJVVe82
	AaMHzNGdNu00D9cgXRKU3C0O5CvJa/nQQ3v6qqmxRGLIGMW4SfxQBP11KOmlnzdYmCQnMdc1cXb
	1OlvONncf6DniBNgoE
X-Received: by 2002:a05:620a:4409:b0:949:70ec:7e98 with SMTP id
 af79cd13be357-9562ad92145mr4149950985a.40.1798562080518; Tue, 29 Dec 2026
 08:34:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com> <179846220666.103090.17846600133109144060.b4-reply@b4>
In-Reply-To: <179846220666.103090.17846600133109144060.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:34:29 -0600
X-Gm-Features: Aa3M54q_XD-8LagyzlVVSebD7voANP2RbTLzttNM-awNrUNgd1P0C_U9MN482s0
Message-ID: <CALNFm-ACK3HwygiO4Q_9nFTZ9tFQbWUUo8ydYdwNDX-MLVuF7A@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083442_066356_DFB67B55 
X-CRM114-Status: UNSURE (   7.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNjo1MOKAr0FNIEtyenlzenRvZiBLb3psb3dza2kgPGty
emtAa2VybmVsLm9yZz4gd3JvdGU6Cj4gVGhpcyBkb2VzIG5vdCBiZWxvbmcgdG8gY29tbWl0IG1z
ZywgYnV0IGNoYW5nZWxvZy4KClRoYW5rcywgd2lsbCBtb3ZlIGl0IGJlbG93IHRoZSAtLS0gbGlu
ZSBpbiB2Mi4KCkNocmlzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXJvY2tjaGlwCg==
