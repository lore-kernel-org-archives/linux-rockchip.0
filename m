Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F61A606A32A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hfD62wKE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1FdEsmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cX9TxbncuBYPYIIDM1s5xBMuK4RzgANuptxFkUTIsIA=; b=hfD62wKE8hPQZ4Omdl3FjtbHio
	iEc3jECumNeKg49m2rlIdNKIF1/rqSHPbHEVAjHOz2I+ng70qndBnU6XFALcMNofgC+aJOFzZaW13
	0EgJoPX77Ta/2QoLdd1oEDP9Ici2bPMM1yIE/o/oFxihze2ZiXegdLitLYGot1k80Ky4BmY1zMeVD
	MN0cIQEA0/WveBfo9Lx0zILOaPRCSNq+hLGoP7ubbqJu+lE0Dw1qKz15AtZXj/u8n/htnYpKvwFUY
	RbQ/85h8w2KbB9Qi40drdpU83L8f+nXHFHQYkwOaISqmrk5ElyrHpZaPnD70hAuUdBc1L8TFQYlA2
	5KYWyarA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5T-0000000ElcU-1D8f;
	Thu, 24 Dec 2026 09:26:15 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5H-0000000ElJQ-2UEv
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:05 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so347580a91.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104362; x=1798709162; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
        b=T1FdEsmmKEoGH/kfG0yWLfoF8qyo0AQgaWXui3jDu86VivrX/f4xJNQSytDDSV+w/D
         MxFlBQNL131y5XKtGtnmCgqprwK7aIioZMU8cd+J3EAVv9V+8CGgctVVkh0DWrfCRImV
         W1fFiUu4qYkw5+Z9wFOy7F8gcUP/c1wQowMjBm8f8+IRZmc6LTmHxipE9vgNY+NjTGLc
         MzzZtnoqrDMzw596vB2ORmnaQHAGIBukif7ahfoM2Oox0k5v6iRhm6+Zq34ABLZlLIHG
         2sKoNYNZz4j9tAOnuiL6LMJYuyQMERqXLEUSRtkTmqHCvz0eOeoU0j3yBCKSdQINsxnr
         1VZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104362; x=1798709162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
        b=isGrghdvvvPLW0V1LtHNk4R3Y6sQ7CEWV0cjpouMzugj8bWFBGNjsWidhuR5Qy7ELP
         ypVX5wsTwqToxz/2z3wD77LdWkMA+s+e7xj7UyV8hbyB9PIEAF8em2w47SIBtstQEhVM
         wkA5tQ4Wo51pTJagItO/1jdiVlgbn1RfqjiucTIhJ5ZCyN66g642h/lLFWY4bi8pfy6G
         ML84eBSaDue2YXCdZG0fq98pVkHqg11cbfx/lI4BMfqhWttb7Y7d5BIvhwGqpTpjmASY
         +IXAYSLEdFgbTNkC4sy5wr8JlB14HUvNQ/oUge6fwJ3xaFlNyRcjCTXiSPqDUH3rVvZO
         cQ0Q==
X-Forwarded-Encrypted: i=1; AL+hErHY3e+tCA3Vp0HC6VNrUuT9puvmKTrBmO0RNjTaQTQgUvp5roobzT5vS1CvbQoZfJn8A372bjSbIG76bMwRNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFU68XwH6sLxw2HFAe2cOaC/Z1mIY8t7QJCY7+6eOM5ovueMSia
	wv0NNOGJuB9gHOTtyZSh7tIvpHUhPnfr/EmrNyDrygublemMpYw1L08k
X-Gm-Gg: AZFdTZfZkfcZgIK2xa+AXjILjun7MpwwsaXBkJu9fo3PcrhLj1/yfiQ8rXNAFIWa0c8
	YeOBU20THrN7PnlhJVtX9dbTbpwMEM3OpVUMx0bPq9TOyzpt8SVZbxevUTX+CSiOTXZhc3dXDCd
	jGBIDzK4QToiF1fbaU4+s4ke2mwkN1wxNXifKUp7YpPhU0NRpxR2+yol5JTBgkimlP9vbEUU0zB
	NVFvUrwvbyci/ykUn38ZsI5PnunWYW4ehwWgs8iLXoGCtdjXvjKzFHI1dg0r7la4mRtBENwYhPI
	Leejx30qQC2aiRnCjZptVX+HlDwY0cHzyV6zaThAzxlbg7VVR3KFPifKktFzjPtekuAprbdxtnQ
	V+qoIEyxFW60RyyY7E7lUZSCfBfbcGLCYmq+LLyvGhTg8SxDPcWLb3c41CYwL3MDEwl7APLrbew
	ePSqu9CWV3wY3Ap3RCLPQHXs+ltIfKHGIUmq2sNaCRQCTUYSsEqzKkg2H7/nY2vcu6nHbyVDgFR
	Se6jUXbl1VNVtLTrexI2/K0tX2yeMzcMocVyyUxEFsVMsURdzFzRkztSjBu9cBYOAJIpM9JG5uJ
	IsAOGgMcpxbNc81IMzW9Ypk5Zfb1OATm5GjKjtWhuGJjyWs7LUpnwEUvxdn4AJd3txpO0Fn8Cbd
	RjFmWseEkAZjwND10RPmVz3fDlehpKECuZv1Q3RTyrQ==
X-Received: by 2002:a17:90b:2745:b0:3bb:f37d:efec with SMTP id 98e67ed59e1d1-3bbf37df3f3mr5392278a91.0.1798104361976;
        Thu, 24 Dec 2026 01:26:01 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:01 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:09 +0800
Subject: [PATCH v10 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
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
 Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2946;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=rcNPNIK3lwPqMgAsso2GLtMzRe7L2hBY6m09ZEBThrw=;
 b=AFrl5wMHkiSREpOoSvQrdXU9RsaK1Ait2xCgBHIYT6WXmubPwDvDvMSOWKyxcfodQCBG8MRT0
 dvK9cMo/kaqCm4QmRsEAoObxcDpHeRXMIJryVAAr5+U3+tAn7QYzZi5
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012603_696471_CD71F4F4 
X-CRM114-Status: GOOD (  10.65  )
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
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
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
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
