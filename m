Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7047606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 12:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Av3Yu7Wi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VJNoARBS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:Subject:
	Mime-Version:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=RAGuirLTQtkvY1VX4Qo7EvSvZvubjv+Zy4XjP6VgFSU=; b=Av3Yu7WihzErlwGPlGbsEucUke
	0kT4hVvXz0nkf739IIJJAFCbbRmxxySoT8Srde7+A6jejjnf3sErHwaanlj+kniWhW853L3R6XJZq
	C7haa9d9P9trsNEvlNl8pWgRKe1u68jaXxJTfe2JWLjPTzFta58+KyHv12ZG6JOtH8Jgp/SLtziqN
	wXiOKd5ER++xNlflhKj+a0FM3VnfGTP+qR+KIZQEChCE9/69lHTaEFlNoJ/l2nXaY0ePxvqtthQtW
	t/F4kmRhrLcdUiz2nJvuHsXs2/SdqHbsHOozgFJuvZ54G3d51zAlg4uicklvM6auIXuYWslgJgdVD
	+NmlkcNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauGr-00000008wyq-0vwb;
	Tue, 08 Dec 2026 12:26:13 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauGi-00000008wxN-3rft
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 12:26:11 +0000
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029f6909;
	Tue, 8 Dec 2026 20:25:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] drm/bridge: synopsys: dw-hdmi-qp: set up DDC before the
 shared IRQ
Message-Id: <5C81731F-C3C5-4F56-AB41-DE5F51C0F18A@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:25:36 +0800
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 dri-devel@lists.freedesktop.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559dfaba03a1kunm75e8e7f7164973
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUNCVh9IQxkaShgZSUlLQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=VJNoARBSW1njeJAcY2b818Aj1rFldpOwyGNy36K3nh9yO3t4GbMnajBfPzGrjC+8GNd0PBv8l0BoWEwDlbAqxCNyUqaem8P7VFdZbH54apw39cQk3R1LeiFepnCg34T87jPhP+Zc+T4An2zHaLaNxx/Wyo7e8z+2cDP41n1zvCQ=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=4Vqw2Vdc1kw7GYa/LE1z00lQZMcfUDZJS2zaaOU5EpE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_042605_674134_1537C282 
X-CRM114-Status: GOOD (  17.50  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dw_hdmi_qp_i2c_adapter() adds the DDC adapter before it stores the
driver data: devm_i2c_add_adapter() is at
drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c:524 and hdmi->i2c = i2c at
:531 (master 292ac9b693fa).  devm_i2c_add_adapter() registers the
adapter with the i2c core and sysfs before it returns, so a transfer can
reach dw_hdmi_qp_i2c_xfer() while hdmi->i2c is still NULL.  The same
window covers the interrupt path: dw_hdmi_qp_bind() requests
dw_hdmi_qp_main_hardirq() with IRQF_SHARED at :1143 but does not create
the adapter until :1176, and the handler loads hdmi->i2c (:1052) and
stores i2c->stat (:1057) on every interrupt on the shared line.

An i2c transfer in that window runs dw_hdmi_qp_i2c_xfer() with hdmi->i2c
NULL: it loads the pointer (:423) and locks &i2c->lock (:445), a read
through the NULL pointer, and the transfer task dies in the Oops.  Trace
from a v7.3 KASAN test kernel with an unmodified dw_hdmi_qp module built
out of tree; the transfer came from a second CPU while the bind thread
was held for 1.5 s right after i2c_register_adapter() by a kretprobe
test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 00000000000007b0 by task dwqp_trig/79
 CPU: 1 UID: 0 PID: 79 Comm: dwqp_trig Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  dw_hdmi_qp_i2c_xfer+0x1a9/0x9c0 [dw_hdmi_qp]
  __i2c_transfer+0x268/0xcd0
  i2c_transfer+0xcf/0x160
  dwqp_trig_fn+0xf4/0x150 [dwqp_trig]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000007b0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x7b0 is the address of the lock-magic word: &i2c->lock sits at offset
0x758, right after the embedded i2c_adapter (its size is in R12 in the
Oops), and the magic check reads 0x58 bytes into the mutex.  On a kernel
without KASAN the same lock operation faults in __mutex_lock() and the
transfer task is killed by the Oops.

Set hdmi->i2c before the adapter is added and clear it again in the
failure path of devm_i2c_add_adapter().  Create the DDC adapter before
dw_hdmi_qp_bind() requests the shared interrupt, so that neither a
transfer nor the hardirq handler can run against a half-set-up adapter;
the error handling of the moved call is unchanged.

Fixes: 5bd0d8e687bf ("drm/bridge: synopsys: Add DW HDMI QP TX Controller support library")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
dw_hdmi_qp module built out of tree from unmodified v7.3 source (the
test kernel does not build this driver): an i2c transfer to the adapter
from a second CPU while the bind thread was held for 1.5 s right after
i2c_register_adapter() by a kretprobe test module produced the report
above in 3/3 runs.  With this patch applied the same test gave no report
in 1/1 run and the adapter registered normally once the bind continued;
the negative-control module was built from an earlier copy of this patch
whose only difference is two explanatory comments.  checkpatch --strict
is clean.  The bind order is the same on master 292ac9b693fa, where the
patch applies.

A reproducer is available privately on request.

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index cfd1b18c06e6..8242b8096a7c 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -734,14 +734,16 @@ static struct i2c_adapter
 
 	i2c_set_adapdata(adap, hdmi);
 
+	hdmi->i2c = i2c;
+
 	ret = devm_i2c_add_adapter(hdmi->dev, adap);
 	if (ret) {
 		dev_warn(hdmi->dev, "cannot add %s I2C adapter\n", adap->name);
+		hdmi->i2c = NULL;
 		devm_kfree(hdmi->dev, i2c);
 		return ERR_PTR(ret);
 	}
 
-	hdmi->i2c = i2c;
 	dev_info(hdmi->dev, "registered %s I2C bus driver\n", adap->name);
 
 	return adap;
@@ -1311,6 +1313,11 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct
 	dw_hdmi_qp_init_hw(hdmi);
 
 	hdmi->main_irq = plat_data->main_irq;
+
+	hdmi->bridge.ddc = dw_hdmi_qp_i2c_adapter(hdmi);
+	if (IS_ERR(hdmi->bridge.ddc))
+		return ERR_CAST(hdmi->bridge.ddc);
+
 	ret = devm_request_threaded_irq(dev, plat_data->main_irq,
 					dw_hdmi_qp_main_hardirq, NULL,
 					IRQF_SHARED, dev_name(dev), hdmi);
@@ -1339,10 +1346,6 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct
 	if (plat_data->max_bpc)
 		hdmi->bridge.max_bpc = plat_data->max_bpc;
 
-	hdmi->bridge.ddc = dw_hdmi_qp_i2c_adapter(hdmi);
-	if (IS_ERR(hdmi->bridge.ddc))
-		return ERR_CAST(hdmi->bridge.ddc);
-
 	hdmi->bridge.hdmi_audio_max_i2s_playback_channels = 8;
 	hdmi->bridge.hdmi_audio_dev = dev;
 	hdmi->bridge.hdmi_audio_dai_port = 1;


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
