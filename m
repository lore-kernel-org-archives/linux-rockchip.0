Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71738606A6BB
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=27zrkfzU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFXTpwDX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=siQLlLq/P1PKBaqeoO0HHkh7NKweqCMsV+ElP923lq8=; b=27zrkfzU7xDI25V0hAMzBMNS/b
	5RNpePVTpuaNTg24+pfj64EHmB1lL8I5gA5EjI6OeBeGeAHDUtNDIW1Y3n56i4te/8629vsPy2jDH
	V/cRCrV+CjJ+95QW3KAgPAf78T85b639p3i33i84zUtFaVw0H58EmxpM/WSUOyXOHcOYOjcOOkHjr
	Mbs9TULuH0AoWJ3BgI0QoW2vKhpJwD2nHgI5MDqtOqn8P9qYVzT2n3HgHbm9IIYLmyWon9/lZdJhY
	qPp2jou7TcvTJfxyrOlArd/sBZK2QqRO3sm4+WH3noaqEDEa37dNc1fdH+Qzz4I/GWjz5+jHAy/Zo
	rkbmh0lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0r-00000007srS-3BW9;
	Mon, 21 Dec 2026 11:57:09 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0o-00000007smi-2PUY
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:08 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso41244445e9.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=YFXTpwDXrnsP+pBFzkxcJdOzfDgFC73K6HxwiJMsm0nws856AuUseLk98iNbBDb2/D
         xC6KFykdJz5rESB9l9orjYOSnFJwEPOPzfHtOQbqVWUUdpS3wxxSHfzGBf+mz6DyA/W6
         NcDecZElKed0woYxkS138yEm/RKAa30T2mrw0ZxITHrICJt2ynkpANmUWorOKjeW2sHC
         1+bQmuM48/udxMW6U+wAnkSBe043gryC6qTLKbs3av97S8Y7gggdlVVixQgLyLRL2yNr
         dCYOQG5y2P5zj4P2chL/iXf/QpValBa/pHBIILddhdCFF2HJ46sUDANHjvqmpZ83C5ZM
         xV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854224; x=1798459024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=PXO/glu95Gx6AGt/3QE+KY/vXTa03an4pHNMREJgXaXarXXBrU9cl5Q2/ySZ6J6tC5
         xufkZ5b2nj52nphcCLNdlndFDu6W2i8hE80fFq7MSs1P/Vn3+Wstus1mCvYIIm6dCpv9
         PPSw9cKUkzP89uq7vzEnYyI9YkHaR8xMCRgWsSR4BAJRvv7nIRBiCWAnyYzVHTD6pfKW
         y0a/m7eVRVPqltBO2syLUWpaoeV5wnCJL6R8P9s8BadPB3dAuUTcK+0YRIKl04fmCmCx
         oR4W7xaRG/8W3SaJRcW76Z2w/t8WtiWRvYUwH2gzoM8Rf/zMJ3Mk+ZldTtR0R4719gg6
         ex0Q==
X-Forwarded-Encrypted: i=1; AL+hErHI5LyiIEk1Upnytu/CSd5nxNqd7sDLMjStV6ZQe4DZ9emxeLaO/tc/cHgg3BGsdOgQIwUPqrbbpBhfx2qSsw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhsuKyMMYdWCQ2XYII0eQ/OLl0c+Ff/hjpzVDIJwTygnVfwljS
	PLO8/jAQRFnz5mVsZQdSzfOaTN9IGHRabtY+hsssPyI2Jix6v/lPZokV
X-Gm-Gg: AZFdTZeBB71UJo5m3KPU+fO1LKy6llY2XX9wpCLbtHszz64QtjNIn1Ypnveue4tV4be
	8FdAWrG4/9BFmOi8o5BNhf9lvSlWIGEpI6dneqjwRWXCRCcNCDYjY1LAKxwbo9ei5xpQC50CFKu
	ylZ3MBVY/SF27xkg1WX+CxWGaI8b52xQVSvvB5KY+baB/RDBJZJMvp6tDVjWeEZOechZ/HHf0uE
	6nQtKl802GiV63grlSkam3302lvwpKdTqXG0yrrUDZy+lJc9xIYZS0iuNea9zKb0MlIT/COaZ3R
	JDhPmN092mBiVER/0SezRxgwMB99jhMDEtOSXndWcOPJWDwOkPbTdViiC38qir3Od7WIk3hHT46
	u9uUGxCWDTqdYxUn0+xOfIhI51l11vcUfZr1xyhyRJl1hdjVjgEfbFpIvYqXDhyI9QxClD5DWUq
	t42oy151wDVnRKiARz+dmZlPayZFf2irk3KXF1XMfDTiQtEEiZdxPW1BiGEQXq5Zk6y/49Ec0cn
	RB8K6yz1zOrymmu3QyED6+eO/roNinGfwqPm5u1QsH6tL61Hm65LuSKevYTsejesD6Ml3j8d/ni
	AGUoSipt+xTxeVyB7aGQ9Vvf/6naTdxCOlU8txJNTazsv88oUb7pPbgxFSZ27Hi++r/5tqyENa1
	LjOred7r1OaUjN/OBYX3B1zu3rm4ACqOICafrfzTbYA==
X-Received: by 2002:a05:600c:3b8e:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdc0fe6621mr52462975e9.17.1797854224589;
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 12:56:54 +0100
Message-Id: <20261221115702.99742-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035706_674181_3573F803 
X-CRM114-Status: GOOD (  15.03  )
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
