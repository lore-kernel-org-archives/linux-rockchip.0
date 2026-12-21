Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06DB606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SyUJqSH7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOa5wA/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OnDMl1Xjccs7bt09WxD9JabS4Gqca7oqHfR2lUWVJrg=; b=SyUJqSH7jtArWTGop4SpRsvHlj
	G1WOui+RgmClKuhy0hmgsrJsyCRBsuzhko7RSSstR1tziSSPHUP+qMur7OlR45a590u0V52pbIrwH
	AGL5dwcjWycbRCtVIb+EUhlpHZ/ls/cGb3sfM1oXm6ieHhcJ+GlsksnHxEmOuGiirKUfyau0M4jsk
	us4g4c2Dhp1oTEg2cDtkzavlb9UCK7K8WKCQSWr9R/8i7id0yZRwC6nf6RC/iP3Wc+XGwll0DKh8b
	xSwG8Phf6xY20qnFEWgRDHlffjCqbyPE0Du04EYIA6fuFagXwegR+/zR4cRK35irBYXVxcHi6szmQ
	GKGSTwig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2g-00000007unW-26zf;
	Mon, 21 Dec 2026 11:59:02 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc12-00000007t9a-0xVD
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso675146f8f.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
        b=OOa5wA/cR8sCdrrUnCnsd7Pb6des9qCK1HZLINHNP8JMTyelp2NqeEdQnEFeZIsYS2
         kcRhqw8zqBS6625D1HPYp/kislXkVf2/H7zBPCOXPOq5pPL6mduTM8VznG/qfwHpJIGu
         awfnzUqEs9s+09gm75ZTHwD9pwqiMBFfIHqh6ZyFWo9+GFYGRBl80qUfxUzJN2UafUaa
         DW0BwGyRfCOm0Rw+kfwd2kD94vfWOIljSV/dzJ1VpaIMurrBIcohXO6PnHSDH/ncRHRV
         +yKJuQSjws6gMeXXQOIm0nQUhDMah/yTfEXHrZvZtbbRTgVT8Ty6WCaGdVyZ8ujVbQbL
         ZjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
        b=V9kBv0MnTm64ePOpQHBjaE47ZRd4V+h5dgwi9lrf6XzGfh8UFwwIURIBruSgKprK8U
         zGa0MKx76Z+pY80HjitFXTsT3BIxZLfjM+vgfijPdB7647+cbwrMLCwweN//SZYLF6Fb
         D7+VJNngLKNrlpmBOyHPJBNEblhJvUBEJvLt24n5Nur312kULGRCAkZNK90EbqKUo8V1
         +XOzXD5pTtlVoqG1Jhzt3CckIgoZp3+qFYvsL8LLBFewJGVLWhZ4O5c8Nu3caE04Cngr
         HgUIZLnWHHqSzzsbyKRyFpEETurgdXHzd8LcvvSFZ2IzSRLPeduADECkaghEPYgq22gx
         33nQ==
X-Forwarded-Encrypted: i=1; AL+hErHISvlKZlhDaV9SGp8KowHZqDMJK4LaiqeUP9iZ+tEfzZ85AUVzR5wnvpsRdbN5m5cJGhq0MbXa+oIpEZ4kYw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHzRBtFWX1Q+z2Rzr9h5C/sipJQpDrDrEhV0QDQnhgbt+G6W7VX
	clrygU27426QcCd8shvvfF6SZeX1gx8YutfswroDKmDx2/EE2NQ+9nbw
X-Gm-Gg: AZFdTZdOYm4uOX/j2m2tXqqqNA4qvAZYrSIWaJ30IwkEaVglanVvuIWV/sRVAth8/XE
	+eaxe6mrCPggE3hu9Q0mW4jNzPl9gya90vbnE1EIRpqtW2Bjncl1MwckUoTMRH9W5lTZU2+HBtl
	MdUrAIK+gBgOq3U7AqYx5aWGL+a/03S91zefTYafeGMd4ErNWepHCI3vLLarneJgkbQu0Ch6dB5
	e7srUH6po+oxjH0yCQwogCTJl2cucvyXC93y7cgIkYIJhkEsjygGm7StHWHXs2glYQlFkkCtA56
	dCNG4Vwb8WuG6InrWxe6bZq0xJAHLN3GTUyawLvkgvHauy38lS40pJiNxH5+nOMueI0EnGIb4ow
	yPM9kTGaKSMEl1yDNJZ3JsQtCQ75TKfYczhjM9Y9Uz2K78NzuP4c3Palu1kR1pZnaHO7mb84cPX
	aZoxyBa1hxQJG0/eJx9P6RRqyQQsJsrOYUZGxRdXazV/mpjv14AsjJqMeRKjjdB9TQPDvHtjzJV
	OqocECXfZzRqI1DN4BMhIlD6RQguZc3ozMxhYM2o3sXNbic2Q+YSgKIHcMkwqjrYXWmnvaV0sk1
	9TpcgBqgeklzn0URGP6MMsjEe6QpFsbqmPFroJhC51aOlj6M6DW1h5Pq4DNgpC1XTBodkoA6LLG
	8JMgRY0zd8jUy4ZdiuX4Q
X-Received: by 2002:a05:600c:3b8c:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdb28b6323mr107972465e9.13.1797854237809;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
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
Subject: [PATCH v11 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 12:57:11 +0100
Message-Id: <20261221115714.99826-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035721_221068_674BA76B 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..1801202f9 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,36 @@
 / {
 	compatible = "rockchip,rk3568";
 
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
