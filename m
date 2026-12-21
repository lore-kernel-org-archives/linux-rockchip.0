Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B18606A33C
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 13:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1MVlGNPS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=manjaro.org header.i=@manjaro.org header.a=rsa-sha256 header.s=dkim header.b=Km4nkLwH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Message-ID:MIME-Version:To:Cc:
	Date:References:In-Reply-To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Dx4eZ1OHrMygX03EvEpB9Rir2RxA1DoDhPX+um0otg=; b=1MVlGNPSanUhKrjgyFrHM3Kafo
	6azWFJA5Sp9Aagn10bPh6JODJ1jA/XqIwbj7b+OiYc4piZenOAU6jVAKuIHa8jerGKeocKdGgjZYD
	E1gvpDwKYDGTjevAyYGZ02PirqZOGrFv+YQQgiigbh/zA7QLBs6ouZwy2SCg2VQbRFvOHSlorts06
	uT9OlvBRbRTCSX5v4HlRlADpyLHRBsxrONH3YS1t/my1qJvjmDkwjkhfdtX+y3EEfl25l/HNZB6Uk
	6hMhLCE7rnd76Fijpw4yk7auK75l8Y5I5wS1Jg/US0CSTzaw2gZ+QtgBg5F3dmnElbkZi9jRu8K4V
	MbZGVpiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdtq-00000008DtW-1mUz;
	Mon, 21 Dec 2026 13:58:02 +0000
Received: from mail1.manjaro.org ([2a01:4f8:c010:b6e8::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdtn-00000008DsI-1VQr;
	Mon, 21 Dec 2026 13:58:00 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPA id 783DE3F15E;
	Mon, 21 Dec 2026 14:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=manjaro.org; s=dkim;
	t=1797861473; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+Xf1/30sFcai7oaCDifpab5tLJs/rTQRgXid5VhJl2Q=;
	b=Km4nkLwH4oXoUpHKj4xsrsRJ66OHq4LwzLm8J8h7NyLTcM684k/Qm9Ou6D2NnoRyXOwrDo
	LIYLeAxmzgTkt5HKnn54PPhq1g0pkfz2sZYdsNZdR3kVejkDJOxHoRG28jrZBWcBPOCQdW
	+ZJ7sdayWoOlIu2EW88cyQL5W4ELO3Q7zYcibGA0Sg/8YeeW0YbcaYQGKDcPy5IOgybyDH
	Kznmuq9mvjlbt5u+fgfz/vhSF0tYe4PlwKdSC5WPSM98yxzjjZ4bwTgTHhPGNvzXuSXudM
	M4C0wq2xttj0vNVT3vv81oRu2t769Nv7RF4RCQJgcZ+wzDqMVbFiBMBiqC4tkw==
From: "Dragan Simic" <dsimic@manjaro.org>
In-Reply-To: <20261221115714.99826-3-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com> <20261221115714.99826-3-midgy971@gmail.com>
Date: Mon, 21 Dec 2026 14:57:51 +0100
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Jonas Karlman" <jonas@kwiboo.se>
To: "Midgy BALON" <midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <e1a31f6b-4c24-3202-7256-36e02cbc17ed@manjaro.org>
Subject: =?utf-8?q?Re=3A?= [PATCH v11 02/05] =?utf-8?q?arm64=3A?==?utf-8?q?_dts=3A?=
 =?utf-8?q?_rockchip=3A?==?utf-8?q?_rk356x=3A?= Add the NPU and its IOMMU
User-Agent: SOGoMail 5.12.12
X-Last-TLS-Session-Version: None
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_055759_833717_0123C90C 
X-CRM114-Status: GOOD (  16.32  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Midgy,

On Monday, December 21, 2026 12:57 CET, Midgy BALON <midgy971@gmail.com> wrote:
> The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
> fde4b000. Add both nodes (disabled by default) and the NPU power-domain
> child under the PMU power-controller, in its own VD_NPU group.
> 
> The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
> SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
> otherwise inherit the (disabled) nodes.

The RK3566 also has an NPU, which is described in the RK3566 datasheet and
in the RK3566 hardware design guide, which can both be found online as PDF
files.  Thus, a different approach is needed while adding these nodes, until
this applies only to the NPU variant that's found in the RK3568.

The NPUs found in the RK3566 and in the RK3568 seem to differ, based on the
information available in their datasheets.  If these additions really apply
to the RK3568 NPU only, then it's fine until the RK3566's NPU also becomes
supported, but I'd still suggest that a comment is added to describe the
nodes a bit further.

> pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
> (SRST_P_NPU_NIU) that needs this gateable non-critical clock.
> 
> Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
> NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
> default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
> is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
> assigned-clock-rates in order, and CLK_NPU is a writable mux, so
> writing it after the SCMI clock could reparent it away from its
> PVTPLL parent and clobber the firmware's clock configuration.
> 
> The power-domain deliberately carries no pm_qos: qos_npu sits behind
> the NPU NoC, which is gated until the domain powers up.
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> index 2f42bf26f..1801202f9 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -8,6 +8,36 @@
>  / {
>  	compatible = "rockchip,rk3568";
>  
> +	rknn_core_0: npu@fde40000 {
> +		compatible = "rockchip,rk3568-rknn-core";
> +		reg = <0x0 0xfde40000 0x0 0x1000>,
> +		      <0x0 0xfde41000 0x0 0x1000>,
> +		      <0x0 0xfde43000 0x0 0x1000>;
> +		reg-names = "pc", "cna", "core";
> +		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
> +			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
> +		clock-names = "aclk", "hclk", "npu", "pclk";
> +		assigned-clocks = <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
> +		assigned-clock-rates = <200000000>, <200000000>;
> +		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
> +		reset-names = "srst_a", "srst_h";
> +		power-domains = <&power RK3568_PD_NPU>;
> +		iommus = <&rknn_mmu_0>;
> +		status = "disabled";
> +	};
> +
> +	rknn_mmu_0: iommu@fde4b000 {
> +		compatible = "rockchip,iommu";
> +		reg = <0x0 0xfde4b000 0x0 0x40>;
> +		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
> +		clock-names = "aclk", "iface";
> +		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
> +		power-domains = <&power RK3568_PD_NPU>;
> +		#iommu-cells = <0>;
> +		status = "disabled";
> +	};
> +
>  	cpu0_opp_table: opp-table-0 {
>  		compatible = "operating-points-v2";
>  		opp-shared;
> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df2..76ffb110b 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
>  				#power-domain-cells = <0>;
>  			};
>  
> +			/* These power domains are grouped by VD_NPU */
> +			pd_npu: power-domain@RK3568_PD_NPU {
> +				reg = <RK3568_PD_NPU>;
> +				clocks = <&cru ACLK_NPU_PRE>,
> +					 <&cru HCLK_NPU_PRE>,
> +					 <&cru PCLK_NPU_PRE>;
> +				#power-domain-cells = <0>;
> +			};
> +
>  			/* These power domains are grouped by VD_LOGIC */
>  			power-domain@RK3568_PD_VI {
>  				reg = <RK3568_PD_VI>;


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
