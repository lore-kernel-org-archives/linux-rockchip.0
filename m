Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6377E606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 12:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qEQue4a8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+LwpeNP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+LoB/ojdIEMifCdMFz9Jja1a08iLwHMGyEI+6o6Ems=; b=qEQue4a8LylPqwtpJvO/XoUQnd
	3woZ3CSRobRPUwzmyxO6XYJPle8+xg7XnvB2xcAHv96/DA4Kw/KovzHDByBijLtH79xpmxlPE97av
	YttAaR1frLutrVs4qdbPS9PfkqZ5kFdjYjrWUNSOIHej6Dpr/mPwp2z/18bLWyhvhf0w85DPd1rw8
	FWKE14HtQ4isjNBWwyGww9cqCeOJXjCWG6xBp+L3UW5DFFfGMXuuw+OjsXx4G1pVMOvK/7ES8NuhV
	y9Q+8e6oXk+drE3TWPpl4j6uc84MbS5kj3A7LvA6UPy2ozewbO9RvZWrYnqr8xpm/c2199wjXv87C
	RI5hZwRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngO-0000000Dcxk-0BVi;
	Wed, 16 Dec 2026 12:00:32 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngK-0000000Dcus-18kH
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 12:00:29 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1347627a91.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 04:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422427; x=1798027227; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=i+LwpeNPq/scc4spMSGkYcb+EPiGhXBqAAoyH1zjbfOTj4vZOKxIvHwIuXfTwu52la
         eSDuuYQT5IZ21hcW2U9uEnLSq5RlkDfXZpVBjz5ph0P50Naebq94Bz669uHIjGPjK2wd
         AoazK1Rv1SddVj4KULeWqRPUQRJMzw9PEIjQhb2LOwHH3vhFX+ISOgpGc+fgw1uSWVDK
         mZNYX6NKpBotQEbQPXGNMrUo25r9K9F5+UmiQEeJGikI9DtRn+jor8z/O0U/O89aG+cz
         uj5EO5f/vLeWoZ6AQyE6P/VelKZ/A+WqgP9gV9M/+qTbUYtZPIbOkttTmFmQ7nwgsEWO
         DIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422427; x=1798027227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=j4Bf9zK04WHC5dHDfUBY/fYEVjd9s0q7m9t6eycmi+PvY+vuBtWN9g23HyPFtsT24E
         S1ByeSDs64fVBbkz5soruT+QqKnsnoInpFy0ZxrdLP+LFNfaSXdgHTyx0G7AjC9OEIlF
         r/lCMFdJDb8jHvSqAWU5UmRx9RpmHHXrp/0MJ2j5XAOnkwb5V2sCNZC4NJz6mIP1JVVt
         sWfmM1XvhEoX9ju2hMh5Elxr4wFtCjfFGTlaweJWTlpH1MzOHy/ZkDvQunQ3UZlf7MFR
         flTGfzUEbjEWMNxbgUrPnnEvcAOaU2Ov1nwEj4q3r/t8WyS70kgeF3uLQYkbqIDswlxE
         7Cbw==
X-Forwarded-Encrypted: i=1; AL+hErEqWAyYXPjYSXXGEFxH8HgjdS0InfZ1KbWxMjSDQSZJgjlMCF8ZN3Vz05WGVMI17pJfj8Y3v3urGaloz4a9mQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF0ntBq9/o4NZOHRemIqugFyxdi2HkxNTFGDxtMmi9fpNcg+kNY
	5bG7JJAW6zSJWvMbatwYDKzMiNm/CMeNSkIvjJl0KuyVm+xdhLYZncOM
X-Gm-Gg: AZFdTZfynszOAndp5ojZ7fKF7auceboLFq/kcH1HmTwwUwTE6CmIdqcSYti3f12MG7B
	sJlZsYJCMbCuZyMdJfOlvFOrNkvqNqONyNQzA30oMd6F9zIxwql7hYdngxnSGC/53UEezswxu9G
	E4AzZK+cBi3XdYtHw5mFDHtMFQklpzZfySBVSvakeYJM2L9CuWLUyyMWiRD+EgKzjR73YW1Ax6E
	lZAAMjx/b1Rokquy7GNvrV6tSZ3MXeUQSC0Dw199kBkI1cXuLhG8p+Az6bk1ZCIHNOeC9+C1KfP
	9Q91EzyW4IPOTw2jzmVMG++xch/m3lBoVmITd0C3vAS9WI3FdDIDBhyJ7fyfPaAyBfEHaYvMgp+
	4VsHpX6SBj7izrjI6EBER3+syAwAqua1/Chc932Mq+RR4FpHrXyPJC7OelY6kI+qp1Q/1l7VVVV
	Q6e/PgiOrnaJUvNXrIJoh9f1RiZGx3kqHHqNxbVRLO08nF8RC64DhO2/EeoUXIat1X089qDS0i5
	ksJMpb9bwx6674jdAgO5NjVlCREj66FLTs8Yf2c+Jm9CdHTUFD9AvTCDbGSj97K0Td4UWevq5u5
	up5skrAKu48d5nAPkEJCiPYsRcE/6XWMOdIahJv+IcvI7d9KBTclXfh9ACNu744GPUYGpq+aD7j
	N71jaUbloPnZHhBCvdCLzekeL8juZzrHNk3XUyCdT1TlPtUKeFIy/tFaHDU3gLFQHmbsfZBDDtL
	kwOgwZ7uoWyETvkS5ZCDgj2Y+fh4Q=
X-Received: by 2002:a17:90b:4a43:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b94d17a6f2mr1176060a91.27.1797422427291;
        Wed, 16 Dec 2026 04:00:27 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:26 -0800 (PST)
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
Subject: [PATCH v3 2/2] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Wed, 16 Dec 2026 18:59:50 +0700
Message-Id: <20261216115950.999-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261216115950.999-1-phucduc.bui@gmail.com>
References: <20261216115950.999-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040028_330109_2807A5F6 
X-CRM114-Status: GOOD (  11.61  )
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

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 3fcb8cfa51e8..d0e6a1da370b 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1467,7 +1467,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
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
