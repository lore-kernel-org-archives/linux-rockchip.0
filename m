Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5700606A699
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 04:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AWEPbIF6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=Q9BlCe9n;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qeof859s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vxU7nMZzI9fflRWZj0DrIB0ngjRED4/lDIM1OTCnzYM=; b=AWEPbIF6NiONKA/n9bnGJ16do3
	bAY07QuFpQtck1H+MblgWyIR1BdyJKBXmoawRvXtrmKt/wp8pOqVZ1ZdqLyleUvTJHH0RgIT01sGW
	RbxyOPoJZunMzKDCdmcMd7HQb6LhVXorb1+3HwiJI7g51791sRfs7VQd3M5am6GQ4ABCaKJueuaaM
	vrZo1abpNIsBO2wBjgbSgYaqZijMhpd5epXQJiOkuB8NqAbMaTtf8vnLabqL+p2fPogM04agttPKD
	8V4n30gWhu52zdcvWdt44+ZhOG2Eech/uHGaVG03bFDQE/0xqwks15/Pli7vi4epEMksSFxxSH89G
	y7e0M/Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrKG-00000009eIJ-1GBy;
	Tue, 22 Dec 2026 04:18:12 +0000
Received: from fout-a4-smtp.messagingengine.com ([103.168.172.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrKC-00000009eGx-0zVo
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 04:18:10 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 42BF1EC03A1
	for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 23:18:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 23:18:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1797913084; x=1797999484; bh=mRL85mc4ov
	piAs56e/XPUorU0Ig5W0TjKVUnwuIcCJw=; b=Q9BlCe9npOpHfdVrOkppQxJi6F
	YnyrabtplzSfTGEakj9QMvoSafsrXOmfhgxOCQtYJLcAqITaorKfXg/QOwcglgjU
	Y50mA9Whqw7p3qizra9mDn5prhjB61KpfUZIsmk02qSc8j8skJFB+WYD8A485pIs
	wLcX0hPbrW+ZieVmAIgSZm1VndfKQFQY4uybAH/zpgD2XAlOJKWmACZYmNYaxY0K
	bnVVuBd0z0LayY+0prwXQIVm/cQqTgGQvfVYOEAbZE0S3EuBw1z+NOhHoZMNZeGZ
	sZOH/47cRk9fRbalhnmoDRDOdRYZUuX38QTzc/5MCL9OKccDkOuiYdVjM4Dg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797913084; x=1797999484; bh=mRL85mc4ovpiAs56e/XPUorU0Ig5W0TjKVU
	nwuIcCJw=; b=Qeof859sXsF7lZ45NASgDBK2Aw3roY/9jLgyHFaG4QMk0Uaoop2
	hXDE+WneXFXm1JnIGmCbBHU8KE2hEJmwjzj0QFvzkpmC2SUjr7UBApEzbgYLHPuG
	fF63get49VTUYR6CD+4u42H0fYURUPyaM4+fsVgw5KhFBVtRzqbVglWgbzKg+lK5
	PSRnOx4ztFsrWUsy/UdFv1l41/MfK6s9yqtrTreeLj25Lw6CYnewOFer+qSXz5Ho
	7oDFeVfhcN7OkzcGHDjEJexJ03VKhoYWghrQkHoxC/hTKqDaacr0JvzL684Etq73
	wsXUpsVIU/veHCsc3B16Wa/8PzpzhEqu9Pg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797913084; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:G3H7SCplksE4g5GVkt5rHjmwU/gVXdHv6dwgLQABzMH5+g/
	ktGR9M/XZKNM+yJMMfTfLi6zL8oZWCivoa36KyoF2nv4subHyzJkQq8n/VfOrRcz
	3gHDS57R8PvJI167AIucAvSv7oApjEC4HQvMl62Ea1Miax9LTMJt3PiVkKTBq9uQ
	iZq9LRZrAtbd77yEiB9ulkvsyJCCId+eFiGw49hXpMzYCXnYMNTt2AMktYgM1sGT
	zRD/BeLj/79j+CRkAFbpa1x1Lr7+dsmajFf6kho99KmSWJxCWf5fSFjDhs6nIdlf
	wvwwLhlCVOtFClfryGvyDK6IqCEWso4X4MXl9zA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:nhm3b5wbItr9y/aALWpIEwxfsKWJZtl2y4yjJXaTPUU=:2db+Ma2jtiUrFA34GkYnWg0xKsmqgrtm97V4kn7KG9E=;
X-ME-Sender: <xms:-_kpa4KyZOXhQ5mguwH-NX8uR1lg14Q1vZw0Hi6KtGSIBGnRJmfLig>
    <xme:-_kpa9UUmaDMb71TK4nj0rDH9PhKFMIMJOO1rCkpWEQvJSplgIw_RziAyEz6RGEAq
    chBXvnjet-c7zd4Zo7pzsi8e7cXWmJ8-wvHdCj86unHFxAnOY4J5o1E>
X-ME-Received: <xmr:-_kpa8HEq_PV8e7JPpID58IcM4aodguaLligv0FMGEoR4pE_NTyXvXfeNqOyxWLuJo3b7QakYuZCPzX8Pp1UwqH85fdM1hR7udymy41L7A>
X-ME-Proxy-Cause: dmFkZTGLYLrQBEcRnL97q0J8DNyaDEsRX0EFgMWcCs7yCcjgTNzRBFjPQ5923wrk4hrhux
    LQ/trBoaJSr1i0LYzP9r8VlQfKswax0WynQvGJKNB3aKfv3lfLITXxA3/B6LT5H5Zq5zgH
    Oef/+ZVEhkF+vQWDL4q33DvMbq+z7SSA2rwY6xWLz3CGXsoaq0yMuiDqdU1RmmDlKGiWzr
    2fl/LmC8tLyMtmV+/flvkBJ9naGTCpA3EedOXrRh8iYpswg2LXPngbHjuL8MfkB/QLoayv
    i8xgSclIXAGkNU5/ETnPylRXMCmbEYnqEYLmXcYmqMaCyxiv5sZAoZ8fo+MmOHNePw4+j2
    vKD4Ur+hLf+liVF+p7enhZ7YvFiNbvOOtpDVLX91+PpADUHxTAKRtQiW8Wt2nmE1muBr0F
    5u6OjwB5v2bt9ULA7Yoyy/U9GNZwsGwx6oI+vx1pt3W1rUwOZnjkdEw/fPyFolPyDOseTM
    1vIHq4xtE2ozq2LbJosQ2lCZyq20CoExm55D7zEpvRf6NaRKx5xuKeWBcOrj8R/hrN9+6C
    1MEp/hp8s+3X7pPqgzTN5+z81GZrNm3OYjE4g3k7ll35B4lSDDAvY5O/FHMfHwrybmJk9D
    w/snJuLR5t+uCwTxKxO/dhfb+dLztTuOGdpWFtTepFJCABRpQ5ONIU+297BQ
X-ME-Proxy: <xmx:-_kpa05r8nCxW8mopYzFfW4j3YXozPH_ljTbdZuGff6Z51sAoESS0Q>
    <xmx:-_kpa6dXA1bzjyXr-v9SR_589ZRoebl0vsDovPvYnuEgmHyH9FzadQ>
    <xmx:-_kpawncAIG4rfOQNQZlYnRjY1kmlJ8lbQBN6AYzHdieIO4sTKBKAA>
    <xmx:-_kpa_9WFZy7UOPNh2x2vKaZuMt1ttBsHhTEmNQWnPfoCAAGYiGpvQ>
    <xmx:_Pkpa9gezGx7CMQDP2SUIqQtuBvTcBPWJjnQk2Hf3Le_0gI9lFzyd3m7>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 23:17:59 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: joro@8bytes.org,
	will@kernel.org,
	heiko@sntech.de
Cc: robin.murphy@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 22 Dec 2026 17:17:31 +1300
Message-ID: <20261222041731.2543354-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_201808_598793_07CCBD62 
X-CRM114-Status: UNSURE (   6.60  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
clocks: aclk, iface and the two CBUF clocks. Without any one of them the
IOMMU reset fails and the NPU does not probe.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
This was patch 3/8 of v18 of the RK3576 NPU series. Heiko suggested
sending it on its own. It is unchanged since v18:
https://lore.kernel.org/all/f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com/

 .../bindings/iommu/rockchip,iommu.yaml        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11ff5e..e40c9ac2b463 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -26,6 +26,7 @@ properties:
       - items:
           - enum:
               - rockchip,rk3576-iommu
+              - rockchip,rk3576-npu-iommu
               - rockchip,rk3588-iommu
           - const: rockchip,rk3568-iommu
 
@@ -42,14 +43,20 @@ properties:
     minItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: Core clock
       - description: Interface clock
+      - description: Convolution buffer core clock
+      - description: Convolution buffer interface clock
 
   clock-names:
+    minItems: 2
     items:
       - const: aclk
       - const: iface
+      - const: aclk_cbuf
+      - const: hclk_cbuf
 
   "#iommu-cells":
     const: 0
@@ -72,6 +79,25 @@ required:
   - clock-names
   - "#iommu-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3576-npu-iommu
+    then:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
