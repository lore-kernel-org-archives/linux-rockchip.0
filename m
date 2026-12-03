Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62B2606A322
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jaO6u5My;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwPVsNzL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=tE8cGlXsab4+FX2lOG+DP9gTM6mAlABfBeOKiwNUBAo=; b=jaO6u5Mycs6VqwmKeDS5RgdVME
	tQP0KDeCwbblkYOUyzaRLSC1kHpWHgKOfbKAnVaNRqFoJq9YEWHPOzCymVUgQC84PiaSZwDeuves3
	b5xR+a8rMP/2lCzF7GQ9Q2+PFoQAKVLsYWaTWsDRNGzuVW3kWSTaIx+z1lqt6nlRtLCdykSCs02Yq
	YfxwQZEZiNP5gRt//ID+DWZxU45y0SjMI0s7xbGaYxbJKFBzJT84SRAkVm2lSWoTcrLlCLuUMJIBx
	qIQpYHbfEhJ4Xx0a81+dxozsypxs0YuQVlSxaU6GstAB1pss3qizs/qGPtestf0suDm54jLHgEwVv
	zYOED7IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAPS-0000000FPX2-1Aqe;
	Thu, 03 Dec 2026 17:15:54 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAPP-0000000FPUu-29FS
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 17:15:53 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-386c3309469so13048183eec.0
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 09:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318147; x=1796922947; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
        b=IwPVsNzLd1ZdkLFHQTiEEBpb2zxG/B0tJ48iOFwsPTeh74qEv3oh4zXHTk5qBzWl5B
         uIcKa81GgnZyqz8v9Ge7TT1+ev2AhEv7LiDTuSq5BSA5TuP+zi2KvMFUDuKyPxrpwV14
         oaFP77pNHziZG2MlZWYBoUEJZkwTxqT+oCjSJaR8+34t72wV0xO+iwWm06L3VGGKLQWX
         YE83aFlYqQHgz9vl5YzoffW/gs54Ool5coX6maJhSV8VMftzx8FhP55TD4xbJgH9wUVT
         CEq0MbnZMrEfbpV2buZ+MJOdL5heSjnFklvI4PD7AzTdG+VuSiREn8ep4bp0N28wSKZa
         RlzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318147; x=1796922947;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
        b=F3K/N52mKhu/zU3T3tFZzPFE9Tb+m+sP2fM2jLg2LkVcECPR2MCQAlY7eCIgsps/lF
         OAHVfY8QBeBJx20KFUFIU4LRvX1LIP1kamuinZoeFPVe6s4BHiDzbDu4eW0pmpsi2ksS
         ahcfkZrJBzeM3ACuJ0d3VW3w0QCph0DD2/KpXiw2HnJX9EeAek1EqvFcLTZ4FnXLHLap
         40cVY05Zv2SvgxckXuAJq85zFnsifMFdXl461f2+Z9WvS2LNVT8MqOq536T1VNA4wHnQ
         lm74iBvi10vlQy9w5aP+vK34XjYrDPIvPcoiLMnHBph6pPwV+V/6spSrc4qcOMvfWRg5
         96cQ==
X-Forwarded-Encrypted: i=1; AL+hErGJCZr8gDPE+GopAhHcYfIv0BsP7NmfS38NbRoBdllRUZ48vs4AceL6bF3xtfuQx2wL7UWnpiAG9wBgjt4ngA==@lists.infradead.org
X-Gm-Message-State: APuU4Z957hbufxuJ8i9cDF9eg/MmR3xGStZ4GTqwm8mnXnRoPL7A7J56
	YfVt7jv5boOqLVn/lVNaUt3EcPUUnJUS2+Aan7RPDZ4YxtcwITinc7NLbzmbxWWeyVcj+VLyCc7
	Y/IaVdGJ1NA==
X-Received: from dycnr11-n2.prod.google.com ([2002:a05:7300:e9cb:20b0:387:46b7:3e71])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6908:b0:382:f0d4:1e77
 with SMTP id 5a478bee46e88-38571219f03mr43062138eec.36.1796318147079; Thu, 03
 Dec 2026 09:15:47 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:03 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171504.437153-1-irogers@google.com>
Subject: [PATCH] drm/rockchip: dsi: Set .owner = THIS_MODULE in dw_mipi_dsi_dphy_ops
From: Ian Rogers <irogers@google.com>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Nathan Chancellor <nathan@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091551_637875_57D564BE 
X-CRM114-Status: UNSURE (   8.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). When CONFIG_DRM_ROCKCHIP=m and
CONFIG_ROCKCHIP_DW_MIPI_DSI=y, dw-mipi-dsi-rockchip.o is linked into
rockchipdrm.ko, so omitting .owner leaves phy->ops->owner NULL and does
not pin the module when used as a standalone D-PHY provider.

Set .owner = THIS_MODULE in dw_mipi_dsi_dphy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 71f68fe7f121 ("drm/rockchip: dsi: add ability to work as a phy instead of full dsi")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c b/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
index 30d6f83cd5da..d0e2c8338d87 100644
--- a/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
@@ -1366,6 +1366,7 @@ static const struct phy_ops dw_mipi_dsi_dphy_ops = {
 	.power_off	= dw_mipi_dsi_dphy_power_off,
 	.init		= dw_mipi_dsi_dphy_init,
 	.exit		= dw_mipi_dsi_dphy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int __maybe_unused dw_mipi_dsi_rockchip_resume(struct device *dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
