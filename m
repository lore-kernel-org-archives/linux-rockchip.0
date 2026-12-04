Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE19606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJ0uhlid;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jb5Y9deG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LHP9U0MsQZbcN18fY/rNLFbv7w31CEy520qa8+E2fJM=; b=IJ0uhlidrDCw86Jf2G1i6FAHwU
	moMxLpmhETmwb+JXt51rINwK/FiVtj+GWRnRdOb/TJEvP80mlsKhiv1/o/9/5awUw/PHzAhKR5hrf
	sTKvI5uraNwos5sFZSguIHL4BQc0UJtnihDL8abv3VPxpo6YoDS5GBaY8Y7TFiVcbFkvip4gYoPgk
	hzR5FNFre0RW89tx4vztFTe+rtgHnHE4nR8VPkK1C8WAyEDczGP/Uk5VWYX0hY6zjLKjSHx5vlA5E
	iTDeVOun+UD/HT0ritqlkMR74Qfb4xl96Xy2VbC6E8BOd0sv0i6WfahcVWv1N3q2K6unLQ6LmXZJY
	1li1enCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMix-0000000Gmzq-2npL;
	Fri, 04 Dec 2026 06:24:51 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMig-0000000GmqJ-3QiY
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:24:36 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48e47347279so367970f8f.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 22:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365473; x=1796970273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=Jb5Y9deGf7D1lH+Y3Se3h+zo1LLTTVIaqqRb6rEEfV6QAfE2QwrX6usKev2yxBUaQq
         ZZRAhjtRjGN3ythzS3m3vshQ6izAAFDOou9CemweJo/4LpB8FqwA/qkc5mcMffj1LtIa
         +L84shp82wN4+6xRWnseLDPO5fMymGmR3OVXp0GMHCWN4YoHr+fpeRsDHLkCUF7AaJ+o
         zZWJavkQIT2TysIIZL9AU/rNdO5v3L/Z0C2wEc9otS1nq43ErXPeriaZP8ckSx6K4F0e
         iXE6YEhiQy2DDYX0rWnmwXY5g5pOReFgnrm3umpP2cfW2D19PlKTrzgMV7geVE2E6Zgs
         ZnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365473; x=1796970273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=omwXq2Wgiaffzoq9uNyl978ap1/HLipojfDxvFdDYdsg0txAAVTmkGy1iaWyTHPA53
         P5wrSA9c40f7OrL66bz7axV+8idmRh2irDzW1UeJPlADwp2ci9F7Oub41NorO//PrSV5
         oqiqX9/6tE7cadDqQoUuWbT3C/Z47sOKrlLT3nLkG/oSqCIhyEs1nZlbN7APOjxpTa7t
         UMI5DGf4rrN4Wru4ZDMP/o9lbXmiMMjlZ6HTZ/YtBGwzBMWOoOYa1DYD2CB0k7DpJE18
         M4deo/Wwy2TcfOuVsj5SYe43f8QMh6U86n1b0eLpRrhWuVBpcYOGPzB3NdXLvxhr0aCE
         x+bA==
X-Forwarded-Encrypted: i=1; AL+hErGHGOpWPw1HSFMebm2C9ksehViASYgjA0AfQarTltwCDv7gzgHdJ5MjsBKvHMVExzr6VArNKZKI/1dJBvttRw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+O0H6jEPPLDNv4Y8RngTE3sqVkX5wmEfNskmKYtAigZ8JjW4rb
	V4zlPtXDtIlRa+/u+X692Qxl5kJwlBJbOaKLimOOrE3ijATSLFcNeWs=
X-Gm-Gg: AZFdTZfpWsSKZupUWkyx03mDde00hPIoLNIVtBEOB2HmWEEG6Tzsx20e9dJ0x7Cr0ht
	TnLxXaup/N5Zi4DjCp6+TIJ9G2F8vgXjbNr8nipKpn5GhIdIY26QtozXES2M8m7m7JlbxqGjA49
	BFIz4luxt23Z9ZN5MXT65gBvgcEOZ29G8wt0zcgQ0M1TfDE1vjf80Wnj0lK8QwKYHCARPIua9mE
	cTI28cT06LFZiGu1NNhGbLhEbmwr0A3USmvXov5eMPu2O+iIfYXnpYCJ3Bh11xVknl8uES+geBV
	dlyykIbF2/ZWXlWH6yg0HDfy8j1cNxppvEQC/a8pS15fUkSm35uaMGzN1EUF8w92tZm2tfXAynw
	SR1j2kSOiiv77uoTWNQDLEMbiaI1gYkv2dauFoXl3R8/kcTnSZV8Dmkhq5QCu6S5sC/uQWxJfZD
	ZHncx0IMDRM+h9qtpBmzODYrtRfdat7Mpyn8jfK4wsp5FidK3+dIbXC1zK8956sS5OPpfaFMOXF
	vo6x5d/pQ5GqMNAnxeHYp1U+c9EAaWtNs7wPZZB8Tjv6Yo4DdigfmwDpuONwDeezC0F5D0Mj+OF
	zum5x3kK7YaD73yGhR2wWCxwAJUaLF8A1xYP/SpStDrDa+9R2VNd9VrHx2yqY5q9vQ4fmFrgzIZ
	jVohTzIvNqJY=
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr1869606f8f.26.1796365472856;
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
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
Subject: [RFC PATCH 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 07:24:09 +0100
Message-ID: <6453e078a3d3e8f102a34a48e8bfa98720eca3ed.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222434_889754_726EFF1F 
X-CRM114-Status: GOOD (  12.17  )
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
the generic way to keep it mapped 1:1 behind the IOMMU until the kernel
has taken the display over.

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
