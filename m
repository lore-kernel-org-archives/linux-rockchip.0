Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B72606A334
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=acAcL0al;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9ZxIO5x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rMZsFIz7FbYg0cInlKoiiPpTitJ8uzjCVwPhQ7egX3s=; b=acAcL0albwBJp9dJWEVp69pX8j
	KsEC95iSNyWX0vqP7m0zyfExsDRUmnlfjdN37qk6JcIO6ZcOk39LHxuS7uXrW9px8FPQ2/CwRxoQL
	WKF6nWi4zcxgK/8qHtl6XZqDPpKlC+yKPy1AB3Ukz0j2WShN13YTTdMBKNjsMSt5/JDgoi55rUFFd
	7dalTiBs2m2+fY5Zt3/PWAwzbqjBwyyjlxREQ8y8WAtPd2UXFKo15bbUPX6cu3Dxq7coShQccocZa
	TwetPWuhad27Z48TvXfit9Kc67s+GKPB1vw4vGKXY5RdHXhJqcEP7CPVPmPdO3EmeMBqChHCOFjv8
	oBaUKRFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B0-0000000AnGO-1cQZ;
	Tue, 22 Dec 2026 13:45:14 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AZ-0000000Amfr-2LKl
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:48 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so638967f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
        b=E9ZxIO5xF/oQ37FoXZeymSPPLmzppO7I0NWzAQejfrnIz5XifdojHRYOctZy9OnPBQ
         m8jCjiEX10N6K2TPxB87MKsNd7wHaJB8udHhuQRYI1owhzqCl4Wy+pKCXTlEthpS22BQ
         81loRiUNrTxHGXlsP2gvAFF9gF4jc1T5PVJtvIYoEFci1fo3+jlswabm8HGw8vSuKGJu
         vNPLMzxrq4kikSo0E5+X48+0ZgHu9bVWI7O23vDIlpPPcMSuwqV2STtp64b5NVAMF9F5
         5hqKZuq3ZdlRevCVVwPBwHSjp1ovkncwQoS+M0Sx4cbWs5ycQxcJipnX2zDK3KOo38P+
         wtNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
        b=1fub5+bFmYCJRKkSySJkssYv02NapslIzAdI6vOMUAUKD4Y13kn8ci6nGVDYDQ+dU6
         GZSkIGnCH1xEZrg5YPK4o2dl1EUSDB2OMDL8N0CAqwHRufdEYz41mmH7x5NaaUgMWhaS
         l/5uc0EAqoOy0mXBIZoHYcDqVaUjz0c1QOGmjwFBOTMjnBtpOdT/yn2NyltmS635wBYE
         dE+cUIHWFdyF/dHcvBDZN903LJ9VQZcELTRH3jL2p52hwpiN/1xDt4KYq8TxymxLCRw8
         Npf5j6DI7x5m0sGgRhG4xgA+sonlTHFjAc0huM9jlVZxUAH8cy7JAZLMbDodUOL1lIv7
         F4Ug==
X-Forwarded-Encrypted: i=1; AL+hErFivGgDhLm9SkV416473oXFuGMpxPQLTlqTSVWDUBF7uuk3EJ+axzw6j+UI9Zf4hnH//DtXkWQ6KfL9baYyDw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEs60bduNJfTyFArIQBFwlMxpRAAMpBM7bZI3w3n+I/Y4g23eRL
	Sb0kpckEvOMh12Dc3qBYxjxBQwE53G5IWtlr0Mx+W2hmf7Hq4o/4N8Mm
X-Gm-Gg: AZFdTZcKxo/pDsp7vUGxJDGrah4RxtNRjUlJM7nxxP9Mg8eSGftJwKPsIxF1+yWv7ha
	8P/McOZsjSU9e9F5sp4v9fbTA2fAC3Ccu6rHHQkM8u2bNb500fjhaGzQyUTbuG+OfNE7nV/KE29
	jr+vaBVIvF3VvmCUcBPiJQVuuTX6CIvJXNQ62Y+DRwsB95bK3Rrr7szNwdX9j06HRV8G4Syqei4
	EwvQFkrzpGD/Tt6eYytpAJX6x8IZNo6sWxal2nxGE/fV5iNWP+PrxAkNhznnOp+UCoNkp8VB8CC
	px9vFpLt54zgv51r82tOhrHo0xCyq+Lmc5MpEJtnjIxEORn9K9pRgqJ2x84cyTvZvi/5V4v8RKb
	AummZPY65EqLKgTNAVUVjW4CM5RST88IC7KvO/RWMkMMpErr555HL4lDYScVO8v6kS0nugyI8wZ
	fmdLnlPyq7qQJ3en/r8MHGF0n0/1SBA6eaEDey1Abl95TxfLTRDm+1molzDRxE0lTfQq2zrEHep
	LpRIX7xECLOzvDm65vjfLEUk9l0eGzdEB3eqfwzIbKECVKcya+Mra4n1plJKBTJbjBvwTxOeQAM
	nEMEpJc4r7GF8SS/O7CpjgCNPhUamTZH4rXK/6f89CEAUCDb+vXtR28yCUGI8Kv3BPB6Czy3nFh
	Mi9GKZbgsVi+G6SUQIzcH
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr2784325f8f.39.1797947085867;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 14:44:40 +0100
Message-Id: <20261222134443.120120-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054447_645081_C3B9CE6B 
X-CRM114-Status: GOOD (  15.44  )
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi. The RK3566
has an NPU too and works with this driver (verified by Jiaxing Hu on a
TaishanPi 1M), but its MMU is a v2 revision using the generic
rockchip,rk3568-iommu compatible, while the RK3568 NPU MMU is an
earlier v1 revision with 32-bit DTE/PT fetch (the NPU-specific
compatible added later in this series); keeping the nodes here avoids
giving the other SoCs sharing rk356x-base.dtsi an NPU node wired to the
wrong MMU. (rk3562.dtsi does not include rk356x-base.dtsi.)

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
assigned-clock-rates in order, and CLK_NPU is a writable mux, so
writing it after the SCMI clock could reparent it away from its
PVTPLL parent and clobber the firmware's clock configuration.

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the domain powers up.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 45 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi |  9 ++++
 2 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..185595250 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,51 @@
 / {
 	compatible = "rockchip,rk3568";
 
+	/*
+	 * NPU and its dedicated MMU. The RK3566 has an NPU too and works
+	 * with this driver, but its MMU is a v2 revision using the generic
+	 * rockchip,rk3568-iommu compatible; the RK3568 NPU MMU is an
+	 * earlier v1 revision with 32-bit DTE/PT fetch (see the
+	 * rockchip,rk3568-npu-iommu compatible), so these nodes stay in
+	 * rk3568.dtsi and must not move to the shared rk356x-base.dtsi.
+	 */
+	rknn_core_0: npu@fde40000 {
+		compatible = "rockchip,rk3568-rknn-core";
+		reg = <0x0 0xfde40000 0x0 0x1000>,
+		      <0x0 0xfde41000 0x0 0x1000>,
+		      <0x0 0xfde43000 0x0 0x1000>;
+		reg-names = "pc", "cna", "core";
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
+			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
+		clock-names = "aclk", "hclk", "npu", "pclk";
+		/*
+		 * Only the CRU clock is assigned here: the PVTPLL compute
+		 * clock is SCMI/TF-A managed and must only be programmed while
+		 * PD_NPU is powered on, but of_clk_set_defaults() runs before
+		 * the PM domain is attached at probe.  The rocket driver sets
+		 * it in its runtime resume callback instead.
+		 */
+		assigned-clocks = <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		iommus = <&rknn_mmu_0>;
+		status = "disabled";
+	};
+
+	rknn_mmu_0: iommu@fde4b000 {
+		compatible = "rockchip,iommu";
+		reg = <0x0 0xfde4b000 0x0 0x40>;
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clock-names = "aclk", "iface";
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
+		power-domains = <&power RK3568_PD_NPU>;
+		#iommu-cells = <0>;
+		status = "disabled";
+	};
+
 	cpu0_opp_table: opp-table-0 {
 		compatible = "operating-points-v2";
 		opp-shared;
diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..76ffb110b 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			/* These power domains are grouped by VD_NPU */
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>,
+					 <&cru PCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
