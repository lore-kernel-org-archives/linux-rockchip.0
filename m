Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6EF606A322
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D0p3PYVB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfAV2g3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lCK6Tk+t6eO6kJ/+yOBOPQNRbW4ku9M5atf2btibPUY=; b=D0p3PYVBYDJbX+7tuQpBMNobem
	1XVWB3rC0iuIf/19+99uYpM8yGXNGT+Gtabc1RRZDYV9Otp+ezmELTJAOHAUnC8NG8gY19W4MvBrn
	4uDg2B/9dalinCR/N/xIbZb1Vvp1S2PRGi7nkCRy2Nhx70TZQY+xi2o6AaUXqTHE/f/8naydlumus
	LfS/PKkj+bK4dQwrGEJO/LyGDHGxF+T0Z7ktBJynTU6qtSGbSi/38vny10s20aAgD3TK4C9T/n+/v
	mObpyn6ZqTrCNjgi2rTraWZ6jDUcDcWCarhuH3iPo8Af4X43Ns49nXyxzhtLxQOvpmJ2PXcoXHMCC
	xH0hA5bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5I-0000000ElLg-1qTz;
	Thu, 24 Dec 2026 09:26:04 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5D-0000000ElFr-2B1q
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:02 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso277780a91.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104359; x=1798709159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=wfAV2g3LJSkgCU/sHYgsdjMXY/9rASwqDMcYZ33VsR7VyJ4t8wvh15caUlKW2Z8ZMd
         KCNxMnqzAFpU7pneHMwu3JA7d40E/VBadPVRp8DqLLOq2R0EVPlULQoKn9XqPUHAcry4
         2JFtjQdnvSweIXqxn9dOMiMCiYhDBl0O34XYCFDBNmR5E+gMNDc1kky8tPXeSuIJR44Z
         +9uvv0Pwotn6FyjmsZKuPJ+gH5z56hNGCcEMwbWkz+Hs6jFTe7nZSC5fSc0l/b6ykMRR
         mMb698qiLCgmwLxyKMZCWiadIHUisq7gHx3Ay8dQmIIFS6f7Byy0ght7+RU90q77S9LO
         4edg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104359; x=1798709159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=LqgOV6DTh6UznQE0mbxpxHL+5AHdv9kj+6mCJQsVKgLLOx+g/AcJLeZrqyRe4VfEtq
         oWi55DPRcnUVcNnGAsJw2qZMbDNGZ3e5vCimhKMY4Sb8gdZkU3BX6K5ZbBUfoCaoxaxz
         L0ddiax8k2Z7B9vo91MKX5lHs+WMcQsbpC95rQGYixPaNnNBCk73aQN/lTxbap5NBu3k
         QUBMhau1UqzxZyGIUtwcOAVqSdQp9HJucYak4DXNSgI+0bJqzO3vRuNYnnh+5mfpbsjH
         0o4CMQ1YO5315tfv5rAcE1VTfZ3Zm4/IyrF6CkQuabnmwdy4JxTcvHVL10guyKP3lz16
         wd4g==
X-Forwarded-Encrypted: i=1; AL+hErH2+nl7l28vYpcI+qpBYuZOJqdkz4d1x7CR4QFWAAVS9vnJak5sODFqxez9lSp9bUXpVgxbp1VRFSd+/eAULw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFCELa/KZ04dq0a07n29x9nPh8aG6bw6g/scBAAAlGI9bEJcReQ
	6JB4qsaaj9YArEGnOZsppR+5iA+Yt3tRKbLTJczmdIGSIOaPPwYsXOR6
X-Gm-Gg: AZFdTZeY61CvVBRtvj7WJdP8kka5yZSJbkO2z6VbsFshLgE2zXyrTRnOtZVt60LIhaK
	hqLLqfPkWOX+LlAvuxtrIbJYhuSuv2tVDNl5Fp9Q8HipbnriJUscqI0C7/YRBP09vsMAGs/TW7a
	IXsqMBrV0D7I8cLTOtE5dEHOHJWDk3Tia+sKrt0D0n10QDC3xYsJnbkFuF3Zr/xC8HkB8qnIaQm
	Pqd30HUSX1sd7Wz1rS6xeoesSEyXBUFZD0U0uAh/B6wdAFxn7obhqyfFWt1OZtVwVcpRGaCjD9b
	IantgAg6aiEvciMw1gTnxS4EftxKOv8DZHyE+aU9WAh2qw4SG36VvPKagPG9VyeA76XHv/5dXF3
	/sk9wKHXr6H6GBkiOxrZWbun8jEjwKpIVFM3MsFIkjjKi2MBZjquFFIo7+wFzDeZOipzLFo1Juf
	sphBN/3fgLQKlyb2BLxijO7miW9W/M0xbx79NpDMRasy3pytpIIGh0WzT3XhfFdQhjwxyilW/a5
	AS6aTyop09N9wAO+mtFcG0cZAaXiy6TAVIEpdv5xeeKUo4FbmdJw/+3L944xvw+PdCxwpVnDqIt
	He0vt7RKxyecYSsliHrgRMhJ1rZWZ130eaWMZk2b4Aa3B3l4vd041LY8RMfVUs0ApmXMPffdO/Q
	KbrT3cESzrITsug/bNckS/xAZPA2SnnPGr12dQyZr49o5XhDaVmVR2XptROEkmCE=
X-Received: by 2002:a17:90b:3f87:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3bbbaec49d7mr12581661a91.1.1798104358279;
        Thu, 24 Dec 2026 01:25:58 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:57 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:08 +0800
Subject: [PATCH v10 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-3-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1805;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=pakcFtBtt+O8jU7ziEaV42XDA8xQmwA1YpWxMz5BpEU=;
 b=6vgnEAOFtJie4hJKxp1d8x3Q5bjWhg7h4iV017fwlmH3LevC005qLwXwu/thIgnOV04JcJOQ3
 nFR8JuSg+npBFQ9FwmsIHqE+1U7zwDW5eSQFaOSXzc6RbM3WbXUaiI6
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012559_598904_2D7ABC4D 
X-CRM114-Status: GOOD (  12.65  )
X-Spam-Score: 1.5 (+)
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

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
