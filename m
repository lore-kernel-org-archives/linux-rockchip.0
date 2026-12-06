Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FBB606A681
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 07:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wuTbzUJ6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiKM/7Hl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=doSef4NE1aTPoVXXZeGGSjQfVfo5kNeIK/vVGCKlw+4=; b=wuTbzUJ6mpbEQAS47d+/O4rUFF
	ELOzxGjCPmOWH6kNb4AjqUNxwdXC3x7qfdsqWXlYPNOfEnNGPPXzxnIpFuEcBXmRaLin1dGhtlbNg
	GACHEkVbe9AJB1FMu8IZ/e0OEPpglkG6WCag/N+IjzHB8OR4dBXStqqHP6UOz0nCUQiN9Eag6F2Cn
	6g3lz8TKtNIxyMQo1QrcD0WMqgGuT3iflGFpBIWO+2qkLl5zTUyoOfT3PpAyfbTRPVIUXgYtxIDSr
	qyj720CCERxBFy7GnikcM+MfL0SzZUV5YcyIEM0GX3NC48HW1+KS5n/6XULeq0exK09kiq6Rci5tD
	9cZZCqtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Un-00000003MTU-2b8R;
	Sun, 06 Dec 2026 07:17:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Ul-00000003MSb-2Ddb
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 07:17:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42817452CA;
	Sun,  6 Dec 2026 07:17:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541435;
	b=cC3IEE6YiiefsIl97Prz8Zi/G1KeOOhwmkdfgiN+UL56YivcCF7yleQL+pd76HWne8VD
	 KqdLwm9Eav7WatTyW8ztMfX2umtfkJoJDpOft8kfAgRDpBC0L9C3pxa0Cjpi8T7E4Xr32
	 11x7jzpa5HlzWMAhJpMBtbjoM+qEw2zWeQRvdrsHtnG0CZTMFm83BraU+Wv3OeiNuYtfX
	 h/Ohxh7Ut8REF+C8QKcdZVGgzx4kvNHe3gJvMN3iJ2A7Ho2CyNyyARYk5/+/tjdCzNKjP
	 gxcEXguMOw3WQO453unAcbq5+Z4pmRoTUl8gfFenv1WFFmNUJ/qIcs6jTMPIFahq+dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541435;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5nuARzoPpPv8TSNGfPMIfw4sFIMfsDdN0qi4PJ+yULk=;
	b=a/mNWHMl5Eav87JhvzDJdJcSJLz+TkENpatyCZk0aaEhjkuh8dD3MwCA9P21LCfvyV7m
	 qzXLvnc5TfXRLsnGfhp4pB+ZuSGIlxoLN74w3K9VKZTW3W8Z3zDujoOXl3qq/TuRXjzEN
	 WZcv8wnh0Ng+DuYbOY06txW/27FbUVa263P7Lt/EuVOOtQF9lQH0PxRgd3fgWamgYRK+6
	 FQk6emJeRXEjQRnulv8+B/M1xgBy6p8IaVHYID6XLpZ3e6QzUwXZP6MpFHyMqPe3uPPer
	 6DWE1ELAmgkwD6Ui3Jijrq4B3kqOZVchyap2Jp3up9dCDFdsaQL9KYyqphR0/PZKTIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 675C31F00A1A;
	Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541435;
	bh=5nuARzoPpPv8TSNGfPMIfw4sFIMfsDdN0qi4PJ+yULk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CiKM/7HlvDBOxenbqjFHx472/2KXM6dj27AhoK4coEz3qKNVyGgg8mriXYcpReXGw
	 py/JY9XZbEtpUp09huWAyLa1u6rI936YyRbhEJCNzMjc6GlbT5Uu6qHrBhKd12NfUF
	 vP7vF6LF+jUn9376s8uLrz/JhKUYrG9tnLTkLcbTu3Y4uqjk8UxYHfxk/plGYAkXJ2
	 XPIS0VUVXHdeoB/leFchne5dmaXrbBOxlzZUkHyCXRuESOqokdJhAq3zgVjavnhElX
	 aWmIm8h2eKeMV1cD3TK2S8J7Mebw+mWQaT+4LGT2YiZUodzXBV6B4iaNsYI3mf+AKf
	 LvLwgUxF0jnCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FFEC50689;
	Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 07:17:17 +0000
Subject: [PATCH v4 6/7] accel/rocket: Free the jobs left at scheduler
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rocket-fixes-v4-6-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541432; l=1482;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=5kZ4MpAmtvWlprM5EFd3rAXkRjAIDGSJpjNTScCiMeg=;
 b=ctgSfhCS0oDT+m+gmaSCz4Z0/ZiPRRaee4VMsVJ7H5SAgSTKgn0EJlkgookCv76G42icu7iqT
 K1hxhBWowcBAXZ3WbwGJT7rVkFlLkwOWV/nBH6kF3ITNxvhRrjzuTrh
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

drm_sched_fini() frees the jobs still on the pending list only if the
driver has a .cancel_job callback. Rocket has none, so a job pending
when a core is unbound leaks with its BO and VM references.

Add .cancel_job: signal the job's hardware fence with -ECANCELED.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index b44101800f85..53f0751d7a1e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -477,10 +477,21 @@ static void rocket_reset_work(struct work_struct *work)
 	rocket_reset(core, NULL);
 }
 
+static void rocket_job_cancel(struct drm_sched_job *sched_job)
+{
+	struct rocket_job *job = to_rocket_job(sched_job);
+
+	if (job->done_fence && !dma_fence_is_signaled(job->done_fence)) {
+		dma_fence_set_error(job->done_fence, -ECANCELED);
+		dma_fence_signal(job->done_fence);
+	}
+}
+
 static const struct drm_sched_backend_ops rocket_sched_ops = {
 	.run_job = rocket_job_run,
 	.timedout_job = rocket_job_timedout,
-	.free_job = rocket_job_free
+	.free_job = rocket_job_free,
+	.cancel_job = rocket_job_cancel,
 };
 
 static irqreturn_t rocket_job_irq_handler_thread(int irq, void *data)

-- 
2.55.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
