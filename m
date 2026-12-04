Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66235606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m3pUboBj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuyKQ1Mg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J4qJsYTJBquNIOV88FrLLfjQIMIfVmLeoHEFJjFEjho=; b=m3pUboBj/6H2soW8R9nuWa9lyE
	qmio760WRtHZpVCHKKgeh0lhypPy3+UFUAfvRaOXx7yA5AndhEIs1IbXp2Ze0e1Gwo2S7QeWnXRob
	LmIUhJbw+aWK02QOiv80IdF+wHxx0zdkcuIqFiCiRqo0jJ+41niSCtczQ6T1Ca1woPn1XftXDqTrv
	xPo4BRwVevnfhD4bURwhxsgUxcpZ/TDZcgyVLUVkauIWgoYLcEcgsn8zusPI+LcEHwk8tjb59G9IX
	kNcUcv6q0wQcBzSlW+xNAnWerExTrXHtk5S3WklXndduVGrIMJlSZWHmOX9zioeDiRsd7YUhNJtJ+
	VzpQ0J9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMtC-0000000GodW-3apT;
	Fri, 04 Dec 2026 06:35:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMss-0000000GoXO-379W
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:35:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1AED26248A;
	Fri,  4 Dec 2026 06:35:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366105;
	b=aDtfSVK4ydqULrtGTbLiig/jzarNrAAAijhveZn1hz/gU3n4bJol4/9KKxG3xtLjRZ3h
	 1WVtj/KqBzReMhF1GF9iQxH3Go/YuBMJygcV4BIq3wsQzGGXuWwW2hs/5HHa503IR+C/s
	 BqCv2Quzoz+pzkCzs+ity+zFS28tJbYR8wG9Uk0l8eIXY1LlgN3dBt6wMAe22pM3fOorp
	 LB8EQkBt4QsFK4C9RkDuDiIGecmz67bnoASHdt9bflV25DwXqz2CyvfuZBwM5IBDY/KLH
	 pUvhZkQAS46ThXPey44WbwwVyFi++AXobu/XUz0NHTfJegPRAJLDuoy03yLkLil8o8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mkgchy8nxYJ5ZJUPCKipEP5CHel76XuRtYN8zxJEQ0Y=;
	b=NHtZU365gAAK84uraw3sRl0OOS0cHbO5wailZQs5uW03eGFHn3KIojKFGhD0vKoWXrFO
	 mpXT/5l7g7tMpSeeBRlfJPN/eLZWq4lvZhFLRqTaMjyktKJy3LmnQYbO2xS7+pLvc9FPR
	 G9IQZ2izHThtwf1zd4ZJhi8+gxCeX2/Cge4CMwWdHVO96s6OHfLxsJ9smLtDP33uvpadT
	 SkvUQ+edWYJ1sgYBHLLXsEXFi183dqvZ3gc6Jg9noG4MY++dQzD/+OiifKCHFyZGHzbSJ
	 w3vLFB33UJ1U8oNkn+1DzqK6ZYTKU4XxU/zjfPsS8P9dR2ir+GP53EnDw8ibmzS4+oA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AA531F000C2;
	Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366105;
	bh=mkgchy8nxYJ5ZJUPCKipEP5CHel76XuRtYN8zxJEQ0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TuyKQ1Mgt03wVeFw3j3hwnGYkuSLkqqzEuDTQl47z98kUKYPl1wUKlcoU2roOcyv3
	 cz2Pj7g6KBwqfu1eUzQS2A0kQaZvVHJl2l1F3rK2HyK1SNNYak36XYKgCa2lp06Zik
	 kIRAgc/e5ZpaMpjw1PYSqq1gIyWOlIIeamAZSCAIv7BVRIa6QD4qLrXDLavf4DqGkE
	 pz4VqXCFmCDby1quUL7y7jTmg4NS3goTttMZUGVPAxssL90B0Wtk0KvEX9JPNTWS4J
	 lUkZVv9zNFzMnimYZbQ+kqqmx7L4LBCzWqXzqmUznxEyxNg2kCoj2nXD51R8YmX12M
	 Za4EWsmpKt9yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F5704D969;
	Fri,  4 Dec 2026 06:35:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:35:04 +0000
Subject: [PATCH v2 1/4] accel/rocket: Wait for in-flight jobs before
 releasing the file's BOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-rocket-fixes-v2-1-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
In-Reply-To: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366104; l=4244;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=lKKlWIKLclIq4gYcMwiG/6R6DHfnb2Z9/TmHv3N2/PM=;
 b=oSgNpKUal+eKrXHvdAn9/Uwgu75cRq0RpgGvpUBvz6LVezgBDDiYmlF5puhF+r7m9mgZiNkP3
 VwloLLqio2fCjwNibCNSKW3NvIRH5BcccFEyO+VuNWyQsp433kGHBmt
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

drm_release() drops the GEM handles before calling postclose, where the
scheduler entity is torn down. Jobs already on the NPU can use any BO of
the file by address, not only the ones they list, so a killed process
gets its BOs unmapped under a running job. The job then times out.

Tear the entity down from the release fop instead, and wait for the
file's last job to finish there.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 24 ++++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h |  2 ++
 drivers/accel/rocket/rocket_job.c | 14 ++++++++++++--
 3 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..e45b3c22b31e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -3,6 +3,7 @@
 
 #include <drm/drm_accel.h>
 #include <drm/drm_drv.h>
+#include <drm/drm_file.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
 #include <drm/rocket_accel.h>
@@ -122,7 +123,6 @@ rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
 
-	rocket_job_close(rocket_priv);
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
@@ -138,7 +138,27 @@ static const struct drm_ioctl_desc rocket_drm_driver_ioctls[] = {
 	ROCKET_IOCTL(FINI_BO, fini_bo),
 };
 
-DEFINE_DRM_ACCEL_FOPS(rocket_accel_driver_fops);
+static int rocket_release(struct inode *inode, struct file *filp)
+{
+	struct drm_file *file = filp->private_data;
+
+	rocket_job_close(file->driver_priv);
+
+	return drm_release(inode, filp);
+}
+
+static const struct file_operations rocket_accel_driver_fops = {
+	.owner		= THIS_MODULE,
+	.open		= accel_open,
+	.release	= rocket_release,
+	.unlocked_ioctl	= drm_ioctl,
+	.compat_ioctl	= drm_compat_ioctl,
+	.poll		= drm_poll,
+	.read		= drm_read,
+	.llseek		= noop_llseek,
+	.mmap		= drm_gem_mmap,
+	.fop_flags	= FOP_UNSIGNED_OFFSET,
+};
 
 /*
  * Rocket driver version:
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececffc4..f7a77ea98467 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -26,6 +26,8 @@ struct rocket_file_priv {
 
 	struct drm_gpu_scheduler **scheds;
 	struct drm_sched_entity sched_entity;
+
+	struct dma_fence *last_job_fence;
 };
 
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a39e3..32926afb0144 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -210,7 +210,8 @@ static void rocket_attach_object_fences(struct drm_gem_object **bos,
 		dma_resv_add_fence(bos[i]->resv, fence, usage);
 }
 
-static int rocket_job_push(struct rocket_job *job)
+static int rocket_job_push(struct rocket_file_priv *file_priv,
+			   struct rocket_job *job)
 {
 	struct rocket_device *rdev = job->rdev;
 	struct drm_gem_object **bos;
@@ -246,6 +247,9 @@ static int rocket_job_push(struct rocket_job *job)
 
 		kref_get(&job->refcount); /* put by scheduler job completion */
 
+		dma_fence_put(file_priv->last_job_fence);
+		file_priv->last_job_fence = dma_fence_get(job->inference_done_fence);
+
 		drm_sched_entity_push_job(&job->base);
 	}
 
@@ -585,6 +589,12 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
 	drm_sched_entity_destroy(entity);
+
+	if (rocket_priv->last_job_fence) {
+		dma_fence_wait(rocket_priv->last_job_fence, false);
+		dma_fence_put(rocket_priv->last_job_fence);
+	}
+
 	kfree(rocket_priv->scheds);
 }
 
@@ -641,7 +651,7 @@ static int rocket_ioctl_submit_job(struct drm_device *dev, struct drm_file *file
 
 	rjob->out_bo_count = job->out_bo_handle_count;
 
-	ret = rocket_job_push(rjob);
+	ret = rocket_job_push(file_priv, rjob);
 	if (ret)
 		goto out_cleanup_job;
 

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
