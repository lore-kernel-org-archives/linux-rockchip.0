Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D658360A5BC8
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvW2uK8e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Cx8ZIoO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=siQLlLq/P1PKBaqeoO0HHkh7NKweqCMsV+ElP923lq8=; b=pvW2uK8e0joQj4//OcH3Hh472E
	DVKAxPLvx2aJYAC9k12x5HzArmEzuRgaeND4PQW0jpqpsFby/tjyuytjwzxEU3uQLrAuxQ+W65uEs
	e2IMPrupKgmd84kT+FWOG+T/VX4vSt/nQr+oMOvCzjmFECVxYOwKPTl6JRvEXMJnz/6x2WMO7FptY
	NqI+fqCfbozynMrWEub5XgcAV4juuJhGvx1T3GLi3A+SxAATEKOIFWRicQLzq36rmGlLB3PKtk9Y+
	rSu1K8e5oI/+ODYQ/qPTdlnjDLzr3QijxOkcsOUbregeTvnzogtnT7BBkTuh9jHmKC6CjH8Sr3hGu
	cjdqxTDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz43-0000000AdSr-3amT;
	Tue, 22 Dec 2026 12:33:59 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3p-0000000AdDt-3wpS
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:47 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so5637845e9.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942824; x=1798547624; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=0Cx8ZIoOqq2cbtAZd98jLhAN+HZhgIfGMJkCD9b1Zincr1yWT/gxlXtB7zEgv5xdr3
         FPG9FMs1VtH+BIDI/yGjv8/iROoAotRMPmGaXVCgJ8sm6ppwhGGO8Xvin5gP0JdY4lWf
         TuUcRFVtCmkMnOvqr9Lhz8QVVlSbLtZfU6/alyiOjV8DXQwivmY2kaL2+/8v7ecffOhf
         fRPPBK9ZEOWgA6GQ4u6g4mWvUpkti4I+WKa9uXaWlW6lRdKw2Q84ECCBzFpX/jIOMj5n
         I3MKuUvskJIBrP2Zs4eawuuXhZW2c/kwSdWLnRLMMEZtmrTx7rbjrz1pQIy/7qqjjQmq
         ibOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942824; x=1798547624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
        b=pP/6iMMU8gdk1RgkCmBVTklbPw9bTJgH0FVAgf/GoqxRHcgUn7F5rY1IEeKz60tctV
         LdKM0kW8uy7SX8tKnN24EvSIAkk5buMYZNzmdThzhBg0Y4Nt5dcmJSF5ZBBpXfOPxOLE
         avZkpgv9BWpR1YEu6iXZyxQ9y9nQGrG9bB8NA2q1AVxogzAWpyuamUwqaF+7CkTTOOlV
         58Yfo3B8+yac2fLlK6VjeI50TI0OymzohiknIDzVhzS5Y/Bopr/+s3kiEN3tQKjdzI/k
         geC5NZC+LOh1l0WyfJbPase+xVuDzsiM0AW4WBpoXPgqbEsTOuTJAa/QszbAzHYsvkty
         P01g==
X-Forwarded-Encrypted: i=1; AL+hErFjF25th0adRlSyvs5QwMGMwzcUYrKde46lR3dAGBC66SJmQnsxUD+uiSjOqAKWHxvQZDI3cgvHaFTnXmVLsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEq3hhUfkydXsvoDkNjL2pA5cb5FmATZATT+MOnLwykuOlmJ3pb
	yPebXR8NOB6IFi2OSKV291UMgy34+3S7bwKGxubHWc7/GjxWEjglZoOc
X-Gm-Gg: AZFdTZckLmHT/Vi0CEjEOz4JYn2UIWvdtr9lI7N8s5uGGP5Y7sGp+Ou/U30uERfQYUW
	8geMujAMzvc7Zvpmg5n2H6UiatajC9AQCw9+Fh7JeeEHI58IkvqEuuvNFyg+5O2qhQh/JeDn6AQ
	p0Vss8I8ZN/Vz6uVw1FPLL9WAh2sUVKEMXZsgK9OAwEI0kTHuKVC95uku7K6nDqwpAGFEm36KdN
	/dmxlms7q29mz0TZxhK21MhMexxghkj+7Wp99H9AnRMxrpAXuBj9ybcSh1FdksqQKrrln0heyZF
	Yg9IqMoAXFpk1yCuJ+mDSg5a2YZm/iedmo0Jg192XZq8hRJP5kzVLNTNOBAeyquflnJxAKR/o67
	ntZRvih3EYK6JV+OPXw+mpta04H8tAYA2Mon6GI2Bd7v4dq8lr7pUuUZe0NPe9Z7fW+PP5MOsg+
	cyNMZrcpHC2PAGwq+t0kvOiWE2xVU0YpkLsFHgkATaxpn3cK1dRZvZaAlzKbP20XhZZQIWUknDP
	t532EWTJmDz20NAshGDZg0ru6/oqmqRMpWefqKYMn+F1u6u7zPrhhlVRaFh5JrYd1ivYOYADpk3
	oJgTWW3LT2knhebURq4s5VIG5pNOahGKZfb4RBd7ikN2hdZ2gNcvsxJdMwyCEk9poVkrdiOzhh5
	Wzm9hdkPugxIasIKa/MsF
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr28749945e9.7.1797942823690;
        Tue, 22 Dec 2026 04:33:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:43 -0800 (PST)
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
Subject: [PATCH v12 01/09] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 13:33:33 +0100
Message-Id: <20261222123341.89205-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043345_984689_101791ED 
X-CRM114-Status: GOOD (  15.49  )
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
