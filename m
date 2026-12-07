Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3759F606A6A4
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0FLBPQIO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=hxBkdiBC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nLmYxtRukhQJ4o06ENf8ktaf6BcRrM+36UV8+5WpGHI=; b=0FLBPQIOzpmbj23ZJMFJJ4yIkm
	FccliZbmY15OW7k4bpa15wKVs1cGtBIbtUKHmvdPyGGdtASZ9FIH7AY5LloJq8+fw17XhTGZBu3XH
	hv3+t2Fj76RsOXbh94rDGsikDk/aAF7Pazwt1jaPooaupI8AHXRoe76NrkPr06MJstoE3H+sMw96Z
	Q2XSEQ/7kRWXuuj6JTHxv8fNIVN4nUDLL2VZSNGpcokBLKlYalDbrHtK4Ps3RU4A+OKmnH6nISQjl
	pz2PqV5yNR6JDFomLdgwPd0Sko2SxI4F1SPX33xWKjqKpoesB2TbEj4kg1d+9huNEJ3uHvX6G1oYq
	ybDeFBsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagQG-00000007UHh-0XIV;
	Mon, 07 Dec 2026 21:39:00 +0000
Received: from mout-p-201.mailbox.org ([80.241.56.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagQ9-00000007UBb-14mr;
	Mon, 07 Dec 2026 21:38:58 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jjwTL01gWzMlmk;
	Mon, 07 Dec 2026 22:38:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796679526;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=FWJf1wiRaJ/Wk9QN/T5vZpV9sLbF1aFErm+bh5GKD3c=;
	b=hxBkdiBCx1Ied9zvVvczBV4KDjyezO0IQmwBfptygr+g7P04XaNVahhyuKHp1M7csPEjWf
	X4XLap5zeT4Iuel8mfEAn3oTioJzeSgXrXY9QBag0ENnkzxLGopPHaZKwRB0xfYwxBD7q0
	bkjrvfGJrOK2vaQKJh795cejZXK79SQ0IqzcQrdQ5S6ei8WroYWi02CRdDw5EqqL1vP0m1
	XtotpG3CuytbD+V+Op5Qc6ws14yRadDaEe7uYUbIW6k8i4C9REGsKoTRe8CRJRez5oKcc/
	7dCYATYRlWiI3BkFi5apdYkrZa8Vhk/opAoOMJYEHRGNstwXmPDIJvu9zaGXRA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Heiko Stuebner <heiko@sntech.de>
Subject: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
Date: Mon,  7 Dec 2026 22:38:20 +0100
Message-ID: <20261207213828.842285-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jjwTL01gWzMlmk
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_133853_775505_21877E0E 
X-CRM114-Status: GOOD (  14.11  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: Simona Vetter <simona@ffwll.ch>, kernel@collabora.com, Thomas Zimmermann <tzimmermann@suse.de>, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Tim Surber <me@timsurber.de>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Andy Yan <andyshrk@163.com>, Daniel Stone <daniel@fooishbar.org>, Sandy Huang <hjc@rock-chips.com>, linux-rockchip@lists.infradead.org, Maxime Ripard <mripard@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Andy Yan <andy.yan@rock-chips.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, David Airlie <airlied@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Asserting the AXI reset in vop2_disable(), while the IOMMU is still
attached, can hang RK3588 hard when buffers are mapped into or unmapped
from the VOP's IOMMU domain at the same time, e.g. when a KMS client
exits and fbcon takes the display back.

Assert the reset after the IOMMU is detached instead. Mapping and
unmapping buffers then no longer goes through the VOP's IOMMU, so it
cannot race with the reset.

Fixes: 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness")
Suggested-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Signed-off-by: Tim Surber <me@timsurber.de>
---
Changes in v3:
- Add Suggested-by: Chaoyi Chen (Cristian Ciocaltea)
- Collect Reviewed-by and Tested-by from Cristian Ciocaltea
- Rebase on current drm-misc-next
- Link to v2: https://lore.kernel.org/linux-rockchip/20261202200037.309413-1-me@timsurber.de/

Changes in v2:
- Keep the reset in vop2_disable(), after the IOMMU is detached, instead
  of moving it to vop2_enable() (Chaoyi Chen)
- Link to v1: https://lore.kernel.org/linux-rockchip/20261125204511.2867433-1-me@timsurber.de/

Reproducer, as root on RK3588 with a display on HDMI and fbcon on it:

  python3 - <<'EOF' &
  import fcntl, os, struct
  fd = os.open("/dev/dri/by-path/platform-display-subsystem-card", os.O_RDWR)
  try:
      fcntl.ioctl(fd, 0x641F)        # DRM_IOCTL_DROP_MASTER: leave KMS to fbcon
  except OSError:
      pass
  while True:
      b = bytearray(struct.pack("6IQ", 2160, 3840, 32, 0, 0, 0, 0))
      fcntl.ioctl(fd, 0xC02064B2, b)                         # DRM_IOCTL_MODE_CREATE_DUMB
      handle = struct.unpack("6IQ", b)[4]
      fcntl.ioctl(fd, 0xC00464B4, struct.pack("I", handle))  # DRM_IOCTL_MODE_DESTROY_DUMB
  EOF
  while :; do
  	echo 4 > /sys/class/graphics/fb0/blank; sleep 0.3
  	echo 0 > /sys/class/graphics/fb0/blank; sleep 0.7
  done

Tested on a FriendlyElec CM3588: without this patch the board hangs
within about a minute; with it, 300 blank cycles ran without a hang.

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..539181570127 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
 
 static void vop2_disable(struct vop2 *vop2)
 {
-	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
-
 	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
 
+	/* Resetting with the IOMMU still attached can hang the SoC */
+	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
+
 	regcache_drop_region(vop2->map, 0, vop2_regmap_config.max_register);
 
 	vop2_core_clks_disable_unprepare(vop2);

base-commit: a4aab69428326b81bec087235b386aa7d9b7c932
-- 
2.55.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
