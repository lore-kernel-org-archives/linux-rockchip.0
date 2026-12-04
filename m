Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F55606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 02:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DlkCCte2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VsAN+yWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0xeAAlz/ku96pF78OPiY6maRgt+NN/Re6dgshEjaiGc=; b=DlkCCte2dS5QqcA05qKwhwVS9U
	a+StQIuwmQCZj0MXrQleD305x8G0OmGZ0+pGRU7GQmivPxZTOB+oLbUp8SlYZMV7v8WnwdTbnUF39
	hy7v1LVjCTbdclMMadXd2LnGzrdHOSS0v/4/zTGqp2QKABc3BrJR/zECwauqudg4ruVD8y1THITx0
	x+2BUHW4/rNXEgjsEOydg2oRg8Dez4CAiu9awkrbisCIDJoFCsxKUSkFLcNuVMrPaOXjNeowLlGy7
	INYo9hrSchj+wcKmD1uexZNXhEuNgzh6RTTqdbsoQTClNVAjvlTd6WfniY0uFaahqxiS1ZitfRbNt
	YX7lfGkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIze-0000000GPrw-1zcg;
	Fri, 04 Dec 2026 02:25:50 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIzL-0000000GPqS-0GY2;
	Fri, 04 Dec 2026 02:25:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mi
	oeZVAYAogO9WDsxwQZm6Okgl/EOfNPJEeEEt24TEY=; b=VsAN+yWbLsKwoun3a8
	teTC60U+AvpioEAq02JlPsBtWCz4754h8EpHoyec0QnNNnx1AyVbSQQGdD7n1dgK
	OMFPGJfCd5ZY4ocAieiXyXk61CMzp/vHjuS3IX42Hdp8mCs40wm2o60cNjeRP2Mc
	4U1s+F/9yfHfCSn++zbQgGZ4c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H3qAJBJrr8DtMA--.36588S2;
	Fri, 04 Dec 2026 10:25:05 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] drm/rockchip: vop: use IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
Date: Fri,  4 Dec 2026 10:25:01 +0800
Message-ID: <179635110183.74470.16936220701661292951@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3H3qAJBJrr8DtMA--.36588S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr4rCr1fXw4xtr43Xw17GFg_yoW8Zr1Upa
	1kA39Fqr48KFW7XrsrAFnI9r9aka90ya4xWFs7Gw1avF1xtFnrZ3WkGr98ZrZxXrWxAF4f
	Z39rJ345AF47Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gGIUWsSJIFzZwAA3+
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_182531_460792_987A5CD1 
X-CRM114-Status: GOOD (  10.73  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rockchip VOP's eDP CRC callbacks return the unavailable result if
Analogix DP is modular, even when VOP is itself in a module. The
provider exports the start and stop interfaces.

Use the same reachability test for both callbacks. Retain the existing
output and chip checks.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 6cca3869c598 ("drm/rockchip: Fix link error when CONFIG_DRM_ANALOGIX_DP undefined")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built rockchip_drm_vop.o for arm64 with Clang 18 and W=1, with
DRM_ROCKCHIP=m and DRM_ANALOGIX_DP=m. The patched object references both
Analogix CRC entry points; the original did not reference both. No
display CRC was measured.

 drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
index 69e72727da24f33ced4724b673babb594ab96d07..0860b189918a64a6a5eb1b00545caffbd14b53c6 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
@@ -32,7 +32,7 @@
 #include <drm/drm_self_refresh_helper.h>
 #include <drm/drm_vblank.h>
 
-#ifdef CONFIG_DRM_ANALOGIX_DP
+#if IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
 #include <drm/bridge/analogix_dp.h>
 #endif
 
@@ -1669,7 +1669,7 @@ static struct drm_crtc_state *vop_crtc_create_state(struct drm_crtc *crtc)
 	return &crtc_state->base;
 }
 
-#ifdef CONFIG_DRM_ANALOGIX_DP
+#if IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
 static struct drm_connector *vop_get_edp_connector(struct vop *vop)
 {
 	struct drm_connector *connector;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
