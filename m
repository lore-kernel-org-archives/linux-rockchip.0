Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142DF606A330
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=er+mYlkQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFAVw5xm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bx0x6hl/Mpk4DOPHNPnbh1eWg5cgh3SUP8j/CIlLYow=; b=er+mYlkQcMQEk9P9stn8hCtO8I
	6cseM/xhLwmMCV6ns9vuPZsI2Szzsj6U3LKYS74lTacdiSLI9ruemAphSwTlL2+0rg6yB2+XcO90s
	yCrQkTKrdd1DB94F4D8ip1E2g7LOkCAs1eRIrvdc3ftpL6mC+/43eutQnOJLv0fNfmaX3ke0Io2g2
	TRrwpBnH7m+EtwvGcY3cHTXAJsa3U+m+Kq02ptTmelUZGAJoiPkbu8zSKwGwvhmMTyI17ZI/h+cSq
	FFoOuG1IGD25mGreL3V1/pB2oBgUPLaLLHLDQQFrVz/HBg6LIryw4jJjHbdBNg33e/JOEyweerDSw
	e7hojFng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsm-00000006m6x-3jGh;
	Mon, 07 Dec 2026 17:52:12 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacsj-00000006m4T-2KPz
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 17:52:11 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8629ef48703so1990063a34.3
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665926; x=1797270726; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
        b=XFAVw5xm+guaizWbm3TAbOxf0MwhJ8KFC6sNG7nPaICtBrgsZuW27x1FRJxc4k/9X+
         AVgalZESPlXNkDycDHAZRRlvjJJnddlAvt+QN4ZWDCl09M1znNKKNA0orSLudZvd1etU
         E/q1dnxVMCWSAlSrzKU7Zu3GCG+Y9oJJfVzMGZ1Z2k8aK4d/UbYNCxJkgqZyWzx0BEfV
         HAw5aQ+3IKgAeody+zYUSf4V2YbJcP7ozgBCsIUSXP3TcJQfXPSFBTOP7f6S9ZWY4dIP
         1DVc3h4X8SNbHVSjmwAcvOco4FncCXi9rhqU7ZeMP9nXLHDSg2e47B5iGD7iw8DDGmpR
         dzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665926; x=1797270726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
        b=IrRK9LXYfVPpdJdJaK3N4DH0T2A+dksdwfZ7mrv1W8ui4U4IWVYqVxaStTkbJ9Xr6s
         Cv6c4S0+4ZNSaal/vPzmEb+pO+S5LkOg0Z7q7Aw8TRZ1RkTRaMCrOYe3Zy/qB1EEacbo
         nM6G3oqk5/kGeW0/sQq0tFaZYgdhaSgsnzUVNzqJbppa4rAH+fOzBK4/TKRQdxPa04zG
         0evgeUGThQmVYFp2X9lSVcQmvJYdSvnJbkAm+VmQX98Eih3XF046orfiMMmhVCna1sA6
         5hIOOSZ3ODqB00Y+P8Li3ODPYpesandeWiZSR/UlBJZgDZwblihRquur5utt4ovDVHqu
         /jag==
X-Gm-Message-State: APuU4Z+KC/AkfZyYoloc2mnq/CVnxoKuztSmucjNuzyXGEU7evUNIIVp
	phrxv/NpGJvKt8xG54a11V/9gc8xZFSV/WcZAVqlBfklw1/gl9nXznRInNEKDA==
X-Gm-Gg: AZFdTZf76gzJSWcq8F7IUEfqO+bcPves6xEbafBcrozYhRiNFacXM3cQJGJ6Sllzwj+
	eoZYJj6dpExhryG4uueBZgVE83MEb9l8fcbjJIe8B8Gz//+WryN2zadc0dWeC3by9LzPr7VBz0f
	YyZ/dD+b8qrK8JXVvBIzVsGkyZ18l0SWnEWs08X0DUu/dQ6SPQnu8+i1Lgj27BKJfH6uofhv5CG
	LktOZ7/of7qkS4frHrNYK7iVTDslElsXu6Yq8lvPMob23wjvrTN5imuDIwMSXLm4gDMligl9p70
	CWpiw1Zgidtb7F+rKbP5D0VJFa34eivu6qaHPyCIsgD1qnb8/pRPrUVTxOZqKyh83IOztW/mfEb
	adxW5IUNsidfXWHyMI+jCCUxTqMThwuKLsEs/qxqjZtqH0VJGQFVeVTrN0In8Jh46C0/jKiY8mS
	aNPj2V7jBGNItzGiK2NqBefSosX5wLN8gK456pGCXmFq8mRRfXv87ulcm2KQwoYOWQr06ODHDRk
	dXMN8bzE//E1UvA+eNUTfR335AOgG3FAkXZVgFjfI250Iu0AjwMK7TZXUh7zLUUt4GWVORqrEPv
	EkL/xk6AsPG/s9kC92EGC+MADnvQ2Q==
X-Received: by 2002:a05:6830:270b:b0:844:4959:e840 with SMTP id 46e09a7af769-863f8a30082mr10763568a34.21.1796665926340;
        Mon, 07 Dec 2026 09:52:06 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:06 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH V6 1/3] dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
Date: Mon,  7 Dec 2026 11:52:00 -0600
Message-ID: <20261207175202.3423121-2-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095210_079763_0AA578E8 
X-CRM114-Status: GOOD (  12.32  )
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

From: Chris Morgan <macromorgan@hotmail.com>

Add bindings for the Cellwise cw2215/cw2217/cw2218 i2C interface
battery gauge. It is similar in function to the existing cw2015 but
with a different register layout. Each of the cw2215, cw2217 and cw2218
only really differ in the minor specs and the hardware ID they display
when queried. shunt-resistor-micro-ohms is a property in use for
multiple devices so not appending a vendor prefix to it.

Update the minItems and maxItems for the battery profile so that the
cw2015 continues to have a min and max of 64, but the new hardware has
a max of 80.

Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/power/supply/cw2015_battery.yaml | 41 ++++++++++++++++---
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml b/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
index f7bde324153d..2db80287def4 100644
--- a/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
+++ b/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
@@ -14,12 +14,13 @@ description: |
   phandle in monitored-battery. If specified the driver uses the
   charge-full-design-microamp-hours property of the battery.
 
-allOf:
-  - $ref: power-supply.yaml#
-
 properties:
   compatible:
-    const: cellwise,cw2015
+    enum:
+      - cellwise,cw2015
+      - cellwise,cw2215
+      - cellwise,cw2217
+      - cellwise,cw2218
 
   reg:
     maxItems: 1
@@ -32,7 +33,7 @@ properties:
       back a test report with the binary blob.
     $ref: /schemas/types.yaml#/definitions/uint8-array
     minItems: 64
-    maxItems: 64
+    maxItems: 80
 
   cellwise,monitor-interval-ms:
     description:
@@ -43,12 +44,42 @@ properties:
     minItems: 1
     maxItems: 8 # Should be enough
 
+  shunt-resistor-micro-ohms:
+    description:
+      The value, in micro-ohms, of the shunt resistor used for sampling
+      the battery current.
+    minimum: 1000
+    maximum: 50000
+    default: 1500
+
   monitored-battery: true
 
 required:
   - compatible
   - reg
 
+allOf:
+  - $ref: power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - cellwise,cw2015
+    then:
+      properties:
+        shunt-resistor-micro-ohms: false
+
+        cellwise,battery-profile:
+          minItems: 64
+          maxItems: 64
+
+    else:
+      properties:
+        cellwise,battery-profile:
+          minItems: 80
+          maxItems: 80
+
 additionalProperties: false
 
 examples:
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
