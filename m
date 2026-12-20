Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F366606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y3ZXuLRP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rh9ilrV4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E9sT69E6jSNa4xMiM57lZMmx+fZ6nq4Ns0E1Scy57MA=; b=y3ZXuLRP8hJm3Qvc0T8VB+2fFC
	HV88a6ZOkPjjOkNSnk3qvDExXoBqtXgPh0Dq914h2aJ91CyDcjeeV5sSucd7wlTiaXZGCPKU1E3ae
	EdzX8cZnsXhyqku+PvmqVfiU0q72mUMwJ2qC5JGwmPi/4mz2HOKZpA7warz1Y+2n2YqZNnwJ9eiDD
	5dsLxYO7+dlGQ2HTqqDjwJYHGJ+ZFtBZQ82srFbTURul+dCcUNE/PMFkjMLL1R1LMfG8NhONwjF/h
	aMoi/RaInV2Lx/1ozoTvZovbzfBKb13XmJPglvY3vFOF02IO/DdDccdOeUru4tY2Otc+NBf8CkJls
	U666qXcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5q-00000006scr-2yuv;
	Sun, 20 Dec 2026 23:13:30 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5Z-00000006sM9-1all
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:15 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso8082835e9.3
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
        b=Rh9ilrV4BxWRlehITeDG/Dks84ed18hMXFAZMkqBwXpALse53GDBY20ilKvrwsR7cU
         davDV3ytSCg1KJtfsnyMwRgwUWKChE2yN8x7wlXjbdu0he4i6LdO84E9RxSX0WrBjp5k
         Qj4Xsdmzu7bvSiTrSs7TAWFSSMmCXNmI8BhDRpjmwJzQb3tXB8CqeoBVhYJJxlULKIqn
         AOUSDoua76WUpgPqN0Hy2mHs17HWl0sesy8TQ0Q8S2hrL+PFZQ4qoYI2mvCFYqXEBwPm
         uO+o7VpQcrXtgh4/668Z5qCu/zVU+Ahudz0yLWjtjZoAroAlpfkOMAMMQVn1ar/BSQ4x
         1q3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808391; x=1798413191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
        b=QIQWmFUyFPuXgm4+4UX5Z6TPCxe+PgQqkU0blxZYrPYrMNcBjiY4ULPfNowjfjEQSm
         9ik3+lqIvPNawcFSgCdBHQgNVWSPwrzOXb5Zpcc7XmFpEbDc6N5Ji4dYQsr6EY4HiGNT
         /bEIdDkpCuoFYw+i/TCo/7DO/YUGQ5K0bvgVchu8WslSDWERDXc6c10O/fpACzcMxujf
         pRO8juYmgIVfc6oNDlbJ9gyMyE8+ocv3iQ50Ybntf5pdU2rSC6toI0l8Q5MenhlALyae
         HPsknLl4Cbxg/q04FVl7pUlwAfeHcMg0z9ZTFq1fc7K7EciRBScoef9q0vYe9N849ysv
         I2GQ==
X-Forwarded-Encrypted: i=1; AL+hErEh0fP44K73VlwNwYnvAv8psq8u+MNHIJg9qmK9hLwrkEWUEHjJARhjKEkt25GrVCEC4ULGm9vizfuOslgChA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFH9YO5CkE5M2XsoV0UQpTxidgExaBd9RIjBpYU/dHWzM8yHiHv
	8eliWa6lxaN7jq6lPPcEU/1inEkI5RjNsS1W1a8Y/hksEYKIzfPxeAW0
X-Gm-Gg: AZFdTZcfAB7fD8izcXcfuAvKbl5KmlcWyHos0DBOqsEO3xHu7d7g9C4DTp4doCEaa2O
	AsGBaqpGiXF+yv4P648VslG8FE0CtyFYWGLwFPv17/gzeZ2sHYSSgVEhuxpKwt1jYlPOs1HPbxz
	6Bsx6yFEmzaTjjfB2nJN5XQWyqO9l5DFRDqdRZEXVa4IEV5trU9k5TxF5yZtl+9scS/uC6JIRIx
	mXz1B2hHIhKxcRVRTtO4suDIbjQik1mvDFWR9i2LpCHoUIwVV1Xu9BAXsTmnImOszPyndLCr/KG
	ViJgN3AN+zxYtjl+fDwwFGfq0Hu8TCCsVYCGWyLeU98XpG21ifP65juaL0berof3KwL16IMuVRu
	0qxtsmpWgGDknJz8POXXzFmjYO12bgZJzY0/vLxL2VMPKsNunA5D8B59n+xpRME1o2SjZiEUU88
	E6AUvMZR88Cko5djelnytd7qttDDb04wo5Dvh/8Y4nj/jrO6AUznlNPeWQQyRq54b8x59+4sMTH
	YqWdtWHPhxycxWiHxj6KuqsYJ7gQtokbhr3hSwmsdP6ECP61LSqCLcCXWJGqC/STTegXihmNDBO
	ZvMJ4YxyJMEoovAv0vBvH4jIcJEvxkR5XGxRZGGmAdb4y6QgK7MH6aAP1xVo8Rt/4qV+Dd3Oqms
	33yJN3zruPdAILNwlw88qyIKx
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr32374095e9.11.1797808391286;
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 00:12:57 +0100
Message-Id: <20261220231308.40951-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151313_465938_36659E68 
X-CRM114-Status: GOOD (  11.03  )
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

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
otherwise inherit the (disabled) nodes.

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
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 ++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..7d16dbb27 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,37 @@
 / {
 	compatible = "rockchip,rk3568";
 
+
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
+		assigned-clocks = <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
+		assigned-clock-rates = <200000000>, <200000000>;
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
index 1a4562df2..0cff4f920 100644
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
@@ -572,6 +581,7 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
