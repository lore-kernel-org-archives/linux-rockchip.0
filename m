Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80174606A691
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 04:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VB7sWJat;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8e9h1pn9FZlEAmDMTJrx32BY3CmkXSsj3HKhoKDRy84=; b=VB7sWJatqTAZon+yHLbV8MsAOQ
	la81ZPeduLHLfpipSJuXbrF4vt+w/tMv6MoEKpakLrmRrbMPEkyOP+3ot4gwqRWYYE7uEKU5XbqII
	ZDVmNSUgAMDhgd0GuGEd5MYM9YvhXsTUE69WJTM3xfahD9INkjrCqIqbs49CC1WclcnzJpqaYvp9v
	Y+CFuynQR1vdPxRnHInVhfU3weew6skZcAqBLXfXsuCAsV1JfsDO27pbTl18QrrtCrzKyley6p0Dy
	BfICmts6kVo+uzWpE8d44ApGgWRb5mfkqB91/wPq7kP5DbsiNc9RQQrpJR5yT3NVXn4GT90izVPr0
	M4tD6OAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilL7-000000052dh-2Fa0;
	Wed, 30 Dec 2026 04:31:05 +0000
Received: from fhigh-b6-smtp.messagingengine.com ([202.12.124.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilL4-000000052d4-07z8
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 04:31:03 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 689B17A0124
	for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 23:31:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 29 Dec 2026 23:31:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1798605058; x=1798691458; bh=IniCCPFl3o
	6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=; b=YXCkljAEu16dfp5kGR8q1bPgYx
	hFccJkJb/SxDp8+qEteSnLF7DgmVXc5p+S4sQ9M80wBG4swYjMcKYGjbfPrAEop6
	wdwmL545xFtLkli0nfljMOlgFH4hJmU70+FVLkwfA06r71MZJdcg2S2lkHqDNAoG
	ZEsfTikVF1y4qlFtLSnNZsHAGesyLzSOyCEXpQvJMoV2KOD7bfgr7dCyhGGW9SX7
	+G242pDXFWTHAyHo4VIPk7OGXiLaEXtk7ny7EuoXyHkgGxbVkjFQiPWhMPWf582N
	qmx/1nlEMN00iVrbLUkGiZ9hT4vvAXe5lWwbggo8KxPPTracyJ/B3r8i27AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798605058; x=1798691458; bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o
	7RhoZSek=; b=USkt9Pk9nh9cMjsd4t8H4FQsCEuLfdUvep5onskRuqNfmstjlpN
	yHoIntN5Gm2dy0btGoIpXtTZglj2jSgnirT1FCqvZ/tl/KNvugzs3LzkW3IlLw2v
	842DIbG88Ws6+5dVfpOl4QPTOxdZDcndHTsGkID0+4flKBIP/fohDRYjroaHadw4
	H7CtOF55ct/YhiWclXH3WSZKDFUlzp4C/AMpbo2rUJclIa7kQ0qsXaeyX4vVadEA
	TaJFVMgH+QLupdg8TczIAUf3CIdt9m8jrwDkrIh1zokE/teHfkuu7uARejWnlBTY
	6QFPN1JgAYzzbAel6bwbFrgGW/bsqhIggQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798605058; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:J89boB2WYhxbuw3aNvd6SgKDi2TcFyL3dvR52EfFwxni4/A
	70uMzITpEdunHRdU5vldWryGedh9jrTZUSIgSjcXz7Ii8XsyvdHyMdlgzvN3k4+h
	xXG1HaFy2K+QaTP0Od/iw30wxh3Kt8pk7txH/JDwSm/oaOksQlcUPEJkY2g1iDiI
	LAQvLMGCVUhRqEVJnDXqU3yGRG3R2osUnAWu03Pc5ki+NuH8Cboe1zaPk9gxN5GP
	k7MI8qNqLC9WZ7rne3dAeRF2xZ9BB9V8X/9LD298oXb6de0bcHTwKE/8A7YKaL4R
	GOb9fHXq+9yu/oV/TDaEDAcFsY3tGyEo9cBTEJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:q9+wycHyPPWPFvnVbLZ078TR8TL/BadoSi6AQv3Xcxw=:W60/GO3V67GmtKCccti+9PoXvPX8r8CjgEO7uph0tZM=;
X-ME-Sender: <xms:AYk0a5FXcf2u13WLn01X8VNHhFX-vBKYKu4Ng6DBd46d-9-Qb61M2A>
    <xme:AYk0a5BnQFgPmgszavvj0ki0tBXt_TKfrL1WXMEO2GmwAlILRLYKvHNbhBTkCBixa
    Dw3wnoX6J4YShTT4H2HH32sK7B0WfuLegYnD9Ut2utEEApdLJeVZp5S>
X-ME-Received: <xmr:AYk0axwr99V4X1pHtCmOV_AUgw_B2AdZrapJ-jXDZ8sBo3DCdMcHneQwx-P9i58p0jKl9LKS_oUa0fAlXB4LQxMkLSogFCib0M9d1BEiZA>
X-ME-Proxy-Cause: dmFkZTFsRD+6l39p1iHrc4mY77+Kay4yHfU1pnpkSIYjFay3qJt1ONiH6nGdn2FlHbTDWj
    kNPBrTVg2vOdlXvoetH56a8LWjdvtIjtQObXcH4Jk8HBnrc0eDpTz1Ki2EP+50mW2j4HwJ
    4OPrWQxlNL36NXdQk8GitqysvJrfkAPFNOsqY0VSR6AeIYk+MDNqksyRmSJitMSYiVXB1j
    6JJuU7fMpTPBcGMbLB/VNDJZpyzkp20AFZVE/lS40lauQb/BglUFryznmmwddUMke3clnK
    ljzhr0NUFexeaHnooAwQc1+TPVbWlp7IGxXZzdrOg4oYDFQ/T/pp7uTHsDxt4tguuU1jRm
    bWDdv1VXQFKM3kRlpmej0qmvjDjWu7MdjpA2fsz9mmD6ebzGaor3xQRoYGnG6Zm6h9PemM
    xE7SDSrePOndw5i0IRszjOK+1Q27DIOedSV3hdmE3vJKOzTXFdKmOxOXJRidGbXvIJCphI
    VHmMvtHi1JUtChfabrvCNkBqtwIQ2Rm4XTH9LPzY0Hrz9CTLElCTPdIMfryRY6l4XNw8MH
    pUeSiaU9hB+js6wtbQbwRRGrWFaHSSC+IexAHIjl5Mdt6OAcX94BLAtiq14HUpBxPYRBXz
    gs30JRRaG5NxHzy34G8ifMpcytBwsZ2csd8BMLmLv2yZ7iTVALq5k8LTvMjQ
X-ME-Proxy: <xmx:AYk0a6Ae8c2ubTeiVnuLWMju7-8-exHo3bi73suScCGoy7vvVO1zlA>
    <xmx:AYk0a6DpTJce_CpNNSThu0Wm9JYT1kqYMPIuPbo_2NtYEiP0_P3__A>
    <xmx:AYk0a17QPweJdAkuclTnSGvL5_N_jzJ6-YCQ85AcjV-eFW23Ake5Ug>
    <xmx:AYk0a23rvqGh9xoPUTs91kRKCK7YtVTQidYbnbUch3dw3d82xEyCXA>
    <xmx:Aok0a9xUlvHJMKkC7JL81sfjmPM5Q9mMXuScdhhvLHMh4Mic7cV8obJ->
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:30:53 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Igor Velkov <iav@iav.lv>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iommu: rockchip: allow a third clock on the RK3576
Date: Wed, 30 Dec 2026 17:30:29 +1300
Message-ID: <20261230043030.3150867-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_203102_419412_D7215525 
X-CRM114-Status: UNSURE (   8.63  )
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

The IOMMU of the RK3576 video decoder needs a second bus clock,
ACLK_RKVDEC_ROOT_BAK. The other IOMMUs with this compatible have two
clocks, so make the third one optional.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
The binding patch for the RK3576 NPU MMU, reviewed but not applied yet,
touches the same lines:
https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/
I will rebase whichever of the two is applied later.

 .../bindings/iommu/rockchip,iommu.yaml         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11ff5e..c8848650c5b0 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -42,14 +42,18 @@ properties:
     minItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: Core clock
       - description: Interface clock
+      - description: Second bus clock
 
   clock-names:
+    minItems: 2
     items:
       - const: aclk
       - const: iface
+      - const: aclk_bak
 
   "#iommu-cells":
     const: 0
@@ -72,6 +76,20 @@ required:
   - clock-names
   - "#iommu-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: rockchip,rk3576-iommu
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
