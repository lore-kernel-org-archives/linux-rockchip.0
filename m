Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3168606A32C
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AJP74h9h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulwZ8Bfu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9od587zZj9uKm8dKtHaHn7yP+l1/yig8CbvpzTLFWXU=; b=AJP74h9hWIxFZX64tkapu3wSx7
	B9QNM5zOkzEZiamMDliBiv4GbvYHpKZvtmL/tl+GSjM/w+j5UrrpU1Wwi+bWRU2Z22DaeN538VQmC
	OWFlYthBmuiCbBLH/ooTebHCRFLmAS6ElFQYoPzgKTJ3JkLf04ct7F2A8KQCmQ9dQO4BTep+avbDo
	kVcD2cW/oAzewraGPOIMYty5LnZMVdkJdZZwbcLNVOZ4+v+LRDs9WI/aB0k5uxZN27v4JZqXJy4r6
	+fdrvyyywot+5D7323ZNuTf0eIYlc2zaSkVr2N4P0d2NH8gxr4YQq6cUg4KlkeSxImEQ2MMs39Ty3
	7ey+opsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEj1-0000000HS8D-1lax;
	Thu, 17 Dec 2026 16:53:03 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEis-0000000HS1z-0wE1
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:56 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3874cf7625cso1317806eec.0
        for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 08:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526373; x=1798131173; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=ulwZ8BfuK9I+/fJaH1cxMVGTWQRX7vDlEcg4HhFdJ+NJzlPraikff5gcFRiJJg+ha+
         fVn/P0zrzBDggF9HXcyBUeu04Uzv5NXAU+g7FeqGc9LtmR43hZe5P8rLWT34Vmfas2dn
         O43ggFnJ7mfGyyLdcYofhrAnnFJcxZjFtVkv3Sn3ZVR2QH/ZmeSLIuvVfwUUGZ29Qyrk
         4VFNpzAjx9QFxmMDX9o6dpjGL+BJLuy5nCpJXlCTZWNjCsH0C8sQD40t6dWwiQ0744Os
         LjM/VtehkN51sNH9WE//Mg4myTm35D4AW02xTowEk060CMnYsZiVWEOtBQBJu29BmF6/
         6Apw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526373; x=1798131173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=mNKtu4/H+66wljzhrdSz9pL4gkzC8pU3KLnoV79LXk8uic9/SZN3FMSmNl4w4J/KLD
         z4z/PqcOfa5OKJLQ7v9CZDULkdFqZ4AnOJqtZ86e1u2YR/UcBiQe/ud8IbS1r/6PyrZs
         7fKURdux8Jjzy3rFDrq1nzxNRwG+PnefrO6hwNFQCZy/jG25A10agYokoeeF6SUUAzNX
         9yKQJ21Dgl2aQuOiC85endPUpbDPe8kqscpjINXNNzKdLoW8QJy1WiejdSac1XN0pkL6
         iWb5zUgjJpMO94nhyyUQAM31mRrdHt6qaoJxe2nsifgtRovPP5LugbVftz4SgnAJKuDf
         jtEQ==
X-Forwarded-Encrypted: i=1; AL+hErEWhrR0eMsjmwqNJHP1QZJnkvoydXVnEsjjhcUDPlthFocwSmN1HPKCoBmzq4le30G986KUt2BW34wsmTSHlA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFf5OtdAaMLhDVlWw2IJoS+11cmjldN5jpG7t1K5wHCOiTP5Yxl
	+zABh8NcQoXI4AIMRhAW6CtaT2A4+/m5hNVuc5NWrliY9BsPIzmxnCQA
X-Gm-Gg: AZFdTZdK+YzU8BxpABFkASwCV2BhUvdBZTU2KTU0ZTHMu0Y3yp5TlFvSd6jqzxINYVr
	BWvQpUNrLGR82Br/pPXpKZofHPTFSnXmsQXP44bvJCKkDTX7ZYxZy873FcgtQvspzwo24X7WjMb
	D5RPBey6qwiIMofqN4jrVgbLNtGmIkXcebpGg+KjpqtXp0u4BuSE52LQNw6k3f1sOMY4sI0/n8e
	746UtBeJnP63+8g63NsdkcmonXET4wyN+cctLkHAcsWJRZWI0cWuSI3i8FlHGcYjlB/TVjDz10r
	1GqUXYOLk8FMKsW50+6wGLsWeyJ36A7wxVoFsZ2lB3iriVi9KxyHtzMgr4B6s08N+C7at8np9pg
	ZQnNONsgtgdQjoWEr1ui7y894sUvUFmZyqqMR0Z6NgdDnaWZTQEoib4RBdPNSgy+SL3HXG+k5XG
	0ryLix51gUMm1Z2PGkPV/PasWPrtbE+D4Rm3O0WertBmey5PXMzQGoknbUW8h9ZhodLHvDFCYkf
	3toHK8QzMuyvHzte/6VwYJiquCVmLOAAQOg/wVOGKxkGsvzRrJyQ7/ijK6sya1ly1UJ2mPWhY53
	JCglU8rfkdqnf1G+PFtT252xSIPou7umnW56cpN/bBHUF5csRPgtBs1ojP8AKtbRzn57qU1UL9+
	HN4rdo2VJR9WIGm9qBKAw
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr2612237eec.12.1797526373120;
        Thu, 17 Dec 2026 08:52:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:43 +0000
Message-ID: <20261217165244.2284702-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085254_266356_C9AB351C 
X-CRM114-Status: UNSURE (   8.35  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The YourLand CodeBook is a laptop built around the Rockchip RK3588,
made by Gedu Information Technology.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- compatible nanocode,codebook (the vendor prefix, Conor)

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..2b213b3c19 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: nanocode,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
