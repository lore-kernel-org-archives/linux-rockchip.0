Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD607606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z0mQMS4i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vey6ILzk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3QgdgNnvZQkmEicqSyDoITELzBmtoMBsD99jLo6vqJE=; b=z0mQMS4iit+t/DN1GpGdB8ysgv
	jLn0zkSLUdSFfXs1OUO5Q29KVf9dYpJ5extm3EEotfTgov8i14jf5N2B4KVhTI6ovzOHRucew7oM2
	C3IN7B1es0VmBQoSOH8MGzRoD9Fq3r3+5dOWVhzTz9kTVrDkAMiVEpeAbTKJt4bHvHXvyFPu9zVDU
	QYQyR9DuWz/kNTJrjbpmUH3bsiQ9BSP5KKu6pXmP2hrRLg9CaS2pNvqKnMi/x/lkIeL5FlbpNpZw1
	CWZ4F17uTVPYK+V4w5EZr0uao8giSKuIts/FWF4F/mUyg8VzGnNqSrEwSivoTQpwBy5nwpiB4FHX+
	jpqCuE5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2c-00000006Txi-1c6S;
	Sun, 20 Dec 2026 15:41:42 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2F-00000006Tg9-2RzO
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:22 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-387486ad5abso6206986eec.0
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 07:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781279; x=1798386079; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=Vey6ILzk9VI5KLM9NsMWM2DrICqnNtaGlU+JWYcTrZ1eIyLujSBdh2R5qgrn6QaJJp
         JG2ERqZ1YGkGMDea6lWBnBbiOQbCJzAzt31Xz6K/5F/ZzwiYst8rRSVxNsOmgwo3us5p
         DhfjHIONWdmI0hXInv6Ss5bDsEGI3gklumUwpkdKXkC+g3MZxGc+Qd/hCEe3nt8bKWp2
         8mOXWO1uQGusFqk7DJXCG6ncKtE8Qrt8XYGRbELid1Sp2G5nPl/+jzsyR9gGiSh0QqrC
         6Qo3bsfpwvmXNokk2Mpm2HkiofTVqaFk4byTGEBbo4NwUEVHM/VQRLqNIoelu07ae9uE
         Jxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781279; x=1798386079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=FFW6MR9/YeO3yiZxkEo2ne5ohFYCLSMbUAWBeO/H6fBaoHass4pyGme7Qs+BD2pthn
         Ff/yQC8d6JndxYzgz8LBae/i6IC1+cAtrq+sZsVSu1Z4xtWyZsJhApF9Ignd+YKlLzyj
         t1UV6yeOt7nBuhSfHMklsUGLQaSOmNWGYYTTsHtkgso+kJUgbZGycmKc/tij83+14zaX
         PWbuLDgIR2yc3HTIfSfoz9mMcq/VNgMAKCkCy+TN0IEnnEthPU1eH13aVRxp3yJ85a+i
         Y4xhLXf1Gl2T4btA3Kr0gTXEPzx9kz7U9RjbBx1F7cVyfrmqpSmuhtZISk7BnnZ93EsP
         R5sg==
X-Forwarded-Encrypted: i=1; AL+hErE0mHI5/pAkDtb1N4+VVQczzTQHqeiu+FatnoxedlqOQRXLHUwTPjFi9ZGrEyG1edcAGqLMY546YAduOzps1w==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9AT5NTOleTVLrGtcu0p0FPrua8gcyQ7Idx/zzOrXLeo60tYyL
	dMlt43/6+C//Z+CL2EjQ5zF+tRmn07keBLNcf1MMCqmcAl3/dDge4Gvd
X-Gm-Gg: AZFdTZd/IHWznhko4n0DEf4fWwjFk0aDhtn5KIKOs/YQqd4V/3TmoH+JtP/JoQxKNEt
	plj6YqWUFzGs2MyuwTOMJ2axPNOMR8WdnvYs0kAD4fbatE6YQkAlU3jYPQLmUjZnbfBtF3sXS45
	thq27cCa8xrd0TqYcFUy76unzy9sILSiKpoG3v0cRh8ygFTgkzmoDn1p7ezUs7wL8ii2gnC9qWR
	2GovMIYdeAaDoJCIIpZv4ZxAd0X2s3u4kGEXKWckbbrX5q1AXda6YSXbYRiqt9niPNPDTYNaLT/
	owHv0+1fXCUMm38UOMhHfrriQrF98zTJQ3DUaGgDF0Diee2k6FXiGZi1+s2pSbXsdjBJpJhthRy
	NpxQcztw1SBAc4vDSmP8FjiVJ0Kg5vMgV3aiNgZNOvc4iTlcZiUkve+AlfRPw2qZ7LiFNgTL/Sz
	fDu3knaXFOywd0tg5KonIiNnrfMou9vW86NXjM4hLnEYlXJ88kRQSytME+/LZONf8bG0HrinaXS
	33IBLch2VDmmo9yJnaeF8tt7PiuXWwo4pqKnBKU+yOK/PRweBK/I4YJNd4sn9oIfwDOmoZpi86d
	/Ie8H6nnTCYvP0q+VnCj8KJPS5WrInSqxxW66hYxI6a7kdc0W4hKTcKePFD2HCCLHJBk+I6ehYs
	0hZealks1R6fqW/nvk2hc
X-Received: by 2002:a05:7300:5415:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a9a3c1a21mr6872199eec.14.1797781278613;
        Sun, 20 Dec 2026 07:41:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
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
Subject: [PATCH v5 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:55 +0000
Message-ID: <20261220154055.2545623-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074119_633029_48DFC89A 
X-CRM114-Status: GOOD (  17.83  )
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

The ubi partition ends 1 MiB before the end of the NAND: Rockchip's USB
loader, which every flashing tool goes through, reaches only the first
261120 sectors (0x7f80000 bytes), so blocks past that would keep UBI
headers from an earlier image across a reflash, and UBI would refuse
to attach.

Signed-off-by: Simon Glass <sjg@chromium.org>
Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- End the ubi partition at 0x7f00000, 1 MiB before the end of the
  flash and 512 KiB below what Rockchip's USB loader reaches (261120
  sectors, 0x7f80000): a reflash through the loader never rewrote the
  last blocks, and UBI then refused the stale headers left there.
  Angelo's layout; the reason is in the commit message
- Add Angelo's Tested-by (given with this layout)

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
index 000000000..324faa09d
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
+				reg = <0x00a40000 0x074c0000>;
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
