Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CE2606A33A
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UuT0PfI0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fICaKvPf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vBcu2u6FxX3D7aMvd1EytxqNxwIk6Ip8YVLA0oQFDw8=; b=UuT0PfI0NOXdiSK5ZY0d6niUvQ
	sbWj71+zBM/F0SuK+6wsXwb/nGohMPyOS+8vaob7urVi2E554LHrnp/viXXP/uL4BXx14jx0PwZSu
	xUS0EorMhSGX8hKMu43Pcnx/389hzBFC5gpSHqy+C32KQTOo1+PAXx1uEw88zCaVoaAvuDqELtVGy
	4R2ToxQdA9vQOcnCPTSKc+KjIBlX6Puqsvy1DPUQBsLs1JgY0ZGlXHXR1LmKDZGFAeWx3Iw2LjpA6
	xtfXYWUh7guksDrM9MZX3gfzIDymvILyvq0q7N+SYZqzg0RtPPL8M8VX89miqSDPZiRSMBrDcxmxd
	r1QmhjhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartb-00000008g3I-44Qj;
	Tue, 08 Dec 2026 09:54:03 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartV-00000008fym-1kOa
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 09:53:59 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso3021392f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 01:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723635; x=1797328435; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=fICaKvPfPkeKuOzNt/b9tpVHOSbGky4vLJ3FXuf81e3HKxCDwE9JAZzQ3ezpPBAIaN
         buf127bmknei+fFfTivZGwtfsIluHYArC8hUiZrCrt2Xm/xZRCZJ+hUwhk1RHRudo5CN
         e5u8Zdt95/QFyvep5ghmbhbbPi8v58tvMBvd1M7BVQE7vm4MHSMz3RdCYjsLtrQ6PJ0y
         3bpNLOVjL51UcnN/CPGAjIH8jvkR9L0HUhZOA1R04ytPRE1tAXlSIga3SF1k0zX8UwPO
         eHP9nDeSxOMfvtY/j9Y3uJ/mOVkvGtX19f269EXoLCCqknnQy5TxBZkZlyrHQFYEVF0j
         fiTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723635; x=1797328435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=i8GB7yy+FWZxM8czrQ0EQ62QUnxt1xardGO0NYZ+13L3ET9g6R35Gsl0+NoNBuVo2C
         p5O6NFTZ16+62qwkpBzoMyb4whTVZoWLC0tzj4aRIgUylhT8Om38X7UPalK2JC77bwNV
         NGJlFkDvxj3Yxi0qzga3gA/U7uDyEQfwi5uZLKmXEOwkA1Z/3nOZoulEnd9PWHxoE2+6
         tpu7b9YPVhuCdV+9jgKuki8lhdqYXA0yhkEiT6v3QGvp+o7RiMD97eCVqm8KF8t1Ii4Y
         605cw2irviWzAsJSis12LiSEjqYbVbuoPW3uENpiEJXk6P2rKYPr9O4Wntmt5MVx3l9S
         HkUg==
X-Forwarded-Encrypted: i=1; AL+hErETd9pdmQqAL1wVCp6WWM2C04aA/vI0cr74+cwxGaaTFkniiRRKB4cV/e9turfx1Vz7iZ4iVib4aNg/Tw2ZHQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8i+wMoGYG0acJmOsPjzFIlYRXPIHAxSobpLBquFZHbwaVMq7Ec
	IyPv5Xp1SygDGnYYQJedup+RY7yf0UWkyaqyaqPsnbugw9hJQBjSToc=
X-Gm-Gg: AZFdTZeuQwnun06tBpyTlgnKWMo8ebNQOixVGcLvEDYhadsbxyWo7LfS0/eWNPIEPFY
	qEmeqaQl2YCoDkQx/zVd/qnWXbHV08v3WbdBf0+b+J6iAoC5LgMIY4qOZA+JlB6vYlwn9LPvBE8
	ezjij21zNPedzXw/uKO4G0GJpgkBE7iMbBMZAQJtu5Iy8h+aq49ycvxri2bLtSfgPi2XZaC6C53
	kTeBQmFX1YATCwJf88g8MUbRXVJ1sYtzGzeMKkGpWRCV/4rh4EyNhCFnJqGT85Laq0UbS/jwwVJ
	0HcKSZKSSqvg4f8kjvH/zlhDMLKW7/8X70q8vC+v1is/in9RabGParaYmeC9zk1Qh8oGOIpD37M
	780NK1LHihPra4iJpay9W+XC54GIDXsfNQhWjQrWniIarcMpUrZPqCdYbINFe0FCr35Oywff16w
	5akkS0TS2dAe/D2QhL5UuIl5jK3X0iaCh4XbI5XQkLsw/2Y1IwbGNArtUgs+zF6anDbOiGqAa0T
	O7K+Bmvh/Qf+h9mxaOuvNfFxAy3KF8R89mKgBgrzoaAIatLjmp/Z4x9HtTDWB+Up6whJxRQ6a2m
	GShsCy7zoxlf/forqRkWxeeRjtr9S3OYqVRcL/7e8ospGH0bX94WQw6H2xBlXfm9M2tm5M/sAAQ
	8UkZYEzqJLarCdrKG
X-Received: by 2002:a05:600c:a49:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bbeb8bd8b3mr269927195e9.9.1796723635311;
        Tue, 08 Dec 2026 01:53:55 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:54 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] media: rkvdec: stop V4L2 jobs before the PM and IOMMU teardown
Date: Tue,  8 Dec 2026 10:53:38 +0100
Message-ID: <20261208095342.67877-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015357_499744_83994E6F 
X-CRM114-Status: GOOD (  27.32  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkvdec_remove() tears the whole V4L2 side down in one call, before
runtime PM is disabled and the empty IOMMU domain is freed.

The next patch lets the runtime suspend callback run during remove().
rkvdec_runtime_suspend() looks its state up with dev_get_drvdata(), and
v4l2_device_unregister() clears it: struct rkvdec_dev has v4l2_device
as its first member, so &rkvdec->v4l2_dev and rkvdec are the same
address and the check in v4l2_device_disconnect() matches. The V4L2
device therefore has to be released after the PM teardown.

Moving all of rkvdec_v4l2_cleanup() there would leave /dev/videoN
registered while the empty IOMMU domain is freed, and a job queued in
that window would reach rkvdec_iommu_restore() with a freed domain.

Split the teardown instead. Unregister the media and video devices
first, and release the m2m and V4L2 devices last. The PM calls stay as
they are.

Unregistering stops new ioctls on the video and media nodes, but not
on a request fd that is already open: MEDIA_REQUEST_IOC_QUEUE does not
check that the media device is registered, so a request that already
holds a buffer can still start a job. A job can also be running when
remove() starts, and remove() then frees the m2m device under it, which
has been the case since the driver was added.

So, after unregistering, call v4l2_m2m_suspend(), which stops new jobs
from running and waits for the current one. Nothing in the driver calls
v4l2_m2m_resume(). Once the run op is called, the job ends: the run
op either arms the watchdog, and then the IRQ or the watchdog finishes
the job, or it returns an error, and rkvdec_device_run() finishes the
job itself.

Cancel the watchdog only after that. remove() has cancelled it first
since commit 3228cec23b8b ("media: rkvdec: fix use after free bug in
rkvdec_remove"), and a job still running then was never finished,
because the IRQ handler finishes a job only if it cancels a pending
watchdog.

The finisher wakes the waiter before it returns, so also wait for the
watchdog with cancel_delayed_work_sync() and for the IRQ thread with
disable_irq(), which synchronizes with it. The IRQ number is now kept
in struct rkvdec_dev for that. The IRQ stays disabled for the rest of
remove(), so a late interrupt cannot run rkvdec_iommu_restore() on the
freed empty domain or touch the registers after the PM teardown.

v4l2_m2m_suspend() waits on the context of the running job without
holding a reference to it, and closing that file frees the context.
v4l2_release() calls the driver's release under req_queue_mutex, as
rkvdec supports requests, so hold that mutex across these waits.

This only covers remove() until it drops req_queue_mutex. A job_work
item that the m2m core queues while finishing the last job can still
be pending or running when the m2m device is freed. When the run op
fails, rkvdec_device_run() finishes the job from job_work or from the
caller of a buffer queue ioctl, and nothing waits for the rest of that
call after the wake-up. A file that is closed or still open after
remove() drops the mutex still uses freed memory.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec.c   | 24 +++++++++++++++++--
 .../media/platform/rockchip/rkvdec/rkvdec.h   |  1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..cf5e34f7d7793 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1432,11 +1432,15 @@ static int rkvdec_v4l2_init(struct rkvdec_dev *rkvdec)
 	return ret;
 }
 
-static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
+static void rkvdec_v4l2_unregister(struct rkvdec_dev *rkvdec)
 {
 	media_device_unregister(&rkvdec->mdev);
 	v4l2_m2m_unregister_media_controller(rkvdec->m2m_dev);
 	video_unregister_device(&rkvdec->vdev);
+}
+
+static void rkvdec_v4l2_release(struct rkvdec_dev *rkvdec)
+{
 	media_device_cleanup(&rkvdec->mdev);
 	v4l2_m2m_release(rkvdec->m2m_dev);
 	v4l2_device_unregister(&rkvdec->v4l2_dev);
@@ -1853,6 +1857,7 @@ static int rkvdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	rkvdec->irq = irq;
 
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 					rkvdec_irq_handler, IRQF_ONESHOT,
@@ -1895,14 +1900,29 @@ static void rkvdec_remove(struct platform_device *pdev)
 {
 	struct rkvdec_dev *rkvdec = platform_get_drvdata(pdev);
 
+	rkvdec_v4l2_unregister(rkvdec);
+
+	/*
+	 * An open request fd can still queue a job. Stop the m2m scheduler
+	 * and wait for the running job, which the IRQ or the watchdog ends.
+	 * v4l2_release() frees a context under req_queue_mutex, so holding
+	 * it keeps the context being waited for allocated. The finisher
+	 * wakes the waiter before it returns, so also wait for the watchdog
+	 * and the IRQ thread, and keep the IRQ off for the rest of remove().
+	 */
+	mutex_lock(&rkvdec->mdev.req_queue_mutex);
+	v4l2_m2m_suspend(rkvdec->m2m_dev);
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
+	disable_irq(rkvdec->irq);
+	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	rkvdec_v4l2_cleanup(rkvdec);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index 42f33b12c2301..7797ff1037a10 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -141,6 +141,7 @@ struct rkvdec_dev {
 	void __iomem *cache;
 	struct mutex vdev_lock; /* serializes ioctls */
 	struct delayed_work watchdog_work;
+	int irq;
 	struct gen_pool *sram_pool;
 	struct iommu_domain *iommu_domain;
 	struct iommu_domain *empty_domain;
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
