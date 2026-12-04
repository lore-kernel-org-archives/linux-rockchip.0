Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CA7606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 03:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LdzPJ8fW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Uf9stMtv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kb3M7TYZQAwreGQl0855M/E3DEvJjS5Skg5gEdshHWU=; b=LdzPJ8fWeeHmIeERuSP9ZCyyqG
	D26KVgqRgyoOsbBluFOCUkgEAQDzd6i/EsWAn3QmreUwoxaRriS///JpeDL9B0DV39SjHI2D+sbKP
	peUbEP7JWbb4PiRsg6maVDw2gRvts9nnO5wjOaJpm/+xAgAQp/nicWYqkclpJLBRYs4PCZLDVaSF4
	KFp8+C/YAKqksD23LzjENzXE0Vv2TEmB15n+E+/GpTtajD8HSr98on6+uwZ96bhkDPnoojZ2Atqqg
	TioeMh/zPSVmyEF1dCEL5IgOX4aUXkxHtYDlz1CdPPhSHH4RNcwYzdUJKAGsz+GVGjSINH6sqX/kG
	CtIndHOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJZv-0000000GT5G-13Jd;
	Fri, 04 Dec 2026 03:03:19 +0000
Received: from mail-m82213631.xmail.ntesmail.com ([8.221.36.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJZi-0000000GT1Z-3dVM
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 03:03:17 +0000
Received: from xf.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 570ed87a0;
	Fri, 4 Dec 2026 11:02:52 +0800 (GMT+08:00)
From: Finley Xiao <finley.xiao@rock-chips.com>
To: finley.xiao@rock-chips.com
Cc: cw00.choi@samsung.com,
	heiko@sntech.de,
	huangtao@rock-chips.com,
	kant@allwinnertech.com,
	kyungmin.park@samsung.com,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	myungjoo.ham@samsung.com,
	stable@vger.kernel.org,
	tony.xie@rock-chips.com
Subject: [PATCH v4] PM / devfreq: governor_userspace: Guard against NULL governor_data during switch
Date: Fri,  4 Dec 2026 11:02:50 +0800
Message-ID: <20261204030250.344848-1-finley.xiao@rock-chips.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261116014901.896762-1-finley.xiao@rock-chips.com>
References: <20261116014901.896762-1-finley.xiao@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa23f0131a203a8kunm468e1e7762288
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRkZVk9DT00ZGU9MSE5LS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Uf9stMtvCVGQOz9bybO5VZq7El7Xg/SzGKo2r6zKRW4yfeYc+C0OZl5oCr/XMz1Ronr/ZIOZU+9e4Na5vU1GpKDJRbPMd54GqQZ+n+7PmQrB1gfQbAcVQLnNfyTc474Ko/zbdjvIHhbu0Yfncue5FlAxocBlNjpCn2zGEmfhLYQ=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Kk3EDpkFYXxMplTQfpif+nUVw/rHycpFbTmhwChvUK8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_190309_139362_937B2693 
X-CRM114-Status: GOOD (  14.15  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The userspace governor is the only one that uses devfreq->governor_data,
allocated in its DEVFREQ_GOV_START handler (userspace_init()) and freed
in its DEVFREQ_GOV_STOP handler (userspace_exit()).

When switching governors via sysfs (governor_store in devfreq.c), the
sequence is:

STOP(old) -> df->governor = userspace -> START(userspace) -> userspace_init

Between the df->governor assignment and userspace_init() completing,
governor_data is still NULL (the previous governor never touched it,
and the core does not clear or pre-allocate it). During that window,
asynchronous paths that call update_devfreq() outside of the driver's
control -- the OPP notifier (devfreq_notifier_call()) and the pm_qos
notifier (qos_notifier_call()) -- take df->lock and call
update_devfreq(), which ends up in devfreq_userspace_func(), that
dereferences governor_data without a NULL check, causing:

  Unable to handle kernel access to user memory outside uaccess routines
  pc : devfreq_userspace_func+0xc/0x28
  lr : devfreq_update_target+0x58/0x158

Add a NULL check in devfreq_userspace_func() and fall back to
previous_freq, which is the same behaviour as the existing "no user
frequency specified yet" branch. This closes the race for all callers
since every path ultimately goes through get_target_freq.

Additionally, take devfreq->lock around every place where governor_data
is written or freed in userspace_init() and userspace_exit(), including
the error path that drops the data when sysfs_create_group() fails.
Without it, a concurrent OPP/pm_qos notifier running under devfreq->lock
could race with the setup/teardown of governor_data and read
governor_data after it is freed but before it is set to NULL,
constituting a use-after-free. Note that all DEVFREQ_GOV_START callers
invoke the handler without holding devfreq->lock, so taking the lock in
userspace_init() is safe.

Fixes: 5fdded844892 ("PM/devfreq: governor: Add a private governor_data for governor")
Cc: stable@vger.kernel.org # 5.10+
Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>

Link: https://lore.kernel.org/linux-pm/20260723080806.1451-1-finley.xiao@rock-chips.com/
---
Changes in v4:
- Rebased on top of devfreq-next, which contains commit 444612ce70e4
  ("PM / devfreq: userspace: Fix memory leak in userspace_init()") that
  rewrote userspace_init().
- Also protect the sysfs_create_group() error path in userspace_init()
  with devfreq->lock.

Changes in v3:
- Also take devfreq->lock around the governor_data assignment in
  userspace_init()

Changes in v2:
- Add Fixes: tag and Cc: stable@vger.kernel.org

 drivers/devfreq/governor_userspace.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/devfreq/governor_userspace.c b/drivers/devfreq/governor_userspace.c
index 8211aadb81f0..4ca3b28a4b26 100644
--- a/drivers/devfreq/governor_userspace.c
+++ b/drivers/devfreq/governor_userspace.c
@@ -24,7 +24,7 @@ static int devfreq_userspace_func(struct devfreq *df, unsigned long *freq)
 {
 	struct userspace_data *data = df->governor_data;
 
-	if (data->valid)
+	if (data && data->valid)
 		*freq = data->user_frequency;
 	else
 		*freq = df->previous_freq; /* No user freq specified yet */
@@ -93,12 +93,16 @@ static int userspace_init(struct devfreq *devfreq)
 		return -ENOMEM;
 
 	data->valid = false;
+	mutex_lock(&devfreq->lock);
 	devfreq->governor_data = data;
+	mutex_unlock(&devfreq->lock);
 
 	err = sysfs_create_group(&devfreq->dev.kobj, &dev_attr_group);
 	if (err) {
+		mutex_lock(&devfreq->lock);
 		kfree(data);
 		devfreq->governor_data = NULL;
+		mutex_unlock(&devfreq->lock);
 	}
 
 	return err;
@@ -113,8 +117,10 @@ static void userspace_exit(struct devfreq *devfreq)
 	if (devfreq->dev.kobj.sd)
 		sysfs_remove_group(&devfreq->dev.kobj, &dev_attr_group);
 
+	mutex_lock(&devfreq->lock);
 	kfree(devfreq->governor_data);
 	devfreq->governor_data = NULL;
+	mutex_unlock(&devfreq->lock);
 }
 
 static int devfreq_userspace_handler(struct devfreq *devfreq,
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
