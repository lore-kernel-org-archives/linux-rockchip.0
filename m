Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0477D606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CGsGGxWM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSQNGGI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WmXO3ZYQcJ8ZNuuJb1wazJwNyMic+ZvmHGfsADBvbyI=; b=CGsGGxWM5JjImxM7e0nlTpZ/MJ
	H+khcUxowoZBijpY60mKpzYiEi4yDZz7sq0dUNdAFNrzJaEoERQGl5q76BXeDTeC7S3Dk9N5IJgvH
	cqZFBGxRHMUXTmE3mWJbOImI5UAh3ckKpwE0V6kgJd3dVhKFXf7xB3ncYHQ91zh9b5/PyeBxFa0Du
	zGzrVySCulvHcpxKNl+27lYW1VpJRK2zxAIDkA19pRaNLM4oUaMeMVbsg4Upm1gjMbMzLdF2lrkHQ
	LayHEbHg9cVYPXOU3A16kWPSJqak2M1paH3vByHjETyP3Uti+zjNuiFnrMGWleXBMhip8E6YoVgRM
	c5rb2kgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMig-0000000Gmra-3hnn;
	Fri, 04 Dec 2026 06:24:34 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMic-0000000GmmY-26w3
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:24:32 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so2185555e9.0
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 22:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365469; x=1796970269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=SSQNGGI0m9aoVHfcv3Kt1+DbgYJJMQIQO55psOANbeG8+DVFIZCe77yJQQvx0aCpGo
         lcm8pKWiEVSb+ZKsMPIi3aYJVaAXWRWOvz1bvoi9jwJ6G39PaNRg6qR8yCgZaNDsfnqQ
         0EK8GW84VV0d5XYK2IhPBcMm+UUitcJZMRWuAjF9joSmAPFJ2mG/jN52Q/aid3BK4lme
         AdpsJvRa3yNSQTIUHQXwD19huds4gcZ9LQW7uRMnkXyy1hT9AfBBLTkEwSFgDlVilbHH
         2SMec+t1ktCAeB0qxiKWlF3nFHQJ7ihng4Kkt6gElmTnQfCay+BrsivbhHzMFm1qQeoZ
         MBbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365469; x=1796970269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=FZrI8jfixm1tcyTQaYTTBinvhlRsObhePk3jgiH50o3CjpfEer1x9ysbXKGQqwUjQ0
         L2tiLzdFOOxpgL4IbnEX4emA7ksXPfPXftgHpqvEO8kqHlHBaMV3ChK6FBHcFqffgPXS
         cQ7y9US6C6dl2IrH+qf23xEYIIXZzIC8b6aqp9SxpoRB+qoC6dGBPnStew/LETRFzyfn
         72I5+MCxPPz1hAznXpdz2anA7x5bY/7dj7rQ5MfhARIF1JTancz/ZjhsvxqrDJYKZZKY
         JQKGqHrnPPp3buX2rM/t/2XRe1CF/dlkp9CbS6hCTWeoLc8prw8eFyUYa6lNnpXz0+4Q
         6W0g==
X-Forwarded-Encrypted: i=1; AL+hErHgs1cE9Qmq+Ytif8UHL+bRvDSVjicWXCkfqLgJZdoVC8aPPNW8UU82i/MN1KBPIvZw+9WpZrkQROf0F4TiYg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+LR1demITTueVEEtGPwEKq6lqeG2kY4arXSUBf8D2AKMd/vkLM
	2VtvlEauSAgUKddllS/rF9DrS0KZ2eP9svLSfmKz74hUUagLY2DZq6g=
X-Gm-Gg: AZFdTZc6EXmE4hM1rB/fuOcy2ny/UhrHipD6KCFTp2kRryX89UNnajBMyL1UIKIedEO
	xsnIEYqLIqR9LerwhUeNnzBHqipRkIr7Z0Dqv85eOsOXcCf3qP9nB3qDkwuTyux3zZpoyjf4fNg
	Auwl3pOIdg+r2VHbCUl7jDgEXz76Ak54rojvOM/IhDcOXWtCQt3MGLr3101pz+AQIg1MnL6AWPf
	pN9UHXBlCZKtjCitdmM7WCfibW0r1o4/W1KP1E/TkeGIwFNh4fidkP1KINonNDUs9NHKwDyU7/h
	jYGKhJ96rJSg2m6OM4dMrIyJhzPNP6ze77bXQl9zxhKwaprRVV6PJlOHGcpKHJzvHNNvg/+OWsN
	ufzzPQA5e8qmjt8pCncMJ5oCCeSgP/DX+aQlVP/QVK6PaIOzt+risAZtQtCLuwfnLpDn3x0uZkS
	eupXF4ZIuo4KMKZM5YGAbginavi06Pwo8tth1cWmDYBG0ZqUeXvDqi9z4XYfwCrbPIEiZ1GuwRD
	B28JYVoyuO4j02BOQzjahyqstvP1NPLuDO+WiPPGoNpRzdFGuh16IPW4j9AbfW6wUB+3go522V9
	0VZDyOu587VGX3DWT5OZwjWfwv6tHhm0DtPk/WWfKS55Jbkq/8KiTQ7jmEQGx6WVh+AM9yLBl9Z
	jwu2PHbZ99kc=
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr16481705e9.2.1796365468544;
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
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
Subject: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from the devicetree
Date: Fri,  4 Dec 2026 07:24:08 +0100
Message-ID: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222430_642863_0F451835 
X-CRM114-Status: GOOD (  17.34  )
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

The driver has no .get_resv_regions callback, so a reserved-memory node
that lists a device in "iommu-addresses" is ignored: the region is
neither kept out of the IOVA allocator nor mapped 1:1 in the default
domain.

This matters for the VOP when the bootloader leaves a window scanning
out of its own framebuffer. On RK3588 the default DMA domain is
installed on the VOP MMU as soon as the MMU is resumed, with an empty
page table, and the running scanout faults. On a ROCK 5B+ started from
EDK2 this shows as

  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b

Use of_iommu_get_resv_regions() as the callback, so that the core maps
such a region before the MMU is enabled: the probe does not touch the
hardware, and the page table is first loaded from the runtime resume.

The driver is devicetree only, and calling the OF helper directly,
instead of going through iommu_dma_get_resv_regions(), lets a consumer
read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
The default domain is not a DMA domain there, so the core maps nothing
and this patch alone changes nothing on 32-bit ARM.

The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
cannot be mapped 1:1. Nothing checks for that here.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..757532a86975c 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_iommu.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = of_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
