Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323B5606A337
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JnqJqlZt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xt43Ytff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0rk3H8GJ3KhzpG3wQymbiEnpR1Za71GopSBcjqQ5fk=; b=JnqJqlZtiBpCya+lO+5i92afS2
	pZABPLZ6J6O9UCDVG+Y3mq+iq9/THsDLld16gf338YG1ZKqY1nrJvdvGTToJHCheQvkMxbFRVkUcW
	eKHZNfIBCSd2CwBwSYIChmLyw3RBrR/qwQd7Lbj4lv2KjyyA1FogdZbQogS+mzJcOYQlSCnl+EGCb
	1yxiSPhtRF14rqT27rtZc4hLpg10EYRvXcVilQJfhDbNVyZ+0ToCGK50f7MLD+ESYCMHN1jqrxeZL
	jCVEFc8iScPUIFqOrjea7Wgdgz8RIR2G5J0zkTmf10d05KMdljw65KXpNrcbou56eUWyAU4p0W6Mu
	9ANc6P8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Az-0000000AnDI-08ij;
	Tue, 22 Dec 2026 13:45:13 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AZ-0000000Amex-1Qz8
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:48 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso438591f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=Xt43Ytff8BLPv8k3YdOFd6O8K85mzFatpWotNHsyzRBk6kqMIjznJlCju0cb1oQLIQ
         L4QAJoyRVaMaIYF5EKilO6j1OiYzHt79OgbKPXnx7Sv/+WeZ2Fugwy4RZJpVoUUVT0Hf
         YvPwPoCQ/v6xg2J8nppLU7Bi6nfnNOWPzldupxwdaZozbFYvfkmFFs6olnkAz9Kyi6AY
         f7AUO0Oss9x0mI4dytvunRqoOl1TZhPARH3r/fFWsmIv2fYr8oJOFY2aCPgBPG8ff1h5
         DLY1ZU5LdBEMvc51j4HCnHOhdX2VmZ8YIZOGWdNDRBqvyg1bepskvpCOdoruXHDx6hA1
         hLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=J5RZjMVIRYQ95p4OUi7kb5h6UBQ0cf8BEw2NpXqB97NS/bNSvwYKf4Imeiwucpbw20
         JLGxRMDiztB2n6uFRqAPmXCg8QQh2UyoOmDEIgG7hqINIOxObtV+2Jcgc8RuoBC9mUC9
         vRyKQDj/ELlZIXdomAZbHBo1jS9HLFcT5e6rQzL4K3s1dnXFoahWmSBUQinAHbx0ZxS0
         NSyLXSHx1VzxNRMzA82G4+/ccpUZuqvNzOvbTGf5W2+NrOHRWxBfvjDP909RPRWNv111
         KinIE7Wr2LZ7c+XtZDCyOAlqUoxEt21dH9czquI3xPFCDsbd1VzgVX3kge+x/64OPO3+
         lHsA==
X-Forwarded-Encrypted: i=1; AL+hErHX+UF1BZi+Lu49g6uVdH45wwJLAOkLkbwUwovjmdy6wfrQ9Y1twPQfSsHU1cCap/scwoLfcapb0nuJh8slpA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEF836RddNS47+Y766u8tl2Gh6N8y3habEHZ6LsOVxU6q6/RqOl
	4PGSy6C48HGdnew+Ni+HlVgVU1XgEQjY6RizanBS1BqDj5riQsLnFweM
X-Gm-Gg: AZFdTZd6LeB2/8tAQja64wJfvRfCepElv8dves2VZjEFpQUrP99VrnpCPUoGU5ViLkL
	SOhGddABijil6STkJfEyZIXUWFvxtKMwgpV4+52+0nBp5ukjFnGeW/7KKzwVh8Kk40PT20enWzy
	XQ4dLyiwUZkGW0LqF6SbrQX71+hiOLGBLW6wr3fYcq8caV7phfIQYY/vY3X5uJPP+jSe+y2IYhj
	/sPdZOXoyp3IaWc8RQDKwZiQWgXuc5JME6sw2lkVOUXAdRLQYIuOu8Wb0bT6IX/D/WWgs+C9a2e
	Kh/LR6lIHQWUIVjIUHeIDFxOR0pFmdUEmjknlPu55nm7ws7WnZJWa0CZ+4tMYDISKRMucNw9bHJ
	n9KkvCUM23woGU37VKfXeUJTguwyyNZFltx1iXIMA/ebXwUqti4FT90cc9vL52R8pkovvRcdtKr
	Sx6ZFgyK4CRUeci4+gIVo+UOgWak7QXnuz5vzoYhDFbekjJ9WkGTR73tB13IjZwSMGMqfc9LDV3
	kRhgMo0zPZzJmaQQzkLFAkIQEVxbNLqmqJ9Lq6XdouFm0MuWCCjIgCYV0lW4njY0aIWmm91Xbt7
	kJ/igC1fxxpEdcoyvvxC2KNvo3F9xDhBs2zCV5c1I1g+arT754Hszb99QU/Ntl3YbjaDhdxk/xW
	wT5l4hD7LE9+MK3ua89Nw
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id ffacd0b85a97d-4f00e0e0c94mr4074012f8f.39.1797947085342;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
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
Subject: [PATCH v13 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 14:44:39 +0100
Message-Id: <20261222134443.120120-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054447_401811_CDC987DB 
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
