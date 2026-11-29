Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5232606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 19:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SiEo7Ev/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NevmrPrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ev8fOV+stclnUdxMRp/lRc/qQ/annIz+NMWD8Pa2hj8=; b=SiEo7Ev/9GO62KAhzNmKxfJDFP
	X2lQ2sal32qdFbpFwoEPoqqXfRU+xJJXo1xE1o5ubftSHiqlPBTkehEnch1bMwhNvR5TIJMlI+vo5
	TV4LeGDmlB47sHQWiCHkbnakwf073pRyXylggzMgR4TpKHWUH/B6LhFAI36ORScUexkRvrJKVji5n
	ivKpSljsSonz/fxt5SHQ5KM5hKow27SDQ91iH5smVCclQ3cIUJT5qWlZ3SIMwiAI1Ufg2GblCd3Xn
	1TkfUjm1oVYYhU43S97Mur59POvYysF0jxSF6p8zsH12DBxPuKCD9juJ5U2eNqOfUOKaKboKdDVnE
	tpgxHFrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkjb-00000002Ps2-4B1C;
	Sun, 29 Nov 2026 19:38:52 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkjY-00000002Pq1-3iv8
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 19:38:50 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so79968761fa.3
        for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 11:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981127; x=1796585927; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
        b=NevmrPrVXHQlTXVxQ40jjQ0UHKnYGlHRn5AVXaodyOcKkXRTDNtQyLqPZJSNXeSdeO
         X4MFO/fPHX9LzgKyfgsfpr5Vwb/D7ZxFnX4z7C/AaRyDK8BEc2mqxATJhJvCgIWR7z4g
         zKNdQygY0BrhJ52TDJ8zZ6bZQMLU1oMISKgEtJLeCwNr0oZe0pdGgOeI41Sod2fG1jq/
         UnF6IAu0TDGugLgyr1CKbeHYZXz2MoMK22KrkHxiLnrU0WnUM/7GANqeffghpDPLKlfP
         ZEKY+1/Fko58SusjjgOYXgrJnmMcOwxJiKQyho+EACo6WwAWiAqygcb0gbgsjzCkyNYC
         3oZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981127; x=1796585927;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
        b=Cme7l3YwpxWaimc/3E1tbiUHDFqnn9gmHK307J4fmyaOQNlwjERQd8CNTikqV00MPa
         PWSpleo4S73RbEeedveTvydOiZOSAd5KE1Ct5r7s5esSI1hM8WgFfWMrt/m5pnGnp7pE
         71V5eeC8LvsYFlryp45WDXe0Pr1E0ZLGminvHfMEO7w9RtNIE8bCGqs1FVd9k4GfnQwZ
         39+no7clC63yS0oIVQRaxp5cz435owWGZeYdKA/a9HukfL6y7Iuce8c2XUDTi8y4FfTr
         5H12pJQFrosKr0kXTw8ydd0QZPR7kTuOyoaFfYyerG3tuuQudULTufTVUVDITg3n6zHn
         6mMQ==
X-Forwarded-Encrypted: i=1; AL+hErEoqfO6a/qh/7P/J7uAzLBzQEZcmOUxVYKQnMwD0X5MSFScc8RYukvTJsvwPILOI1csOSTDx46v4h2R0pBfxQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9X4GALPa2ixHu6fJ8lCTrWKoiQoWNOlQ8+iyyYIn99PHOuDREU
	lAbdUEIoS2Jee/V9AxRpY96gWZbtiSYlrmgElQxgId8ddcbrIdFQLuVk7KXaBKph
X-Gm-Gg: AZFdTZf7LzAD9avL2eGWW6mgeWLzeAzSOgM6JvKZoYilXWOZ7JugETpHJZxGiW4De8L
	tEKnsHxiEefnuvSQJ48q7inQqtVtPTtv1CQLuZ/72YsZNy+nW5HwF+YmG77FMoJpqS3Q7pyHa+E
	6o6RKD8BxKGiAYnm5/ne68KnoFlDi7ORRDVC/0Yc3a3FOLlGz067EFraCuSyjcHkOHyG+Gb7gEX
	iJKIDZqzn5a8Duogw3RM537hv0MwpG5quUNHXWsHGjkRDsRJNxEEakGvXhSUA1SvOonKS4Vswsi
	NRm8Rjbt89c/mhbFNdh/IRrqnKhqOjYbfpnlJ5kLyvH2YovcJ1QX+E/CTNo8nLzUooLngeVE1Qa
	KecB8UeK01hFfbs3s91FjXSmwyzTpr2h91P6q4o1f2D48jk25oaKEvANUi91ZohI0gkHGlCJEfV
	+XCV+jUNEuuVSmu4gm13dXKkudS2d0GCGYRWn4fz2YrAEVhbYcU9ZQ3jry+4thydp6DAXTO+dDo
	u5t0BquZJlAP6dJE09UDBIL8bf5niAafhPi+0ODc6EW6XIdaGokWZ4v1KpMMwyP1var5gFSOYXu
	19uyKgjU+6mvuIQvlc6Z06B96jVdAwFcWZp3XhiE+7LVqGMcvYY=
X-Received: by 2002:a05:6512:1247:b0:5bf:cf80:aa76 with SMTP id 2adb3069b0e04-5c1bc57644cmr9010825e87.0.1795981126635;
        Sun, 29 Nov 2026 11:38:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Olivia Mackall <olivia@selenic.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: [PATCH] hwrng: rockchip - handle reset deassertion errors in probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034269.2.13563565241278722159.pattern-ext-132.23@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113848_954032_0BAD46E8 
X-CRM114-Status: GOOD (  12.83  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3588 RNG uses an SCMI reset. After assertion succeeds, the
deassert request can fail before reaching firmware, for example if SCMI
cannot allocate a transmit transfer. rk_rng_probe() ignores the error
and can register an RNG that remains in reset and cannot supply data.

Return the deassertion error through dev_err_probe() before setting up
runtime PM or registering the hwrng. Keep the reset delay and rely on
the existing managed resource cleanup.

Verification
included static control-flow review, git diff --check, checkpatch, and
driver object builds for ARM64 Rockchip with SCMI reset enabled and for
x86-64 COMPILE_TEST with reset and PM disabled. Runtime and hardware
reproduction was not performed.

Fixes: 8eff8eb83fc0 ("hwrng: rockchip - add support for rk3588's standalone TRNG")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/char/hw_random/rockchip-rng.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/char/hw_random/rockchip-rng.c b/drivers/char/hw_random/rockchip-rng.c
index fc389832c72f5..e6259831c3e7e 100644
--- a/drivers/char/hw_random/rockchip-rng.c
+++ b/drivers/char/hw_random/rockchip-rng.c
@@ -414,7 +414,9 @@ static int rk_rng_probe(struct platform_device *pdev)
 
 		reset_control_assert(rst);
 		udelay(2);
-		reset_control_deassert(rst);
+		ret = reset_control_deassert(rst);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to deassert reset\n");
 	}
 
 	platform_set_drvdata(pdev, rk_rng);
-- 
2.34.1

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
