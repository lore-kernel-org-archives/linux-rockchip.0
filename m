Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824AA606A686
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 07:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bwyNB8dW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0hslEtw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6iL+p77rVgy5zr7vXMvLjaAjoWRFAQBVEPxUfh0mPwg=; b=bwyNB8dW+EcfMvwqBIpwa4EKe5
	2KnFSn4J7AGvQCWmSfll/iE+TxDZnci21yVihsv2sL/RnF3Cc0RUMUCBvJ/a9PFRKntb2YDWAgBeg
	Iv32pfb7EyX4rDCAJ0W30tckZRvFV+cVUt2RIYuMl1RL6iG++KkAJ1UehQamsbIqJ+CsH4FtxJICt
	TGpZPU0YogF3QmL9Jetz7LJUlJA+aBx+/p4Agl3D4dpHUliD2igoeL7/2gPRjOoDD9dUR9JmGva/w
	oseHsrJmeuNtBHxdfda074kj0JR5vvYIPfUprgJxWbE2IItkOwNrVBz8Y9OMtdWd66IW/m5+XfYD9
	HlS1cdBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCh-00000003V61-1Jm5;
	Tue, 29 Dec 2026 07:01:03 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCe-00000003V41-0aM0
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 07:01:01 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ffcf1681so7874663c88.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527659; x=1799132459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
        b=g0hslEtwsxYllOAnjPqMz9GTjtPXdtkMM2s/AWKc54CAr7XgO3Q5+j+tm/HFNPDmL9
         v4VVKPpVtVtdKtEw85PyhOUyXQKjmjxIRFX9rtPHriDfNVuojE0+Ta+9D9PC5Uk4ajPN
         rE92aQ7j8TQg/u58aQlf9jf1zZlICSqjSTciAAaGic4gQc7qa+fDnss69g1/fPacVc36
         WDVAOG4X52iFHs+xvw871YXs/+kQ5BcXRb7HyIsi7kwjqiYMX1Mk2SXPMUS0rNhGcNZD
         oQll4zuyCNnIQ57dOYcNgoKKNTMkbkXfXLkntSIHR+PGnA5H/up9oLm3ICZw310fMwJk
         xHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527659; x=1799132459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
        b=ymjZlkLeGgcLBXw0byZfpewg1jFhRzCwvy9BB4gWK+ziw0/5eXw2U7Fv26y+qq/rAJ
         l8YhkOug/WWn8AFZPGxqEa+p8DDDM8RSMXy+uKwZlWvwSK7kxEWB/XDW/RQ+q4e9yX8q
         k5O+rBS5wPxpxMc9c39sBXRZ6/0GePD+bN0itDOhuJdsgpMsTE1xirdAudMglaxoexRa
         nZIPGok7eTPpurb6n5snlYtSNateQKP2r1BxExX0PdeWTF+lqiYAmxB7T7qyo4C1wYMb
         uAO6DHRycc0Ja6vPqXvH5X1i+aY7W/DAdy+fTwPbtdV9mZS0zD8GHBMCb50ly/QV2Zr5
         INRA==
X-Forwarded-Encrypted: i=1; AL+hErFcVeMIJj6diV43F39+Z+1HNhU1nh019xdA2zJNDVeT01ZpyXhtwOWs/dpSkjQwg8uimNV1Sdw04Tx359LcKA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHPTS0feih7wqDyoTzkok1Dbl7gBoYxA6bugboaShpG4l64T56m
	zU2byo5BXyhHdUZpLArmDJjy7hLpE0Psx/wswcDrK/OfPHbUlcOH+uP1KOVvnyN2B8pTo56w
X-Gm-Gg: AZFdTZeiRbdpFoB0JbJugwRd7KM37mkqMV+80aHy+5pBuGKog6eVwRcxDkqje8IirK2
	kH+fabkiFII8L+7cNyHjSNxdoeKt4njLTt+p1LyRgrbZ9dG/ZX0X32+ASDDkVTbaMIoeJsIvnNd
	gDirH44oqmfg4AL46S0WcgE+BWuZ3ksJoVIKiiiUr5aLougEJ4qCpmHJpaDZOn7PcqRljQ6FTF1
	HdAzPBWx/JgFud71CFLrHnfNaBGmwWZitJ+8ECPDE+5kpyzw00TQE7CsiHN7qS2AjOmTwhJ0mQ7
	urizwNlMFwy555h9FiL2+PrsGMchTvQb3sqSqiYRlCX3UELQ2ba3mt/SiiocjI57Wi6M07G8YRk
	PZBtul4v9MnhYOg9z099XZAHQ6pDKTR4Wz7UX9HT7qcx9mbqI54OqdkC8NPjR0pWhhhmlpu2kdz
	UbJp2Uc+kG9SgtaK05e4kfv2seqRW+ihccrqodDBmT59zolrAUn1Pihp5l0KbefwakosFWllQZB
	kSib0EXFi8jzFNlh2P9Psd1OvfGWu2UtIprM9Vz98HGFtNFft2ENL0GXhTI6pJJ3RvUYr46izyW
	xtGqICqtnnguGazi3mBvL9qM2BqT46Hry1D8l7W2ykeUezTQZI2oj0r7dW7Xo7+fqTs=
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1c9ae45a2a2mr21809979c88.0.1798527658579;
        Mon, 28 Dec 2026 23:00:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:58 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 1/3] dt-bindings: mfd: rk8xx: add board level power hold GPIOs
Date: Tue, 29 Dec 2026 15:00:23 +0800
Message-ID: <20261229070025.647-2-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_230100_240873_6A38D488 
X-CRM114-Status: GOOD (  21.71  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some boards route "power hold" lines from the SoC into the board's power
circuitry. Those lines have to be held asserted while the system is
running and released before the PMIC shutdown request is written,
otherwise the rails can drop and come back up instead of staying off.

Add power-hold-gpios to describe those lines and power-hold-delay-ms for
the settle time. The driver reads them for every RK8xx variant that is
the system power controller, so define them once, in a schema shared by
the seven RK8xx bindings, and reference it from each. The bindings
switch to unevaluatedProperties: false so that the shared properties are
allowed, except rk817, which keeps additionalProperties: false and lists
the two properties: it also references dai-common, of which it only
allows a subset.

The GPIO array is bounded at two entries. Firefly's vendor kernel
handles exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and
its board files use one or both of them with an RK808 or an RK818.
The delay applies once after the last GPIO is released, so limit it to
a single value even on boards with two GPIOs.

The lines are released from the PMIC's power-off path, so they are only
meaningful when the PMIC is the system power controller. Require that.
A board adding these lines is expected to switch to the generic
system-power-controller property at the same time, so the deprecated
rockchip,system-power-controller spelling is not accepted here.

Claude Code and OpenAI Codex assisted with this patch.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
Changes since v7:
- Limit power-hold-delay-ms to one value for the whole GPIO sequence.
  This changes which device trees pass validation, so I have dropped
  Rob Herring's Reviewed-by and would appreciate a fresh review.

 .../bindings/mfd/rockchip,rk801.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 ++-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 43 +++++++++++++++++++
 8 files changed, 66 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml

diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
index 7c71447200ba..38108fef749e 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
@@ -76,7 +76,10 @@ required:
   - reg
   - interrupts
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
index ecd9846dffec..7c35e9878a11 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
@@ -129,6 +129,7 @@ patternProperties:
     $ref: '#/$defs/rk805-pin-config'
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - if:
       properties:
         '#clock-cells':
@@ -150,7 +151,7 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
index eb5bca31948e..5ca76ddf6a5f 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
@@ -136,6 +136,7 @@ patternProperties:
         enum: [gpio_pwrctrl1, gpio_pwrctrl2, gpio_pwrctrl3]
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/spi/spi-peripheral-props.yaml
 
 required:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
index 50dfffac8fbf..d51f815790b1 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
@@ -119,7 +119,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
index a58d9455a1a5..c0c8decb2dc5 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
@@ -107,7 +107,10 @@ required:
   - interrupts
   - '#clock-cells'
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
index 2cb6d176a84c..6207c426835a 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
@@ -55,6 +55,9 @@ properties:
 
   system-power-controller: true
 
+  power-hold-gpios: true
+  power-hold-delay-ms: true
+
   wakeup-source:
     type: boolean
     description:
@@ -157,6 +160,7 @@ properties:
     additionalProperties: false
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/sound/dai-common.yaml#
   - if:
       properties:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
index 90d944c27ba1..c9b863a9813b 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
@@ -111,7 +111,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
new file mode 100644
index 000000000000..5f6ad74044ce
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/rockchip,rk8xx-power-hold.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip RK8xx PMIC board level power hold GPIOs
+
+maintainers:
+  - Yaozhong Li <yaozhonguwl@gmail.com>
+
+description:
+  Properties shared by the RK8xx PMIC bindings for boards that route power
+  hold lines from the SoC into the board's power circuitry, which have to
+  be released before the PMIC is asked to power the system off.
+
+properties:
+  power-hold-gpios:
+    minItems: 1
+    maxItems: 2
+    description: >
+      Board level power hold lines driven by the SoC. They have to be held
+      asserted while the system is running and released before the PMIC
+      shutdown request is written, otherwise the rails can drop and come
+      back up instead of staying off. Only meaningful when this PMIC is the
+      system power controller, as the lines are released as part of its
+      power-off path.
+
+      The lines are released in the order listed, and power-hold-delay-ms
+      elapses once, after the last of them.
+
+  power-hold-delay-ms:
+    maxItems: 1
+    description:
+      Time to wait after releasing power-hold-gpios before the shutdown
+      request is written, to let the lines settle. No delay is added if
+      this property is absent.
+
+dependentRequired:
+  power-hold-gpios: [ system-power-controller ]
+  power-hold-delay-ms: [ power-hold-gpios ]
+
+additionalProperties: true

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
