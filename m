Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B84606A329
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 20:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8gMduT4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fouHNzMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:CC:To:Subject:Date:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dljLD2fuZTkfKFCJ8/qFaeVe+cUlo5Aqzfk0Lb7z/1c=; b=A8gMduT49Jpc7N4NYtFcpRACeq
	MsgD7T865pRUlcZ46cvh3jB+xZt7K56aq/vYIXytvy2PXkY6n3XXvWNGO16bFZV4Epefkb882v+1G
	VQuzFMSrdpXH8yk4chNsxVgLwsMPUmlcJWyprgE5IhIDTsC1MI8cyhDQai+MzsDfAmnpr1orDFRPf
	RiQm/1vlGQ7R+5ncv6cHV93g/B0d7rZZkVpA0prw5xdmfygW6LKAdlPahOwE0IdEw3pLSEjmjUMbW
	aCxmyzG+1HGUj4CSGSKqp5BYjF+wZMOhcqo8WoXhjxMDE/FHc0q+ahjTwFZHKZpwZM+Zj7WSxvMWJ
	6NAmY4dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCE5-00000008nC3-1qIr;
	Mon, 14 Dec 2026 20:00:49 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCE2-00000008nAI-2EBc
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 20:00:48 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so151771fa.3
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 12:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278444; x=1797883244; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=fouHNzMeBZdtj0ZxHahQUz6CLNbl7AxadA0eh4Zf2qSxMFh6ld2i5qwGyIiUUvT+mU
         Ekm8q4ldsmY4RtgjTKTsyRT4gDGxKqrRQgktX9Uqmd6W4hcOjPk3hHVLqu9cS60D5KdN
         PES2UAud6/UDZztBLu4sLOrTasCvWg5GPvRijADa6fwNPueGhNAINgBXAkCcC9uilWiJ
         zwOvY2Qq/1poqzwUb29WdAzcbkSbnqffby7/kdLt7Y2bLaSet5ndaZJNKZTQkOQr3qdP
         MxHfChKDSk8mEkTlkGY/AKZJ47+vwpfTpxLtVMgbhwgViQjEHvNt37QJ8dBz7hWthfmp
         6d2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278444; x=1797883244;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=UQSFxurZhYsU6fgqkZqc0MkN+8jROyL5yt4XZXD+pJRf0zR0KqgSaVc+Rw8MgPvdPx
         3dGJGUa3HjDDwPm6mxV5rBvUhWdliSvfFnEq9w/6N2o7pgHgSb8ZueCVOQd432B3iJ69
         4Y8aZbVfowTH1kRzGKqFY367OW1fedMifZosvyuBHDwd1hiIEpmf12QQc6X4j9PgZkiS
         u84kGHb6fEI41ch2nrptEqRDU77Gcd6e4YnsqAPQUXCzfxp6ot9EO9uGkWc6xHriwaRz
         SisNRpGZ/vNRybtClYTLc+PvBJKy2gykDjGzdFqepNGDuWepNTYlV1kxff+llI8I+Tpu
         QCAg==
X-Forwarded-Encrypted: i=1; AL+hErFZFK7QALSBU2XaVhnIe+AeNP/NXJxk/Ud/bqppGiCcYMqG+whowdpnf66XpofwiqLtTAnQKbJxxClErWAxIQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFCxXlcEk9YXLy3FeiGzQPlRXXRYLfCwe6vKzHUYm5HklmWJo+M
	zaA4Od4UYmtGgomCiL8VBao2+WJYn1bdm1mywkTYveqaziN5/GuNBuVv
X-Gm-Gg: AZFdTZfOWKjPIBnZ27XqOPc3q2HPHiht3v4sCqzIfVmsVTa3UhZeRZURXyuttXscfuH
	IBsAVKBqJse+qOgZiY5e1rlSC1VQoOFsJ/cHPcZP5C2wJwqmse8iuvFjyKAhY3UP4/k8ITi+agB
	InmYVuvCFfync0/xX3pwebMAD/V1giDa/brb4zWzO9zt+ygPYzRHt2r6kG4uL/l0Q51iLDnsqnf
	D84SjEfBUPLFqkHb3SovjPdxFa1eDHPWIMIw4MMFxBvywl6rXS6BU8lCBG52qXM59iEoGm5aWQQ
	xh5usIvyeIDdlcPnVZBcN2YJzv0iYZIr4AJt/qxc8iotJGIt4yFeK+1rcP2fwX+rOw48nDMoKMP
	AA9j9pR1Bnt+9jkVI4LusC05bGrBb/FFwBgXF1Vm8ZIxBIsKzR3f6NDFbIbN1KC7Jlmllh/hVB6
	+hLBmCS5xD6tsaE1AGPzhgkDoJDEmtVm+i9UJzNbyAs2WRK6ONOa1etiv5oIElGF29BdW66vpfh
	uBm2OsupddnotptU4GMhPlzlnA00FUmj+FcmSP9hU3HSzkYML5mz7A8GDCEqurtzPTJZEuU91Y7
	PXxsjqFjYeCYR8Yz7LtvoImKAH2YObwzfe/0
X-Received: by 2002:a05:6512:2214:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c515f571fbmr2003255e87.12.1797278443622;
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1539643e87.78.2026.12.14.12.00.41
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Message-ID: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Nikolay Vostrikov <anergo@gmail.com>
Date: Mon, 14 Dec 2026 23:59:54 +0800
Subject: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3
 Plus
To: Heiko Stuebner <heiko@sntech.de>
CC: Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120046_645833_6B05AEE5 
X-CRM114-Status: GOOD (  15.58  )
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
DWC3. R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies this connector, but its regulator
is assigned to the separate host port used by EHCI and OHCI.
This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
and configure DWC3 as a fixed host without the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
Hi Heiko and Jonas,

I based this change on the Rockchip v7.5-armsoc/dts64 branch.
The schematic for PCB 2601 shows the SoC connections on page 7,
GPIO4_B5 on page 9 and the connector and power switch on page 15.

I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
SSD reads and a reboot with the SSD attached. I did not test the
Type-C data path.

For these tests I kept the VO bus active to work around an early
boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
the RK3528 VO bus active". This DTS change applies independently.

I built the DTB on the Rockchip branch and ran dt-validate on it.
The only W=1 dtc warning concerns /soc in rk3528.dtsi and is
present with and without this change.

I used OpenAI Codex to help compare the schematic with the DTS,
draft the change and commit message, and check the UART logs.

Thanks,
Nikolay

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..24bd7ce98760 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -78,7 +78,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,10 +87,10 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 
 &usb2phy_otg {
+	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
