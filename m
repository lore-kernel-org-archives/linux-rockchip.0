Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424BC606A321
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=btOWXPNp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0URXcNU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=siQLlLq/P1PKBaqeoO0HHkh7NKweqCMsV+ElP923lq8=; b=btOWXPNpEG1arAT1O9ZdEdXDew
	MiigMxregY3PyCC2cQPzc5c5KrkiyFiOwc6nZJelCNe3dwg6K10qWH66MOoGlicyTARjv1km/ZQ9a
	9oVJseL78mauX53i55VOAI6S4rix2AGDk2Dwgag0UyjlzuIRkLKr2XjASbzGTK3SdcarAmJ83jxlg
	fn69ORgv6FehmXL9XpSLCqVaoFV3DS7EFHqxRAS0Q0R+6SAgQjPjhkLJJIikMlwtFLcPW+Uit9lpw
	OnWAnVmH3ISzwlvne4e908/9c3vtb5KFLmgnfc7ZXZ+6AYgy6p/2VyuwI1DXcNqbblQMlKQj0MCPc
	SddZ7A6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdliG-0000000DDxo-3EwH;
	Wed, 16 Dec 2026 09:54:20 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhl-0000000DDOC-0gfQ
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:54 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso15141605e9.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=N0URXcNU7ekHn03OusLeR32v+/NYrVfm+NljUohvUq7OYzGZnvfOtewJUbzIv7WAK7
         4rCX3J9fNpzRSy8/wp2mGK4u78D3UtbSfvBqNTiB4WmiaDtpAUeJhWn4NXupWdUJ7r/k
         Xa6OHka0URHimEMpgV4Qz8RXjSOKi2sZPhG1lAZBYp5DeskXQJvlluaeY2uKJlmQT4O1
         yfi8aFuI1p/Q4/u7Nk8v5pKR4iNfAGxGvl80aWM3DBMgtySEiWxOZaMuyx/OweCX1n5i
         89Wm2bZfRGh6qJUUkUes47ONbtbB5gwYzHoeIDYfcbRPj7PiyqllFVkkQadZ7GDab9zx
         IXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=gXrz4QaEhVvIkaXFEKARfXIt3KohZ5lxF8cKv516D77t1uMqg638Ck4jDcM+ksmVWX
         4bY+KJhDTcyDvJ4+KGfTaH1sZOg44rQkA5vtA+jE+9oGol6wwbZRPmtB9H74auUscqwY
         vRwfUTgrDr33uty9Im9RS9mDD/PncT1xhAo2/HlK65yn4yQ04vqGZmf11eP6dviVEvwb
         +IBMgyfAh9uFbZzhLOY9iZsG4dEMxlhjoX2SrmGtjz5YpRMUUviDrMSrctYPjKpw0Cfd
         PlZIuN2i5S6ptNVTGoa6kNWuHD9MyfDz9C63EYxkWgFxgO25VNG3lPjL304teFi5pOOf
         dAXA==
X-Forwarded-Encrypted: i=1; AL+hErFh3PZbVFX9PpwPRok8xq54kTJSGUEZCGzzMHoEGxDsvKqLxlDZchEJgcpL+gIAykjPQDrqoph81NmboFjFuw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHUP5p46ZH+lLMMMnls5koj8WbztHSeMp6R6XRI+SFEekOGl3AC
	r9QSqSIJ42kz36KzToONBCDPVxzV+7Ok0BnnaqAV0UNc4+ckxdJaGSUyg/z96ePO
X-Gm-Gg: AZFdTZcq1+CrdXEFt+ILiVEGZs0yqMleyXZbfwJO+0z8k/wS7jA0VE9usF5LduWTmjs
	uUYLsvEmJ3EkOCArXfSqfux3oAMqHYSArqMr8xelgYxJ1c+au2k2JzeaX1NxYalENlyonFsksrE
	dfDJ968kJ6pCrjNl1i40o7E5dSi5Z2CHc+AY5dvWkDMqgpaelcK3LCl1GM8bMgVrw4trxLXzsfn
	Ph03G+nJrK5rPzcpQSjGKixmZSlAeQEX7WdhIEyXg/vseZmdl/G8dxTUh37mW9LaKqJQIaTB2Nv
	ImSiwZikkB9kidwC3kLlIdMTPPEbJxDwLEbHEYvCZuBoN6NabrHypEKivbhqPLxxuNX+9MvpfFJ
	p5reLU6OAabsH2y2CtuSCr1MCum6PL4ZEL8suAGXAkId66+VhIt86sG0zav4YsfhkcKuQmaGsi/
	LgInwPPG65XMeIa7o6XddmaAiDQtk0KiFQaK6jFj2OnwtZJW/wKAZama2XGMurXnXMUFonR1fAy
	JfUQGJA7p7GDDu0bH/0Lsid1FI86uMVgqkDGMXK7El3q1sVTpCsgbHmRQ0ONTb9Y56kzFgbmmZO
	XfMP7Eb+vkHGdw9q1Dgd1kd6OuOqOkt1d5uGE843YShH+5ng6ktKA5Y6zXfYFP2XOorsCSyUEH/
	H4YiCub23z01qbHP5sZT4
X-Received: by 2002:a05:600c:a00d:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd92d06ba8mr35996665e9.7.1797414827152;
        Wed, 16 Dec 2026 01:53:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 10:53:35 +0100
Message-Id: <20261216095343.2504526-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015350_376012_C6042401 
X-CRM114-Status: GOOD (  15.04  )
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

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 7 ++++++-
 drivers/accel/rocket/rocket_core.h | 9 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 6 +++++-
 3 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..97c028879 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,14 @@
 
 #include "rocket_registers.h"
 
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +51,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
