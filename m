Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D5B606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oCLfHNed;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXB9e9Z8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2aiGzEf0TYt692ci1TMixu29InJRU0g5S3blw/5oLVI=; b=oCLfHNedKmdPG9pUjJAncVZOjd
	Bd/A6caMob9dFgUjfD7hhScGOgkjaH8h5onRUOyT3y1dSH1ettdPbJ969KRr85OLoqeSpPrpeTHET
	4S5SW71GBbObEyKv0fz0H76vBYrfeFpbJiJ/OuQU0NsEsyZD22kEpOPg1TMwpyRoKyM16nWbUIK7H
	CfmLY+mTBQgEhpX3zu87DoVvpZhoDs9KQOYC3qWC2SfhyjnHU35gko3gmirf3LJK0rznQM+jZ8KPS
	n3Eiv9Ncss9FGS+VdRzScve6BswwD468XrkvKITSQyKJTGUJaR6ABGyZIcaL+LLxMXGhahSYc6Ypm
	+8YWjkyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5T-0000000Eldu-3hoM;
	Thu, 24 Dec 2026 09:26:15 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5L-0000000ElPg-1KYR
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:09 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b53c453402so391021a91.3
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104366; x=1798709166; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
        b=fXB9e9Z8mG0loRTUdPA6iKFZAYPS433b8QFwMl+Rce3wMMRi6XDaThH/HRpaRWeoHB
         DAeIY8+wnYByjL0diByJuQHjC14RZPF8DrHyfQSB5eE1g6Mt0Ut6ycw8O5AfDuHPXdX0
         oRuLv4P5fuAIM7pD2xGMUu/ms0xjFGqy9nOFaSamyysfcJN+NkKICEG+CX1jrjHW5BdT
         oPuvQjefLInETrgs20B4FCACRIt4JvRS0uhrM11QzBaaRrV4BeG07Yt7ZxV72GcNx9Sj
         CxVEMsH4IeWGJniQtBs1RHHgSF7SkH5dQoaoJFgZiVniC1gwE5wqMjiFExt5DqZL/gXi
         S+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104366; x=1798709166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
        b=g4bvbvLp6vC08zB4xZrP7XRNE/8+dZKPS87YueN3fS58xgYChVST15c6R5m1LqJIFC
         T5EZgdHGXNaZphcAndT04nMgeiaoubuAUlG2ye6INC6zuSCIRNxKNwXGbc6OqVILhcfn
         hF+YGdw6P0NyfJLsot2duQ/4oOpnK6Um7uFfalf8OOUn7cF1mM4pQcweUfRl9OL7uT6/
         TEp6BtvUKPfD7HQBTdTKW7v5mAl6re9QUsPTxZaGqyBuaKzRTdIid9msNow6UnUryJQM
         od+amfTnjhOqarYlgvi1Ok1ZO45s9tpvo5EiQn0bCpHq7m3fkMDaYJd1Y+fKzElPO7fz
         hpxg==
X-Forwarded-Encrypted: i=1; AL+hErEMqw/FUQrKS9jEtE3fLpOP63U9xGEICTXG3lI+WnpEh9MAGJ2KOz4gFTu+q3wouVyQVsXoxdohZ6uoBL+9Bg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFX2gIE/qAr3sU+dQx18Y8ktHtpIeIDkAGObWMzLn66ylOl3rBG
	cV4jJEnxtLqRPqGC7DPn9Z0802XQv5/Eayk3gMQuCXMDF4gLI3patBnB
X-Gm-Gg: AZFdTZej6EoNBvUSmIeh45SkeNm//bZvbtQ8mdXGBbr1mYD723b5fvkliZHJMSmPSDe
	TFNlYQBnTECbSFauaYsv7osTuyCRVq+9VKXpEW5CrB0zxufkgxA18j2UaUurBhszhXSnq7W70Am
	if6LKd1fFaRnOD0iqPA3RORGTVJ4ESif9YJuRW64MmSow/CvpW80iJ73f9pdEZrEyG5r0FTsGnN
	IhDQX2p36V7MWBWVjLXbN7Lz4RrqGbSDGFXTpMLJF3k8a4RHm8oK+w4e4u76P103b93WwfRmW8d
	XmVwpKibWOF3OXL2CQdRJOZMFIr9e78CIUkpadVuX329WfhYV+ZsevfdZyxslbY3/nctbDthIu3
	fdDNMye0asl+iwfEpjSYumj8PR31mh9a6gdv/vS+k2lLU4Li908FSFVD7U8HHThoYh1xR/E6wQC
	6Tbs5bqF+zTWL1Do/37KgRHA1kZsQggdUNPkq/PPEiwFLfgC28yCsxHor3eNd5uY9JM3aBrqzoz
	3fCzSAwVsBS4KsD12r8pPimJ2AXqgbyB3bSU4s+c2NMHhQjaCV+LTw+JHJn4QVXUt3SSL6FCZOF
	obmaQ4mI8yQfQoN0kb+TCbbm6nlUxQnophxYMT5gXVb5fSAtdXUZR52zd3tXZWznji88ZQM9P36
	RU4JZYb/fcZ4sZY/ovJDvQkdIrTCWV8DWmOm33GXFhQ==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id 98e67ed59e1d1-3bbbbce2405mr9974619a91.6.1798104365538;
        Thu, 24 Dec 2026 01:26:05 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:10 +0800
Subject: [PATCH v10 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2731;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=Xw96QQuBGXY164kIhyUuYsYAKDgEAZGC7ssl8b5erOo=;
 b=Oi+RxIjNHRGSkfXPcmJ2+khB19xy9pIxSnIfAnURYd544ny7TkckGzXHaJGhD/Hh7/ZaGbOtW
 2NKCG0oFVtRDC2EpoGEFqAfxeD7mITTI7phJszz2cxruM4gAWlEpwnI
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012607_353821_E1C5B843 
X-CRM114-Status: GOOD (  11.53  )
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

The APB reset and the BIAS references have to be treated as block-level
[1]: both the transmitter and the receiver need them, and they only have
to be programmed once. They are programmed from the transmitter's
power-on path today.

A later change registers one struct phy for each of them, and a second
consumer coming up would then reset the block underneath a PHY that is
already running.

Program them from runtime resume instead, where whichever of the two
comes up first brings the block up and a second one no longer resets it.

This puts the BIAS writes ahead of the per-PHY reset assert, where the
TRM's worked example has them after [1]. That is safe: neither M_RESETN
nor S_RESETN covers the BIAS registers, and the values written are those
registers' reset defaults.

[1] RK3588 TRM: sections 22.4.1 (address map), 22.4.2 (reset values),
    22.6.1.2 (reset) and 22.6.4.1 (D-PHY transmitter start-up)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7a009d87a665..d6acc3e2d448 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1346,7 +1346,6 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 
 	reset_control_assert(samsung->m_phy_rst);
 
-	samsung_mipi_dcphy_bias_block_enable(samsung);
 	samsung_mipi_dcphy_pll_configure(samsung);
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
@@ -1373,10 +1372,6 @@ static int samsung_mipi_dcphy_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
-	reset_control_assert(samsung->apb_rst);
-	udelay(1);
-	reset_control_deassert(samsung->apb_rst);
-
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_power_on(samsung);
@@ -1667,6 +1662,12 @@ static __maybe_unused int samsung_mipi_dcphy_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	reset_control_assert(samsung->apb_rst);
+	udelay(1);
+	reset_control_deassert(samsung->apb_rst);
+
+	samsung_mipi_dcphy_bias_block_enable(samsung);
+
 	return 0;
 }
 

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
