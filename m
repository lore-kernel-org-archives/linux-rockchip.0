Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8536606A69F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3haIXTzv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OihanOz2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lcDY/Z7AE8E1Jl2DBkGqjurssq9COcD1VYFID+z0AC8=; b=3haIXTzv5PI8t9plOlHCEUoqWg
	RsuIbohuHs41YD/lKn+H1Sl3bERZgkKlFQXoWFvgd2gP+w34V1Bl0hRKIibMiZoFi6ktyWeoRX2Vm
	04XVQOq4wgWhEJU1ifl9Y5aGXc7rMVszdZmRivbGlM3don37oHqWRQv6Qxl4ullFYEZm62DMQz5eW
	bmWaRE/LKygUsNVeKWWkgst5NRb78c2S+PEYJRZkthGRddb/IXVaAnZQafOuTnd7NnK69b9hw6tfL
	5e87PlyZ1p2jAgi5xi1Rnm1AuK8I4433j/b0y5B5U5wy9Fsaa03C9kjHVzy5+AUUhsmqmGuMAbGKb
	xZIDnLpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7E-0000000Cu3Z-0sou;
	Wed, 16 Dec 2026 08:12:00 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk72-0000000CtpS-3Wke
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:50 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1283260f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408707; x=1798013507; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=OihanOz2wOA7MIWPO6XfJm7CKsk2yu2ZIx2MWCOYLUhzdP8tB0wq8WEKHSpiWE0WD4
         gDzg0jdI+esYgaEKyRrTXBXYry3tk9OwDiJEvIJThKecdECdQ4NbAPAhzJ5NFikQHKrZ
         aYAmjnvCdoBwpolsZ274RZd4inGPChFUovcaNXS1ZY4nlgrY9R6vrdrzYSTQJ8mrLcg/
         fh2wDpx0UAzn8tXyBgVis/53IvWrFRiXLPL3wG9OsLROQRnitKFdfRE3HIc8NRIMHPsr
         PH6jWuIupuO1O98DnxuRAKPbk47B3EM5eAc+GcenZxTG8tX1y5jUJz2uehcqm59ZKFPA
         npYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408707; x=1798013507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=n+DMfbYZxY1emUvh5mQ1dHLuAEwdu0anRwJmjXTdFfNJEcaTI0TKReaVO+rf0LX8n4
         P8Ut0la1we3pinWHZIfB956xp+60J+uwEwT7gnt54glEfs4AejEobHGGj3PmV1Pibpd8
         lWcxpdqiI6Nbov+Mg59pOtI8OWiWPUQYgMLuLAGfXbvTMYW0eBlkleCGVLuuTRObY5UG
         ERe5giQuKzriJYvu6g1sK/FMgFM3hw1Oolm5X+VubbV4v/4x80FC1jyPjgW5AmjHpLhI
         iWIHeVLFihPKeZwfeYtwHJXCyB6R1KfwLZSwfNf2WBtSYPtf7a1OkF2W3R/oJEwB7enE
         X8Hw==
X-Forwarded-Encrypted: i=1; AL+hErF0mYLXCSXwlyoo6RcjuiKUoJ32Svv70RuV6iSn8pof/c3w64HrwIv23m3mLoSxVpkT7gJ1ZCbCqeQRGNUvcg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGCKP4sRr6aFmqk7H0dx/yAV9ULN69HdykIiHaQ/kynxoPlMqa/
	PJiqeEm1Z8gTi71M1COVIVnzF2pqZPhaaBMKygCyZA/Px70AIFdWxkQS
X-Gm-Gg: AZFdTZfHvt3oMmdLsEXHRVr/VGG/i4aIUdByjEbnByMrB+vo+xXn9FjznUjb1rf8kpf
	05+uAxMiB5Sn0npxKoz91M45IZX8826OAbgX1klEzkjk+NV02KuWJ7FCJvTBc8LmeQ9VZhavCdk
	/LoUFRn0JyzOCPW98l12xMw/O5rxu0OwAe+GlQCcJ8QE3GQvzyrqVxJptGL/jgoPFFIRH6xNv1R
	+OqyXxa0jthLuC0sLL5xud/BYi5JE48wXQcGPXuI/51KOf5Q5HC3X9aR8YUmgoBLKoSU5BK7Roa
	xJgsbXXwQtiH22I8HyYFDqkvOrqRU6qeoYDp2+edWCAJUC5tLkrlGdwF6H6rPkI7rv0x6XTO/8X
	C0Ub/My2+DpTBvG0LLw0KkgX7qLUts3RQGCaG9NaGDOG+hOcgwW9YqZqy7Ml49UP8YyWu9tZuki
	54ZziM8MmSVAzu7XibYDQM+mcHW27ig7++XPDcirB4I1Iv6xavItb1IuTC0vXlPekhmsv/sCVfm
	Mq89D1mprvwlwH8UikpBUIwjyjGxAfyd6AgJftajL6w9MlcSDBTua9vwNHVCBnvwz9siHsehQHo
	PMn1M77ICbCmcJ5qaHqeuIUT8hefxgOjFyORoXmS+Fjamo3hke+TiKR7QIMiyXA6G9boKtsfI7N
	uOv7lGBbY3Ir2675cPqoh
X-Received: by 2002:a5d:5d0a:0:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4ea5cea918fmr3326621f8f.56.1797408706835;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 09:11:32 +0100
Message-Id: <20261216081143.2332759-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001149_087855_9282D22F 
X-CRM114-Status: GOOD (  10.55  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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
