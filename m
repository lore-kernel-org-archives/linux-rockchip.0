Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB6606A333
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHzxPScQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BZpTJDRD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f17gbBof
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=siQLlLq/P1PKBaqeoO0HHkh7NKweqCMsV+ElP923lq8=; b=XHzxPScQFJvHTuVGjAXJRwlnz7
	NQGcqXe81fkarn63iybwnKJ8hYLLwrlrMITXe2n02pSDSTm+Nk9Ui8qkDkh1jSXZTNyYvTrjBsjMe
	rJiB2Mz593tcFITCaI/mfROcjRN0QB19VjHIFlX38mI4b4kpZN7Leap0921PyE+eH+wTnyZ/vldTt
	kHOs6VVTBz09IZzNH9TjGQorJnTfgd9k7cQ7uWM4n1eOl4qPVwR3d+vXOmSQGAhlvMivUu/UNz0Af
	cMKfzbYD6sKCUqCWi9EoGIi6E/yaBTqxKV1gKuB171WBApsi6Ngm5lGVjjH/pREc+B6RAMhgrwcw2
	6rdKjs3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCB-0000000FNkx-1Xkz;
	Thu, 17 Dec 2026 00:18:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBq-0000000FNQN-3JuR
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=; b=BZpTJDRDXGnDz77JpGmKQKlCyX
	ckbbpp5T3uQ90/kgyifOvOcfrQSMXojf4dURFUq32jFDy63IenTX8iwMsurKDeqjrk7k/ygv1KdCy
	9RoczJ0Q6cBkZvWmv9Mgrmj1jjJMXRCtZnWJShge7xnlqmbpxE7SAg/58842SlDf7x2+1U7mVlgem
	MLDocdXOA2+N671U7nmDt2Z8gY/0xkNIy6iYABcSxKaPC/hLjTl54br12AVRfIviSycQ4B0EK5X0Y
	cCWsoAuB1gAVmp66ajOmFXKewXe1BZ5E/9ed3RIkV16mXd/W5N0Jaxu2HY1dWmQgbkswQByZ238j9
	LR4IW2vw==;
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBo-000000078LD-0CsL
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:45 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48e47347279so81661f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466662; x=1798071462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=f17gbBofL9qM6BmJjue/J0Tz6UNx3nzCOgkm4fhtQjBFEGkhxFSXT+oXXZi68JfVmx
         YhUNGRrnB0ISCrtEI5UWdZni0tWkQyNhN8hHao5JFa7pFtVZ2tedN7al8rTBNylb9SXL
         byT9K6NV6x49+HW6ix/3t2FZp2nRYJQTtiZagxZNGdtwtx0Nnlmd5cnjUjPTcxQBua0A
         3ZtlHnB+QBbb2N13NtlpgThBxTaiPUflJfqjUZHh7yBAl3beKxAmGp5kfO2mkMnBoFlv
         LZLQBR+1eqWSLyIsL0F8b+toqpR6axywjbJyJ2mpoVcucp5t2Bhf3WR/z2CiW6pucC7d
         ia6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466662; x=1798071462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=I+83rgunraUVevN9+Q/SxgDxL3T8wMJbY/osHYN4x4W3UX6Fc/GJuh8+Fnz0ZtYYW7
         Hf6qo8qJe5XEqXYteZX1i508iYXO3fil3goR+y44K4oKsTq6QfWdkzOZWzoRK7mR798x
         ba+po5RHnhcoICrJuXVbd/0IUefV9Ew4pLgUyiptnzogg8z+5ejLwf17mzYwvDy52p7f
         Qbj9fKh0+gkip2NYuH0ra6Pmi0P5NfBPp03z9QIxjnbym/EMfRW3OBCuDwV8PnayTi8K
         PXILc2Y0TJSGmPkSwWND1w+5h9A1hwb49oTWGCmayMhcO6P422M+uKw4ZspVDqpTjbh6
         /beA==
X-Forwarded-Encrypted: i=1; AL+hErFT5+apk1rfB7j9vgFY8rGDhGMv5Wj1qvYCYIrZQE865fagc5Jf8S/G0ai1X9oKn7cber1vt+XTuhrdFc5gEA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9F/4cmpda0lGgvctcuyWMS/T7atH0U3rlfYpWpqQDZPePqU/u
	n9UVI4/Xr9XZ6e9kKUrQKqJj4E3QDlvhhDARG0arEfuFyPVQHWgtl9cA
X-Gm-Gg: AZFdTZdh4rT4mQpgyRSQIEFX+xxx56JK5N+wPHFBj4Fhb9XIZeeS7GVXr7G306SZMbt
	efs9P1Uej6R6PkTutimeZKYIRZ4fxQDv9ZFNgWtJheBcDXCoSRiYEtv47Y3M9A6banhkdB4tKuh
	Bbe3Lrb3/QcVi9LBEjJKi/KaYwWZUqi3smHMHd4ytJ8o3XFo7a5p15jhIN07y2/9ZAkk98gnyqp
	H/Y5VF+uCRzjHDnoYAtSYvP9QaGLZhK9Cqii+483T2r/OUebKIRR9pdgtKMVWxesG+1OytXTAWU
	k6IQ5/J7JAi8+dk4TXkQtnv1N+stAMs66DezT+VygEMkBihvyqYsbr4olTD2A9/VPMnaFSuP3jH
	IRgn+KKJ43YVK7hxpjmssbJXz4Iny02rvtXt1b/J/l+55n6AzfhvxlBKaS+r6Sa3WnpZkeNQ8p4
	IP+bESfQKdv1zneatRg5zNTn0fjnZ5EPKn+dg6tZVJS2t7BirOyoONXzC9wzn1h8mBoEaUXKYVJ
	ELFkhAonRkJxxKTQKUYCcv0LLe6JOg387HID8mmGBVB+Pl0UiM7sBXILbhjGWlFOew4SzvbY+Wp
	yITW2qeuhhUp6YSbLhCRPmR+K/1iu9idyrLdB2Zc0QVi++IMYpzuk0Cp5XNV/tNVYlibRDsP+k4
	VrZbgF6R4WDuRh40P01gW3vzW
X-Received: by 2002:a5d:5d82:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4ec1cfe4e69mr239146f8f.26.1797466661775;
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:41 -0800 (PST)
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
Subject: [PATCH v8 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Thu, 17 Dec 2026 01:17:27 +0100
Message-Id: <20261217001735.3242899-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001744_143491_972E2E35 
X-CRM114-Status: GOOD (  16.17  )
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
