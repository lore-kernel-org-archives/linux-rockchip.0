Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF90606A333
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=imu3GBgg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0Zofsxu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IWcUilDRgIMGPiCXsq8vqMbHtpm8SRzpzzpP2cIyY2k=; b=imu3GBggvIPPGTZj/Mb6F/z4hX
	76xAz/84tRK1SaSMcQboBTOJY8ulXZBmIGq3J3RvfqCZI9gMaBYGENu+thQNr0KolmFDZBWpDeFBy
	G3ERLe4fPLaHTzid1OUcRhr9vbeIt3UV5Q2oOd+ofWmeDv7pkvuWcHuPoU7ZW96v2lnB3jax9et19
	ckiVxrIU5AK5YiIxCJ34xyAdn6jEB2ooPWc/gUFB5ZGTDdJNec9DoCf+Q/wV7BL2GTJIECBZejhTi
	osp4yCckkTiAlSOMaj4fvOpWX6lCPGBQaOXkVpHr2SjPJFqbGVzc7LvMvTslDWs+80oJd3XjpkO6X
	JUmBrX9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4f-00000008LWD-0V0i;
	Mon, 21 Dec 2026 15:13:17 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4X-00000008LOE-0V8c
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 15:13:10 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so3121396b3a.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 07:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865988; x=1798470788; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o61Lv11GgK1uV/tsvQAQaM/OnV790LsztHQ3Kit1EZM=;
        b=O0ZofsxuVZWQEmne92CV3Vz1BOmLv8RvfmXYuLX5Slx0m+fkN/XPv+re6WHIiwAGbj
         uuR9uhFY1QEuF8bnxE9NO61O4L2GS5qOjzGDVmJxp5/xgz4gcQ8Z0pHuqxKF1I/zVqJK
         t3XgyDVyySRAVgSp14/9bdkYW/iQyq2lLdRVXxfo1GxEOGgmBqXj8tJJSEuQAx7oQvw+
         j1ra68Tk0l4I8gBvYYZoH96IkSpT9+S0Y1kxv2UnuNluQK0kvuXUwnfdPLODR9V6DgQy
         C19XXCL0YQYXwnWkDx8JfMOKBmSqYmKJXV67GNXmcwiCaZzfyLrwjN5MHU/1v+EIEWKM
         0eaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865988; x=1798470788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o61Lv11GgK1uV/tsvQAQaM/OnV790LsztHQ3Kit1EZM=;
        b=Iv382wvg/eANMbBs+YLy3hw2QuwYzmO3l1GOdaFGI22X5MQixUfISNye/a6n8G6lAO
         ggPnN8afiGO4uNw94GJD/6YM8Cu8s+u5DQ477vm3Y3lm0LEa/yPhe2av8ST0rbc2Io6t
         a7/tEdWWMkPqBAY4YLb2+BdDS1hFf67vVZv8whGSxKMFkY45csRpwqnaNyTkUKlP+ult
         9pZqhcSmwQp4LL1BOgDi6Gbd6K9iiHrNw661ypka8SXtdrT2dSS/unFY5VDrsI5C6KHT
         om6NGf50b6CE/EmOXAf2BahsKVOMKflxsN9jJmPW7Y9O/f7HSu3BqXG6fJNLBr13b9Ex
         Z9vQ==
X-Forwarded-Encrypted: i=1; AL+hErGojP03KrZlY/2AdDv7+TCimr8CamCDhhYk1n43Icfz//WSTwDzSpFOtGKYsunsxr843g3BU8HNysZMNs1DYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEx3hsygZb6hmqNlSNk4OSuPkkgcoeKTXULQSGZvXhX+BjObkO0
	hQ/Pc7xmO/H7lCIYGT1VTsiJB7qzC4qm0vibSWPRwZ56JODnn9UcUBxt
X-Gm-Gg: AZFdTZeUrqTgdBnSYCeiDDkM5AyDjTuS5IGSlNHq+XPJ+KKxcrsQYI+JkTH9XJkeZQb
	8SerH3bRdSrj/hOtizhRo48ARJ+6RwYUNLfku1M+NLJ7u8QfDJdnbeavHuosEtia0M/HQVECIEZ
	aQTvz76IHODjRtcUgHjPdaYxxjZcLvXk4QyK7P1du1oU/g8DaDkJrjEV+/C6948FPy7OaFerpQ/
	JKx9sZddZPnxzEDR6+BikkG4RJv6ZKsxn0srzGSdg7eJq82BXlK9cDqznL6AlUnxjzGUIn75mhM
	8gxLme8EgerDo1hUFsERoNTQUE2ObXXIi7DMQb0uyY2v7ngherCz8Rw7IZ+msdHQSFYaCFcI7VY
	6qnrVC++jJ+AkgPfWb/i0e/2kOZrMW8GIzmDnd2gJvQ2shIhDrqvhV+bFwGLbt0yFmuv3PDqrPj
	iL6vMlVMfJYLm7EaRJDV11n7tg9iuyCkG4a8FXJ1oUlCTIfsbeE1me7N/gan/MIkZX0ipldb20/
	+Ivyc8BCm1uPKFAYg8GIDGeNUYUuhuuPdtJe+OdarQIL51MdDqe0JgLhVIuUi3icYo3Vert6t5n
	uX11qEgmx/Y9Nma/Kst+uiorDVbevjCEgcywHTn1WnqkJ/cOXQBuSnFfCM4y455jH87SmXjHwd2
	+Ep5Hvt/9D58eovf4HGBX9fUWfCStApvJOpOuAE+7b7V2Ypox7luA/6Dj7TEwrMTUuB2rv6TMQM
	X+F10=
X-Received: by 2002:a17:90a:a88:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bb9f9de87amr986246a91.19.1797865987811;
        Mon, 21 Dec 2026 07:13:07 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:13:07 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v6 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Mon, 21 Dec 2026 23:12:47 +0800
Message-ID: <20261221151247.245950-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071309_162262_ACA44106 
X-CRM114-Status: GOOD (  16.72  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a device tree for the BeikeYun P1, an RK3328 based set-top box from
Meibeike.

The device tree is based on unifreq's out-of-tree Linux v6.18 device
tree:

https://github.com/unifreq/linux-6.18.y/blob/main/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-1296mhz.dts

It has been reworked to follow the mainline bindings and conventions.

Hardware description:

- SoC: RK3328 (no PMIC)
- RAM: 1G DDR3L
- Storage: 8G eMMC
- Gigabit Ethernet port
- HDMI port
- USB 3.0 via a GL3520 4-port USB hub
- USB 2.0 OTG
- Two GPIO LEDs

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 253 ++++++++++++++++++
 2 files changed, 254 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 175c788e698a..e8d698a46b3e 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -28,6 +28,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go2-v11.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go3.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-a1.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-beikeyun-p1.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-evb.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-nanopi-r2c.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-nanopi-r2c-plus.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
new file mode 100644
index 000000000000..12eb7b98c2ac
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
@@ -0,0 +1,253 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+// Copyright (C) 2026 unifreq
+// Copyright (C) 2026 Jun Yan <jerrysteve1101@gmail.com>
+
+/dts-v1/;
+
+#include <dt-bindings/leds/common.h>
+#include "rk3328.dtsi"
+
+/ {
+	model = "BeikeYun P1";
+	compatible = "meibeike,beikeyun-p1", "rockchip,rk3328";
+
+	aliases {
+		ethernet0 = &gmac2io;
+		mmc0 = &emmc;
+	};
+
+	chosen {
+		stdout-path = "serial2:1500000n8";
+	};
+
+	gmac_clkin: clock-125m {
+		compatible = "fixed-clock";
+		clock-frequency = <125000000>;
+		clock-output-names = "gmac_clkin";
+		#clock-cells = <0>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_DISK_ACTIVITY;
+			gpios = <&gpio2 RK_PD2 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "mmc0";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_WHITE>;
+			function = LED_FUNCTION_STATUS;
+			gpios = <&gpio2 RK_PC7 GPIO_ACTIVE_HIGH>;
+			default-state = "on";
+		};
+	};
+
+	vcc_sys_12v: regulator-12v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_12v";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vcc_sys_5v: regulator-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vcc_sys_12v>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vccio_1v8: regulator-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc_sys_5v>;
+		regulator-always-on;
+	};
+
+	vccio_3v3: regulator-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&vcc_sys_5v>;
+		regulator-always-on;
+	};
+
+	vdd_arm: regulator-vdd-arm {
+		compatible = "pwm-regulator";
+		pwms = <&pwm0 0 5000 1>;
+		regulator-name = "vcc_arm";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <1400000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd_logic: regulator-vdd-logic {
+		compatible = "pwm-regulator";
+		pwms = <&pwm1 0 5000 1>;
+		regulator-name = "vcc_log";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <1300000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&cpu0 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu1 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu2 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu3 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&emmc {
+	bus-width = <8>;
+	max-frequency = <150000000>;
+	cap-mmc-highspeed;
+	mmc-hs200-1_8v;
+	non-removable;
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_clk>, <&emmc_cmd>, <&emmc_bus8>;
+	vmmc-supply = <&vccio_3v3>;
+	vqmmc-supply = <&vccio_1v8>;
+	status = "okay";
+};
+
+&gmac2io {
+	assigned-clocks = <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
+	assigned-clock-parents = <&gmac_clkin>, <&gmac_clkin>;
+	clock_in_out = "input";
+	phy-handle = <&rtl8211f>;
+	phy-supply = <&vccio_3v3>;
+	phy-mode = "rgmii-id";
+	pinctrl-names = "default";
+	pinctrl-0 = <&rgmiim1_pins>;
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rtl8211f: ethernet-phy@0 {
+			compatible = "ethernet-phy-id001c.c916";
+			reg = <0>;
+			reset-assert-us = <30000>;
+			reset-deassert-us = <50000>;
+			reset-gpios = <&gpio2 RK_PC1 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&gpu {
+	mali-supply = <&vdd_logic>;
+};
+
+&hdmi {
+	status = "okay";
+};
+
+&hdmi_sound {
+	status = "okay";
+};
+
+&hdmiphy {
+	status = "okay";
+};
+
+&i2s0 {
+	status = "okay";
+};
+
+&io_domains {
+	vccio1-supply = <&vccio_3v3>;
+	vccio2-supply = <&vccio_1v8>;
+	vccio3-supply = <&vccio_3v3>;
+	vccio4-supply = <&vccio_1v8>;
+	vccio5-supply = <&vccio_3v3>;
+	vccio6-supply = <&vccio_3v3>;
+	pmuio-supply = <&vccio_3v3>;
+	status = "okay";
+};
+
+&pwm0 {
+	status = "okay";
+};
+
+&pwm1 {
+	status = "okay";
+};
+
+&tsadc {
+	rockchip,hw-tshut-mode = <0>;
+	rockchip,hw-tshut-polarity = <0>;
+	status = "okay";
+};
+
+&uart2 {
+	status = "okay";
+};
+
+&u2phy {
+	status = "okay";
+};
+
+&u2phy_host {
+	status = "okay";
+};
+
+&u2phy_otg {
+	status = "okay";
+};
+
+/*
+ * The OTG port is routed to through-holes on the board and is used
+ * for factory firmware download, so keep it in peripheral mode.
+ */
+&usb20_otg {
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usb_host0_ehci {
+	status = "okay";
+};
+
+&usb_host0_ohci {
+	status = "okay";
+};
+
+/* A Genesys Logic GL3520 4-port USB 3.0 hub is connected to this port. */
+&usbdrd3 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&vop {
+	status = "okay";
+};
+
+&vop_mmu {
+	status = "okay";
+};

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
