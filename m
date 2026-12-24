Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4463606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIHUFl/G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kfLNncw0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8tHs+vW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YXEH0sL9R8xS9lpdelY9bkTqtARNWO9Zd90dxgWFQM8=; b=VIHUFl/GCCeR5AVLhAKEM2606S
	XkpfuhgWVG6Sv7xzt9HeCMYJ0GK96nk5iIvxIinnZ09x0mhrVGPeZh9MsyjIcXEzWeIknFCyYw2UN
	UF5AViDoq//Q9j09MFOSlv/kGhMB/BKZuvmkenRKjVvSkPA5gsWVwBS5Nd2FY9BFu/fjcjKo88uwA
	SjhyHN04jeLj9vflTs7cGVakPAJ0fXf/y2iqAzHvpqn/UnSfa40iDksOXnGUmFrO3Ccqy/w4HlWQt
	K21lHJiyn7xb8uTc4vvVnvzScClmdFzqGOZyctbBUcyePVDi9vdRnywjLCqj4R9TMVRYNUNRH//Tp
	xyZ/Z11A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5z-0000000EmFw-0mC0;
	Thu, 24 Dec 2026 09:26:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5j-0000000Elya-2M7m
	for linux-rockchip@bombadil.infradead.org;
	Thu, 24 Dec 2026 09:26:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=; b=kfLNncw0bnukNBD6hxqxdMNo0F
	78vrWt3BK+Kg944K2IajgKWYhuou/1d1OO9WnJO3vP/OtGJQdFNGbrtiRPBvsxlU2gKE0PqZgUrhj
	vu4JxvX+8jx5I19aik3LWvCaUBYHeiq8jSS+AuIYNmPMR4nx/MX8BAHns2mQX148/5h6CL3qxTdWQ
	ayl98/MMUpaldHDN2TgL2cxVSO83MkvpfCzdrUF6/xuNGfvGMTwCxq+XgIKGm8rDwhPOA5aGhlark
	xdZpFc1TppbRu94tZn99ScTY5oNVSaGV5WOKXWBX+t0XPNmwFvUlTrr+K8WdlF1shZeFspQT1uEO3
	0V5D0NsA==;
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5f-0000000Cry9-0fUm
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:29 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so347629a91.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104384; x=1798709184; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
        b=W8tHs+vWzsmSB73+LZ7YunlYy+lTO11i6OIHT4BvF8S0B+WFF5cmr0UdkWAM2bfTdT
         VUcb7wTNR+97yr0YlNfhlUax9bGuMjI1qy5gzb60qRoIh72TyxbobRzU0aAQfMgXW9BZ
         pWaCi1NaL8EQ/BRyq4GfwUiLf/HEEW3aYEvgBXMM6DYfNGmeeSdVYD1XNmR/pG+OjzwI
         SHiocThuKSAGV9HNR1t4cdE+YJnPj0fus6zEEHD+4jN//FKiGogihkXB6ntEbmhY38uY
         kW7Ky7BQ0fNdQ2EYpeI+QMmvZ+DQwtwpsNn30mV+A+Vaaym82umpolRFvq8/CguC01rS
         Ck+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104384; x=1798709184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
        b=uNv/tWK6y62mNCSRGZd1XJTKfdzmb08qviOvNZ+LiHiZd62z9DQJ7odbJygxSedFHo
         4R0b/37EK6NLJVq0PbjtznK5YnbOtSaY34Yd32UpclEvOTUGphYbMTA2+6MTh++drJHU
         nZ6ghgv27nVA4+5rmHdJfKh4OO9erqdzayrq1hH+xMun4nQum9DqKR/5FfVc44zVrijB
         VyXw6mXcvBfkKg1G9OkBPJAwfvcKId7YncWPoeSN3KHbA7WnYKf7NBqOUWpBM0ez65u+
         2xXT8QrLr1rXRDgjAWzhZ7OtnpBclO1uFzHkEaNuWRkJpZBegcNwyZ6vaAvSbN+Edq8F
         UFJg==
X-Forwarded-Encrypted: i=1; AL+hErHsEitK2RR4h2UHIYDb5AeHdFx9ZeewyguvlTAw47aNMVzac9Uud8uKhtCpxpydZbSYdGCwfGeKecu5eVsPng==@lists.infradead.org
X-Gm-Message-State: AB4q+uG5+HHmwi10P0SjmSqm9J9iPTqdyLFr6SNlD0tumcnAsebfxFuK
	byJvsnSLCViN64xdXhgxY3YuPGkHyrgRs5KSGWE8HGi1+hCEm7qLbB/j
X-Gm-Gg: AZFdTZe40RWvLA+Z7kS7UJi8DlYFfwL1IWQkPlZCfPhj7A28k4Y0P7d5QFEyybIu74t
	3bGayQMXfTfSXWNx/xDPV6yHAVqP/kUZZ3P3OWKU2LK25uAHVohhXUcH0612sNFgS6ADwckgYr+
	wg1e9lprD/pxV+TInorS0bz0f8s4is1xng8KWXIBU5WD+hidPQh9JC1q38OVTuNH8VdZxyms0Hl
	IstUCyVS8nmmmUErOKjezYTqiEUwT+Ntz+hpFqC+/yZj6uT6h1tAkOEdqnXST4mD24PPcJ47YuD
	0EVAxtlDaIiK1zCY6Ymo5r+dk3wLvraJldltxkZAUjhpZaOERsrtQsjMoPwefBTOBFKh/g2J2eC
	CufgYU+4Q6wAzzQPpT4C4GxXjHJT6Kj3xLjKcp7THReE2NP544hR5CEJ0ljvK78eGwZOpR7ulYW
	YLzIl/0ISQN/rEQDzUr95ajPAuNqnLoFIZ9o03nih1MiE7jElewZms79DiPz1UkNzSGkduLdPDQ
	Z90uxVRdQKEsKfsO/DtyXWy1rRyjtwJHhKmtKfsJBLIc7q4Tvh2L6ur88iPflDnDEuYzQVkZ65b
	7ziYveoXF1MYSNtz32MhyBggo8OPIKXmj6hmaH/6/05L9a82j6VbGKKkKD93rVyRGZIApS2L3Zk
	Fa4mDy2ijFBRvCIyYXSQ9ZYgVSj62T8czy7kVPJwluw==
X-Received: by 2002:a17:90b:1c8b:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3bbbaf08868mr11825336a91.2.1798104383925;
        Thu, 24 Dec 2026 01:26:23 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:23 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:15 +0800
Subject: [PATCH v10 10/10] arm64: dts: rockchip: add the dcphy mipi csi-2
 receiver nodes to rk3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-10-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3669;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=mCbGI7nDQ5u5THa2yjsMAlYB/JPN49k162MTCmRiFmc=;
 b=E3q+a+j/wk1bWuMo5eMkMeLp6jB8A2UwWIw+fbdJLs/Jgue6cWEtN9JIGd5oWAv87ef/Aub4G
 7gKzXbgquvvBW5SLsjn5f0CxgVbhgICSADf/1nfDTZOyUIcK1cfHTYA
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_092628_074621_81B01DA6 
X-CRM114-Status: GOOD (  11.44  )
X-Spam-Score: 3.6 (+++)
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
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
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
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
