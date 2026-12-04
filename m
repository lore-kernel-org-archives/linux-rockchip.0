Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7E7606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WpOm9vLq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onuWgTdJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eV3da3FMySnhvDeqCjRB0/zU+VcRLEjctYyyBpHdtrk=; b=WpOm9vLqWCAV6iOtYsM9pOQ072
	AwutouMSHXEKxmCcd/BGWKHk6HoVPYQ5jO955fheF/0PU1aqXaRXSA5z+CaJVHhfnzAevi5Oov/xc
	Ng73+zqfWS/FjGLHGabWyXG7F9LefA0v8Zx+aO3vPiVkrdR6YEQl1umWVgTEDU00EVT0B5CYKsM1v
	qsheui9QOzGSQHD+cfyXkfPDvRbdH1V4zXIhfG/QpfjqvAQn/wkPDImGCHgjB8xIWRGDM6+PreRAo
	RAddizptyMQj3TRH6JYibroW1QYIIcbh3k2jBMS1QI3GZSB9j2ESTvo3nTbgEx6qHjKgH9hGFxDWK
	KhqOZHRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJqc-0000000GVHL-2BqI;
	Fri, 04 Dec 2026 03:20:34 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpf-0000000GUa5-3f5t
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:50 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8d6a109a402so22337b3a.3
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 19:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354375; x=1796959175; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=;
        b=onuWgTdJsBTmaK+5kVqWwAVNSEDua3KAu2hgSHRxFGzxSt+GMts8ww8+Styrp0wxB7
         zZ9/aP8ojOZ9Syt4foUNU84PUxrf6xzQdETJ1pYs1FFdqBIsidPhxA4QxVTVTwHzCi8D
         /2l2sbWagiyvgh6feNoy5VOdp1hXDkOsawZTvyTtfF8+GT3Tphnr6GGKpbrkqZZ2vSSZ
         8juIEgLpQsT7JkTBY8TJ1B2IWnVDcpsb+6dOGt+SdXmBZIlnjkJKjs87fJ5ux5fWryZc
         3w//cZSIIP91jIO0IMFRWwkd055opDi+ov9kQuS79q9+lnzQVpKIAmcsAtP4dHnR9NDq
         PhGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354375; x=1796959175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=;
        b=My27QPL4FFS9hZCRGiOYuoFPOp0078xh8fBQa5iZOhCVyIJdvQNWGR4DRn0PATrXuv
         ma4pZvNUa6DZw72/s4mMJ/jH2TqJhzrzaymkfI+2vcOlizG9N5jMnMNuWiUipknToypc
         v9479fSa64IM/caXWFTfe0r734PstrGhEkLL5k8okp6pgEMs0Te0hUkKU0yKR9YCLuLd
         5q4MI1FFVe1te1X7wKlOMOTsDLf3sHBvRcmcQi+6Yhs9Rk0TY2Aol/yrQnk/8cYNjen+
         Al3qogIiQuUyFiXYz7Oo5WlDem3cGzYfmQgI9wbrATyGpGiyuWRupp2gALcO0qXQpaoK
         OjIA==
X-Forwarded-Encrypted: i=1; AL+hErE9tzPdW8KM4rgJMjooCfjGBndAG5kiM48hwMnvhb7CfBFsiPOE/ik4CGIo8vnkyBdj0ihNuZEwj1/cXvpyug==@lists.infradead.org
X-Gm-Message-State: APuU4Z+epJZ/5XUsClMUBcyUNZmjLuuUE4AoocOF9dPcrwK/EK3kwrWd
	IIqPu1zf0VsZ4uiNIXOFAlxW3p838ikpCn7Q+7P1HMtf4xUyZKbnzuG5
X-Gm-Gg: AZFdTZeROkLQaGmV+WURpFyeHVe34IrbAvPMPFBJ+KaliQmcTPx27gQeWj5mahSfvd4
	IINhzbWvMkbR8rVfAjauQj1ja/2y8C9X+lNveS3kO2gzURxIT3Ui7+V4yGzC6y9ejpj3wiFeITb
	lbbRtTyxwQ97xFsiKd7uOilm43KnjUy8LqebDGsKiSx02oeLSEd+oVbpb+sd5zATXvzuGum1qV3
	ahchnwQc5cGqvrf1vgOXcMG1n7GwUGrNI/ZzH47NVMxp2EdD76iJfPFfuJ6LlNnprrpr1wC6sai
	SHYU8f5z8y6UeL+Z+oQzIce65/iCkt4TGK6UW6RQqiJ5ZjHtZmabt7PUOS1JeownQNqC+Fut2WK
	qaSVvqK2O3jnAH//p2hXBI63IcPQAOjuvyCshQwwh6MuM93NfnHMM5ufVj4xpygkbNpHvx91akO
	qRHoQf/6HLF4Y4y/PJmh7oo6ElyTxPkZfp1XjIBTEOf++0TyyH3CPLiO1odWCNcVtKNZVfHlwY6
	m6Yvqf5IWT1ppU1MA8YprmG0OEr0SnEemVi9Gq+G70eJDXvj5RRnCrhsbAefkPRcKYGTDBL1is/
	vDAaL/dF9wUS5Wy/zaqfRC8g6MY2XuWYz6VC1w+YLXDL7T4UxTiGT+MoZyH6/AluXGG14eYQGx7
	AaUXfN7EVP2XKHIWnFrks
X-Received: by 2002:a17:903:1b0d:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1ba128fedmr9528315ad.4.1796354374665;
        Thu, 03 Dec 2026 19:19:34 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:34 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:58 +0800
Subject: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3409;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=AUaZkHQE+oIVR/HqA9GOtYpcsUI8tU79Ey4oHVifaMM=;
 b=YLKOrtpx7hc+PexVdn2Z/8F96OF6bZcs+LEbJCs9YUUm9QkHqYl14TaLfMX8P+u5RfZfYlKmg
 6PA4x/aUN5IAtyc0Jc81UbYWoDfMVnw6OfwtLB3dF5dsfelsgQqr4kk
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191938_847202_2C0B81B6 
X-CRM114-Status: GOOD (  13.41  )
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

The binding now selects the PHY with the cell and the mode of the block
with the phy-type property of the provider. Read phy-type in probe,
D-PHY by default.

of_xlate() returns the transmitter for PHY_DIRECTION_TX. The deprecated
PHY_TYPE_DPHY and PHY_TYPE_CPHY select the transmitter as today, so
existing DTs are unaffected.

A phy-type other than D-PHY or C-PHY fails probe. A deprecated cell
value that does not match phy-type gets a warning, and the transmitter
then refuses to power on, as in C-PHY mode today.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7517cf4d4068..ee1c8f5219ae 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
 	struct reset_control *grf_apb_rst;
 	struct samsung_mipi_phy tx;
 	u8 type;
+	bool legacy_mismatch;
 
 	const struct samsung_mipi_dcphy_plat_data *pdata;
 };
@@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
+	if (samsung->legacy_mismatch)
+		return -EOPNOTSUPP;
+
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_tx_power_on(samsung);
@@ -1557,13 +1561,21 @@ static struct phy *samsung_mipi_dcphy_xlate(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (samsung->type != PHY_NONE && samsung->type != args->args[0])
-		dev_warn(dev, "phy type select %d overwriting type %d\n",
-			 args->args[0], samsung->type);
-
-	samsung->type = args->args[0];
-
-	return samsung->tx.phy;
+	switch (args->args[0]) {
+	case PHY_DIRECTION_TX:
+		return samsung->tx.phy;
+	case PHY_TYPE_DPHY:
+	case PHY_TYPE_CPHY:
+		if (args->args[0] != samsung->type) {
+			dev_warn(dev, "unsupported phy cell %u with phy-type %u\n",
+				 args->args[0], samsung->type);
+			samsung->legacy_mismatch = true;
+		}
+		return samsung->tx.phy;
+	default:
+		dev_err(dev, "invalid phy cell %u\n", args->args[0]);
+		return ERR_PTR(-EINVAL);
+	}
 }
 
 static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
@@ -1574,6 +1586,7 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	struct resource *res;
 	void __iomem *regs;
+	u32 type = PHY_TYPE_DPHY;
 	int ret;
 
 	samsung = devm_kzalloc(dev, sizeof(*samsung), GFP_KERNEL);
@@ -1628,6 +1641,11 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");
 
+	of_property_read_u32(np, "phy-type", &type);
+	if (type != PHY_TYPE_DPHY && type != PHY_TYPE_CPHY)
+		return dev_err_probe(dev, -EINVAL, "unsupported phy-type %u\n", type);
+	samsung->type = type;
+
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
