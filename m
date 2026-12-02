Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D34606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2H03Hga/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=a2gBGBY9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmO+W5l2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+jzTJXKOGYNCWXsN7MS6oa8DTIHheYRZAuo7GkSeb1E=; b=2H03Hga/QqM7xxv98m9irHZFZM
	7s12InPAzqPG1/cvwiA7dPnQxejU30sWUoGM9A5xxk1Io8F9slMr6FKxzT+YRgOaE+xRtBQXZ8d5Y
	WbZoTDAONbbyPrJySQdGndwJ+L/fqjNvkIspSzYhCZ75fAAkqb82O3FUUA5p44zgq3Lz2KS+1M+b2
	qPoIu+MGIUmXCYVNa4zCcpRYBrYXf9uzqxUYp042nZQrdu6iJOh2PDkxWiIQ9GRlVi0/21YLd8Tn+
	IZINveJFuPQZWKo2gl+wHxCxWnxvKXdwNQXX5/m+GXu91ZBR/epHAbgFi82AYEQkt+8q6Y+vYcfMz
	T/IK+MiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhEK-0000000B0JJ-3YQe;
	Wed, 02 Dec 2026 10:06:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhEJ-0000000B0IJ-2LY8
	for linux-rockchip@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:06:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=EGaUGIQWfSxdb/iq2gDczo2OdcKoUY5B8pF9AVAoKjs=; b=a2gBGBY9GTf1N/+Yz2asr2eQ1/
	prJ7qniHQZCwYNxP8NOsUdhlundE8NXzy+PaRaev9tMEsbFyR/g8uc1UcYANYmaDJPvQfn19F4nIB
	nToozLiKy908XzwiEZ01tAaHWHcvqFOW2TW8Tfky3xypOjBvou2hYSRRmYTF/ZWHIs13r7MtsBC0d
	FORCjLTtYpcoK10yfBKbWDoP5WHoGMjklh12QqD1MhpsOxy/PwvcZKt9jMyAqdX3nw4cnUPtgg5Kt
	FvWmxz6rxyKCKaLnyXe6yeHdNWcl9eYNm+Qgriq/V3yTKJoInbHb/y9sryma9H1u09mXmpUwNfWuB
	Dekkqciw==;
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhE3-0000000C83c-3LkM
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 10:06:14 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ccca948203aso8881880a12.3
        for <linux-rockchip@lists.infradead.org>; Wed, 02 Dec 2026 02:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205969; x=1796810769; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EGaUGIQWfSxdb/iq2gDczo2OdcKoUY5B8pF9AVAoKjs=;
        b=LmO+W5l2Wioj4pSpqsZKhFfCpBqga7Upa8OPeBeIEIULbRcGmwOFmYTAgPRfPUfJqK
         BnI7McrLrfssOW88bLGpBp8gANC+9FtWAL0BDY4EXFywf+tLFih2Aj29cCTdSZm8dCf+
         oxlYXq1XZZr9Ph9ccNewMV5w+2EyszHA7T7/XcSfreNvN/KWmMGZQZKudIwwf6D9r0m4
         CmmZ3VWHintRU3TBwEM8Eof/RUfdYDJf/3XamuWgHHtyaA4qKMbVF53PGEdQg8qq7Teg
         8y6dGZLAoo4FreodjZReE7YhMYlL3EHa/5NJE9TX86Ms7KL4Ifvn1iR8MrGXS5KsCvIB
         SZvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205969; x=1796810769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGaUGIQWfSxdb/iq2gDczo2OdcKoUY5B8pF9AVAoKjs=;
        b=Vh3WAPewBdxRFBmXQ3KT51fM4BJh6ir3SIqP9ithNGkkY3a1d6X7Y69B7uHkaLDgfu
         kPPSaGuQSoGnYD+40zZfnT4gNlkJ0GYmV3jfESUA/NjLdH3U6bOQFIAhWrR4TWkSd2Ol
         +enAF8yrIwnxrav6QwmNXoSuRhGmgBuu2RVU41cK6dHaAno0plBo6leNk+z4ai3apHXY
         Q1oeHOr5jasLOfWF+h7zBzIg58IRm29yZ7fvyIBTtv5H2u8Xtn0uqmGi6ei573qugnUp
         tZPzW5uGlKG7qSCjcazsfjCb/93sKMYdmr6nXRx59upUHEGeka3I+qSjqXbZUsEDXg/F
         LgNQ==
X-Forwarded-Encrypted: i=1; AL+hErGsluGpcmY3CHOn508B+ZtgNjYv39xmGiyJJOEpgRa7Eayu8ndxtT99zNuYhhwim41tszJNWgHbUcPnRXchZA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/6S822Lf+owD1GkOJBHYl8UO1rh4qzU96fxE5Gm5AKqvTpk55p
	u8i+oXKLKOBTUSseULzCxXTz/GpUUe5OhoMYcAJwm4EqM2yoIGybZZXK
X-Gm-Gg: AZFdTZdqZmYDxtNxP8akOLbwHLbTUIIRtLjNDtqDTuIO1lprAYngCq8yCtzE38oFMTH
	q60BqLsyJyPYqXB4nuIxBF3w3ZJXd6dmESdpmfHcwVrg+fSvR3f4StX630IvxBHQv3TX/nddm6I
	rjeXofsG4z5PcRAP/qlrT0egqb60Wp08rx1M4W//PSzBZwwrNcoQj67Ft6hvdZbWGvekwNuj3Ej
	kvryNM5+4evrF5IwIWv89XmEr+3tLRYHFT9f8otCw0Q1u+Bwr1Bz2DdW7sx2/cWZkDs8GdPcOZ8
	O6YDfOnVLCNARCeY8GaiC+sP0LNHAiHC5JL7/dc6FsCGMQOfKHm3DUNF759F/QuHwnRAwSMllBw
	13+Wc26XseGMFtMFEXZHl+0K/AqOr3LVLUiZyK+h7KJbSqKVsypsIhcNtnmQOXxR+0Ir7YI6Z/Q
	Wy7JkadRGrwB7VqqW/WPCDna/BijTHv4qXfM6UAy+zWzisGwk+sxXjAAweyFUUUOg2W0grAS7h0
	ZV8VYv5QKJl8Gn2jw/q1cw4BelJMbLhEyPJLScfxvSg8E2F1DQ26TYKBemkGm9+eEwE8U8P8vsC
	nFO+Tvd/JulUgy5dBzKrznT8Jg7cfwwFa/lExmA2VtvL4mvjeQ+/rnlDOnxLM0+RKg==
X-Received: by 2002:a17:90b:578b:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b500a3463bmr24679543a91.34.1796205968909;
        Wed, 02 Dec 2026 02:06:08 -0800 (PST)
Received: from gye-System-Product-Name.tail6a86d6.ts.net ([115.88.114.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm61529106a91.9.2026.12.02.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:06:08 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH] accel/rocket: Parallelize independent jobs across cores
Date: Wed,  2 Dec 2026 19:05:55 +0900
Message-ID: <20261202100555.3122236-1-gye976@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100611_983467_32525493 
X-CRM114-Status: GOOD (  29.05  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The jobs of models with independent branches, such as inception, could
run concurrently, but they currently run one after the other on a
single core.

For example, if jobs B1, B2 and B3 each read the output of job P, and
none of them reads the output of another:

        .--> B1
  P ----+--> B2
        '--> B3

  now:                          with this patch:
  core0  [P ][B1][B2][B3]       core0  [P ][B1]
  core1                         core1      [B2]
  core2                         core2      [B3]
         ----------------> t           --------> t

This is because all the jobs of a submission go to a single entity, and
an entity runs on one core at a time.

To fix this:
- Give each file one entity per core, and pick the core when queueing a
  job. Jobs are then only ordered by their BO dependencies. Document
  this in the uAPI.
- Pick, in this order: a core whose last job the job depends on, the
  least recently used idle core, the least recently used core.
- Picking the entity now needs the fences in the dma_resv of the BOs,
  which is shared between submissions and can only be read with its
  lock held. So move drm_sched_job_init(), which takes the entity,
  after the BOs are locked and the core is picked.

On RK3588 with Mesa main, comparing the inference time before and after
this patch (mean of 8 runs of the median of 300 inferences), models with
independent branches got faster. Models without branches also got
slightly faster, as consecutive inferences now take turns on the idle
cores.

  with branches      inception_v1          -11.3%
                     ssd_mobilenet_v2       -6.1%
                     ssdlite_mobiledet      -5.9%
  without branches   mobilenet_v2           -3.5%
                     mobilenet_v1           -1.6%

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Depends on "accel/rocket: publish read fences for input buffers"
(4d8cb7be620e in drm-misc-fixes).

 drivers/accel/rocket/rocket_core.h   |   5 +
 drivers/accel/rocket/rocket_device.h |   3 +
 drivers/accel/rocket/rocket_drv.h    |   5 +-
 drivers/accel/rocket/rocket_job.c    | 174 ++++++++++++++++++++-------
 include/uapi/drm/rocket_accel.h      |   3 +
 5 files changed, 146 insertions(+), 44 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f6d7382854ca9..aaaa844539054 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -55,6 +55,11 @@ struct rocket_core {
 	struct drm_gpu_scheduler sched;
 	u64 fence_context;
 	u64 emit_seqno;
+
+	/* Finished fence of the last job queued on this core, protected by sched_lock. */
+	struct dma_fence *last_fence;
+	/* Value of rocket_device.queued_jobs when @last_fence was queued. */
+	u64 last_queued;
 };
 
 int rocket_core_init(struct rocket_core *core);
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d567010696..319ce62f601b1 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,6 +17,9 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	/* Number of jobs queued so far, protected by sched_lock. */
+	u64 queued_jobs;
+
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 9421e48ec5d84..3bd14542353ad 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -23,8 +23,9 @@ struct rocket_file_priv {
 	struct drm_mm mm;
 	struct mutex mm_lock;
 
-	struct drm_gpu_scheduler **scheds;
-	struct drm_sched_entity sched_entity;
+	/* One entity per core, see rocket_pick_core(). */
+	struct drm_sched_entity *sched_entities;
+	unsigned int num_sched_entities;
 };
 
 struct rocket_iommu_domain *rocket_iommu_domain_get(struct rocket_file_priv *rocket_priv);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d28167208dc4a..7542c148ac2d0 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -210,11 +210,91 @@ static void rocket_attach_object_fences(struct drm_gem_object **bos,
 		dma_resv_add_fence(bos[i]->resv, fence, usage);
 }
 
-static int rocket_job_push(struct rocket_job *job)
+/* Returns true if @job has to wait for @fence because of its BOs. */
+static bool rocket_job_depends_on(struct rocket_job *job, struct dma_fence *fence)
 {
+	struct dma_resv_iter cursor;
+	struct dma_fence *dep;
+	u32 i;
+
+	for (i = 0; i < job->in_bo_count; i++) {
+		dma_resv_for_each_fence(&cursor, job->in_bos[i]->resv,
+					dma_resv_usage_rw(false), dep) {
+			if (dep == fence)
+				return true;
+		}
+	}
+
+	for (i = 0; i < job->out_bo_count; i++) {
+		dma_resv_for_each_fence(&cursor, job->out_bos[i]->resv,
+					dma_resv_usage_rw(true), dep) {
+			if (dep == fence)
+				return true;
+		}
+	}
+
+	return false;
+}
+
+/*
+ * Returns the core to queue @job on, the first of:
+ * 1. a core whose last queued job @job depends on,
+ * 2. the least recently used idle core,
+ * 3. the least recently used core.
+ *
+ * Called with the reservations of the BOs of @job and rdev->sched_lock held.
+ */
+static unsigned int rocket_pick_core(struct rocket_file_priv *file_priv,
+				     struct rocket_job *job)
+{
+	struct rocket_device *rdev = file_priv->rdev;
+	unsigned int i, best = 0;
+	bool found = false;
+
+	/* 1. */
+	for (i = 0; i < file_priv->num_sched_entities; i++) {
+		struct rocket_core *core = &rdev->cores[i];
+
+		if (!core->last_fence || dma_fence_is_signaled(core->last_fence))
+			continue;
+
+		if (rocket_job_depends_on(job, core->last_fence))
+			return i;
+	}
+
+	/* 2. */
+	for (i = 0; i < file_priv->num_sched_entities; i++) {
+		struct rocket_core *core = &rdev->cores[i];
+
+		if (core->last_fence && !dma_fence_is_signaled(core->last_fence))
+			continue;
+
+		if (!found || core->last_queued < rdev->cores[best].last_queued) {
+			best = i;
+			found = true;
+		}
+	}
+
+	if (found)
+		return best;
+
+	/* 3. */
+	for (i = 1; i < file_priv->num_sched_entities; i++) {
+		if (rdev->cores[i].last_queued < rdev->cores[best].last_queued)
+			best = i;
+	}
+
+	return best;
+}
+
+static int rocket_job_push(struct rocket_job *job, struct drm_file *file)
+{
+	struct rocket_file_priv *file_priv = file->driver_priv;
 	struct rocket_device *rdev = job->rdev;
+	struct drm_sched_entity *entity;
 	struct drm_gem_object **bos;
 	struct ww_acquire_ctx acquire_ctx;
+	struct rocket_core *core;
 	int bo_count;
 	int ret = 0;
 
@@ -231,24 +311,35 @@ static int rocket_job_push(struct rocket_job *job)
 	if (ret)
 		goto err;
 
-	ret = rocket_acquire_object_fences(job->in_bos, job->in_bo_count,
-					   &job->base, false);
-	if (ret)
-		goto err_unlock;
-
-	ret = rocket_acquire_object_fences(job->out_bos, job->out_bo_count,
-					   &job->base, true);
-	if (ret)
-		goto err_unlock;
-
 	scoped_guard(mutex, &rdev->sched_lock) {
+		entity = &file_priv->sched_entities[rocket_pick_core(file_priv, job)];
+		ret = drm_sched_job_init(&job->base, entity, 1, NULL, file->client_id);
+		if (ret)
+			goto err_unlock;
+
+		ret = rocket_acquire_object_fences(job->in_bos, job->in_bo_count,
+						   &job->base, false);
+		if (!ret)
+			ret = rocket_acquire_object_fences(job->out_bos, job->out_bo_count,
+							   &job->base, true);
+		if (ret) {
+			drm_sched_job_cleanup(&job->base);
+			goto err_unlock;
+		}
+
 		drm_sched_job_arm(&job->base);
 
 		job->inference_done_fence = dma_fence_get(&job->base.s_fence->finished);
+		core = container_of(job->base.sched, struct rocket_core, sched);
 
 		kref_get(&job->refcount); /* put by scheduler job completion */
 
 		drm_sched_entity_push_job(&job->base);
+
+		/* Record the job as the last one of its core, for rocket_pick_core(). */
+		dma_fence_put(core->last_fence);
+		core->last_fence = dma_fence_get(job->inference_done_fence);
+		core->last_queued = ++rdev->queued_jobs;
 	}
 
 	rocket_attach_object_fences(job->in_bos, job->in_bo_count,
@@ -530,6 +621,9 @@ void rocket_job_fini(struct rocket_core *core)
 {
 	drm_sched_fini(&core->sched);
 
+	dma_fence_put(core->last_fence);
+	core->last_fence = NULL;
+
 	cancel_work_sync(&core->reset.work);
 	destroy_workqueue(core->reset.wq);
 }
@@ -537,35 +631,42 @@ void rocket_job_fini(struct rocket_core *core)
 int rocket_job_open(struct rocket_file_priv *rocket_priv)
 {
 	struct rocket_device *rdev = rocket_priv->rdev;
-	struct drm_gpu_scheduler **scheds = kmalloc_objs(*scheds,
-							 rdev->num_cores);
 	unsigned int core;
 	int ret;
 
-	if (!scheds)
+	rocket_priv->sched_entities = kzalloc_objs(*rocket_priv->sched_entities,
+						   rdev->num_cores);
+	if (!rocket_priv->sched_entities)
 		return -ENOMEM;
 
-	for (core = 0; core < rdev->num_cores; core++)
-		scheds[core] = &rdev->cores[core].sched;
+	for (core = 0; core < rdev->num_cores; core++) {
+		struct drm_gpu_scheduler *sched = &rdev->cores[core].sched;
 
-	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
-				    DRM_SCHED_PRIORITY_NORMAL,
-				    scheds,
-				    rdev->num_cores, NULL);
-	if (ret)
-		kfree(scheds);
-	else
-		rocket_priv->scheds = scheds;
+		ret = drm_sched_entity_init(&rocket_priv->sched_entities[core],
+					    DRM_SCHED_PRIORITY_NORMAL,
+					    &sched, 1, NULL);
+		if (ret)
+			goto err_destroy_entities;
+	}
+
+	rocket_priv->num_sched_entities = rdev->num_cores;
+
+	return 0;
 
+err_destroy_entities:
+	while (core--)
+		drm_sched_entity_destroy(&rocket_priv->sched_entities[core]);
+	kfree(rocket_priv->sched_entities);
 	return ret;
 }
 
 void rocket_job_close(struct rocket_file_priv *rocket_priv)
 {
-	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
+	unsigned int core;
 
-	drm_sched_entity_destroy(entity);
-	kfree(rocket_priv->scheds);
+	for (core = 0; core < rocket_priv->num_sched_entities; core++)
+		drm_sched_entity_destroy(&rocket_priv->sched_entities[core]);
+	kfree(rocket_priv->sched_entities);
 }
 
 int rocket_job_is_idle(struct rocket_core *core)
@@ -602,37 +703,26 @@ static int rocket_ioctl_submit_job(struct drm_device *dev, struct drm_file *file
 	rjob->rdev = rdev;
 	rjob->domain = rocket_iommu_domain_get(file_priv);
 
-	ret = drm_sched_job_init(&rjob->base,
-				 &file_priv->sched_entity,
-				 1, NULL, file->client_id);
-	if (ret)
-		goto out_put_job;
-
 	ret = rocket_copy_tasks(dev, file, job, rjob);
 	if (ret)
-		goto out_cleanup_job;
+		goto out_put_job;
 
 	ret = drm_gem_objects_lookup(file, u64_to_user_ptr(job->in_bo_handles),
 				     job->in_bo_handle_count, &rjob->in_bos);
 	if (ret)
-		goto out_cleanup_job;
+		goto out_put_job;
 
 	rjob->in_bo_count = job->in_bo_handle_count;
 
 	ret = drm_gem_objects_lookup(file, u64_to_user_ptr(job->out_bo_handles),
 				     job->out_bo_handle_count, &rjob->out_bos);
 	if (ret)
-		goto out_cleanup_job;
+		goto out_put_job;
 
 	rjob->out_bo_count = job->out_bo_handle_count;
 
-	ret = rocket_job_push(rjob);
-	if (ret)
-		goto out_cleanup_job;
+	ret = rocket_job_push(rjob, file);
 
-out_cleanup_job:
-	if (ret)
-		drm_sched_job_cleanup(&rjob->base);
 out_put_job:
 	rocket_job_put(rjob);
 
diff --git a/include/uapi/drm/rocket_accel.h b/include/uapi/drm/rocket_accel.h
index d0685e372b792..6c852e3d00aa3 100644
--- a/include/uapi/drm/rocket_accel.h
+++ b/include/uapi/drm/rocket_accel.h
@@ -161,6 +161,9 @@ struct drm_rocket_job {
  * struct drm_rocket_submit - ioctl argument for submitting commands to the NPU.
  *
  * The kernel will schedule the execution of these jobs in dependency order.
+ * Dependencies, including those on jobs of earlier submissions, are only
+ * given by the BOs listed in each struct drm_rocket_job. Jobs that don't
+ * depend on each other may run concurrently on different cores.
  */
 struct drm_rocket_submit {
 	/**

base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
prerequisite-patch-id: 5f2509e3f6505d397b609881d54814a3d7a47bd8
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
