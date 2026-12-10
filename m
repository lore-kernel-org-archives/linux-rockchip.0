Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB1C606A327
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lW8sipJd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4lovzNn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j5wP8g0N5B3GbTXgSGebKTVOCtNJBB5t/8n3OdvIiyI=; b=lW8sipJd/dH/jgkOuTHkj52IN1
	dFN8mUdNC/8+45/gF+EzY8H8ssmX/4sSs5ORUlWCR9sntgwx+qgG6JvXciRDo8S2goYYpenkzGUtE
	ltwHZOpnUEU50un19RLcko/0Joc1VdCfMY8sUbn1tqMoEyRvFVsRky6KsR+v4GdRWcoHmit6Lycaa
	oSCDYYehvit1znrXKUZNgbCD/iHOrieBX99pcGUy9TbxwceexKAXT1MZmUk/LzpE7VG8PV14d8Qtp
	aFGLZQntgMcDNvGQRNvLnBIHCG4TNpEQn63viqkgIGGlqneaep4pAjyJKD4lE9lZB37axrg9HShaS
	BEm6M81w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsy-0000000FB06-3DQR;
	Thu, 10 Dec 2026 13:08:36 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsr-0000000FAtO-1VuD
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:33 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso7097485e9.3
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 05:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908107; x=1797512907; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=w4lovzNngQZBC0w6Li8HnOY0Ilbf9YzOr7/YyKBPnOf4oyGEuEguhHfscCVZpol9k/
         yrYuvGhZgg1WYzsSB+k4gzT2MdZGQNPECiTerKCAyrr2JhWvAIk/hX11Zhz3fpEwRzRf
         MxwiA9JLRuV/necP7cr7pyy1c6G7pYBh9/3G8bErE/fioVIBL49JVXb3aFalmv9zmS6u
         n+JVEL5gyGrEjzxvgKdgfmfn54ju32Ft1RY2f25iYXfe7WxpSgRHKCj7c5GzvTnfxMZM
         YQEjcmkevy6zBhIN6Zta/z2B2pxHnCWGof0L3IsYKR/tykKudYU53DJWS0JVMg96Dpp6
         0xMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908107; x=1797512907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=dchGBNGSlY0cLM3Qs3HdX3Ap/jt2doqx9uc4xhQehwVptTvNknFd0TJi88841ApdmY
         yTZoDSlr9FqspdgEEGsnKbOjam0vHUbDoBmlTGvQQoLYNSDmJRp7XuL8j7NS4cKFF0sI
         4dKZ+lpeqNm4c2CQHo7o7uB3Qg5eoqsdo/c/nlLCH67SSPvUmtoy3QRtZtnfUhWaKGWl
         fddmzaO7e7Xp1FeBiSZlK/a2mgngzCjt4un1LeqOg5XrZM9eIYOILzULr7qfdkocBucv
         ySPaDzP50OFm4u++FTzuh7UsYTt+4GwHaSkl3UBFHpFl+5qdFyayP0vDc/43QAF0b97c
         w0pg==
X-Forwarded-Encrypted: i=1; AL+hErEf17ZxSvLQvH1EnyUkHHfv4f1ImGVUPjX0mFs+gH8uFb6hhOC3tziWOpJ3iqnN9Nk2xvV0BQHVhliDVl/85g==@lists.infradead.org
X-Gm-Message-State: APuU4Z+WIfw8Y0/1LEPjD1p4NRRYimdb74FmShe6R/EvCIC9/1i38ewP
	RSoBxYDMlQgKZ01zSffgkkxgE0+2uhO/US58NPlCJycFgK+sXdvTeJn/
X-Gm-Gg: AZFdTZe0PKHVw8Eypk6hgmNvjLLuYxvFGJ0Q5WDUUWK8Mz962ME+Uqh1GzHoHmz5LjK
	WUXOzWfCWjwUX6C5Oqa+jmDNXg+X+WPfZ139LGNHhzecy/UN4OG83sAEu/rNj4r3XxnuD0E8qbf
	TVO8ZHPeUjoM/OYAQo7LPcQ3NNKPSXLNwVQ9T/0Q3PxFnRtxZaFm3aKjlIyq4MJ6uD94nBrwneK
	JSicDoNQHjqeIf6Mh1E6OyG/AIAu+GwAqTS2U3OwAfDbUnnkPi2GSgq8MbftlEyINkVs1zwCrqg
	Ph/031l74jequXlvwO/6/tOmjk8Fd798QhAAlRJBkuUg3kuABESp3s9C60gW0y4zLgDHRRFxlBR
	ySZ4XMfvyHEYM2MohvaYocAP9EWVIuJ2Y4y2gE9aSN89CrU9cnXsMBPDqYizFWuybXXb/gqpsKh
	V0GuwXEXJKd0OhiZ8qbtw0nqKpYVW3/GLujJNJjGq9VcRCg0BBvMDcOwz0d3h4ZtG1iO47s47oP
	yIQLyJwQysly6AosyWZFyRfxPAw3XQM3FyamgXkycsl+5FnN/yd0V4F7dAhOfYuP683M1hYee++
	vrht/ZvYp3YO4uGDgZ40g8CY8h1RSe1MPTpIJd0zzBwfFxtP4ow=
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr117303865e9.17.1796908107258;
        Thu, 10 Dec 2026 05:08:27 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:21 +0100
Message-ID: <20261210130821.2029783-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050829_432890_05EB67B9 
X-CRM114-Status: GOOD (  13.04  )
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

The Luckfox Pico Mini A is the Pico Mini B without the SPI NAND: it
boots from the microSD card.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index f1cd927e6a118..ed1b54425c9bf 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-a.dtb \
 	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
new file mode 100644
index 0000000000000..74fd37804600b
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
@@ -0,0 +1,44 @@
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
+	model = "Luckfox Pico Mini A";
+	compatible = "luckfox,pico-mini-a", "rockchip,rv1103";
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
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
