Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E694606A320
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FDC/VJ3n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAB+yanX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8VvXrc9b/ho41KnGxmuAcVrop4pgs8mpjSYtyGf+ak8=; b=FDC/VJ3nxleO3Cbt9NOy6g4V31
	pU8KlNqj7bBLSIGnaB+6hK0i+I/xt7mEILcJRQCrxAKGvHHWoOoizEFgMoyVSR2ZZvTbQvpIgskH3
	ANUB+JoFDhaygLCfzvSOjmiaMXZJjcNVDVFsyb44gfH/9OJ/UvNgtBKEzOcZ5c0mwy63Dz5zh04V2
	TSINi1gFPn1Csm7XG7RSc1OyfrF9/dYg3seZAMkATHfS9vq/nZFW4Lz1300780Wf5qZ2dxht5JmCz
	3yjLxEiU66QgDB3EjQi2X3QfVa0kMDeZFC2BLURkFwHJvI667yF49pAlo6W6wtVq05YaMyS1Ku9B9
	JRDExN9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhv-0000000DDbY-3V2T;
	Wed, 16 Dec 2026 09:53:59 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhj-0000000DDMP-02bn
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:50 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14721715e9.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
        b=DAB+yanXnsJe8IpkV3AevVcuX/FDYnQAUwGHeREj+2oNREXaZ1e93PDniIkA8kpwlR
         KxtbGMDV2wKtPR5x3FzQTxWcSob0d4VlGbYw+J4d9PJMZlqLnVD6nBG0kA6QgULfkk9+
         MupqtEHe25TGrEdS59FEndVlLF1BTDG4yAv9rrRi9qKY71EPmid4LBt5xCI0PLVJ5IyY
         cUuzFwBc2LGhlWpkqORPgrQrYFKS5q/AnWG4RM2obGLy2Cx3Qndc8EopZNdxvHjBJbul
         NSZpourniqgiIHEggTK7JInRorIi5G4u11+5idEx+oIMmnHN374PY3JtA9QB/l6uaZ51
         Bshw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
        b=vFsnHdFqF+fU4C1255I/Vr476AkZgAQHfo/e1JcEPEiOPlKCj0/JB/Ji9JOdo6Cu+v
         sySUy91B4VgboIdD5xK7blVJcMwhbGh0W8QrZxLdAQcAq70o81dUppBnSgjC0qubJIdI
         uHlt9j9MKynHpfXZY7JEoxeJ+KOneD1N2Vp0cJsUUCHnoaRevhfO+d7fmpQFCo2s5Kfa
         NnlIPBrSNlDd2m66zlw8LOHJPBQFU4q51Ug0OjZzuj+7G+bXjeGcZmB8MnapuEuhg5G1
         if6ieIP97hztBHoNZIRvRra1guRyVQZgfCAuD2148TlnzHY1Upi5l12MCEN7QIHl+vPw
         sLQA==
X-Forwarded-Encrypted: i=1; AL+hErEqPlxC7y3oQH12oavduyDhdN9dr7Y2iBbcLFVjYg/hIX5TZhHgvxrMLWccLjv18Dd1AmcAPweH10aTQWYmkQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEFHsfyovh2NcCrkKaL4A9a9Lbd10yDhT1HhOdxnzZFMq8lFa5k
	X52EeSr5Hg+FYV9J6FUU50rR73iHEwAyeyrtGBUNsB0HoHxYLPaRTsPd
X-Gm-Gg: AZFdTZeooNUhrPoxQL1Lwa3Rt/AviMOBsp/LcMu51CBXonRsinfeIfK4mIo6lJh039o
	B3xTSSH/D4xanRd70+rKKm5GN+xKuPtPPlbuuMuwDGqQQg8PW1BDXQCxiSk4njhnWLh/NkNkYrd
	sUzM1NFRqSZbugCm0Vk74YyePsIA4mUq8EVFIzZMx2RLbJXWruFlzaLQ6jrSF+Qvwyko/J8Jx6a
	/sLpKy4gMonROR2iSgpPv2VdUrBWlLhuRscnE1j/y2ZvD1m2xDlfxNKEn8d95firAGnUD8MNC+x
	mH3bh+8v3lyz1C+C6BubEXJEdX6bOw1HzG0i5gaYEvKAeYf3o3zSoGRRlxL3OIuvA75izaA4URH
	K1tOd+N3jF2sKx/ht05CrDjHVIUNlO3jeZtOEWfJYXYk456LFGhQp9m4p/E1y+9wdR4YBCQ8U7J
	uzbiizCov98EDwxfIcuW9EWCDTl0oY2PlMGomVrWjMUFYIll5XflaANH6zmT15JVlgEZuRmtEvA
	pMN0lW4EF8N3KFo1BG3p71OfCe81IB4SL9fh+Uyo5MSzzHU5+PKLIn5M5BGLpUy44ug9dlLeuTa
	3O/FMG4IjHHDt/ICPM7+HplMh63/wNe73Z9XjumWfh8gtN7tk7OWlSsYIUbZKm8ZqFaefSqtsLE
	M9u5nlbkWNA//873VQ7Eg
X-Received: by 2002:a05:600c:c16e:b0:4bc:2e67:cad4 with SMTP id 5b1f17b1804b1-4bd936d7c77mr29412275e9.33.1797414825399;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 10:53:32 +0100
Message-Id: <20261216095343.2504526-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015347_058405_91E2527C 
X-CRM114-Status: GOOD (  10.40  )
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

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..c366f9cd1 100644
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
@@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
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
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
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
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
