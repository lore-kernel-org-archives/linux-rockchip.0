Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA90606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kcyf5Pbr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IZY3pwo4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RdgbZA9T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Om7Zren2sUczx/oniliZYtZCp9g78N646yrhquHCmY8=; b=Kcyf5Pbr5YQT3ovskbsgxQEgxw
	eyiXyhGWST08WsnBRFVZAr7TPYyVk4Ucw1IvpOZ+yf3v0dsk9+1BS9fQprUbojwsPleknbwx5ZLZU
	D/ytgl7/64dYsuq8Qu6sNbbkjnwWn0TBNrGA0mSX/Vb/EYHb0Prb/JwljeZ8LFvch+OizyZf7xf9M
	ENnAC099/7/+XzydoMP3ZC6W4c3Gy5VvhinQAeTP0B93iSyKdTusUZnYJiuWx6IbfCzE4TrCm+NtF
	+rq5dkthWlkAJWa/Tf965RyAXQDgW2TjgOeyVrvNu4/D6P0ITHC+RmKjApy3e9HmsbIgJ6JNhFJRl
	gMPdBihQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJqq-0000000GVVo-0d3z;
	Fri, 04 Dec 2026 03:20:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpz-0000000GUln-2JNe
	for linux-rockchip@bombadil.infradead.org;
	Fri, 04 Dec 2026 03:19:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=wQwtBGptsppIiSD2EEtPZn/sWs62aWDTih2dvDjWrWg=; b=IZY3pwo4K4RI6mgHXtOSzJninO
	Dv+s0Jq0h9QtIdk5+KSzg6mMk7jqsQlZtYFqb+pxvzD9S6a/rbzN5MvzWrhwq9Ers/RMsUyz0L0MR
	9TW73bYCZK2efhhhwJr9FZxrMdX6zYe9iy35is152XVhmpOf4YOpZpijU1UFt8Rx3QzdmlaUgqUsT
	6g545rS5yxbUeyxYQ5UEWBTcqmPTBwDRRifBwvwlqd3qx70KrStnYH4eTezd1S0c33sqLbi9p3uA4
	lixikz8HBOphqeFojOGqYULdH1OYG3T2GS1G9ODlkjfBbPQ0fzCIWO7A9Ux8E2h+k9dWUq/IHI2xs
	OPV1rxrA==;
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpw-0000000Dteo-0rie
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:53 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so60114a12.3
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 19:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354387; x=1796959187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQwtBGptsppIiSD2EEtPZn/sWs62aWDTih2dvDjWrWg=;
        b=RdgbZA9TB7Br5hkVH9cRQ5FcOxmyvIgAPbDtwagv7aCRjnX8fTWAJmxdp3ZNm06apH
         10xzIj4ObVukNOxUec8k0e4NeofrHXWfQB6henIcLChYdO8LCasIA4SdhaQeCM4E81GK
         p0uER3EbdBo3v/yEk+fGHFg7WCppW9qeIo0GuGjQO6VSKoRSLInF3LkHGaCV7XUVPnD8
         wOHV+sKLl+oLJXzHR72iDlfQQh5gIw86vJuVHew54zsvFPyrx/MVEZWwfi0KW22dPtwv
         amy6XCnL+0qQLP77EjGQke2awYL+ZFmVNGAH2DLlgooqjF2iQ0HGQVPa8X3OE8b77r6Y
         /NzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354387; x=1796959187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQwtBGptsppIiSD2EEtPZn/sWs62aWDTih2dvDjWrWg=;
        b=p7S20CDSyf+1nOdgEYluqdOy5QjLocdoS1mobrVdITyqVakuHJ34c6++WJ69fbJTeA
         w1zffMIdDhiCqHNJXpn4LmwPBoCR+fUTrJlEeDs//ppnwV1keMRJkwpmZ65ZtC4fiDXb
         JKgh6clv4YS2jbOL9MB2xnloAYLW2VF8qP2/GYuDUhbNnYXFgAiTqe+EQ+CrxZKQYT6y
         EY92Jxu/G9Qy2cXAvlSfda384gH/mocdjPCXHS0+baHW6cfDj8qDuZKEb859NA5I51kJ
         yqf2K9S2sRoR0StMs7HkrclCAqcjadnmT5wvW2Qge7e+MJdiumiKU2d2Kdj5jTDvOufL
         AN9A==
X-Forwarded-Encrypted: i=1; AL+hErGZ3ZgzURE7W7QqebLjQMa0aViKVXXn5iztViuZEYWZabSQHiGb5hxWGXkDbKNWA2f4kbrVmECtpP8D8xd8sA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8gxFPHAfn0nrYTgV2xXwj6fUmZ25bN0oynIm+LslCevgwPpgeU
	klvKCrsd7PPzO4yyRyTAAbYZ3gMl+335FDzWPcmOeJucjfN1b9EuYfmy
X-Gm-Gg: AZFdTZdDNF9bZ2Z2Q+qQhoAPK65d42djbaJ6jUrw/qK3FdIz+50i26my6YNzZA/vWTZ
	8v8kRM8+WjgXR3j2IKBUacCjV0k051x2mzErgqUV40zXXkLf/X44b5Da7PJTia+mootNeGGJW2n
	sumFu1eAHcy4bvlIRgut3ngl6lzPuK8fQYzaL57fQVKQnLtrUOIpcou5fVTTsiD4ArdfJlDpZLW
	au5TYmklpCCPLSApEt5k2aNjqxx4SLbg6LPFnOZa1bD1Yt1vfMaWbA65pbOP+sEcIa7SHlVKm4z
	x9OEzI2I9ffqk345nyuDv1CQhT7/a9tP3w70HN3HxE/I02tyOQVGvlzihchQQ14o0EZn0YHv5Dd
	Efmx0PnZf42eXCdsgBvr+2WgajH/OVDeKaFtS2hn+kFwtxuyaavJNvuORPGln83mbV25WIrcyeM
	S0EcgctpjbEtPfvx/fZ1MTHUs3gEIzKUMjT1jOFyoJVQ/OwR+he8Fa/wEa6Op2xQ/+ABTeReUX1
	62o4RB+v1PDu7pwkvk3u7Tb6/fQkiPKWSvBQNkPJZae0PPFS60NKIYYFecWSU3frbrxPl6H8qdV
	Be3a70to6RRJv0Jn0CGEhqknhnMtzoeq7swWgBNUUQJR7j3jREGDw0PYrQ+jy06vIhK2IX0bjr1
	4hkMBhIfiwbZDNnce0ljQeMUTVUPnG6+6hQEDMqx1ow==
X-Received: by 2002:a17:902:d2c7:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f1ba126e89mr9668855ad.3.1796354382715;
        Thu, 03 Dec 2026 19:19:42 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:42 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:19:00 +0800
Subject: [PATCH v9 10/10] arm64: dts: rockchip: add the dcphy mipi csi-2
 receiver nodes to rk3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-10-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3591;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=wHYitdr9DGtZWdI+e6LvB71Er0urXzEmjuek2OzfqCA=;
 b=H1Nc9BWVqc3nupsSqdNku5AbJHfUNU0VOmTnPP+xTURMt9ZPhsrjjexXnbNoGjiD9C4OQoMO/
 ejBZ2O1+uw1BM/3mNDWjTlZqyb6MtrOS75wh9po6HLJWyFPVnYLAMwb
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031952_249545_59416E02 
X-CRM114-Status: GOOD (  11.98  )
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

The MIPI0 and MIPI1 receiver units are connected to MIPI DCPHY0 and
MIPI DCPHY1, whose receiver side is now supported. Add the two nodes and
wire them to the VICAP ports.

The csi nodes select the PHY receiver with the new PHY_DIRECTION_RX from
the dt-bindings header. The phy nodes need no phy-type: the DSI host and
the CSI-2 host both run the block in D-PHY mode, the default.

PHY_DIRECTION_RX is an ABI change: an older kernel takes any cell value
as the mode of the block. The csi nodes are disabled, so an older kernel
is not affected until a board enables csi0 or csi1.

Before v7.0, there is no CSI-2 host driver, so enabling csi0 or csi1
changes nothing. Since v7.0, a CSI-2 host driver probes the enabled csi
nodes. An older PHY driver then gives the CSI-2 host the PHY transmitter
that drives the display. The camera gets no frames, and the display can
stop working as well.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..c7174c2f15c3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1516,10 +1516,18 @@ vicap_dvp: port@0 {
 
 			vicap_mipi0: port@1 {
 				reg = <0x1>;
+
+				vicap_mipi0_input: endpoint {
+					remote-endpoint = <&csi0_output>;
+				};
 			};
 
 			vicap_mipi1: port@2 {
 				reg = <0x2>;
+
+				vicap_mipi1_input: endpoint {
+					remote-endpoint = <&csi1_output>;
+				};
 			};
 
 			vicap_mipi2: port@3 {
@@ -1568,6 +1576,66 @@ vicap_mmu: iommu@fdce0800 {
 		status = "disabled";
 	};
 
+	csi0: csi@fdd10000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd10000 0x0 0x10000>;
+		interrupts = <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_0>;
+		phys = <&mipidcphy0 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_0>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi0_in: port@0 {
+				reg = <0>;
+			};
+
+			csi0_out: port@1 {
+				reg = <1>;
+
+				csi0_output: endpoint {
+					remote-endpoint = <&vicap_mipi0_input>;
+				};
+			};
+		};
+	};
+
+	csi1: csi@fdd20000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd20000 0x0 0x10000>;
+		interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_1>;
+		phys = <&mipidcphy1 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_1>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi1_in: port@0 {
+				reg = <0>;
+			};
+
+			csi1_out: port@1 {
+				reg = <1>;
+
+				csi1_output: endpoint {
+					remote-endpoint = <&vicap_mipi1_input>;
+				};
+			};
+		};
+	};
+
 	csi2: csi@fdd30000 {
 		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
 		reg = <0x0 0xfdd30000 0x0 0x10000>;

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
