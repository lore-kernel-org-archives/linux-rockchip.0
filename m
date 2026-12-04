Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB92606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZsImne6x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdwnQbMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7vzQYf37ys5kH4OXDM+8lJetxVEdogdl0aCnaZAt/Vc=; b=ZsImne6x1TUbVwf/r7Sfw0EMOn
	kDXeboe8/WkQQKZVyaD9+fHk80/QOaGz/IXBgEdVk/lCtPXyjJFzWYDBvsuV7xGwmJopNw+st7rr0
	cawRZTuJBJPFmo/7iRjWht4/r+jvB/AVroYBkUcf8w1p81aFosSl2PA6lcF8jHurP8DfbW+xyW8Pu
	01hHv5wknQMNpboUFs3yeQoXqZOHPpaMrEndrPZqMD69qkd5DUoNEUnpTkGoYLeceg/+ckSEClKXO
	o7NUfQSGC6YzwXjmsxCIo/UZooiG7xpeGKVqN9+a8c/fgzL8oIwGiemB3dl+f9GtDuOs6S9xByJjg
	82jlgHhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpz-0000000GUnL-2ysq;
	Fri, 04 Dec 2026 03:19:55 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpL-0000000GUOR-1X9C
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:30 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cdb86da313cso87960a12.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 19:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354355; x=1796959155; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=zdwnQbMBPSREBEt8E0h0yL4rfQD/ycPWSI2Ss8tFpTcTcFgtGIjaz7//hK5PJYx3hq
         Mj9wx0534eOy2rpddNgCrpRQ35oUZRWiBzxT2W09krjFdbYi14u5JO12aIP3eY15cyZ8
         9tXfkUKZTvF1alB6PlPrpNVwR85BBl7TAR1oSy45x3SxfIGASwRzF56BrV610Cr94vgr
         z44OOgXBTQBhcJ1ZQhjs+zDwCFu0OqnObQ/u/tMai/tZLNnrSsbLsEZtmEbFslEWets9
         Mp2WfHoHrw9vNwQWkQBIbY28/zKIoPbfmPEAiq0lPDEKpHB9cT4FgnKykrdBZh7gTvaz
         IO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354355; x=1796959155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=klHBfOiIZc/D2T8f/LCMq1mcxVtmWjy7i4UuSjVHlTqJN8NSYxnd7HssQDYC2ci9eN
         Ex6GB6XajAtThlC5Gy7PPPyDODAjiRNUnundjtuqJnUIE0dvYwZillkncTzraEsKOQrJ
         DVnSVqtO3Hyod5sgRtoHIUz+NfYQ9YbcZKUS8QDiMVXuKLgchyradRKcEKJ9BORxpBcb
         K9tNhudMmyMeI/B5jEfQa6nkUo4IzYiR2P2H1j2o2pySxAPDmW2mpDym3QCm2XRHPi9S
         0h3JpaXINwK+4bYu01ItEqbM9EM9DqIEh80N748Eenp3dktD5MKztYTDW8Jgg+VD1rLS
         AjZg==
X-Forwarded-Encrypted: i=1; AL+hErG9lTvPlyqglXbJ/+nkBo5fYsy8Lq276rLnm5QKgoKBoQK9s/KeC8vjzEmz4nLuABDlCKbXiRl/h7ZaonlNFA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ywCa7u9uFcjByT9WnBwwksHQoNbxsiTyQ+HXsGYeJSTM1rtbZ
	9WrbUkNhScZ3qON9k5cVqz1qXKyOd8Wy0oq7K6x+iNq7Dfnf2110pTr3
X-Gm-Gg: AZFdTZe1QOcpFyi9etZIRsGw+B1F2u7wPj2a7txQa/T/Uj961WbUosQ11bI18hYkyNQ
	G85QXsb4cXETWlkCdAWVP6tnK1ssJec2qrY4JbPJ3MbLnsydNkv/ha/870HCZgF89CpjDJcXKhw
	iX50VZF7dUcyiZyI2dA/mG9jxyxC5f4KN/Bh9637gylN6WAbWyWKoXKxoRQKM4Jvx4fd5dFJENW
	fW/QeuNsaUhvcTBOLOyF8f+UWtijtCFlEyubFw47497onzOQuBQ+p9aDtWnlX85mHqd7eydcSd2
	TU1q2wsya4PY4+jEDA2EMMdeaVzSpS4dI/oNBHwtmn6H5oAB427xeY06t5qYXnh5bQJSQwA4qEQ
	ll5AdYOSSLObxdE1u7HMH9Fpfk44AxXuIekzJyrBRVRQE6gR7zO+/yrtKBYtVe343XCO5R1r5BX
	6dL8F/J5qu3/oucOJ6KXNev9gZdKHjwjiKgbjw5XbkE+gxQONyX0E/hR+7+Y9gZeDSniS55g++3
	y138xQao7Qbs2dBUeunZS+y5ghEEUXZeNyaM/IbLYQGsyFddAKG7YTlTvPZ0j1nytrD4SnOoINT
	y6Eihs7OqCxY7JcASx4R6q+4qwZ7BV2jEZb39nV4C/7cjm8CXyYOmzOToifTwHw4SGvnP9GHRU9
	nxFV2DAGyVLNkx/Dadyod
X-Received: by 2002:a17:903:240c:b0:2ef:de59:1af9 with SMTP id d9443c01a7336-2f1ba0c8808mr10026995ad.2.1796354354165;
        Thu, 03 Dec 2026 19:19:14 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:13 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:53 +0800
Subject: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1650;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=W4uqFjWfli07BWEGnXyu4qteuMVlaJHZHz3TMUadK50=;
 b=qQISLB6G0QS/VgtCLn5NewIZN9qxhG2F3JI/o2yhUvD3zqol5cIicOJh5WMePLZ94lF0Jpe/1
 cS6fcvDTN4UDum0qnfQuClktEYdoN83XQnHG12Fwv2szSt68ZtbbtEU
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191928_169796_C1B20CB0 
X-CRM114-Status: GOOD (  13.09  )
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
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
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
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
