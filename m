Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0FB606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 25 Dec 2026 15:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRm2OrPG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KU0gFEq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s77XqYcewPLmpl+23rOcHz8Ezm0dRuKZ1MSc8qDOQuw=; b=nRm2OrPG8AsyhxGDMtqPi9ibVs
	JvvcGtkqxuq1Z53u8JzdEa3zbT9QE3LNaTRf0DrHHCUh1zXDUR7LanPEVSKBAHui/w5IZtL1y1Hnm
	WDCfeJ6X83fwNCBNbkBJmZAgubzVubRpdfpSmIeOJMtm0RQIZaqig9Ee+zYYFw47XcSD8R9e0bAE1
	NZbD01X+wYk4+p7PhmelWAeUlOMnd7xtg8RfS6Q+HFwhWTHHs7FhZR/vOx2TYet3FdzvigMIChMQV
	f3M2PpqfPIy7xBnG3+cVtw/GgrUMd5Tqm4+Zv88HKRDluOZfmtp0e+b02+ljaXgncjclskxdnbKRO
	ZM8MPcfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh78A-0000000GTk1-3luR;
	Fri, 25 Dec 2026 15:22:54 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh787-0000000GTjB-1IVu
	for linux-rockchip@lists.infradead.org;
	Fri, 25 Dec 2026 15:22:52 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38d397221d8so10325eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 07:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212170; x=1798816970; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=KU0gFEq9wIjXlDmB70YqE/nEIhJ8fqI7jwpyBek23R1oHCAQmp9Mhq1huaIp84n93V
         e9n3hZt52lgtPS1pxAKo8rp4qNt7jvO9egjntLMNNF2nM1DMsvXn4MhIQx76XJL/b7lm
         izpNd46JRwyImka0n0zyU3iaId2g0LDYSnYUYUBlOm2kiSIlCEcKcLYu7IGkSLPFA8lq
         P9Rl4AXkh3Bn74xrNnpEYY6jdtvu+C7Wd/H2q0m+KJPW2b3lem5t/AhLynuGshxoYesb
         +IlwCYsXTZbdnzLS7qruCxiuQW/rVLkGQZowNcv8dg1NJ5TDXwjOIe7guj1Ry3vc6jb0
         E5Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212170; x=1798816970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=turQ9vRZipqKrWRGie8GH0H1Fxkg9XLT30edS3X866TmUugXI2/Crlyj2cGTNJ/Ytv
         T5S47AxDLAg369o3eb+8MPx/s5WyGvYPRkYr+5ikhg5Yb+BDAfN7puHdyKdcWaG51A9b
         wERhGj6PH3isj7j4n2zxLtUSGIrJoJtPxRY7x5729I5ha9qBmckdFi465fs/v5U/GVEo
         sSyfQEX4m9nOa8XLu3jhlkboMFIaw8Td6Gb2kY+bovCYGmYD63tOgW7L5f6EAVJMB3+F
         x05MkVwB8BdS2d+T1bWpaEHLm8+2qVxs8+kavc0ExcXsHuSEE/58wUitNfDEuz4jT9lm
         dZVQ==
X-Forwarded-Encrypted: i=1; AL+hErENpN14E4ybY1gdNHzE/R9/1tlgmLk3E3XgzFmo9cHxU8EhuGuymu7iR7cZiNtxlkudgYLg+5SW43HbUmAJqQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFZh1AEjGf8yeuPKpAFO4fQu1fahCdpuhXjP47FGYuxzwyk7I+g
	Ft+kCzuYrdUkx/CZyy/2iStkbMLIGQ4/G+pSOUB7UgRlf1pAeABuWIsu
X-Gm-Gg: AZFdTZdjb99zxzW7YAFmczqM2dBGPXEasT2o/cJ0VcI+7nr2pZXA6e82BjckyAcENWY
	CTnfF2kgV3VLg6/96VpOI+p04d+lsi5iTrgBPMXV7kaZwzqtjZa0tgKwvvk6e9Y1vh4KGdvQiAt
	B2TJ+p0nlpcwvcTMF/7/vsYNkdSZB1MKETbqAcZNPCGfyUxP2ZIFLizKQoEP0WNFu4LEPrwkMnS
	GxAWIxcIONRfIwHV4NOB1KLHxQ2xT4viG6kOHFL/4BrZLD/WA8Z1DeI+KkgNX4TbpfBmT6KN+9H
	gFejD+62tHJlO3euRpjVZIaEkhJqQ3ViB/qsGB9btsNJDisENqo77gozJyp8YRlbtuf4otEUBSJ
	hvJz9L0+dcH83qRxA9kE6th/HBAqNH0Hgo8nAOvd12Q61kjkSPoNMpkcOc0n4ZhYs5zM8EqvO0e
	2D3au2ykpsGtJWtsYGyLWtWqU2CJoBeGHIXalMt+z9JToNFtmflX/bWcEtz6MkyzHnnAbx8e9zS
	RP6mOcXhq1Zcvcjt7zR9jIglpJ1j6yAymSaK2qVpqDilRavi+a886xrh0QzXKeV2rNNsuqXG98o
	iquxkkFvnGYA+DmjquZmHbjqqTPlFugzYpDqyxK7Musd4Sf52nkXTfPQ8JLNeojFc3Xlph2JKLD
	1
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr15361432eec.6.1798212170090;
        Fri, 25 Dec 2026 07:22:50 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm1057923eec.18.2026.12.25.07.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:49 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bigfoot@classfun.cn,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode
Date: Fri, 25 Dec 2026 23:21:11 +0800
Message-ID: <20261225152110.4089097-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_072251_348167_82DB0846 
X-CRM114-Status: GOOD (  14.01  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the Ariaboard Photonicat runs on battery, the USB port has no power
output and attached devices are not detected. With the external supply
connected, the same port works fine.

Per the schematic, the USB load switch (U12, enabled by USB_HOST_PWREN_H)
is powered from the 5V_OUT rail. When running from battery, 5V_OUT is
provided by the VBAT boost converter (U16), which is enabled by BOOST_EN
(GPIO4_D2). However, the boost converter is currently not modelled, so it
is never enabled and the USB power path remains unpowered in battery
mode.

Model the boost converter as a fixed regulator supplied by VBAT, and make
the USB power switch depend on it through its vin-supply. When external
5V is present, the hardware automatically supplies the USB power path via
the diode-OR circuit, so no additional software modelling is required.

This restores USB host functionality when the board runs on battery,
matching the vendor firmware behaviour.

Link: https://github.com/immortalwrt/immortalwrt/issues/1534
Link: https://github.com/photonicat/photonicat-hardware/blob/main/Photonicat_rk3568_sch_20221116.pdf (Page 15,18)
Fixes: ba124e06ce7b ("arm64: dts: rockchip: add dts for Ariaboard Photonicat RK3568")
Cc: stable@vger.kernel.org
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
Changed since previous:
- Drop 5V_OUT.

Link: https://lore.kernel.org/all/20261102174450.3000397-1-coiaprant@gmail.com/

 .../boot/dts/rockchip/rk3568-photonicat.dts   | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..ce680428bf88 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -59,6 +59,27 @@ hdmi_con_in: endpoint {
 		};
 	};
 
+	regulator_5v_boost: regulator-5v-boost {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio4 RK_PD2 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&boost_en>;
+		regulator-name = "5v_boost";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vbat>;
+	};
+
+	vbat: regulator-vbat {
+		compatible = "regulator-fixed";
+		regulator-name = "vbat";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vcc_1v8: regulator-vcc-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_1v8";
@@ -148,7 +169,7 @@ vcc5v0_usb30_otg0: regulator-vcc5v0-usb30-otg0 {
 		regulator-name = "vcc5v0_usb30_otg0";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
-		vin-supply = <&vccin_5v>;
+		vin-supply = <&regulator_5v_boost>;
 	};
 
 	vccin_5v: regulator-vccin-5v {
@@ -447,6 +468,12 @@ pcie_pwren_h: pcie-pwren-h {
 		};
 	};
 
+	power {
+		boost_en: boost-en {
+			rockchip,pins = <4 RK_PD2 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	sdmmc0 {
 		sdmmc0_pwren: sdmmc0-pwren {
 			rockchip,pins = <0 RK_PB6 RK_FUNC_GPIO &pcfg_pull_none>;
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
