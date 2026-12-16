Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5256F606A68F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqJKLlHQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZsYKBJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cie86k7z6zllmsl5m2J+th9wRuMq+OJhMi4esmi8sjg=; b=eqJKLlHQ9s3ixBi5zYJzH7X88n
	pBYBshZm5ScS2qJRts4UPNyMQ5GNmxIISijvumbjl64jqAQQU5oC2iXbf+9xoPmy3j7mBs5L8BSUS
	m0FhR31/v7AJoYpP7o+W3OTGREMGGYg6+vUeDV5uYtGBvDTHnp81BOX9K7vDVsUq1dY0u/rXPU2fD
	f7Vy16DdBZWCL78q82ydnScQ/PJHEKNsA8QWTwQGkE2Q9rI6gidpxOVqWlF3XU2C7/m0h/SdrPTm6
	WH3pfBh8NWq/R6ZUihLtK17snso+a8qUYWRKTRi3WD3HjToyTVx5KAQshsaHv0U8Fq6OKods62Rzu
	vAiLmc/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7G-0000000CuA2-2YVt;
	Wed, 16 Dec 2026 08:12:02 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk75-0000000Cts7-23fF
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:54 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo75511f8f.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408709; x=1798013509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=sZsYKBJYvrvSaLi3xzEdjII/24e+f3HdZiQi6mkTds/Vt+VjLsqHEkjiZJL0DoHv2B
         UmwSL8UPzncAjEL3kion6C84ASm1zGSd/rSShM6y/lBsk24tRJvHGvXJq/Mt9Lpytucb
         i+glM/dEvfZrS7Le9XgKcww9jlQ9nT4+q4pN7Yp2EFS5JT/xegnWtvhPC9toZ7LT7z0p
         nfsdsawosjM8tPVLHFnyv+FWUAB5znenr8lAv0J7VlC39ooRxeTcrZ/399gCKFe+p6/T
         kldZCZf9JW9CNYO7S0dtgEZagcxUiPWzkMM84pFYmmLDdMNhWcpAEG70mPMgwGV999bi
         YbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408709; x=1798013509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LZHPq4msvvMQcXeWuSf8jiT4EycUSgoRdoeTiM7Cs40=;
        b=dGEYRFZHhSFEphs38O6YoieSRO8CtS6cXE8xNHTngQjSlLqGgUvZ3hzxHEBytTaG0y
         SMl1FY9AqieuTVP2Gmk1lWq2X/tB245aDALUcjIcMjrzZAmumsIeNc6J/ucVujB/RK7Q
         cRYnwt1G4nKnSifc+bs/wH7KiiljyOG+l+N8Tv4/2cqUu5QOqP3q/MZrzeV5CPKQbYNZ
         dkZgPEAPOLnU6jhoy9QeeR6m6kzHu61kSVzMv7iguTCOYdaJIPuwznroLQZSRmfYGLb4
         8Y2/uz+IUyXSlfKrS5jHgi7TXnNVLsW7AXrEJhXbVqDO8fDwsW9SP1XdF88hQue4ysS6
         6zFQ==
X-Forwarded-Encrypted: i=1; AL+hErH0bjwDbnBLWFmib7+N2dHxqlu3Q7Kado6XudrIkRAKfnS/yhHzemcB77+04lew0gQ+vGbpFJ0t4Qo2gzbiAA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFbcXfxUNEQHRXcBpgtuD9ib22PmnGZ/xahSbAjJKibCyiQbjAH
	2N/ajpGFCVT+zQ/tDjanvPSjdRyQgixLGGShRN+hITeDHsgwCrUSXVAw
X-Gm-Gg: AZFdTZeGzT+brLfrjvXviAubBgzfkvyycMps4WnVh8V1ZNBtxLr+ucQgyjOELjoFkUk
	7K7e1TPtfTtz5VH//krMllT1fJtr+3rCZNayH7WaA8n/cPahqGOxv+u1cS7hBqySMYQlHZN0sLr
	xm8Y9bQ1wwKRlXGXYSaU2uG4RoR8BE8NY3ckuriO5z/Ob+iGRHTUACuuN6QgAMrJk2bUkke6bL0
	nSv8+7TXKZCPwP3volG1ynOIZJq24sJNiRtOvZOmcczNaASsklv64q4SOKp+wHGGvvPNKZt8elo
	YdV1LB7H1STy3r5l8MYMZyXwE9nwEsKZMyKEu2HZPdMTMGR4P4AhL1I+vg/IK0z56JC04kLiwmg
	OdXO38kybzk0v2jHA/2gPkBbFlnvibiEzRWTHeU56DtKqK6IZfYyRo7MkQelYm9x4DwuMwRInus
	aeITrHEwxwQIeEQHCC8qLPGm1j7h5cAWUbGVqOF3xOqxmDz+JRGR97YNonTI72lgXRSiphEjESz
	akWTeUoFSJ/rAW7J1C6NqNlseCZDusXP4EgAGvm4CuiBBA/6pDdyhIzANXg6FptFx8pap1XS4KU
	7Js79SH7I2UmPGOB6JWRFg4DK9AhwhdWT/ae+utNbiWsGBxWdyKiwSKkcikHMTn68l+Of+UIDVW
	ukmPIVXOhDwqPew8IPBEL86o/33Dg/buLpFa1LAT8xQ==
X-Received: by 2002:a05:6000:2011:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ea7f47eeb5mr2540509f8f.11.1797408709441;
        Wed, 16 Dec 2026 00:11:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Wed, 16 Dec 2026 09:11:35 +0100
Message-Id: <20261216081143.2332759-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001151_585438_103F6F02 
X-CRM114-Status: GOOD (  14.99  )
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

From: Midgy BALON <midgy971@gmail.com>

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
