Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E839606A324
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Myz0i5ZP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL6QI5ba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7CG6hkJkOu85OlYU5FSTAIoMWKM0KR+hKcvcz/gPqL0=; b=Myz0i5ZPVA9aq1vvQeHoNVlvkl
	YFKDtMeLObfLdTkoSm3NgP04JRG46cL5p0OQBbKAE1Vh+/R/kH/+U/aZgqbROdxwVFjYRBsynV+i8
	ytR+Ks7klqypcL6Xl9CQMXLIRqzNG44au1g1nog2d0NV69lLRwDi/vTkJifR+V9MPPZKVmmyJlnrw
	NmzV/sGnvL9U+OcEkt/2o8zrOxQzk7anq/vDarCdhEvm1F0ugen5YYN70W4QXBVafi13wWck3CglO
	JM6huQnYlkgzsvOPyQe8mBtUu/q1oI2UMDdOUdfj4rEy2H8zGxGi/yVf2cb7s9WdTyiRa9QIJaH0p
	VLSzTsYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBp-0000000FNP1-0loQ;
	Thu, 17 Dec 2026 00:17:45 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBl-0000000FNKi-1Hc5
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4aa5833c263so85902f8f.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466659; x=1798071459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=JL6QI5bakhLhMF1wAd/3Yu+gVTDoWLK+9kmi5EWNw98yEAXzB9gRfq86507uqkIQIR
         uany6XThdXBsi9D9p0/EqgwUunNRQzQW1xRFzw2bzH6AAOZWhH+oWgaRYc1NlHLjMJDN
         ub6s5MroXPUsR/rS8tUMMoiJCWGi9hPdIeD8rs5PpONoA3jUw3W9VLBFNNSSEO9d1ZtP
         RmLUt83alml5u4O5FLZNu+nv1dJAikdSdbLmOId9eZEtgYTA1OVAKiqPCqGJADVZLpz+
         OS1TIWHFuYhkbdKDtn5IJnJyUh50NjdUte0aSBGsjpyHViD4mDIx34VJbEGUMKXx0wiN
         pIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466659; x=1798071459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=PSaNBOLwmD9iWbjeRrDzV01FIOfs5/fdlsX/f8IME9V9CkyccF1rShU6ps6RrvweZP
         58SXwnta1wYXQEMAUFpqvvhSROJ0kQaALrbkM9Tj7aHF63z5gfwWpmsi+Mx3CmfqF7ag
         XC2av8B2GJF3vv34mvjQXKObtt3mbMeYsoDwcvHAM3I5/4kpJXj14rY5eAU8rTB3Dhrn
         DChXGy/1/O97rESL8NvV+m3l4wkwvWlk9kR63D08oLzr0B+ScEpHyoMsX/liN+hnN8TU
         +1ffRoGzo350Agt02QGDxO3rzV7d82qx0lgQKBE1p6w2Ykfi4SvX2QE4//s1zpcDr1wF
         X1Rg==
X-Forwarded-Encrypted: i=1; AL+hErGiM/6jLhsKPE0gSXdBnlewI4MTrC78ZSzSLH/pmIh9reHLPJrg94TOWFCsZ1EbtMqoi5iOMlm0l7lRHl7VCQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFEP7sAG1i9YbTg5HKg73f7g9mhHzqpowK/+a+HOaeCl1JrGv6r
	JC0K1xWYj5uCmOEybj0d+BHMv3+LySUcyVSqZualgUYVU/CSbwA5K3y+
X-Gm-Gg: AZFdTZeqQAPhY4Kc3swkZup6q05EaRa1xL/Kq3mRe+Xh5kYco7xCdUtP92aR0pRJE5/
	w+UnPEVjzi9NeufZjrjLdiyCRPw+x4aqqdlP5xxhzr+a9CHDUDulr06VxnxDAvleGR9IFCMN5+B
	S6vGXY6QJtar8ksTz6HrmE72i5fXuEoykFpeyKZTDUBSqXevcHnqxO9tBVvhG59BbAKszb6YFJj
	UkML0eR1dh04IkwudCdOtpWrqb14qCLPEo8EebI/SLd15RiEzjfZjunzKzYt0N4cpzlVGT+ttMh
	ZY+JlsURj70EsbGzgSHPFjpopJB4WyoLch2zxCKwAVU4cfSUHV/byPDspEyhyTVWmo/cgSTr35Q
	4hsHvUie9ASTVpaOzC8ZZ8Q6rs1p8EIaBYna8iV+cAF3UiTNRYEHO2JUr48+YNtd3cdy2mTyIEq
	4aDDP8CNedyrSE5sA4xdC3IobjJJmqvIBWE4tSM/2QrKu9c5Bp38Cn2k0z3fu75vN3JlbNqwx8I
	P8HttO/IQdYNbXJsbWp1OqPxQhFAFLg245Ig7fB6EIzOULrR7NRpU2NY+Jt8ZsCa0G/i8LHDH5T
	+/1YLHF1pfnilU3RVvARN+rfv+oZGj8z5t9XdDOWgtfNWWNVW1/XphCMJjbREHcfgu4VV18Hkwc
	eDGwvss7QEo24tzCsymxwssw8bw==
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr119966f8f.9.1797466659342;
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:38 -0800 (PST)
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
Subject: [PATCH v8 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Thu, 17 Dec 2026 01:17:24 +0100
Message-Id: <20261217001735.3242899-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161741_388676_E9670F4F 
X-CRM114-Status: GOOD (  10.84  )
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
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
assigned-clock-rates in order, and CLK_NPU is a writable mux, so
writing it after the SCMI clock could reparent it away from its
PVTPLL parent and clobber the firmware's clock configuration.

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..99d297167 100644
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
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
