Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77250606A321
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0rhZk3Y2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2p17lOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+LoB/ojdIEMifCdMFz9Jja1a08iLwHMGyEI+6o6Ems=; b=0rhZk3Y2t/zhelb0uNE9GCyi8A
	vyic2gNT5sSie/Xf1zRvl9MLzhJGrCvxIU4IDbSIfeUTtIf1O/P8vJGj26mx9Ow0CF7vK1MaT5aSs
	Tt46eDUZIkcOEEcslVt9FAE3WW1IFBGUpBqTslSFfnUMdUv8JYdTpr2km8cE4Jk2djgbQNfyk0CbR
	orJ9nWisG1prOml7Bn0m5WKHHGk1IjoSGPVA4ykT3vtcpu0QybZxQjyUVpgEcntA8QLY5C3tMSgkY
	LPzE7M93Zeggv7KfYlc9GBe03f22Ez/6p90VIr6bTlWekMabWvxvOLxukbBeD3GJ7j49jQIFml6t5
	oF2HCtDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCc-0000000AOcv-0bnA;
	Tue, 15 Dec 2026 12:00:18 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCY-0000000AOa5-2DHC
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:15 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f05bc71e01so4063625ad.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 04:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336013; x=1797940813; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=M2p17lOXFNAPQ3AXJwOhU6H06ygc4o/m2ALtoiD2tE5AjjN4NKP6rLwNm5WBhnLKuG
         kqMVTKa1u5Fmx4a45/G3lK97M4lBK4GRO1/PFjtLUOM9aCmQUgNHITyqqxKmJYoF3aHb
         JxJgCnjrI+zyrzEDgdUtbIk7DLjp203OWKgL1Osq/kj6Qc3Q3uk+aaBEGgP6dLujQGFo
         vkeHCsEiz+nSIZB2zHG+a4U2FBBUdualdzANLCGF/aYr2OzBUypQ/WVlph/AoSQnLN1m
         f1ClsuSDFT8WkHhrixri7lXU1+5Y1zr1HRNUAoeliMr2GhroPtXUAqyikgk1Kh87WB3m
         hwMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336013; x=1797940813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=wPfqH3gdb/QfrNxTIa6XnwH3Kxmt/hStC6LaTSVXLgJSDFB32TWDi69TCiHwVPbE7N
         H5bOd/vtRr9TFWdaRHgOG0QJTg4/+/S2yT1iDEvkGdQ13IIwsfnP+y9OatMmDzhoqr+T
         jPDUtv6oGYBE5EGnBzonauL8ko00g3tXLLkwZ0bGF3CPgCWcBG+AoIo2mN8OVoIGCJAD
         NI8pLfom8+K+VMswXxFTjGU4aQJseRBO25uLgfly/lf9exvW2muyMofqY3F8l/i6nX1U
         jCao3E49J7l55mBxltW5LGQSov87TrKp04bkf376abTIisJ9C4KWp/WqQTNh1tFOZzd3
         Kt/A==
X-Forwarded-Encrypted: i=1; AL+hErHI89aaAdRhVWqWw2QpafEXsLb/uNkd0rnWIqZS+baVTdB/6+5mlNdC5fLsc/FRbgnrLCIBGUtKToqkC4e+eA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHdWuWS6QaLF+Vz/bswtR2YxKGNlrSeO5rtwqBxK/GB3jDt/IZh
	BUeJPhbZ+0Z+Jd9dV9J6iR0+byzyUiYyWo29jMbkC7uBsKNzb+OUGSMj
X-Gm-Gg: AZFdTZcFsIAEo8x7o3agm6xCnYDcWduHCmJfZvAZypBqHHkqpDx9EKJUFWlpd+i8Ma2
	3Oj28QiIQ0pdcDgM5mI4kpLYtm4o2E1M08ggbKoCqxVdMnXMo1fmNxcspJKxcxLL3KTPgC4b8Rw
	dZitVKyarXfN/DuMstMl1r9f6diJH0iD5xWK+W/2/CWGKlA9EAhjVaVH/P8GReaxtHzU9Gjwt2X
	ADUOAdbxJc8NmRqBYn7F1OvI1AcdTuKl0P8ssHtahF+P8hT4yaaLt7QhqgOfYd1Q2hQglX5WWbu
	RM38O+enfu6ysZOfRTrFJCFRqj3GWutvT+q1/G454eea9ee3J2wcYH2JRI8lhJcqPR4cSHBqts2
	9gKV+UO7sWkk3eAxyKw4TF3LXC+4AqEWDLBCD3pBZqCW1Zc7kxRiz/maMQJHj0Q2hI9Cfe+DQQx
	Tfrfx0axpjlaYdCeADxsPAcue6BUF/KkD8r4+j2u/FGUezS+UtIz9sBeMmx/CkQzS6VSfTK0q9f
	V+IPstJQ/VIzNsB7K/tnOhaVb2AStb//TYb4Y7qwwLEpuYFtZAjxemujlscAp4vsiK7cMW0GLOr
	oJ09PMV+9ysWQy5/UnAfCKIiK0MP+ujXONVi6UaePefIC0WH6J9vmpCbXm9ZBnWnjWDWbcuc+rT
	5NF7uzkQInmL7G06EZZ1xtN7wrAYTPNBiQ6H5qDUbbrKT
X-Received: by 2002:a17:903:144f:b0:2ed:34e2:a997 with SMTP id d9443c01a7336-2f4a94f26f3mr84804915ad.50.1797336013619;
        Tue, 15 Dec 2026 04:00:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:13 -0800 (PST)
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
Subject: [PATCH v2 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Tue, 15 Dec 2026 18:59:45 +0700
Message-ID: <20261215115945.207942-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040014_578005_0C7C5E9C 
X-CRM114-Status: GOOD (  12.15  )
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
