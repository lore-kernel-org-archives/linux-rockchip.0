Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14789606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 07:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XNWuHbcx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fTQPS3bH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U7MelM/tWTaHI3YWOeHAhiX704pHbT3A1YUrw9x51jM=; b=XNWuHbcxWHm9ztaue7IgESJZah
	OjJ+vsgdL2M5L0JfuMwg7RDYBg//4NYj8m4c5JdtqEZSbJDAc4Rirovp/9VtUBiCUS6IGTuksO7oW
	WNHfM6L3mYNE1u1s4kdY0N7qd2VJGwbIweNWJE7B/Yd36oBmRJ1d7GXrVHZmcVzh2hwErjjfH4aQ3
	W9rRVdF66DVD1W3zpm1RokjGsxzDQTWhHdiwFvpDntoK3STWS/AYX8mr6ZnPyTeu1OsYj87k0LHkv
	m1yUOTP5BPUB+ATZT8N32KVh/7a2fksAl10RpD4GsdxUp7U39e1mxevAGOobi9kI9cneRgYpO0XYY
	hiaoW3VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ3W-0000000E5M8-2zqR;
	Thu, 10 Dec 2026 07:59:10 +0000
Received: from mail-m32111.qiye.163.com ([220.197.32.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ3T-0000000E5KY-1P7L;
	Thu, 10 Dec 2026 07:59:08 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d16414;
	Thu, 10 Dec 2026 15:59:03 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 1/3] dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
Date: Thu, 10 Dec 2026 15:58:19 +0800
Message-Id: <20261210075821.3039234-2-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa25ef6845203a4kunm0cf6f6ae15339a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSR0aVkkdGE9MSkgYGEsZHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=fTQPS3bHlALZ9hQza2ScEo/NgJ/vfusjxfLJxKtRjZ4xVrSy8rz+wLFAAb2rdG/GoFCKdE9U+4fYymr2Lu4O+jX0JipkWQwusP2S8qWAmzLng57E8E8FL+2kn8Snlb2MtuRDV6NNKaBtO+OgiHLjkpl2AUpbRcrk6HJiheuCIKE=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=bdhfTO6CcgiLKJisLsaisaH/n3NoACiXs+mmRwa/E0o=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235907_565198_CDF36EF7 
X-CRM114-Status: UNSURE (   9.38  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add rockchip,port0-use-internal-refclk and
rockchip,port1-use-internal-refclk to select the PHY internal reference
clock (ref_alt_clk from the SoC PLL) for a port.  They are only
meaningful in separate-reference-clock (SRNS) mode.

Also allow the RK3588 PHY to take the four PHY0/PHY1 ref_alt_clk gate
clocks in addition to pclk.

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
index 554211d22077..d56ce6eeccd3 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
@@ -20,11 +20,11 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 3
+    maxItems: 5
 
   clock-names:
     minItems: 1
-    maxItems: 3
+    maxItems: 5
 
   data-lanes:
     description: which lanes (by position) should be mapped to which
@@ -67,6 +67,22 @@ properties:
       minimum: 0
       maximum: 1
 
+  rockchip,port0-use-internal-refclk:
+    description:
+      Use the PHY internal reference clock for port 0 (lanes 0/1) instead of
+      the external reference clock. This is only meaningful on a
+      separate-reference-clock (e.g. SRNS) architecture, i.e. when both lanes
+      of the port are not in RX common reference clock mode.
+    type: boolean
+
+  rockchip,port1-use-internal-refclk:
+    description:
+      Use the PHY internal reference clock for port 1 (lanes 2/3) instead of
+      the external reference clock. This is only meaningful on a
+      separate-reference-clock (e.g. SRNS) architecture, i.e. when both lanes
+      of the port are not in RX common reference clock mode.
+    type: boolean
+
   firmware-name:
     description:
       Name of the PHY firmware loaded into the internal SRAM on RK3568.
@@ -88,14 +104,21 @@ allOf:
     then:
       properties:
         clocks:
-          maxItems: 1
+          minItems: 1
+          maxItems: 5
         clock-names:
+          minItems: 1
           items:
             - const: pclk
+            - const: phy0_ref_alt_p
+            - const: phy0_ref_alt_m
+            - const: phy1_ref_alt_p
+            - const: phy1_ref_alt_m
     else:
       properties:
         clocks:
           minItems: 3
+          maxItems: 3
 
         clock-names:
           items:
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
