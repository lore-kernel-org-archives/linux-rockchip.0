Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB790606A32C
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2BOUxHX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9UfBToQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xrJKM7Fs9kZEOCxRkX3um1e+X/5LiJu4eog3vtTlLSc=; b=y2BOUxHXNhNnbGokXSZKK4YCqV
	NrFoPuJkzpKHJUsfGxaHwo+gfyhS71eFWAslTPwyvDFrKuJsG29GDchaHfFROWtQdjlCthD4+u5re
	BJ1FRhKrD+g4JaxdV40qE8pp3gh8xlbPtt3z0mVBLoRjzvOHWyBFthP2B8NX3iGQ1V2SRPkoU72NO
	W2yXMaQ7RjsY3+5jz8tWiEPHJ/rTPmbW/RAPXpQbzkn2PlKgvtHkUv+e3LTwgrrwO2Eu1uS8ZyTcc
	/8kbZiOOk/Oop2BruGybt9/DX1ubIg0wmrOjgsaE06Xv4F+ta9vr2JapELs68S197/aVxz3ogUjft
	dZKka7Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCV-0000000AOWo-1IwG;
	Tue, 15 Dec 2026 12:00:11 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCQ-0000000AOTp-2Vzs
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:08 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f03eeda984so4559945ad.2
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 04:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336006; x=1797940806; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
        b=P9UfBToQSoB2pPwveK43t3NHj7qAup4i95f1/766UxJZf56Axy4rDEJZZiIUsvA13V
         yq5NNBqnnCme5NT2Oh7E8i4gwlI0sN/Sbu+nEf4NggKbfmNLO0FyIrLeMF5MAO2W9N0b
         l0Gj39KJMAufX1y9NZ6Hh4aLT0Ink0Dr39Ufyrxd+TeIhfR7bIPoaaRrSpiUu0vMX0xr
         iEKTckKxldMHUZey4Q/FzyaiMZI6GPOYvPLAfrKClJmYpoOmrPxPdK0npbbDwFi70lmt
         Qs8bdpenV0WaAdagIRLVZ5LXr1XOLJRMKqpMCXtWyL38Bl6sdNKxC4qwkidZ/WQ8uwLy
         hBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336006; x=1797940806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
        b=Krkb1B41GSYvU39c/yTlredKBPJYABiKGIGYm/cdWHUTBRb42erp64aVgrtaqhZE0M
         G0qdgZ7tCuupu0602crWCIjChwu9sol03/laFT7cTZeOVv2Hh132Wur0wBds9KW+kwg5
         E7ldYNgfRnX6JToEarSBulHfJra1W5aWzV3By/8+fS1PXM3WDvLa2FDkND3w56eWDbYx
         iqC3Pxl8kZO0lTX2t6Dd0Mtuqfv4EtjnxGutXVXNgBGZ4f/waIB/Z9DVmEZeW4DPZmPR
         PX4H2uEV+3+8rIaZshgD1nmtay38rvp1+Ex3DRbti18cYjqr3JFRxBLDRZeAwAqF83eP
         pMJg==
X-Forwarded-Encrypted: i=1; AL+hErF7I/+AW/eGG19+YNAwB2x4OahfweIk86mokopWOBSmRL47EGg3z/gBo0nTn8ngkSs1iLoOXD1M5gUm3ACXRQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHzfBYZtmFzAycs+ixwwZbJH9tWeQFUOQZGgu8jtu+z3y8+Yl1+
	8YJ6rI1kel4LDXVy6zZ+mKOOm7aH7gZaXXOyTLxe4dKrG7pGLignsyhx
X-Gm-Gg: AZFdTZcpwktiWTiaHvvuWnn1gIXFirOIW9RXGZeHJ3B5feHsmy+McygIRWo/5peEfxN
	7XuHQjOLxFoNZ8StSlvzqjNzPNueu3CvYEsNNm3+d18R7MJ7XsyH3meRK6yhEN2Tw6vY63Hi9hD
	IzGSqmyHhQagjdQ8POrZokxMYKwpLvRwbiJ4tOUSI4wXxwrrZZbn/fcSIe0JzuUGoBIPBTyzuOi
	T+z8NuqoDmkCkv4/TVzAhP1g6wpBjVoFu8MtiXINNidaIkGgo7Y+InwS3C5SZ9CGVz4oxRYBVBG
	x4QEWvrDhh6u6oLCjRO8NtZUELK7eCkFRacYV3uMe17t0UodFJUc79mHkCO7BZSyQLw/5gPeoAv
	NPQs793lE5766JdB6nScfCULAK8hyB9iDD2E1cv5pqTD2zhrlTsS2cUsFTzOUHY5Nmp3C0vZac3
	qMSBZl58nbRLibckipED/99Ue4GF4LzUhmBYqnNa9M2ep89MHeVZ4h1dXr/I1h86ZQaT9fXBZMx
	fDsa9k4MF4qS8zV6Aox0taLvVBW0uQpzu9jK6jKJXnFcGEbLYU82NqvyDz3WZ4/0g6MNd0GOOpC
	fwFLORSTet7fx2Fw8rGg8mwA+Ct7SWkO6rv6aUG5QOy9xSDCMHKPDgaWYTnBT4hjrBN7yMG7Bwd
	lrzUSv2hza9XVBxl7EeCgF5//y6dTbPsUQ+KbnHiO0B25
X-Received: by 2002:a17:903:3905:b0:2ef:f656:2db8 with SMTP id d9443c01a7336-2f4a92b87edmr80059225ad.30.1797336005489;
        Tue, 15 Dec 2026 04:00:05 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:05 -0800 (PST)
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
Subject: [PATCH v2 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
Date: Tue, 15 Dec 2026 18:59:43 +0700
Message-ID: <20261215115945.207942-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040006_991414_EE5887C4 
X-CRM114-Status: GOOD (  14.34  )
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

The SAI IRQ are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

On SAI >= 2311 in slave mode, fsync lost/err detection is armed in
prepare() and only disarmed in runtime_suspend(), so it could fire
while the device is already suspending and stay asserted. Disarm it in
shutdown() once no stream is open. RK3576 (SAI 2307) has no fsync
detection and is not affected.

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..5ed6eabdb070 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -911,6 +911,14 @@ static void rockchip_sai_shutdown(struct snd_pcm_substream *substream,
 		return;
 
 	sai->substreams[substream->stream] = NULL;
+
+	/* fsync detection is shared by TX and RX */
+	if (sai->substreams[SNDRV_PCM_STREAM_PLAYBACK] ||
+	    sai->substreams[SNDRV_PCM_STREAM_CAPTURE])
+		return;
+
+	rockchip_sai_fsync_lost_detect(sai, 0);
+	rockchip_sai_fsync_err_detect(sai, 0);
 }
 
 static int rockchip_sai_set_tdm_slot(struct snd_soc_dai *dai,
@@ -1353,6 +1361,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	struct rk_sai_dev *sai = (struct rk_sai_dev *)devid;
 	struct snd_pcm_substream *substream;
 	u32 val;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(sai->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(sai->regmap, SAI_INTSR, &val);
 	if (val & SAI_INTSR_TXUI_ACT) {
@@ -1397,6 +1410,9 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 				   SAI_INTCR_FSLOST(0));
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(sai->dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
