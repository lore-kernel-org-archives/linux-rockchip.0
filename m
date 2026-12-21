Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B34A606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2h40XmUo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=v5P4BB3t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv5MzdZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fYQDwEe/SDadenLtjU3mel9JJhU7yX+hy1Idjjo6VzU=; b=2h40XmUoDS8rj3QeOy2EAh4pqP
	Rw2baf8gNP4vPJ8hX6gaSS88xiAoF3cruZ8USss4rM7jsng82xk6HQeimNp6OEqYmaWoQxK+Fugyz
	Z1pQNLehOrS3GXyufaw6O+p3f+2qpfU2wms9tQANsK000dpQTWYqWPpIBH0wHaGgzLskgaZI48Ven
	4qZ0KgK+zaCFj1x5l4bJS5zRec69n2Wc/x8CXI/6a+beZxZaIri6ctHPm8zne1UW8yc8AHglNON0Z
	WmfaD1BhX0wIRMv/t5n6MYjeOpUOyMOQUDVDlzbSILtKxB3fMVHre/+PIYU81bxhuHx/tMeMjbgMI
	QWzFuygg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUv-00000007Ypp-3kE1;
	Mon, 21 Dec 2026 09:16:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUs-00000007Ykw-05QI
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=; b=v5P4BB3tpi+0bJvuQUQxgT64wE
	u44sQjev9CC59PEmMuMfMHwtuj8iHY5e07T0DGi5/uF6+NBgCIn5Cl0j3y2d71h/eAxrG95/KVTxN
	1I7tFZiE3IBmK0IrUtLbcxemH/rbe+0HLa//fu4lh2R5wyPnvDISM1Y2b0riIaQTkFK+nxHQxXzb4
	b3Bc24/hKi4E9Fu/ojw8clXp1AYDIapqTF5SFRlgQPGwlnJBn32pH9jN2x3jdOffw7D/U1XPpsFK2
	Huqhvu0IfUk3zJCC1pvp248WMDyN9moVKzV+UA0a19OrqTUVk2WBgbb//sUuONJNr0otDXRYJTQ+B
	OMsWFPgQ==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUo-00000009yPI-03s4
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:56 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so30266785e9.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844552; x=1798449352; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=Mv5MzdZguXzirCflas7nMt1zETKP2EEOebUKsi/z5TV7k7qiBRQlMSILtU283E/5hH
         J8Qq2VtXhDryVum38bMuoQBsNeXW/n5tcH0B0ZEr496G/Xx2+OLK8yfUy+JqrZMvQJ0P
         4g+emk3FtY1pcYa0UJWjmywbcxUrVSu6jQcoyoHk9nOOKUZW6LL8V+j0Ff4MPfbfeZsX
         eNn6z1eKPQCPycZPg8DVoMcLiuluAPwNjaYIvtVeSL4mFsdSwF+N6jIvtNYRlGFwqpce
         7VpIKjoYewt+jspAKu866X9Lrrl7DeE2nYxhMtKXXiIpjiXW3yyZlTRLw2yEtzBvugRb
         9pLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844552; x=1798449352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=nkUJOn5/OUagc2nfgFdsD4fYDziqkZ1Qc1ycGwPqae0ph+GFYNolqIkHP3XxWD4LRL
         vj6YXj8uKLfY/aOwWLMMMaiP8gJvdGzwLZVC1AedQV31rZOU5yUuXXU9BYMdLEERf4oI
         dkKnn6kE9X06i7nq8CPgtl4PcftlKaHRnRIqX+rnQMGxgqvpSCgDtG6/ZZidFcEMyxgP
         E9DTT43bXa6jhROUuYjXn/ur05+MjSkpVQ9Cw2jo5QvRjnBz1+nnUotRQv6KMVTz068W
         5z1dRXcFFOtXhsc1E1EQoprrg5S2ZmbjTD7s6G3pe/Ihh3s1+hKShrf+ra69YIw0xMJ0
         FtFw==
X-Forwarded-Encrypted: i=1; AL+hErGxAu6LjqZGfD/jdSQTvyXq6NMyktSVNwHUJGQPcWmYdxAWnC81NRAZr06GC7m2juxz+BqH1OPfzZcwi+HYeA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHa38C1Ep0WZNLwINQJwn+fbcBi4hrakMc/DKqBS9C/20VvLW2A
	hA+AG5OKXnBVFcvtYWQOzgfVdMQXGVT0Bm528ONQUh05mnOFC8HZcXgd
X-Gm-Gg: AZFdTZdiR0RSScqkS44A9hFmRPwxrLG0IZdNiia5GYBl2wwNv27E6ezaMDAQflEBLw2
	f9j7+6oauRi/bVsIDo0nu0/sfDFDSnrVPUQVDAU22cf0LYV3c1+i69lBAGoTT90UDIvkYlzEf80
	qPq/EKY97dwOFwKpvsjIklmRkWeX10gYYtlSo9B/7omdKdSx+8PhWPv2F1HEb0OiRefUrviPmNZ
	gCWwF7jhHhoLMttMAm5Sm9I4dSCssAp0D7OavzY8Y4EVtJgTopg2rBoM/4zZwvp8EseIadd/YK8
	Mcqvq/CusG6mhGTcPJSYOpvxTjcvG/hzel0LmKGIDqixqibWIfU2+ebte3JV5xAw9m13rQXjLYV
	FfU30dGbOpdH15OyKOlb1B3LaSbWWSDm6KxnmfF7hz4PW0z3zPz+aT7Syt0hwxZtJNot5EdpsHt
	MhAGlrU0dEuoUIBT+isLKuZuXxYN2frX86RSg1Y6QiMkuN/MQjeKmr4dUzla0wCJCQoDrc8uJc2
	DlkOhKHwhtAVDZk5hGOZxGIaq6DLjhlWyJ1gmKQDlheVCcdXAX9UR8Z/jwHA/iNAZOCnz9tnm1Z
	cHeLhiQ1fnKb8SPTWE8jUexm90BUYKcwTHSn166ws15g2OIVvKhg/KOOr/5AV6szj/cojCodGIY
	2p086UpY5mMvlHPy9/rnWqTONzdlW71Hc74lifBRECw==
X-Received: by 2002:a05:600c:3b97:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdc8526f7bmr12117955e9.6.1797844551830;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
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
Subject: [PATCH v10 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 10:15:46 +0100
Message-Id: <20261221091549.17221-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091554_111762_301A4094 
X-CRM114-Status: GOOD (  11.27  )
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
@@ -572,6 +581,6 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
