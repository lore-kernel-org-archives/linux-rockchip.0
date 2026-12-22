Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0765606A333
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eznuEWud;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMqTCym0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0rk3H8GJ3KhzpG3wQymbiEnpR1Za71GopSBcjqQ5fk=; b=eznuEWudbFy+KaN3xrWpdb5X6z
	0R8XXG1t+ouXO18ua2o05bzcc/wAdWljfX2FMA2bwgKRnKiThdIStZ7ybTeJkw+2XvOn91UX3BRJG
	HxFRQyG3+sidiJdUWvKVl2cOCIZyMw2zL0PlzRzzTt5VbBe67p57JPJB4W8ffCYgWqgNEfNeetFMM
	depC2AIOqcshGZV30wShbbX6l+igufEViE3bNd/HNDJyJEpi9ubx9Ai2mCrgaRxwTvlL1cfGvU5WH
	wHwuVNEQqUdX66wWKOEV7or7HaOnZfoG3PtsJ4O4jGhu52jC6jetY03mwWzNmhU/DiyTbm2lJOd8q
	SFSwS8Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4P-0000000AdvH-3Luv;
	Tue, 22 Dec 2026 12:34:21 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz41-0000000AdPh-3PB2
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:59 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so5119945e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942836; x=1798547636; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=XMqTCym03Ku7yJm5M1qUJjRJyji3mSainqGwClUPV3VgVeWb5IjlpMZ8GRB9DIqWwp
         0ARcYx6zt5pm09xhZccnkp9DWD1MCMjhm4zSvlKAcWXXu22RDOAOGcuDxX9RuMcgW7Ot
         1rJUwRej51X4RVmJGx2E54Q1wmocKWpzFnHbzpUFb1e13XpXP2CtnTiyjq5x4iV7soe8
         ox14YDezT1eAte+ZesWcV6gojBVxTFo2eUNy6Fn1CZjxHkKR1LOIumF81aMT6pmXm8GP
         Y9Oqn0/p9tRYWtcrIIGgKlFiclciByTMf2KGb+JHrQhsdgsIALyWaV9ESeVbmDHBIgJ1
         IsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942836; x=1798547636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=1XX5dJ5bo3EMg+yoABVb14N6b/LiqFohIGHCRniroZ66YRrAkgmh/TdbC+HtAh+fHY
         pZ+j5OlOI+fI/qjhnBkejK3SmIFFjGCvqQwlooKIZ9lLNXioF/tlY55tQOg0m/OA/v2N
         EjPT6muj0+9NWNok3FoDo14lPX+pg/W6U+jBysL3gklJQdMwh+o5qgcGDowsL1InCIhr
         kR5mN4asKCOLM1T34mKx1M770mXcjNVKap1+r69ymeZZgTYPWU9CBPuddwYHmoS5uZyZ
         EHayYDxWniMhAe1YL26pqFfP9pYasueWln0HhNOBY9f/BjUdCvYN5Ra/BsLc00HW3F+A
         3IqQ==
X-Forwarded-Encrypted: i=1; AL+hErE8ElbxGnpLbJIrph/3a/Cu46dSTdH7CY84O35TjVNr2WQRjigIlin+DTR5Ixy8VVFhbguvXf2C/BSyr4rzfQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH+3SniS3ASvawuWtOEOHeC7G2HeFZlaDC/s5GVof+Cu/h6kT0P
	iSYcD9P0yIXJWJkTbBP722nJ6TX/fYKa5jbyH+fbdyDHw3LZ91a9Qbmn
X-Gm-Gg: AZFdTZdWzVj2el7+V33qfzz9UKpp0x5e7XNhsdCilfvHSHuakXbckvG2ZYX2Nb5IaGT
	MH35GZdXyzPYgXMlV9BCxt7mcwPk9Wtvc4RWIuBVPXGNg3wE2uBRzjeJmnJypyNv8GKzvE9o7T/
	xTCsMV1Bahmj0ydf9V7BcHq7VjpPklrPAc7Fd22ys7KInzx7r4PwjUNjVFp7CWUcSspTfwyESWx
	KGLcPxcd2IY0nxRmvvaoB+Rfj9llWROxgL2eJci1BsCzJsHEJWQuCxqguCc+KCuozlpWnoG61Ej
	RjjNDHr1vd9lnY6zjFAES3ipsOAzEAQLwWMG3A5A/kLr/QVEgeWyoCugYMQFnfeF64nva2rGYBw
	Cj4R5XOSgMUlKyeoev9TbJ8SoYugg0VJb7b9Pn6Kta5Fby6SQKgngAaDmfiplFk5Rrn7FqFOIzS
	a2hfCOJznaV45Qh+o2D1PYJlS2nOiDAPzOFcHyHgLrXA7hlUp4GZjWKy1Dhx2PxiSft5H3zI4fC
	/yXnKtd0WkiAx0oFWJs2zrWTsfcBtjB+xCYHqRpY2JSGh/X4EGTTF2gn/U3P+kz5aH/Qf7O+d6r
	Tfe1mxz/Qn67KCGMUhtVU+bPlpMwoE373oSseiJLQUs6qNDDCY1qC0QVjEPmozwy5nynBpGS+9W
	06fwW1QUbLxnfMUgU0Ekk
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr39524495e9.24.1797942836067;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v12 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 13:33:50 +0100
Message-Id: <20261222123354.89289-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043357_869074_E3CE5529 
X-CRM114-Status: UNSURE (   9.04  )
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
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
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
