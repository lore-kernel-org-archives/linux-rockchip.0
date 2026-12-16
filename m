Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3689F606A33B
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OdstEqGU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGobiNlG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Subject:CC:To:Message-ID:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SKKMs0Cfw50vhNKWagtdpaOLGD/d4/cDqGBydUQKKDU=; b=OdstEqGUTACaAF9TPIQKrV7GQe
	SQuRFfEfRVORZyNNiivLnkLhROKzgHuFU5DaIFnhTKpCq9qnq7IeFRRLvPo1W9IhfGQOiOwl472ou
	BQ4Y0hIVk9YWo0CFyOEvtRBtqLzCxLwm2UgSDjhET6uCQ1WbO8cD7yW299HZzgHFXlflkA+fK0xRE
	3SzKioLBv8bp09ABn0gbLqd3aLkB1RsWmgCDpVQJixZN13Y4mhGb+Rku1LuWVgnyiGq03U7Z5DAjp
	WY5tEsf8wYKdGlvSCByV2EiPo8NZhJZbpkEskTVlmhQnIUH7DmLztwvw7gcN/SuM5kMemIlbOs3xD
	LUJ3UkXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrUd-0000000EIEP-24HF;
	Wed, 16 Dec 2026 16:04:39 +0000
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrTD-0000000EH8y-1tRc
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 16:03:17 +0000
Received: by mail-lf1-x131.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1348696e87.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 08:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436989; x=1798041789; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=FGobiNlGQ8is1XUvAipGEvVfk9jYL3bJRW5WaRTySkE+3CtiiF3xGuq1nMHHQXPW/c
         QvsWO4kB79xb3fsCLfUaymGSlz9J5bYa3tb4Xftts9aBtwVDgJQkXHKqaddUahfh43Pl
         y+ZgxeTV2lEQ+pXbiUPazzdBWj7dqd3HTiCAZKZZzW+8xEO5qMa4CXvnJYipWy83gqx1
         eonxoSfHrEpfbREv/cs+t+jA8R2PJxnNyXnXjXnen8sUEa+tFK5yIRW+KzX47JJ79Reh
         /IgDxn5aefJbKFcfQ8GUNy+vN8ZwxS0QHKxTQZnGh/f783T05GnQ4CuCPN6xPqc3MEuo
         IOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436989; x=1798041789;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=CGKSEjiW31Gdovtu2dyzXmya16wLnzy4yB6XqeGGOKUQvCwAc/BR28IBPIkExozm5z
         J/3hwTzbXQo56UCj7v4xStputcuz8ochUFJEaFbh5bHdvRKHRzGRmF/LgUMKJh6hetfJ
         VUHQXGhz1xaGsWUE85nwyaH4YLAKnh7Jh94IW8WEgXd8d6wCm4kJHlVnChOoWTn5AHgb
         dS/ZpctQqQ6UbRx5/zWobYF9VXvdLs0qWFtyn+QUsSrTAsr2T7L+Bf/c93tBvKT4nFrW
         RzzeH5GobMIpIMDXd95qd/ZzD6p5/rwtsZ6B8OrkuwiepB+X6Bxaz+LWgR//tD/e7zdG
         pIig==
X-Forwarded-Encrypted: i=1; AL+hErGg/cBCRx2NhRfJplp8J+HlwgfPIMChQdcF8xuHllxIfvs+M/TM/scvHv6bDBI7Khpnz1plF9ybb9IuF01wpQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGsxwpIbMX0G07Zc4m2T+TXbeYU8ZDfRtyLs1g5VURukbGygk96
	wCcvbgZsuJSDeEiz3aAhDODJMFGyEHYL3v6NllmQ43quRaMVsF1fmjkf
X-Gm-Gg: AZFdTZfSnlZtmgBlFUOPNoLpW7GhhSXixSGR1NCgYglFK2rBMGH/ThWGcwdZoa6VtBj
	IhkAyMEY0dkWDSpeFFJu0EMo5j+sXpso1hVXCCPiJcWA3MUizbqWyArwRZbnzzNViDPYkfefCs6
	pFqWWJvQpbEVw5sVuypHA2k907g2TJo9HQdN7fpi0pyo9nZA3vNtrhp5Bm8vDkBm98qOcqnH7qr
	tEP2PZsr+JXZpzOxMcLBT2HZQP/CHipzKC2V+xVmIDW0JIFT5KNVsKoVbUxFYrsgudPCh4Msxz/
	3VW2Tfbpl4l7iMZdAdJ7eK34jN25KvQll0+RVg1OLjtD9GOIk51vWvq4SJ1/3Npk7h4sK1bNdEf
	LlsiWvWd+31VzbIcBcwAwsCaoQuDyd3NyDijCPMqCmKuzQkFiPyRhvbc2vstOTPgQ6gJd5lNEWD
	Bmm+lzXoDnc6IQTXmsn4ZncHZdUJL4GcxXSzHkrO8B0bokycLibPAbddL6MZ08YDvMoTLmILPdr
	WxL2u5QdwthGMB4jxJnwPMu6H6zThdPfzY35acBl6E2PGhKXBuTTt9Lice94BcFtXHvGHv3UF8E
	zwLq4k+9sJVHiK2Vi3ddYsNMwBrZctlloLUFYdX9vm2DnFHzvgseA7LffA==
X-Received: by 2002:a05:6512:6485:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c54bde0a34mr894694e87.14.1797436988893;
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1295932e87.35.2026.12.16.08.03.06
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:41:04 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <162956978.20261216234104@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
CC: Alexey Charkov <alchark@flipper.net>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_080312_352744_62E58C98 
X-CRM114-Status: GOOD (  16.77  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NanoPi NEO3 Plus routes the USB 2.0 data lines of its USB1
Type-A connector to the OTG port of the USB2 PHY used by DWC3.
R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies VBUS on USB1, but the DTS assigns
it to the separate PHY port used by EHCI and OHCI. As a result,
VBUS depends on that unrelated port being powered up.

Describe the connector with usb-a-connector and use vbus-supply
to let the onboard USB device driver enable USB_HOST_5V. Set DWC3
to fixed host mode and drop the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Suggested-by: Alexey Charkov <alchark@flipper.net>
Link: https://lore.kernel.org/r/CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
In v2, move VBUS control from phy-supply on usb2phy_otg to
vbus-supply on the Type-A connector, as suggested by Alexey.
DWC3 stays in host mode without extcon.

v1: https://lore.kernel.org/r/6b204aeb.f2bb4143.1bef7e.878e@mx.google.com

This patch is based on the Rockchip v7.5-armsoc/dts64 branch.
The onboard-usb-dev driver (CONFIG_USB_ONBOARD_DEV) controls VBUS.

I tested v2 on a NanoPi NEO3 Plus (RK3528A, PCB 2601) with Linux
v7.4-rc7, CONFIG_USB_ONBOARD_DEV=y and the stock USB2 PHY driver.
I kept the VO bus active with a separate workaround for an early
boot failure.

With the port empty, usb-a-connector-vbus was the only consumer of
usb_host_5v. A DN2101 enumerated at 480 Mbit/s and an RTL9201 at
5000 Mbit/s. I read 64 MiB from the SSD after hotplug and repeated
the read after both a warm reboot and a cold boot with the SSD
attached. I did not test the Type-C data path.

The DTB passed dt-validate with the Rockchip board binding from the
base commit. The existing W=1 warning about /soc in rk3528.dtsi
is unchanged.

I used OpenAI Codex to help check the schematic, prepare the DTS
change and commit message, build the test image and review UART logs.

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..c12758832ede 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -43,6 +43,12 @@
 		regulator-max-microvolt = <5000000>;
 		vin-supply = <&vcc5v0_sys>;
 	};
+
+	usb-a-connector {
+		compatible = "usb-a-connector";
+		label = "USB 3.0 Type-A";
+		vbus-supply = <&usb_host_5v>;
+	};
 };
 
 &combphy {
@@ -78,7 +84,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,7 +93,6 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
