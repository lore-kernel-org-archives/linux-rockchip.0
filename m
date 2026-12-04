Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED796606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=its8pHUs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxsS9gRc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wohvduYMx7afZq3dnkgbOfOxxYxXt7stJz354p7oQZI=; b=its8pHUsVdCUb3hvKPxdHlWQHN
	368SOQmBzUrQLqLf+6bTfTkMKTEeIl2WbB9+vxnlY4zE2WKsNm+xLytIfTEy0XYn3InwpmQK8DWk1
	rmoUuNW8EhI8SbU07HNezPRG9a8vfoiAd+bZjsDGsmKhyduvOUwO0Qz4VhVixRrPcg3RFEaottoia
	vEyAn9MM5dAK4UFLz+wJrJUZoWs6kp2sEKuQHuVc7GaejJ7Su9fIJ86AF4geqbb6k+8e8Xf/wS6G3
	jUQXPrglyFVSB3CUlqS8GBH3GlMqjs9vYCur5JGRWYHUmbwqAwsT1ZJOgwpedBU1mc87H12Nu2d3C
	9qRdDmuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJq6-0000000GUxl-3RCG;
	Fri, 04 Dec 2026 03:20:02 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpP-0000000GUOZ-324J
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:32 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b53c453402so88065a91.3
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 19:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354359; x=1796959159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=lxsS9gRc+kK3E8UhOLrTLFqbtOIPuH6qk+UxKDV1EneSQF8TORfldKmMg8Y8Fz+oGz
         7oKGBNcbuL8U6VHtwAZ7AsOvLgL2tFFj2HmawgGypPmIxd/zY4W2lp6flUmL6mFlT3ME
         JFj/CRQwwmH16E4zvc5G410kLmrcm9b7RER7N7jBXk+yxfzaNjPWlktzMwLU2fxod7ie
         7exoVDLanrpy0nkZoHXps8zQcz7z7MnSfK2y5D8pK1gizhSPlicPaOMdiNOckupxK/qO
         RjA0V4hdkgofS1dON4kXKwcxvi9kOKB8ftCRvYefLZOJM71ogRVMwwt5Ipr8e1W5UZgn
         wAPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354359; x=1796959159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=fMFoRYa0Cq6bMugLsyXve+jM5tmp+UNn2uMyIapRl+Ihq1DnNnyrtHIaT/SFpW4qib
         ZJ1L2voNwJ5aB0Zhg2shCDFNIxWGrQKLBCo825Lrp6AaPJI/TpsXZYHExpjbCva+ZlMD
         8s+AQq9S1Vuy+FHVuIXl3DZkuG5sLbgTXCB1eYc24fj5amjiyQgPff6vq9KdCInShLvJ
         a9mL4EE4sTSCXaIMHCxS2SdSfYT3BcPGNrB/rJlkICrFxsF0GIGvssRkUehHOnVta3yM
         saaBvsgzVx2qqXTBkQAbBEAlbpA7BjmAa/NmNf7ozyq0aSKaYt49ehZRTZ5A0vZ+epqF
         yt7A==
X-Forwarded-Encrypted: i=1; AL+hErFddzZ5e/5c4ZJbhPtDxdMj9WkHpNwN+K4PAGhyZYOBW/Or9Q3Vswvi1y7TjExQYBXJK9mtgnge5d10l3G10Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8yhL5aDWVqMcXmi9z1DcMkUBCdFKfIRZGqAkvui685OPBfi3Fw
	Pn69E/kZUPbhTDaVe+/SdNmPOyZpQr/7HDwc84r/kUNCqA5irJ2ypV+A
X-Gm-Gg: AZFdTZf82Ag/4pxNKUcXF60ehJHiMlLBq6cD58HDPaUZY6btuBLrbiNgB4p3MF16dGT
	pyhJZEj4n9B5NHctKNjj7orhVy9A/JPO0npaXiK9ntdP/DlpdP0A9bdTNp2tkCUUDhID40JebH5
	dDheb67HC9IivfwSUopC9CJJzINzBuFBMQja+1jm3JspOy8xNrfbedfltUg+5VBaRSou6Z9RV1E
	WjsDjJwAaFdkzTD/h106QerRunimWi9Vzfpp5gL3f6uO5EeaL23su1HDjPeIA+hTnLRDjJQU+rc
	CIw1nDazDCxP8X+RbX3qx40u5hT7HKwnTnaCwHHADWbMRLM5BbLtu4zwyf0uSF8Yt1nmTZoH0UK
	1UuzUyLA6YMSWw2bl3rsFYdDBY9CSw33ZW56na1XrQE9rDZ1fAY/oNZoKkAvtWQqt0EVBpQ4bqw
	LEFM4gP100KdO4TdzgtppX/wwC3xVBYNkWN4n8MaEG/KUnCnWAodPAvHRX+MaeGLdgL+4aWI0zX
	j7M5flVhd/vrgY9BuzTuo68wgnesRVVzfcoxpZqPysgntk1++qEeWBLLYTg3DRoCXcTBCvr4uJJ
	mIpck6NJ7ZjOA39RypdfybKbG7w3/CSyGDnW4yXcvuNhsjLB31Ohwruiocj2k+sDv3F2H1ZP3+u
	y6a/eWOAuv0UpLVUJj/c7
X-Received: by 2002:a17:903:1a2b:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f1b9e67e77mr11159945ad.1.1796354358230;
        Thu, 03 Dec 2026 19:19:18 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:17 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:54 +0800
Subject: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2791;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=jOoW884/QWxzl0iQgg361AUaX2tfS/RGrsDEUvgeOSs=;
 b=9gkqoJ3a2U9D5AyxaUaXM+/NhFZ+liJBVBNSJWmza7EYzY1pJMRmX84EPiS7jvfX88wsa4mOE
 c/Y4Y/uaQa9BAWFPN19JfIThii37BF3YyYOpiH5X5JWK6U/DJOiLy3y
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191928_661569_2077AFA8 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The lane timing init functions write DPHY_MC_ANA_CON1, the four data
lane ANA_CON1 registers and DPHY_MC_DESKEW_CON0 only above a data
rate threshold, and the registers have to be zero below it [1].

Today the APB reset at the start of every power_on provides the zero.

A later change moves that reset to runtime resume, so a power_on at a
lower rate after a higher one would keep the old values.

Write the registers on every power_on, with zero below the threshold.

[1] RK3588 TRM: sections 22.4.2 (reset values) and 22.4.3
    (DPHY_MC_ANA_CON1, DPHY_MC_DESKEW_CON0)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index ce1bc62497c5..7a009d87a665 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1228,7 +1228,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, DPHY_MC_ANA_CON0, val);
 
 	if (lane_hs_rate >= 4500)
-		regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, 0x0001);
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, val);
 
 	val = 0;
 	/*
@@ -1259,7 +1262,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	 * under 1.5Gbps or equal to 1.5Gbps.
 	 */
 	if (lane_hs_rate > 1500)
-		regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, 0x9cb1);
+		val = 0x9cb1;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, val);
 }
 
 static void
@@ -1284,12 +1290,14 @@ samsung_mipi_dphy_data_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON0, val);
 	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON0, val);
 
-	if (lane_hs_rate >= 4500) {
-		regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, 0x0001);
-	}
+	if (lane_hs_rate >= 4500)
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, val);
+	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, val);
 
 	val = 0;
 	/*

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
