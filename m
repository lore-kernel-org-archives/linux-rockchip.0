Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95770606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 16:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKfVGsug;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkzpwPpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=43su7DK2VX7vh96hoiNTciCiMh/QWGuXQgFDDA3y9cI=; b=LKfVGsugQrOJidqM5GXH9PO9Sv
	FddhXBbx2QYuXPOnjMUiPR9O2yGmuIWpy/Dw78caOINOHRSJ4k1wNBt5Ip8aRJ66PlYJpnAsGz0Dv
	DjcIcGCzZ0nngfX/HFO58R/CcoIDSQohiEwQVDKjuRO6it/Dlc8qvSIefs6TddaZwjyeCY9hy8DBb
	+lgW3nsNsmtwpBhZpfronrmO6Jfoh07GNTe24r4ZdVF8CvOcS/N5bqj8N/nNh0CTtwgC4x8FojRIZ
	Bm7vjTTTKpCZHNpsY5dgYqW/hxu6qJ8zT4B6TismlnIWgMS1H25rP/4Pk6v533ErjTihOoDJTL6Y+
	Ah4TP56g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglYM-0000000FSxv-16FX;
	Thu, 24 Dec 2026 16:20:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXb-0000000FSKd-0u7U;
	Thu, 24 Dec 2026 16:19:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEE9A6187A;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129181;
	b=o6YD56LcpN8XtWPpxr/sgIHkfCWpMDxguZAx231AuaQq95DNzTpfPcz2GzFjQTycLWli
	 pcUxF/GOWLvVoI7OtagcVXyxm+kZ+Nmfb0PZbv5IsgN6F2uzGDOu4dyjR6s30aLmTDwMk
	 JuMG/y09vHuTmEeR70bPuIjcPuiyKKbN9vre8a7Px3QdiPoOXQ0W5N3ARDEnOmoUPNInT
	 kXQhM0NLe608OcBDd/KZj4vg0o7IbTx4sYFnm4jEp1J1q9oLF8Hss2zxH/WhiP+Xuucf/
	 FAxIQvfVrkOKAV8GzwuRkYSwgzvDWr7TfwaEayCqRrblZR1I/uG52nRPTUHefyHtN2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	b=H6n+dtAMVDcvpw6Vx8ZWSrK6AuG0ysmfzcOpm5lKJrsO4OVSVE9n4TM588KUuAHU3xSo
	 I8/jgtBFvZtr2WVW2JuMIX8JBp2Wm2JHzNsXJDfdngH4a+TY00GCYZrwLPGF9nTmFeVnv
	 kgeFRr5MixxKSRJ+rUKOdXKU0stxQU3fBZ8OCoGGVy4llv5QCWxI4J1ijqFaKdhmM0RO5
	 09gf3vnauFzQ+kfJPchuelgAa0YTvDDHyTfEX4HAcqPDsZU5wkMcin6BGuxr6o/wPFxuo
	 Cx6M6pajdGx4Fh7PMPP7FLbt7d6s3n1YLqJAct/hMJ38IN8/ueF0jbhmD19zBVkpbkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23D9A1F000DB;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129181;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FkzpwPpBH4lbPdf55f6P7q4cBsmCvIQRCHs3JiTsy3r6qSRU/IfUxudi6Y1QaOzXS
	 gf4gP5IXcQVsi3MR10rZ8HQS7xvWokx9Sf+f08sokVJkie/G2GB3hVeIdxn5bgcpvs
	 rnMvWJErus6QRQVD2JD6DMa1jZArxSS3EUF26jhf9QMPSDX0tZn2BpHdV3qoHY/RzX
	 zVdVVQpdolApVZMQBQZ1pha6e+SJ5QMq1p5h31IZ9sy1K0lEbinQmqzPCe+zYn8I9d
	 URYsslXpSgGjXZ76aF8DpNjw33n4907N4QZemjkeCZuUudl6IIohW2CuvwXKL6Bhqi
	 6eZpeC/66LiCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB24C57605;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:39 +0800
Subject: [PATCH v2 2/5] arm64: dts: rockchip: Add lid switch to Cool Pi CM5
 GenBook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-2-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=1908;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=EOYyTt3RyqPns7gt3bQT5rGRJ83BxI0uweP+IMt9TVE=;
 b=erG7SdKeKq+uC0GIUAK2tu0POtu8r/rwsJvAcDuGaInG5w8dOjwPQg2QIMGjKVwLmKT3eoXo2
 qphgxTW7muTBvvVYen0bGlli0Fa30lX/pzvU8beC0h1twmJq3Ex2d/4
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Describe the Hall-effect lid switch on the Cool Pi CM5 GenBook carrier
board using gpio-keys.  The sensor is wired to GPIO0_PB0 (active-low)
with internal pull-up, 20 ms debounce, EV_SW / SW_LID reporting, and
wakeup-source with wakeup-event-action = <EV_ACT_DEASSERTED> (matching
rk3399-pinebook-pro.dts and rk3566-pinenote.dtsi so opening the lid
wakes the laptop while closing it does not).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 37d7b82ad..66e641d99 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -6,6 +6,8 @@
 
 /dts-v1/;
 
+#include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
 #include "rk3588-coolpi-cm5.dtsi"
@@ -36,6 +38,22 @@ charger: dc-charger {
 		gpios = <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
 	};
 
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-names = "default";
+		pinctrl-0 = <&lid_pin>;
+
+		switch-lid {
+			debounce-interval = <20>;
+			gpios = <&gpio0 RK_PB0 GPIO_ACTIVE_LOW>;
+			label = "Lid";
+			linux,code = <SW_LID>;
+			linux,input-type = <EV_SW>;
+			wakeup-event-action = <EV_ACT_DEASSERTED>;
+			wakeup-source;
+		};
+	};
+
 	hdmi-con {
 		compatible = "hdmi-connector";
 		type = "a";
@@ -296,6 +314,12 @@ bl_en: bl-en {
 		};
 	};
 
+	lid {
+		lid_pin: lid-pin {
+			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+	};
+
 	usb {
 		usb_pwren: usb-pwren {
 			rockchip,pins = <1 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;

-- 
Git-157)



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
