Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CB3606A68B
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QRldfh/k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbezZ9DL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/S2ep9Srwb3HYmTcV59JnpQPCMPF39JiRoIWU8XEaaQ=; b=QRldfh/k5jK9q0qez+kYctA2iR
	HShLm7E5znR0XHcvAfujQsOMkolj+k3YxPCNnpzjjHhgtIJC1StZ3yEsp3etRO4j4DolA0mgxyE/W
	Xa3ea0r6V6qVdONszGkuJ/2D43Ddz7DRmCaEWoMUimfGxkFbdJ2t4ru1vWLMI1x+GMorAPv3zqkCJ
	6cmsT2raN8LH5C7i3LTEjQg4MdCjb6vBHpHWviHcSQolH/27Jtn3qPGZx+xNK+AL0ucWwczC0qXCt
	zWLYKwGh/CXDOLNk89alNnE/d55GMCYFDxi9ZO3hogtAI6wBWjuOjuKvk/pExH+K8x8bA3SfQp7ku
	83cTXzhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0f-0000000ACjE-32oc;
	Tue, 15 Dec 2026 10:43:53 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0S-0000000ACTL-0GY4
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:44 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a32576da88so386063f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331418; x=1797936218; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=NbezZ9DL5+Ru9R4V+DV/6fQ5eH7xK8k6zXEIeQWU515Zb6Y9DF92ttemKdg9f7sD/E
         Tp1EHYPlAqmknzfrDj9+CcqE5KRj8XKSVceGPHnKubTM7ksfIBUsNpojVp+R6WIRqFGX
         jW8kyPf0A/c064QTULMLqj0/wcS0TeNoDWluiwmSnC4KyKsmf3Npb8Z1q0S3kIeYTMWD
         a/rurmh6/ZKvu2grwpYGHapyroeg46pnX7ZVAmBE3QlzNpKFmnxGdQA8NBMlCdzvI5Eh
         2dOlW3sGB9v8EoUGG4eEFvpwswT/suYE/9sPyDPPyiFBrb9Bpi5Z31RmOLlNFfY8nB9u
         QTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331418; x=1797936218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=f+c/gOcVHrQkUIoYbRnoF2ug3tMVwBbqi/OCNMCDg+G8nsPSmk2yqmE0ftye1Nv7Jf
         Dm3eA5yIiBMT6rSgis5qeI4ppR142WLBOlDE6XG8xbws0AEmODqVPmi6L6XP8HphoHaR
         5zDy64NH4hNFoorEbdaUFpxb/mbjrgz7RjiXLtZ9d5w6UHj34Z0ZAV1pVh3efTn8xvQI
         sXj+QZkwa6TEOP5i7jlY5ue4ZHZ9ykKeJUNVNRPw8ysDdaS2AZ4tymq0P3PRE3PodFlC
         B+fKRnYGriwx908qb47rMe3bUw2GMEPIxE+3AyxGN4WSflPY7LPkPRnfPlkyRXDPiMmq
         x9wg==
X-Forwarded-Encrypted: i=1; AL+hErFzNISMlL23/EsrxgGtvE9Ro2Nug4HDcQA9L1x+ok6bjYCi+bk2IWrt9Ax9w3bma186G15aXljJqSAvipIiCw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHO81DxpRsmwsTduUfvu4JJUhq9RKe7g/XRK6oPDXWC3IWfGUPo
	yCbftSuSqe/mJ6b1vk9VF6HESEvBAeMleaUHzpMBSCmykXKstUnbYhCb
X-Gm-Gg: AZFdTZegupX3YQchfLYL8uTcy7eQ+TT/l6D444OuuwMEfTtS07a18raEyHU8AWnB1oD
	aR11QYbasP6g1uReRPJpjdqNC/zUEUheVGlbMeETRC7fHpdANlwkNfiT8PT+xcUwsw8BTE61Zkk
	tD9us9M/vOj3lX/yr8d1juYH4vBwlEs5cQKLWPY+gqUvkYNIhHmm48ht+e36+hz+7LKnAkqz9Tc
	0zPGz1WXYLZEOzC3hBFTWljABB0VJQ3fDtgPfGtlvL0W3KsXelQg7n1awcM5scTcX96eBMH9wvn
	DI1bPycV0pTsrqHtuvpaVoAXaFyfwNWgyj2UJqNltZdBdhXKOkGXhM8iiQGAtLqRUOOgic+uzk9
	FKRks0BkYblO6n7MOUYg+KyeBoIBjZpOlxRAODDW874MTy/FZRz5bbR+/wuAq1myp3T0zDFQvwC
	RNgnerO4ysIRRQtsGz+eHsGGeKjQJOkb5ScmHGeHdviZdlJNgu+/tiQonzjKzFgU3k5sBr5FoMI
	CKhk/BG82Ao93wSDTpKPQYMd8lqHdzqwOUpDVuPIXyBCJSzfYlnvNveprk3BzDy4dXLzKqAoFyO
	lxWiqA9BWW/+BEXh0Tluda2g7RXqjN3nIt8oekbwNiXZ+8sK5vG5shY3BcDaye2Da4TQFSUjvm8
	=
X-Received: by 2002:a05:6000:420e:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4e89fe2d036mr6357286f8f.37.1797331417872;
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Date: Tue, 15 Dec 2026 11:43:23 +0100
Message-Id: <20261215104332.1959585-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024340_922780_F7797A4E 
X-CRM114-Status: UNSURE (   9.74  )
X-CRM114-Notice: Please train this message.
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

From: Midgy BALON <midgy971@gmail.com>

 RK3568

The RK3568 carries a single core of the same NVDLA-derived NPU IP as the
RK3588.  Add its compatible.

On RK3568 the NPU NOC bus-idle and power gating are controlled through the
system PMU rather than a dedicated register block, so add a rockchip,pmu
phandle to that syscon.  The RK3568 NPU has no dedicated SRAM rail, so
sram-supply is required only on RK3588.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..fac807db6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -50,6 +51,13 @@ properties:
 
   npu-supply: true
 
+  rockchip,pmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
+      power gating are controlled through the PMU; this points to that
+      syscon so those registers can be reached.
+
   power-domains:
     maxItems: 1
 
@@ -75,7 +83,24 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      required:
+        - rockchip,pmu
 
 additionalProperties: false
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
