Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DE7606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tFTe6nXO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVEOvkUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jo6q9nXcuoZZv9JMoFZAPEr6SaYPuUJIu3ZxXovkcRM=; b=tFTe6nXOCA+h+M3/HbzMJuUJit
	TfDmQsTGEc18TVT6FA6OUZ9avos/ioTzahVw14NhSUzr9O7xNECWrNZ0mUYtlB5TnCTVoiy6KgMvl
	EUJHf8JVpB2ohfAe5AWkIyshnh1PbLoNHVOSz18V7AHQiiec+3uyQ/UjMoYcCvjaGPT5Pii3PX3cD
	1dQAajse7tr4eByXS5RNiIqQHdTj6db19N8HQlBNhPBG0Xd3/lteSR0mWzKioyKvLMkXlPSiULyi7
	MNNH7ynZ30OlKTq3Tn36oF8znX+v9fvofAD+h0a78mi8gmxdkU+Z/X3EBYJvybBGvZuE05jyzKPPZ
	K1IOLD3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayYA-00000009kWS-1H4m;
	Tue, 08 Dec 2026 17:00:22 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXm-00000009k7h-0rs5
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 17:00:00 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-15ea896ddc8so6231869c88.0
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 08:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749197; x=1797353997; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=AVEOvkUnUmp/jF88LV7QdBH5PSfKcvp52ECOrpEFn8HqlDZQmh4VOhszhIfRvuk2bM
         bNYiYhj5BBZdpd6zqFcPHLY+6y4yUcC1KBSPwg3mcHpEV+VReA4PslPlQNJiCHCzvCcO
         mh2XH2UvLN0ROEVLtr//TVEkvaMbxnVkyn5Ht+og7Q46wAqewmExM1jtsXhQYrZ95HZ4
         05ap74xTpePKqljc5pHSP90QjGL7UTMAbbYGSbDPc1EA3Rzuw98mawrPbXjoE097Nd1i
         SJaIy4EtI5J8gyGp8920cPc28XnpiaJybWFNJU1VeIZSNt9Q/QDvngJ5/nchVKJ7AabV
         YQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749197; x=1797353997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=NB8c14hh1KfuneiEQUi95bTsbG1KgahHqE5VcgP7fN8WQiV52B9irBFFIi9OFDnUx1
         ACWypmgP7XzOBNYIrHk/as8YOneMFASd/qNGEL9K8JEP7M+NE2plK1jiJnC/2iar+s/s
         LU80cphPerE8uZKddWTbkKvpLmQslfZrExc0A0TKleEnPLBrxzwk0MCwfUIUjEoMdOGC
         z+dmQ4EowtC5FW7sXrH08lmAAwiyA0PTmHoE4v8nUbJt4PstKQUI/WgoV21Sefb2i5Sf
         fEQ3B0aSmbNtTycNn0XdKkB+e5x44WaAMvEws220NknqYWo25XudLWShf5tPCtTOGGuG
         5XzQ==
X-Forwarded-Encrypted: i=1; AL+hErEYSEuPMfdRAxslCYaki5+IjGUcbJp8UeXnJ99p7zVw2bYJ1q18kUFeU9o4W2ye56Sd9HpEFnkBxBm+jPPl9g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEnrGDy3ESn43h7oSNPPvx5cgsBwOkunNbI14qOgiCuS8IMhP3o
	nQKxiIP+wWsrjEXNqkQpfNL27E4Ft5hHnGDtYW8SKI7WUtdf4MDSEaM8
X-Gm-Gg: AZFdTZcoA36y4gymT+ecgA+u930iDvGEds2hZk7xTeW6+m7hMyhaB63hy2SaRnSROI8
	ek0V/fiqRlyRppe5fynAj6UGPDXAvM9fGZo37H6eL7Iz3iLO+g5ZNeMkVKog5fZGA3naapaFJJP
	ZJi2JEOuNsPe63F7t5jcwuHpX3LavyJl1BMpvaJACO95A2NLBL/SDjAjIXQd62K599PR3Vw2EmY
	FOuKUJvGLoP+Z9F1m32rTkER9pXIWowMUVX8aUP+25Ay0jUrGHti88yszKG6fSIb/VQi38RolK8
	R8mItyFfHzRjIXdkhYyJgMr0KaDKVJ78NYEG10G/qIplPVLAs1jD/1hVb/mOm2XBsodoEbP5K1Y
	xzXgjksuJ3ZlWThyrHvdz5fDZzeM6KSJigV+F/1niLKOXE4uB1JNNl1o42DYUbzXV7L1sUuX+0H
	+dLjB0XPQvyR1AMgMAcK23AO4MowpdPUalx9X9GZg0X9hQGwquGrT+hWGffRt2f3WJQQcyvc0W4
	YTOFN8eiRWI58rEx6xV1lNOdojm0O/URfk60HfFzA2ea2kZk4we+OSJYL/eDd7eNo5tFjr/7kqn
	CEQiCpiEpYDIQaScaaPshWP8arvWxMyIBhX275rRRJ6Wa6iiAKj2sjn4Ead6wndyunC1z/Sd49L
	kNI+fZpxdmb8PAg2hP6L+
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr69323eec.30.1796749196953;
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:48 +0000
Message-ID: <20261208165948.1280063-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085958_325810_632054D7 
X-CRM114-Status: GOOD (  15.69  )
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

From: Simon Glass <sjg@chromium.org>

Add the devicetree for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2, a 128MB Winbond SPI
NAND and a microSD slot. The console is on UART2.

Signed-off-by: Simon Glass <sjg@chromium.org>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v4:
- Drop the SD card and SFC pinctrl, now the dtsi's defaults

 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index e9f9e0ac3..f1cd927e6 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
 	rv1108-evb.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
new file mode 100644
index 000000000..9f377d865
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini B";
+	compatible = "luckfox,pico-mini-b", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&sfc {
+	status = "okay";
+
+	spi_nand: flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <75000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <1>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "env";
+				reg = <0x00000000 0x00040000>;
+			};
+
+			partition@40000 {
+				label = "idblock";
+				reg = <0x00040000 0x00100000>;
+				read-only;
+			};
+
+			partition@140000 {
+				label = "uboot";
+				reg = <0x00140000 0x00100000>;
+				read-only;
+			};
+
+			partition@240000 {
+				label = "boot";
+				reg = <0x00240000 0x00800000>;
+			};
+
+			partition@a40000 {
+				label = "ubi";
+				reg = <0x00a40000 0x075c0000>;
+			};
+		};
+	};
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
