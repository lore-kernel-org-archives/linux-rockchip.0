Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF47606A31D
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 03:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P0jAVBSa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HoZ4rr1Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=unnaF/lC3zanSpG2lZCSlhDj6vausvTAuG9AmHBrWEQ=; b=P0jAVBSaqAxxv8skJdw1ReEARa
	f4aDw/dBuTP+Z7q+V4Ok3NU6vLznCVGq0uDeS3d/bORaTuZtcXXAFB3w7FaV3uccjj8PVD6YgY8hG
	/367vU6Z3YJAf3T3t0+Voga+PF5yFbxqX960Wgs8AXh5mQjkwzpqpfjmxH5UpGAkNADrSGShXwBfy
	VCN9MZNEBPoPw1DMZUvDaTPrEO02Bp2UB2CltJ8XF+VzKvJ9FGRcaBhel9kW2t6+Rze9/Eg7ytoTB
	BYofmVdrNzdSivfWB04mryCz1d3mAfnNNbMy7sTLb98GNky7pSOYcKFjTAoFhx5KfjG56UKR1GE2g
	0pigFXbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDLj-00000002Lz7-19UA;
	Sat, 12 Dec 2026 03:00:39 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDLe-00000002LyG-3zSJ;
	Sat, 12 Dec 2026 03:00:36 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a8ca15d;
	Sat, 12 Dec 2026 11:00:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/rockchip: vop2: register the IRQ after the CRTCs exist
Date: Sat, 12 Dec 2026 11:00:29 +0800
Message-ID: <20261212030030.2797084-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26831ec6a03a1kunm36efcd5efe35d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT09MVkJNHR8YSk4dSh1CGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HoZ4rr1ZJV/FXAGvv6L0UqmbI+TWxPYmXjHclSSjURRXD3aERNGHv+0bLyymI1x18NjHMN3H037WuyHpMT5WeGeQxswwb1Zq8COk+rJOZSxgbl7E3fXh1LplLGU3xM8zxKRkVcVjV6lJH5yZOF77f3KhqT9sGguO1jJbJuAfJ3Y=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=q0XnrYnz+sbcvpx5ajuxGjaK8JpZ8WlrePiCSL9lK7k=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_190035_354213_F5C04B99 
X-CRM114-Status: GOOD (  21.36  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vop2_bind() requests the IRQ before vop2_create_crtcs() has made the data
vop2_isr() consumes valid. devm_request_irq() at
drivers/gpu/drm/rockchip/rockchip_drm_vop2.c:2900 passes IRQF_SHARED, so
the handler is on the interrupt line as soon as the call returns, and
that line is also used by the IOMMU. The fields the handler reads are
still zero at that point: vp->id (:2525), vp->dsp_hold_completion (:2645)
and vp->crtc.dev, set inside drm_crtc_init_with_planes() (:2629), are all
written by vop2_create_crtcs() at :2904.

The handler's only guard is
if (!pm_runtime_get_if_in_use(vop2->dev)) at :2386. pm_runtime_enable()
runs at :2947, so inside this window disable_depth is 1 and
pm_runtime_get_if_in_use() returns -EINVAL. !(-EINVAL) is false, the
guard does not return, and the handler runs on with the uninitialised
data: when the status word has VP_INT_DSP_HOLD_VALID set it calls
complete() on the zeroed vp->dsp_hold_completion, which follows
wait.task_list.next == NULL and reads NULL - 8; when it has
VP_INT_FS_FIELD set it dereferences the NULL crtc->dev. Both happen in
interrupt context. With neither bit set the handler still drops a
runtime-PM reference it never took (pm_runtime_put() at :2441), which
underflows the usage count. From a KASAN test kernel, with the driver
built from the unmodified source as a module:

 BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
 Read of size 8 at addr fffffffffffffff8 by task repro/84
 Call Trace:
  <IRQ>
  complete+0x5f/0xe0
  vop2_isr+0x4c7/0x520 [b155_vop2]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  </IRQ>

Register the handler after vop2_create_crtcs() has run, and make both
pm_runtime_get_if_in_use() callers (:2336 in rk3576_vp_isr(), :2386)
treat a negative return like the disabled state they test for, so a
handler that does run in the window returns IRQ_NONE. A failed
devm_request_irq() now goes to err_crtcs, which vop2_destroy_crtcs()
already provides, so the CRTCs are torn down before the component
devres group is released.

Fixes: 604be85547ce ("drm/rockchip: Add VOP2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

Tested on 7.4-rc6 (292ac9b693fa, KASAN and lockdep) with the driver built
from the unmodified source as an out-of-tree module, bound to a stub
platform device whose register window is reserved RAM.  A kretprobe on
devm_request_threaded_irq() held the probe thread for 2.5 s while the
stub's timer raised the shared interrupt every 100 ms and the fake
VP_INT_STATUS word was 0x60; the unmodified module reported
"BUG: KASAN: out-of-bounds in complete+0x5f" with vop2_isr()+0x4c7 on
the stack in 4 of 4 runs, each ending in a panic in interrupt context.
Without the kretprobe the window runs from devm_request_irq() returning
at :2900 to the per-port init_completion() at :2645 near the end of
vop2_create_crtcs(): vp->id is set at :2525, devm_clk_get() runs at
:2529, the OF graph is walked at :2534 and :2541, the planes are
initialised at :2574 and :2615, and drm_crtc_init_with_planes() at
:2629 sets crtc->dev.  That covers most of vop2_create_crtcs().  Whether
an IOMMU interrupt arrives anywhere in that interval on real hardware
has not been measured.
With this patch applied the same test bound the driver with no report in
1 of 1 run. checkpatch --strict is clean, and the patch applies to
master b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index bfb384142568..38fe14490922 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -2333,7 +2333,7 @@ static irqreturn_t rk3576_vp_isr(int irq, void *data)
 	uint32_t irqs;
 	int ret = IRQ_NONE;
 
-	if (!pm_runtime_get_if_in_use(vop2->dev))
+	if (pm_runtime_get_if_in_use(vop2->dev) <= 0)
 		return IRQ_NONE;
 
 	irqs = vop2_readl(vop2, RK3568_VP_INT_STATUS(vp->id));
@@ -2383,7 +2383,7 @@ static irqreturn_t vop2_isr(int irq, void *data)
 	 * The irq is shared with the iommu. If the runtime-pm state of the
 	 * vop2-device is disabled the irq has to be targeted at the iommu.
 	 */
-	if (!pm_runtime_get_if_in_use(vop2->dev))
+	if (pm_runtime_get_if_in_use(vop2->dev) <= 0)
 		return IRQ_NONE;
 
 	if (vop2->version < VOP_VERSION_RK3576) {
@@ -2897,13 +2897,13 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 	mutex_init(&vop2->vop2_lock);
 	mutex_init(&vop2->ovl_lock);
 
-	ret = devm_request_irq(dev, vop2->irq, vop2_isr, IRQF_SHARED, dev_name(dev), vop2);
+	ret = vop2_create_crtcs(vop2);
 	if (ret)
 		return ret;
 
-	ret = vop2_create_crtcs(vop2);
+	ret = devm_request_irq(dev, vop2->irq, vop2_isr, IRQF_SHARED, dev_name(dev), vop2);
 	if (ret)
-		return ret;
+		goto err_crtcs;
 
 	if (vop2->version >= VOP_VERSION_RK3576) {
 		struct drm_crtc *crtc;
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
