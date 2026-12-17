Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA420606A692
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ygRh/76F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TUu94PyF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCW8r+Ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0rk3H8GJ3KhzpG3wQymbiEnpR1Za71GopSBcjqQ5fk=; b=ygRh/76FcZaOsIE+Euf+B4MezN
	f+cVNDlqUD9UwaxFLIOfdScRUPP3t5FtLjIFooRbiupZzmlRDMBUZt32lzcXS5VIEgDPl9HIatquK
	IYYOHACIt65s4pK2obCX+VE1Fx4VIhRqtcmwkGLuA2H+nShJw+myF1W9mzDJQv/l5rVXMeH4lhPAZ
	dpuh7PflTJ2SGYD+3/3onFCO89mI4nwFUdUtBSw4ukxSkFaWtTkM4HJvS3O8wAbjqO20TTqLke8FD
	u5v0v8O5OeodweEIKGuDwh1SqRg953PkMM86PpRk6dD4F3dcb+lHjWC/pzpR/s9NwrzhiWBOVWREw
	+LGv+DvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBq-0000000FNQp-1Rou;
	Thu, 17 Dec 2026 00:17:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBn-0000000FNMQ-1XSu
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=TUu94PyFVlHQI+9SPKuxv9qyrE
	Iz32MoUNPQg+juwsTu526NqEKx9ymZ4aGo/EX1OluFdzpCmTS6Z46NqSTE4CEncr37zEXs34E8cAP
	o5+yNFqSNIG+Thrdqt/f5n11DewCqAiywnMRnKJfG/rw4EDfmFXna4ysAykSxYZrHs6tkf34q2NOB
	z8+OjU3mzFMd83ESrwNhpiT/cAUd2bhnTkA2rQt0Ejsr55vqQna5PlxKlyaOiMghgWBYAk2AWA6Z2
	MXtCCVsYMqr9voAbPNiK8lgTqHyjEZltK43D0vjZaHhxEoHxsJkHyCBHuLnxepNS9KInctYWkYc7c
	CKW5j45g==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBk-000000078K4-1QSx
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4c84abcb549so96878f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466658; x=1798071458; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=NCW8r+Axaz/2aCezCBGIGKX1tPADrYMFGuDaDlc2jkNPbV3v9Ia1vdOK342BhcbgJi
         KpHtO3HfIkrRoUFaDcd9Y8xdtBTsxLcutEx5H9RCwAyS1NiVuLz6Vg3QxUausfqu2THR
         CLW+sq7YdToHdy07fEDvcqn3FxjeCJ1cYXoYbQTB92BhUbtbFollTpxoD5McP0e7FW2Q
         EDENTANl1HO4TB9+N4xn9AexLXpg5NU0ECtD9diXjAyZpiZTLj17ywtMcRvj2Il4vF2r
         t4Kal11RaziKROUB1H6ok5nRvX86tNEZH7fad/MEwJ8r9SvsUEI5ZgUMfPBntAbmIFyW
         x7+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466658; x=1798071458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=2hvWdEawTPJpuHSEa4gyKAgKxTQwGkzvojy4eJGkEa2M6VdLe2YocjS3fGOR1Jxw02
         Sb5oPH1DzFnr1ZRsWSYTfvYEN1DrbrApvgvbNnrpadZffkrZucpQnZjjybGfFAOb+cDx
         uE9RzRPAGyv1WMkUE7Sy1dKiuDZeE8LaBpm3G+jQh1a5MWhIJPvyQcDgFoAjCDcIBEBY
         r79SXeHfGeP0irPRIFmx2thbLQuqXEuZytJxoQgMw40OW5779c1aLtvIBGel7ZEXb7NO
         CzxUyWdayeYM6tBYp1mSsw7tGU3AgjymnuBQgo8m9zGrVy5mcgN3PPcjEexVYUKZy2ev
         BfZw==
X-Forwarded-Encrypted: i=1; AL+hErEr4/g6R1ACFvL16HRbkAsVDvnDrtOWUOP+bVffHZnBtmOPTYQ10lFBtBzbWH8JLKNkbdvapDOSH0OIrKuq/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uENbuMS0XoYR6w0vokNoloMMV9Wgxx3t1vK5KYqFFagQ+2f9heK
	WYIQ5n+qLMKV3VrZ9I1GYg6ST0eGRhE3nc3FgYN6G0Kl3AmtT0bSgi35
X-Gm-Gg: AZFdTZf8d4eIVqNM4YfnQoK4UndxpSLlXA578WJ+lVFlh/XyZ0bUNqWKWmaewkz3nBo
	YpHsnoqxIYquG0o3Rm4p0znfoHsDgy6N63yLpoEdx9pxBPXUC6qKeHUv0lrZzRuyEwgcpcGz7VU
	paoUFnEIMLJnem0wDBYRxTjFHqCPlMArgwdbnLlOAtUvjEOXm/p+KABgRxJ41dDSgyj12jYZRsX
	rOdXRe6bci7ETwAWiIfauHUpbyR8tVimimzH2x+w4iOxhgH/jr8d2PXkBf/Y7RnF36CJFFx4Fre
	N/EV6B8EV4o5FRgqXr1rc3QMcRd0rEsel6twLWudQ02w+2T2FPECIZhuYTyuNB8GiKADrLJ6lVO
	eDT1eg3t6g0gjNITLTTcNmpN2hfwZGjgQtGIRb0py9FDQ+CAoAgFtIdIAYf2Hi9PvmkNEGqCmxH
	tTV9oUC2WKyV3p7EfNuzEKU8nO34bCF8Mi2j5HZh9aMrDDhR3Ve+ChWOYvoUkvkR/ilgTWN5YUp
	IoehXt6Mw6Un433x8a0p/MJ+9gmqqQWE3qzGpUBmuUnGhR9E7TeL9VVjud70PnyorhSDvO/Kq/i
	Dx4Yn/XTZFkz3OZvHaQk3xapNJBv8LJjAedmohnyZvTx9hN986ofC4N7hNkgfHMV169GBrtJ8Ci
	dQrDATnoVgJ4fNlO4sAdoqMh7
X-Received: by 2002:a05:6000:607:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4ec1b30f013mr274876f8f.2.1797466657981;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Thu, 17 Dec 2026 01:17:23 +0100
Message-Id: <20261217001735.3242899-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001740_464621_73D1900E 
X-CRM114-Status: UNSURE (   9.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.1 (/)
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
