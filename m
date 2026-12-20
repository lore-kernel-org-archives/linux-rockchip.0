Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E951160A3813
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LHJlUzNU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tf61xi/A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a0rk3H8GJ3KhzpG3wQymbiEnpR1Za71GopSBcjqQ5fk=; b=LHJlUzNUxGQBKysYzcj06MpJSQ
	WBpbzHtpiDHtxQ3W2VmIfy2qVPB3tvfRHujgnfKx1hVDnQbTg6TQNWZqSCJ4BuTR8mjegAcmv6/rU
	fwytmCSzQl3SgAEKVxFFg/HowcdOaeroYJP09K17XkJNSbrzrDXzU/yOnIxCeH1D9gBKuNxzlhHUC
	eCuMtP3BdEh1o8T+0ymHUayuTHJQluUWQWSBmOlxcxFH5qAnUJG0t6y6pYlLE0gzo+39VNGyXKFL3
	XzY/dY/fbRMy8zeiWHRdFhNdDVSfdCEB1qqpMAuh2VIEHEuilog1y5p+ySxh2pvbkhMwBebAowGXn
	CnyMnCSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5d-00000006sQp-1eSj;
	Sun, 20 Dec 2026 23:13:17 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5Y-00000006sLg-2Qou
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:14 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1333140f8f.2
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=Tf61xi/ARcH9p0ttYjuq0O/Pr4UEO1l2erc4lDbzaloAVb5sfScAn+/U8J/YwAxJIe
         X/7bZ0TGF7mzQnP94fmj5qEbG75cH4tkCfhBpIsVjM90pjBcUfZ5H+c2gJxG/CzFyijw
         WSA2vsPkx5gdzw9qaVpr/VlJ4nKWkCl2rMymp182TXTAQPN4yIV95F80UN3IegR0KWxS
         QeOe8Uq06Ctc9KTHhaEj6tLjYsjI806Zz2MVoRXGJfx9rW0kJCGmNNGc5OVZzHytAFca
         KW0fR8quMmYI6A0qct+ASalgmiW6TZvSSAd4Q8ENVhVpbWMnsFJWMG3wrZAszDrN8dHv
         j6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808391; x=1798413191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=KF9GPrVBHbUy5VDJI+YzJkTb6G9XL8gfQMAE2Bd3pTmndzIHCYgB2RbcSMxuiLV7ON
         hTXy8/xXr/RgP7JlnN2u1jBetn7UTK/v/GmUAn/H+unRshhOvhZPsYTYh3hsYC9UbTHs
         yQaAqWr26IMiWAAUQpedEJNoF08Vdewm+Bca3tQA0YF5NLxQaM46juqWs5G7JwXQfy0a
         x8MJ+SnM+pjbT8462JlANWSRgF7qGxx+ffny+0b9XExHZROSCAQJb/x6yxYojAzBiOh8
         X2GC/EDa+wgQKuAAxs7jcQH5wXyVs/zKutD8u9MxnHa8u1tnngLslBNBh7Ij4Zh70+bo
         X2tA==
X-Forwarded-Encrypted: i=1; AL+hErE8nKhAsrV24n0Ubpf5QwdUI5pp3obIqF76NqkEG2cniK7+0JppttamEE8NlLCZ1QhVYuiMTsnA5TioaJziIg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGxEmUJ5Dr3AW6H+WfbMbAKqLVvPqvOG38+JUeklHbeKyr3jCV0
	IhR3MtAtX7QAU+1uQbxcQsMthRt13kbI52HXhIKUvpeTq8RWM+DGbUu0
X-Gm-Gg: AZFdTZfbzfAUdKzjOVl82Ycv9qSAGIf+G4Bsoaq5EWOiCqw0R1sywsmBFnFFNQ3Yn6k
	pZLouTTlUOPRrRUu/uJ5WnYZ/twAQ5a4iOFICQ4WH3rX3SLmN/7/DJv+TqmGmSa/e1TMsf81clW
	yfbusBP85OTJfItbHJrPRhNxkRqSaxffWoJq6sSV1jKTNZyyqOPj6sjXDaNMSuund3K336JmP8b
	ZUINfJjvBjqCzOz/ZLNP/9jkMC1F/TuQUJUJ652+eCMQDLYAQsd70ym+hOCedQMZckVBCuFCIOw
	DdVd6MIvn5WDNSrUISe7cO946aYOhtnTa92XFKVvlSX9A4KZa9BGFqAP8wP4td2fAMiZfgNMWiP
	Ayqz8QhsMccOc0VI6TDVlzkrEmE1kC+6ZWlFvVzLOFKE4K7E336JyETGJL8sXUFIdFOw/tmt9fr
	QUGjHdGEy09W0JLQXLYe3JFK1ya0mOsdO3bPrA4NXgE/lqsPKD5LoobsxILpXVLv+vrJmIeioUq
	f44KHSS/4ss+ywSL6r3ueyW9MUQLp88BYEwN9l4Q8+vaxis8n06AqATHyWyvGxSaFpVjCyhK1ke
	eqLFggZBx7kZr6LWOTI4Fd0shp2rS2k3SgGxonUsHQiImT0mBXXzB0/lqZKgkAOeXEJbLfCn/Lf
	WkZJsWYkarhhhMhgdTBbLjLANOMcLIXoKSHARCpXjquGitw==
X-Received: by 2002:a05:6000:4519:10b0:4ef:83b3:fc0f with SMTP id ffacd0b85a97d-4ef83b401e6mr4271165f8f.47.1797808390545;
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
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
Subject: [PATCH v9 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 00:12:56 +0100
Message-Id: <20261220231308.40951-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151312_639058_C092545B 
X-CRM114-Status: UNSURE (   8.11  )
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
