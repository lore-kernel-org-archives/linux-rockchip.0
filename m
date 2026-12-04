Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AD7606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p0eGq3Li;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icAbHepY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m0oUkZabB9ic5roHAzVTy8xsb9wGAQdrWhK34swz2J0=; b=p0eGq3LirkaKZUit1QBp489KW4
	oQb+CQqseWY21bpoNDj61T7fJ5VoJg/u3du6LrbRkxE8Df05LgXSzCY2KeYiCwnmqc9Drjmauf7H3
	gZ/cQiIT1T/cF2Gtg0R9qIlzUKkLKy9DT6cwH83OzTv26ryzw3qqxw4p04Lr5FBiQIbyeEN9+GGFu
	4+Xeu3zGQrXBSCbxQDyCueoJt5p2sxoX/wYqBhpY9KQTRArVRyUR8KwJ9i4S9JpmsX+qj2sbbDitV
	zqBBm1rxp4dwukFX1E3lFZqItCtEoBALtmCjhrDVGiVOcbGfRs0KwI4cvCkY6cDQLBwJ//WaOSYDi
	SEdIJk/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWY-0000000HXFh-3cwj;
	Fri, 04 Dec 2026 10:28:18 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWU-0000000HXAK-2oTd
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 10:28:17 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so6426215e9.3
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 02:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380093; x=1796984893; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=icAbHepYq8LWIUDgqb2G17o9roCzBqWM3+6Of2vZUBnr4BcogQbEN81BWlWrMoofRa
         GaSlRa0SKkWmpkR29WzsxXfqWJizmgrBrvl0q1W4dOME+n5aMs2tBtLMtDbzbY44JlM9
         OaTvoRdjxgBFK7fGxsfHS2chqZP4Zgmxzm8elXjuWALnBRb2TwCWjAUNQvZiDY/IwfnL
         QsDwMabWmamAGua32ggl/KgTBAlDIrZ3hyIuswHOyqleeXgHh1Lychmke9YO/GcG3ieC
         KFiQB9QagswWRrCTvb8R9aGoaX96OwHf14k2YEFU87zx3L+kxU4IockbJtwqJtyIefry
         mKFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380093; x=1796984893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=sSTXbX3RRaW4D/qgNIdbeSnE7J/s65gbKezO+RWKjQtll2ZrvJn3ZgnJd+qPA0MCPz
         BijnU2z1XhhIUXr1ehr5gn/ed+JbA9tC7n9Plfw23tJj1qQ9MKBiZM7koDKSdQwm05ie
         Vz6Mrxq7+j3/7wSbLxyrsqfDN2TJpBvbb/dIdLyvPIgkPwACbhwfhNwExAIWeG8NUQds
         Im/SPuvDYgRjFBercHDeaoj0dutgeCLoZYNmACloLuNm6KAjGlu19t069w3Iw93yLX9F
         +5+yO8cgsasYDjKszpWAFjyHFrYnWGAjJWJgEAVShd8fNxnvMb9orwQVVFurgavGM31g
         4BZA==
X-Forwarded-Encrypted: i=1; AL+hErGdf/KVeHLawlrVtETD6P0lseeno/dMHz20ze6qznmh4X8pmGRMqLmum7GebCUp7wQNmEYISRlBUFz6Lg73YQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8cBJnseYTbEds8ksg+AXpdn1xU1I9XU26HWO3d7mwC3uMpMRTJ
	IDztVIW7mBUGDK+UaNBA+jdgGvpufvO6dAPW2VwYW40gJQTj7VMplqY=
X-Gm-Gg: AZFdTZfSzB6TiQjGOLD4koaHRBLE4JU1D/hEAVEPbdtz2JpdOQjhf0aGOWf1gMgs4lX
	G8fEG/c1XwK2XPoh74FGkwaOVseB+fAFig33MyknboTXTRrlc3OHBm/YMKZUOxk5RvupC8aLFwp
	ZdYioYOctyA/iAmyyZ50rm+MRq7w9cuoj0ERS+yESh6JGi+zoB7a0hTJqvpFwtr4MHAhs6B3QOO
	PaS8q9BAIfKvHsR3lFdSnOukUEdFCTa8yBQAUHWbCCpMiT7tTJsQPqdBC2cpZ5UrBZJWz/XuFJ0
	taGbyikU8Rjk6A/VCLoGp5YST5ClA4bo0ElEYHdar1L1VphxQQuc5uWyQKEBna0F5N0FF39jruZ
	NIHUPtWRBa9BKRxbumisC/OL9ZSi7UMvjT5AVd7BpAC1OTbb9wb9Ze9uWqk8VXNu8bHWKglhnMt
	cNOVvT8MxHG0g2yM43Zwg/PD7/9BfqakRkaT61+UHEFhik8eP2eKoQmvV6gjR6Gd0a3RMlzDZYL
	Rcvg+rOPoo8k9PQm+VVBS67qXdilKOxxxoY8TI9A3pRAeejdvaFsxbEMJxt8rJrUIvOvOqcNpci
	TNauYK9YtBkhl6kZ6Vpzw6oFrERvpGaLw+3zvKFiYgQM8jfwt8sITFQLHxpSFtoeJ8lZDK1imq8
	rQHLOU7etRfneL8M1
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr27122725e9.30.1796380092769;
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 11:27:52 +0100
Message-ID: <20261204102757.47697-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022815_853629_0F590127 
X-CRM114-Status: GOOD (  12.62  )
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

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to have it mapped 1:1 behind the IOMMU, so that the
scanout keeps working while the kernel takes the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
