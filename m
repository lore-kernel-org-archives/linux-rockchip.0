Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6A4606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 10:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OkkAGtYK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ifzcXWXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ier6TgdE6sTJ52OrHvXHgvMWAHobUNMEiIs5PMcroLY=; b=OkkAGtYKMAqnZxZiPtRQTgIirO
	eJLfBl1DrHU2nODqIhJ6I1yK5SzCS83VpKRpLwVtjbuelZC9Nde2N0nocoAQLpnNMfWvAiVeEXQpf
	fxIs4XNbVdIZWvDTVfbeO8nCz6+FbfuZiPzr5z33GoonJShRBvyDkIzbO1mEOo7sQRp96uAHf6i9I
	5rbGMEf66BBffkZBW38ADjBXSWD3ynE/BNmTed4FARvz/FuUZxS94xf88pCyB2mdp4tGh9W09Wcvp
	vrAVPUKcrp/UCOILaiySgbmlwmOLsUZsk7d6L+4MLcfOkhomm3iP+L6Et9Bl9dOL9CoBsczBPr3CJ
	nOfnxfWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVdr-000000025mJ-44e4;
	Fri, 18 Dec 2026 10:56:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVcm-000000025cK-38ik;
	Fri, 18 Dec 2026 10:55:55 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8AF901476;
	Fri, 18 Dec 2026 02:55:34 -0800 (PST)
Received: from e123648.arm.com (unknown [10.57.1.203])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 96FBC3F86F;
	Fri, 18 Dec 2026 02:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591337; bh=i00C46A21kIh28Ukrd90uY0dxiLCyqEy6EMTxEeuDzg=;
	h=From:To:Cc:Subject:Date:From;
	b=ifzcXWXflSv3EmAZxMCmxL2U8Ns+hN/YGQfoEZoA1Re3a3hFDCwoCZTg/GawWdh8b
	 7KhfOn9hJQchO5T6csgG2x95ZaBPK3XDfy+/ZSdPKT6YnnajJJMJKujT44Ubnqnva0
	 YDQXY30oXVDBtg3yD0OSQEyF+bxcy/zt+QFsQrUY=
From: Lukasz Luba <lukasz.luba@arm.com>
To: linux-kernel@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Lukasz Luba <lukasz.luba@arm.com>
Subject: [PATCH 1/2] arm64: dts: rockchip: Adjust RK3588 Cortex-A55 CPU capacity
Date: Fri, 18 Dec 2026 10:55:17 +0000
Message-Id: <20261218105518.767161-1-lukasz.luba@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_025544_967426_B24979D1 
X-CRM114-Status: UNSURE (   9.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3588 describes the Cortex-A55 and Cortex-A76 CPUs with relative
capacities of 530 and 1024. With maximum frequencies of 1.8 GHz and
2.4 GHz, Linux reports capacities of 397 and 1024 on a ROCK 5B+.

At their highest requested OPPs, the Cortex-A55 completed about
9.60 million rt-app loops per second and the Cortex-A76 about
33.0 million. This gives a relative throughput of 298 on a scale
of 1024. Account for the nominal maximum frequency ratio when
converting that result to capacity-dmips-mhz.

  298 * 2400 / 1800 = 397.3

Use 398 for all four Cortex-A55 CPUs so that integer normalization
yields 298. Leave the Cortex-A76 reference value unchanged.

Pin the same periodic rt-app workload to each CPU type in turn.
The table shows mean PELT util_avg over three runs per CPU type
before and after changing the Cortex-A55 capacity.

  CPU type       Before    After
  Cortex-A55       31.3     21.9
  Cortex-A76       21.3     21.3

The new capacity estimate derives more accurate utilization when
the task migrates to different micro-archictecture CPU.

Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index dd1c2a79fb0a..bf43018c738e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -94,7 +94,7 @@ cpu_l0: cpu@0 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
@@ -113,7 +113,7 @@ cpu_l1: cpu@100 {
 			compatible = "arm,cortex-a55";
 			reg = <0x100>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
@@ -132,7 +132,7 @@ cpu_l2: cpu@200 {
 			compatible = "arm,cortex-a55";
 			reg = <0x200>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
@@ -151,7 +151,7 @@ cpu_l3: cpu@300 {
 			compatible = "arm,cortex-a55";
 			reg = <0x300>;
 			enable-method = "psci";
-			capacity-dmips-mhz = <530>;
+			capacity-dmips-mhz = <398>;
 			clocks = <&scmi_clk SCMI_CLK_CPUL>;
 			cpu-idle-states = <&CPU_SLEEP>;
 			i-cache-size = <32768>;
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
