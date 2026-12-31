Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2BB606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 00:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHRJyjyb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=aUvUg24l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cWWdeVOKn3+tNW5IB9bAf3LyhrFg6lxhW+a0Tffgtv4=; b=kHRJyjybRijbVbKlsloTcKHclt
	QCNH4bgnTk3aMLqu3rU4u/D46aZTKkDcqRcCr4nXV9QwHX1C29Td+JkD2lrchNYkDKUrDJ5AxpxP+
	iI+S0C7tupO5DH4liwzUGoI8B4QCiOvmbuYweM5t82Ofw7dvlbRwvHsGaw9CoIRIbEcspLjzV8lAN
	TtTaGGMDZKnT/bOsrUKEWSc9fbXNFfAfqK8Io63vEyT35cZn7i6AyvLgO1eb9EfkGctnHUF9E1Th5
	WU8x4MtEhHYzp5x4NCb402ZOjVQAm8RE/ztzS4geITIpUjWr6G50AxZkOMwCkVh3wCgd8ohCgU62V
	220UG62A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4QA-00000006huC-0t6D;
	Thu, 31 Dec 2026 00:53:34 +0000
Received: from forward105d.mail.yandex.net ([51.250.60.165])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Q4-00000006htZ-3PC0;
	Thu, 31 Dec 2026 00:53:31 +0000
Received: from mail-nwsmtp-smtp-production-main-74 (mail-nwsmtp-smtp-production-main-74.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id 0A765100030;
	Thu, 31 Dec 2026 03:53:21 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-74 with ESMTPSA id HrbOEmFWNuQ0-r48xmZtt;
	Thu, 31 Dec 2026 03:53:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1798678400; bh=vL9eGOJSVIc+QoFneV1eR9umHHPzgKtWj7pL8ieDWQQ=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=aUvUg24laPHG9SOhL9d0QmfmtYoOVwvbOpWp8Ysi9B7qzbRrWvoeTDyiZKRAhqO7e
	 GG35W96/rPgqZsCDGXKnPFMxuBwfDNi14EQjdjIJdrbWfIA61tlBhGlCxJQsdDRPij
	 jAOUhrLmCKJdD4AlhTKJyprD92wNmtMyGYRDC2nY=
Authentication-Results: mail-nwsmtp-smtp-production-main-74; dkim=pass header.i=@ya.ru
From: Artem Plotnikov <gmnie@ya.ru>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Subject: [PATCH] arm64: dts: rockchip: Enable the NPU on ROC-RK3588-RT
Date: Thu, 31 Dec 2026 03:53:16 +0300
Message-ID: <20261231005316.934-1-gmnie@ya.ru>
X-Mailer: git-send-email 2.55.0.windows.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_165329_373775_1C55D446 
X-CRM114-Status: UNSURE (   8.56  )
X-CRM114-Notice: Please train this message.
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
Cc: devicetree@vger.kernel.org, Kaison Deng <dkx@t-chip.com.cn>, Artem Plotnikov <gmnie@ya.ru>, Igor Velkov <iav@iav.lv>, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the RK8602 NPU buck regulator on i2c1 (reg 0x42), wire it to the
NPU power domain, and enable all three NPU cores and their IOMMUs on
the Firefly ROC-RK3588-RT.

Tested on Firefly ROC-RK3588-RT v1.0 with the rocket driver and Mesa
Teflon (MobileNet V1).

Suggested-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Artem Plotnikov <gmnie@ya.ru>
---
 .../arm64/boot/dts/rockchip/rk3588-roc-rt.dts | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts b/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
index 02d532c..f2e637d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
@@ -422,6 +422,28 @@
 	};
 };
 
+&i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c1m2_xfer>;
+	status = "okay";
+
+	vdd_npu_s0: regulator@42 {
+		compatible = "rockchip,rk8602";
+		reg = <0x42>;
+		fcs,suspend-voltage-selector = <1>;
+		regulator-name = "vdd_npu_s0";
+		regulator-boot-on;
+		regulator-min-microvolt = <550000>;
+		regulator-max-microvolt = <950000>;
+		regulator-ramp-delay = <2300>;
+		vin-supply = <&vcc5v0_sys>;
+
+		regulator-state-mem {
+			regulator-off-in-suspend;
+		};
+	};
+};
+
 &i2c3 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c3m0_xfer>;
@@ -572,6 +594,10 @@
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	audio {
 		hp_detect: headphone-detect {
@@ -667,6 +693,36 @@
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_1 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_2 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
+&rknn_mmu_1 {
+	status = "okay";
+};
+
+&rknn_mmu_2 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcc_1v8_s0>;
 	status = "okay";
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
