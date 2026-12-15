Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1894606A32F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g+TYQMcF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=f4D8K6Hm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHo8NNaO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NRpxrUuAOTJa3DCBXQUDgIOwm05OthJ8RwnVvFlHbhU=; b=g+TYQMcFfEI1CqOGFaxwnME9ZD
	50prlvoSl6tWlIQZpTj4D69ipssRcNaDE/OcrcigU/ASbeNuARBDkBLtvx+icfHedwghQ96TlhpeI
	kXBNs7wQ8jovi0QbJX4wt+pdaKLyCNDrvsCb8N+toVWO0XFhw7y/uHMBYfxfM2q3PL45Xbn3j7Jx4
	9DzPlw8OpQEyC6ffNOVyC8IIlDOsx1dtPSIFcuFgr/UcWqkS6CKrUMkvF4mHTWkHw5zDzB/jTfT+2
	y3H+3CqUa6jhslchgzIQr+dC5ci4ECsJvLAd4Q0xVOAd3LfBDHTvNQDbIw0c6esvQIlisoXQwmOdt
	9v9Nyz3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0v-0000000ADLP-3Xxy;
	Tue, 15 Dec 2026 10:44:09 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACht-0IF1
	for linux-rockchip@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=; b=f4D8K6HmygL3JoolofXifAN6aW
	B/PAQjasXzfqmMM0UkMyn2DLghO45aI8nGpZwle8Dxa8dOKRWcWatfJEGSBtOhbQFIOzZcx7GOBpa
	Niz9k77RB5uxe9JRuHnj3ag4zOWhz3JC6pXNSzmkkgBvBRdRJqxHlpuj6qoa4ih2qYPWGClSGu0ot
	8o3d4QxywT8S5M4z5rEGCkSa4GXJTVSr1Phj36yyUPZVFgKAnIPNkmaWEcA8/vbeWI9zVwC4x5XIb
	NbZMj/lBnnHQ+5ZwEa/FDluzxp7qJyHIMLgdwHwIcBloOhDvxrB9IRDH9mzvb8Z2ZAmSrRxeAB+mC
	lub4BihQ==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0U-00000005VX1-26t3
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:47 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso313971f8f.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331419; x=1797936219; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=iHo8NNaOZoUb60DWXlFEezlwhejH5WTKPdFjQJehdpMsXpJxJiDs3tYBc1QyJBj9Jl
         K2DWlpeeQ5w5uTDZx704EvqkUUPMr7XTjQNa8QRZWpBNT9/nR4oivsIxsXVhelMCVnyc
         uDb+Nvy0O2SLRZ1JRcajYxD2tSBR47cVv1FKwgR+36wI1uzjeALABa8zoL5SI2yTZH68
         mNyB537At8JBvnULl5fh2abi4Cakza8Zy/W5oOGneiH4SRbF4l5eybe1H9xVB5PPV0Cp
         kYzaKOHe+hVkldEFVvDd1iAsOeH5b+XANIs3n6IMMxJFrsX6OCYuk2nRbjNVrDNq28JR
         7Ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331419; x=1797936219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=XXdhXC8vFMpEjqP6LmCgeon+TgwJ0Xo2wy1uyxNRKA7ebwGXBKI0hmB+Si8clCa41o
         oHUFHh/fxq89xhjOeveBi/VPACTszjURMmQjQGJKi1d/T9mh1b47+tMVcC2Do9Alshhs
         gIjB6236WXEZQ5naLdtt8YCNribb4UNetbfEw3IC2LCVTj4vSEpezNL92s2pdEStXT7X
         fd4FD3KkI0SeV4lcVyMtozjAXaZfh8MMm3xbyI96k+TvazQ0Zs6IShAhB/t45JbQ6qJt
         lVPrLlZ2sfJVETJMI4HqoeeTtPcxEQLvlNOIroW4dJ+odurNScMnhEWSzeGRlE775yCn
         42UA==
X-Forwarded-Encrypted: i=1; AL+hErHPajtiRv6Rac/Z4yOx/Jg9E76qhVH2bP0HUP0hmWdZVO1prGfmKmzCgpo9wFdDzu/JFG3fxUuHuPwlfy/7Jw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHFtuENiS6ZW0iEP3MU+beS18bcYZ/Xph46lJSXKb8gMJ6si6PS
	ckv2nkt6rOIKlRHeSdyR7yBNC81VxAtrRuZfmlGiFUnHdfN6k6E3+ZjJ
X-Gm-Gg: AZFdTZcPXeETQ0U4Hh6eugph4ufc21585gwU3NQ1MQevBRuJlSLamvpCMWlcfPQhrFR
	Cr9V2IhUYrc3PTJLL71yoj4hklR2VHOVD1NzEmMYPBrerLoC8Yw/34y3e2lV8ZfJg/vuSXKJluM
	AgFNRUkF3ikrCzGItFz7ZRbSTbKfJ2m2mtYX80ejwFVTo5lwqGpJfEBoVyjHruzL23XMn/pMEPN
	NnRVPz0FHwRs/2Bf1u3M7wPtgV5XjW25KdoQTEnRfJoMJ2M0gsaZ+yruexC2rIPqumJlCB73a3F
	EVFylTt6B3gO0zKxQr0YEOPvaNtPYdy2QFHKLwecU9iH8wslJDKmfk2NTfEHfPBY+WtIbquce20
	sh3ixNbmLiJFWXkqPL4A6R/8HDqHTfN+XgthJizC6/1Sg3pp+4/6GQZOY3QwNztQV5DnzVZU4Xi
	IuMqvS2V9+nuvkBeah1nY7s3SYAUbFJMAo1lJDKKB7oEHbK418Qypcs6m+XlA1avtfnjghdE/eF
	0Ht1jvqDS0IM+nZTnj29apqm6+enIV59k1syDp23CulZfrO62JgNBu0/an7Xk6K2UwKzhf8/pzF
	y2jFOqN7Zw9RxEAcNG6ZuqABsblHGm8BrmUrikoPluAedRqRRkkjFMQ/WJcZBsDDYxWs4eFNjTo
	=
X-Received: by 2002:a05:6000:4205:b0:49a:9499:7909 with SMTP id ffacd0b85a97d-4e9240c863fmr2760122f8f.35.1797331419370;
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/15] arm64: dts: rockchip: rk356x: Add the NPU and
Date: Tue, 15 Dec 2026 11:43:24 +0100
Message-Id: <20261215104332.1959585-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104342_677954_E2E84D1E 
X-CRM114-Status: GOOD (  11.50  )
X-Spam-Score: 0.1 (/)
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

From: Midgy BALON <midgy971@gmail.com>

 its IOMMU

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, and point rockchip,pmu at the PMU
syscon that controls the NPU NoC bus-idle.

Besides the SCMI compute clock, assign the CRU CLK_NPU so the NPU AXI
bus clock comes up at 200 MHz rather than the 12 MHz boot default.

The power-domain deliberately carries no pm_qos: qos_npu sits behind the
NPU NoC, which is gated until the NPU is brought up, so a genpd power-off
QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..d10934c47 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,13 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +579,37 @@ power-domain@RK3568_PD_RKVENC {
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
+		assigned-clock-rates = <200000000>, <600000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		rockchip,pmu = <&pmu>;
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
