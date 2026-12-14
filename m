Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE31B606A68C
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7oRNvGe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSAGaDtD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DVPRHQHqLQY8T7LAeiwYzaBnR8DZUh220kobnVvG1oI=; b=g7oRNvGe5FaIVxTxrrh6jDfXhr
	lH1X2VEghYFC3gTPwC+WbaYabvMEHjX34+NWuDM5ZDkBeraoFl4iRWkUXJI7NeFxh0QVHRC4frjgh
	ojmkEII2oa7PS+y7/TBSYLFD8i6bw2we9ZdXL7qFmCnFobZ6UebdjqkoPR4+8kLrDz8rq9EGeuga4
	qrXqGIElgciUhGh0MKT33f9X/6Jj+L9bNXVeZwfag4U34/b9P1L2DCik0p3h8PBTKHSEkYjLZUfRN
	U8Fsv3i44FsRrfp8gDFRa/BKpQKQd5Tce0e9BGSLFAC8+AyeBBzxRLGTYFOZ6jsOLwhawyZfRmt+i
	KEYNrZ3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4D7-00000007LsC-0vwt;
	Mon, 14 Dec 2026 11:27:17 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4D2-00000007LmZ-0hhO
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:13 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1406141b3a.0
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 03:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247631; x=1797852431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
        b=pSAGaDtDcv+ETOqemGayiF9uz+8O3PgerlvHriCiFfkjiI5E21l9nsn46WBHzDdSGv
         dL1aQR5jROyxWc9428Yn+osKv+HnYvlHdHmoQZ7UY1cIjQXICbBtK++31MImE1CrjW98
         tljhONXzGUFQvIIcM5Hcy0L8dCJDuzc/t8XN6k2sqr0zUU9e27vYf3LAxIoHI02+W9Xr
         F0NoZaIDR4rms5IrWXdKwwXte0FMN697ZSY4nuht49l2LMjT4Ir0RyUmmqA5tSbmwAyh
         dmOzfpvnuQpfrckC5Ai10w7S/bX1wkpMlOxh4DATK3JY6npBoijEeFhK5PzHWm/Fv/vq
         praQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247631; x=1797852431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
        b=ACs8w9uUw7/j/nGjgDiWMuJ8yH/tuXqUSyHdz4glI5BFrO3g94jUuy5zvGVcEkPREb
         j/7lUwVryS8DKbv4W8oo7/SU6LG+hOrs/HX6pj/x+5Evg6jc1+QbHZwxeNw8EEuDQTbg
         0EEVegFruOE4ZTfpOqFzF5eI/x+4fIfRZa5quMfI/eScuZ3kXb1SaSs9Toora7mAic4D
         UWA2/b2NWhD7e3nCZSRcA/lbckS87VYyeyPqdFQvLWGgOYkeLPKOaAXrfJVM7QCEBlnj
         ps6nxU6FeH0UPIKbGqZ6JJ44lwGzvvCkRyp1Yf3K+AdiLEbmBSUy9vdhkD6DqE+PIzNH
         LOaw==
X-Forwarded-Encrypted: i=1; AL+hErGfjQSLjkF/WIwjty4F5RsNXeG29vJ0eHqpJWdGoJKo87aWlx2t2DZGdoQJPbJcPZ7uwyjb3Or+D1/hVs65PQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFT5e84aWTPH2p1i7OSQJYhHiIZ2I7NyA/Wa6bGunWwfqZt5Eb9
	TisNcCyGeBczRNTORCGbhn43DhflBq0lqiY5FrbxwywdfBqaRTpbvxU7
X-Gm-Gg: AZFdTZfOgfNiAE1skcrIhSJi5rjfr74YxhY+t8oab2NrIaT38gRHjO8F0/nXskGHq+z
	MyK91F8K3Pf6CM/Ro9+7R78zPDb/Vq9t55vKJio3cI0tIFrcoJTH7tTgmYq42/oT/8r/CFOleRG
	33gU6v3OZLpTkJdHwibcSN8Riep2ejt9ZTw4sBBUIGIRWkAAGbm9UQCBpRO55PX5quXFzQ83FCg
	/+fpa5cx0obiks41n5HmFJzWChfeDyDDyx/Hc/XbUiYviNZgltmQkIIK1Zt4m1KGhbzFchnJdxC
	AydP5JCtMHFcYzarEdeIDyf1Zu2i6Jo2m3x7zPqfA5qmJa79I24X0NhCD+Gw2nj6EmkpCsl9Z5H
	2K4T5xoJdXFCQ/z87rbePk+R7H4npHFwg7oTfL4Ftn49SBfCkeCp7WiS5S3cOdkc27BfxSHQ1Dg
	cuzH9lUFwt54AIuhMLs51HC2KfaQUqaDC93TA/Zu1iEqR62Bx/WLPvNANdc1jNfRFCNG7BeKyNc
	oc35b07rfxqOLFwRGYFLl0OkoVXn/4ZQkblsNnp4XiUsSgJDk4GfCrs2zusrgtDI2omWkqKN2fs
	1+O3ZguRakcaH4YpbeuMgFM5pzpAVa0Tj4gf2Gfwn/0dCjFTu9dSR7p6uxhKCOChG6QXVsJP9cs
	RxPuhpvlbLERdOalb9cebyf3oAxIewVc+5p6IA8K8Tdxk
X-Received: by 2002:a05:6a00:14d3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8e9e8098d9cmr4195126b3a.1.1797247631136;
        Mon, 14 Dec 2026 03:27:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:10 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Mon, 14 Dec 2026 18:26:40 +0700
Message-ID: <20261214112640.532744-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032712_216652_B0B854CE 
X-CRM114-Status: GOOD (  11.26  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

platform_get_irq_optional() can return errors other than
-EPROBE_DEFER. Propagate these errors instead of silently
continuing, while treating -ENXIO as the absence of an IRQ.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index afe779036765..0c0c77ffd45e 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1459,7 +1459,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 				     "Failed to initialize regmap\n");
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq == -EPROBE_DEFER)
+	if (irq < 0 && irq != -ENXIO)
 		return irq;
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
