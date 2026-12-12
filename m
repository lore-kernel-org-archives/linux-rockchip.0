Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B308B606A6A8
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LqyXVCFW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XB9OmXGp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jpqIAgr2WdU0nr823kVSWFJBcn3gpTmfMNuv2cNIhf0=; b=LqyXVCFW6zr1INFPgjXRL+UCey
	TpPdSwEd9u4L5rZjuGyLd+FEyVN9VUOr+SCug5PFBIRtmk03Wma1XAHufqNvJWH+dT+WMx0I5rkZR
	oXfx7Sg2+Vh3Jhbq6bfDlkZf5vHfn6YUk/Y0CSp1KTIL5e8wRUTezKvPqAN/n0e6QTParLVyKTTr9
	vZGE6LhhcmqfoIdv6XHHdMC3DzB1qM7yYg8V4wnWUoDNF8MjLFXprIQb/sC0WG99u3mr8lkbcOT1m
	TBtII33P5gJkV2xY4fTZvTiPA8yDHN3tnvzochNdfH/0jtYxeD/H8FOCfanSzxjPLcBjQjCE/6/km
	cUEWRZvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRne-00000003Q1P-350V;
	Sat, 12 Dec 2026 18:26:26 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnU-00000003PkQ-2Xvi;
	Sat, 12 Dec 2026 18:26:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099969;
	bh=KKwyWinS03YXgqb0m1TjNnF3y6RRcHKhW+VH/mCGHAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XB9OmXGpHLKt/sgx5+S7a5mmZuxldLcGDVYg3lrOGNcA/N2cB8b6prsWMKBYaV8Gn
	 inYCE2Jd5PPiuXOlQbB7mCadAMtUqsx/miGsgTogg42seil6vhBt4/Pp4/RR9U3kbK
	 KHT2goGgQJXxecAn448R2y+h1TkxAn/eCAuZ4DVQ4md4XY3RFogLekklkr3WR6z0GG
	 WT4LwVq2M/VkdqoRi7c1NcvzzEfmX0Cts32p5OEAiJoj8LZ4RcHXqIBgzK00yH6YSS
	 G8Fpty1fMy9QRI5e0WxaN4D9KiwoGErFJkUQTYnWVlBtPX3Osx0/SZ8dl5KKJYbpn/
	 1rRjRrs//cI0w==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BE2F817E368A;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 22C2048003D; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:52 +0100
Subject: [PATCH v13 05/23] drm/bridge: synopsys: dw-dp: Add missing mutex
 cleanups on module removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-5-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1394;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=KKwyWinS03YXgqb0m1TjNnF3y6RRcHKhW+VH/mCGHAA=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcDrz+yUpX5Xj608FLesG9KipxcK5+SaX
 MfcN7KCcu87dYkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qadsEP/ij/M8ZhENt9gVip45qpgcV/6st2rrDmHN14I2vB5cSSntjSb2L5jl0OUnMhIogaHT1
 8a7RloMGRoB0ZqnexfgEXAkh1LHdlVWbJtCLQp0JUXqFLGfyi04Cla6AktCiuUHLcKHoh4j0wxH
 f+x3UNhwX4MrU/HSGHumWlqkaBJ320lIxX3pjKHNOLx7rjOSLGlcKgZeIK04bTUuMQrB1Cxbmmt
 tTAnDW1A8bFTeb12sPdA3/8yGG5E88Uz+oKW3C2gemLKKAnU9/sGfYE/drTvbKEuSE+lnSZpkgp
 3eSR3MNOO1cxp04kfWQaDha0cwEVluQP0ZnQWbR37XMy7aGCvfhDAeoIWJKuJWpwkWnxLO7ilVJ
 QC22BzTQx8/iCKjjOFYX5ga2l5QJx5HctN5xVtR9o9OwM2EjjYjCSr7ym6dxjpe9ijqqnrz81cE
 Qd0RoNRZGEhLV3gXFf7IYzigkpprwV5T6MMzSRgcJCJF0PivW1lbSHqT0sKAbPxnVcemtqzVnA7
 hvfB6GigBHdrh1yd39/qevwyEh31dUbUaOHjbJITtS2SmWrj5e0uVhCY0yox9GnzrIB8E1nGdli
 MaxJtai8NVKAYvboAE8qHs1zDUUwbQ3+SE+UMLqTk5GEceb3UNkG3AWRCF89M5lXuKuacTr5Kdi
 ARYDOdyPqp7YamZLQBvU0iA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102616_844027_32999614 
X-CRM114-Status: GOOD (  12.05  )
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
Cc: Igor Paunovic <royalnet026@gmail.com>, devicetree@vger.kernel.org, Dmitry Baryshkov <lumag@kernel.org>, Ricardo Pardini <ricardo@pardini.net>, Andy Yan <andyshrk@163.com>, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Sebastian Reichel <sebastian.reichel@collabora.com>, Alexey Charkov <alchark@flipper.net>, linux-rockchip@lists.infradead.org, Damon Ding <damon.ding@rock-chips.com>, Sashiko <sashiko-bot@kernel.org>, kernel@collabora.com, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver is currently missing to fully clean up after itself. Ensure
that the mutex is cleaned up.

Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index bb5cddf9cb02..10777ac5d000 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -2036,11 +2036,14 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
 	dp->pixel_mode = plat_data->pixel_mode;
 	dp->plat_data.max_link_rate = plat_data->max_link_rate;
 
-	mutex_init(&dp->irq_lock);
 	INIT_WORK(&dp->hpd_work, dw_dp_hpd_work);
 	disable_work(&dp->hpd_work);
 	init_completion(&dp->complete);
 
+	ret = devm_mutex_init(dev, &dp->irq_lock);
+	if (ret)
+		return ERR_PTR(ret);
+
 	res = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(res))
 		return ERR_CAST(res);

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
