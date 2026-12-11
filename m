Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C9B606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 08:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xljBa8Lw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=eFju2rPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vmAtCjul4JYfgO0C0ULbv30UctnEXPiKyqO3dkO1Uw0=; b=xljBa8LwbkqOx153t/wr5GABHi
	Ee514GFYDY/GSHXsKZISFP8uhOUY00iODbiLJvovpghuNlMlIOqb+JFBkFXjYxN7bDaL87ZtDI+nk
	dw6YnoyBrvuoRspo4MwbT6BL32ZZm4yyNpxdcKvMV0ulECEM7crYOFgMr8lQTf7fOHNesyTSLI2QC
	HC8XG9opznWlroERCQvkDeEeIgnedYC+6iG0VZ0UzcYTGyfIemrfzwNiDaDcyOMClzOL6FZR2XVwO
	PioEreUO2YuXAKHyCKu40QxqqO/OHFldrAxmrg8D1w8lZJwOy7GlS1npsXNj7Kqaz9iFcyhHdZJpn
	Cla91PLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbF-0000000019B-0Va4;
	Fri, 11 Dec 2026 08:03:29 +0000
Received: from mail-m81129.netease.com ([47.88.81.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbC-0000000017E-1PSk;
	Fri, 11 Dec 2026 08:03:28 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d4d55;
	Fri, 11 Dec 2026 16:03:20 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/3] dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
Date: Fri, 11 Dec 2026 16:03:09 +0800
Message-Id: <20261211080311.4020096-2-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26420ccc503a4kunm1bf4ae87219d16
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHh0aVkJCSh0aTR1MGU1MS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=eFju2rPFUvpTgCmEO2wDaJYQwinPiO8BciqisxURZBdvjKxq+lHBfKZ2FyEQ3FkEJNVOrRrIvdIV0uKYW7k6s8snpqNZvd20EO7Y29KQpZ7dz3CWGPLDR3Ebhac1xaLP/nuCYtiMzN6zduTgYIJj8sqvD8ut4zZNSYPXYm7R7og=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=atZYCaYr00Z+kpDJEfYxGil/l1cmBtjqAMkFLsK83Ms=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000327_170533_048D90B4 
X-CRM114-Status: UNSURE (   9.96  )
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

Changes in v2:
- disallow the internal-refclk properties on rk3568
- require the five ref_alt clocks when an internal refclk is requested

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 44 +++++++++++++++++--
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
index 554211d22077..00db6debc941 100644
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
@@ -88,20 +104,40 @@ allOf:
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
-
+          maxItems: 3
         clock-names:
           items:
             - const: refclk_m
             - const: refclk_n
             - const: pclk
+        rockchip,port0-use-internal-refclk: false
+        rockchip,port1-use-internal-refclk: false
+  - if:
+      anyOf:
+        - required:
+            - rockchip,port0-use-internal-refclk
+        - required:
+            - rockchip,port1-use-internal-refclk
+    then:
+      properties:
+        clocks:
+          minItems: 5
+        clock-names:
+          minItems: 5
 
 additionalProperties: false
 
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
