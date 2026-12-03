Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE5C606A681
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nYq2A+7R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UONoxvdV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZKSR7kvVAcsN2Rt1eRB9oK4/oaRuNT2x3zMMHqVAa6k=; b=nYq2A+7RK+s8Z3DQ1DtV436bHt
	tpDMsF3VZ9rpN5Z9Qd1kwd9BtzgOF1N/ERyTxK0zYMXY+EAUqQ2Ys0cloxryS366gpD54G+a5S+El
	4gxlq+psPGmJkNknuGx2dBtob6/PvbrlQb3M9tkQPoBoRuDR2kTTGgLd7UMnxkfbyxpb4ntvUMbje
	kj33gSjsqxlnXxLrWoJWxk2rz04UJTHUCMgiNcRGLN64IKRpWu3VqHFjS4LMkru4rQmt3P40CN8Ix
	Z68nrLzeGxmDOo/vfXO553j6rr5KPh86Z6Z814KKTsuj8YmzZhkBeD7bm0LG9v9sRE/XZ0NcUXBPU
	uf/Kx6GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rn-0000000EZXF-2HF7;
	Thu, 03 Dec 2026 12:24:51 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rj-0000000EZTF-1wwb
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 12:24:49 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11710950eec.0
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 04:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300686; x=1796905486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGW8CX9zyzUPW/fFeGfQdofiGAhhHanBS+TgTMHqy90=;
        b=UONoxvdVvg2ESuOsmE+CKOoaGP0gJiHzPW/MoleHNB2vUBGpsAMKwQ9/fwTvQknYFu
         NB6zY9SXGRU7yrmr1yBOjUA/PF5Yxsd6MgXLP1SMQXdcVzX48wGVz9rJ2RMhLszmolW3
         H4AtBLUGqE3NCSmsWOEgwczyZCj47tO+k2IzUU4zcepYSGkX5ehTgVmuT1c3I8Z3kxIG
         XEn63LFNgEx+0QQ90NPpNrpWXjrEd8Ji8qPLZuTvWkSJsHgMhCqYiqGw+3/nDBYCmisj
         mZ3jQOT0zCDk6JZuXxmaoDiSehe2N5bBpK9bzE9E3TmpRRozPXFA7cxYRcOJCpLyoMeN
         UDQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300686; x=1796905486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGW8CX9zyzUPW/fFeGfQdofiGAhhHanBS+TgTMHqy90=;
        b=nCR0neYpZLnBrzZMyP93BbAxnof7OLId63XWi0rhi+lVtBaQVw/r6cp+Bn+gW+PwJg
         Gk/RWWNF59fgny4CeWTUoXXOyl405DN3x2gsGif0wU7RuZu4kzy28jdDQEvXNXnl8tqK
         3zBIgdTOyPUoDO8aQStikypXtahCf3pHzu4XdCcXKEtjmY8xo2FK9FoSX5smqGVduiUw
         dH0aBwqcE4OCz9pn9BDYG6tpO51DhaTPv5VjL8D8EI+94+jEGRYsc4nDGavWxpIHG+Hj
         pfKhKVmkYTh2DY8YKO97zYkRbRPHy39C7npTInSD/4jxpufq/TPbnramLPulBAg7lOof
         lbdA==
X-Forwarded-Encrypted: i=1; AL+hErFB6zrGItMyjgzybW+EtpI0g/zwiRGTs2hl8ZKnB494XHjApSI3f/zbhlh9ynnEspMyNjtUAgmIjb4BYTZQNA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8fzsprfNFxN5mSRZ48SH/QXIYoLooPLDBYTGd2Ft0qqYYM71qf
	Vio5onaLPueZDbn+oWHlW8HaXATwsBCN6pTmx+lOhXDE2nK0twfDi6p8
X-Gm-Gg: AZFdTZclTlB+aLqYPMfGBP9JHOra+fjYivBpphhSgMc4Hg1p5L5M3JBlFqVpI6G2HjQ
	mE2k1tJ3XqT83uc3fHBeygW4clwyyoy51hAoDARfhkR/TtFzDt6UpyDdIuMzPlmuZVTsoBS4lT6
	kkJ2uU+yWMkAJJKTucYCq99SPHRCBDr/ul4jHnhECdj2FmTW5ZJKyT6LLdG4UMQYGf79n2jSvgF
	ipG9BIYx2B6bbyc6jZ8JlsBvTSsOzwtBhLFHhSC58KrWDavrecLyU4VfjyUzjuDKJqDo7g/U7jY
	LjPJOB0O+3zxl+cd2ITvMWKt//geFVE8wgboq2M0QQCVGPMQuImL3XcewK+WgfEVeUl7PqaWHsD
	fUTw+cra5sUVFQ3oNfaEjlACxH5oosNSvKhYDgP85eQryHDCM3xoKD+XH/Hf1VNWZitsew+Bzk2
	S9tjFNjKdhPqCc0lavRHh87F7AoPIT3nZNzuSaaH6qJF4zTRT0HtOYPyeWXpwaPbXU5AWFHMk3s
	7W58BK0Hj9JV9CaYXb5rQkSAZrzKHc6N5+qyHDN9i03bIU/c4I6/sAA0KgD1w5xUCR+OJxgnM+n
	oIP5NLJFU/6NXcA8TLRcMlNuGHPTyi4F7MDxHnS/DPjPmfhtSbDSIDe+KiHn19eAsJMNYDM9NJb
	QLh3yfibBXITKEw1SHRQO0Q==
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38707d6aaecmr15071271eec.6.1796300686500;
        Thu, 03 Dec 2026 04:24:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm108777099eec.25.2026.12.03.04.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:24:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Date: Thu,  3 Dec 2026 12:24:11 +0000
Message-ID: <20261203122416.682071-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203122416.682071-1-weihong.guan@gmail.com>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042447_500577_1C87251C 
X-CRM114-Status: UNSURE (   9.73  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV1106 OTP controller works as the RK3568's, behind six clocks and
six resets: the RK3568's four (otp, apb, phy, sbpi), the arbiter's
the RK3588 also has (arb), and CLK_PMC_OTP / SRST_PMC_OTP (pmc), as
Rockchip's own RV1106 device tree lists them. The RV1103 has the same
block.

Allow up to six clocks and resets, and add the compatible with its
clock and reset names.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 .../bindings/nvmem/rockchip,otp.yaml          | 38 +++++++++++++++++--
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4..0db99a365 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -19,25 +19,26 @@ properties:
       - rockchip,rk3568-otp
       - rockchip,rk3576-otp
       - rockchip,rk3588-otp
+      - rockchip,rv1106-otp
 
   reg:
     maxItems: 1
 
   clocks:
     minItems: 3
-    maxItems: 4
+    maxItems: 6
 
   clock-names:
     minItems: 3
-    maxItems: 4
+    maxItems: 6
 
   resets:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
   reset-names:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
 required:
   - compatible
@@ -174,6 +175,35 @@ allOf:
             - const: apb
             - const: arb
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - rockchip,rv1106-otp
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          items:
+            - const: otp
+            - const: apb_pclk
+            - const: phy
+            - const: sbpi
+            - const: arb
+            - const: pmc
+        resets:
+          minItems: 6
+        reset-names:
+          items:
+            - const: otp
+            - const: apb
+            - const: phy
+            - const: sbpi
+            - const: arb
+            - const: pmc
+
 unevaluatedProperties: false
 
 examples:
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
