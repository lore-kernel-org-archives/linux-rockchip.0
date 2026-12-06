Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B64606A322
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 02:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rq3HvDSs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=OqbsQhMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jyCkQE73QdxfKFyZFCP2jzQC01jgUpIPX9eX53zcgOM=; b=rq3HvDSsFJ1ku5X7EK8xiCAlW1
	TsmAbGKpi7qcfmigbIPstHATdxVNeAo3EIv1fMVeHGQS1Tiw+wa1GENLIQ+dtx+RznXKIzH7yoZqk
	b3sWx2JejluOgbVqe2BxAvH3ttgv25NGHpoXUujFZ0aP3g8N5/IJkRFwiaAvjYkgbCa0jbPz23ZjB
	TQWwSt19+QuIe4PXFQMWG2oWUwgtWxwjFMLeP+LQq8FdBXV1lp36lgOsCSwAtXGX9I+FkC/O0d3mM
	LgMx3EA6TBRiLa3lhVsfFkwbfTW4SSkafyoWEkft9cbQtdFaqrRsUvbQzDRT2N+IDPh7Q20jWNbpF
	ZDQYL75A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2OU-000000039Sf-46VR;
	Sun, 06 Dec 2026 02:54:30 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2OR-000000039Rf-1oNp
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 02:54:29 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f03f3631b2so14351465ad.2
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 18:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796525666; x=1797130466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
        b=OqbsQhMhYxhjYwbrFSYAo028ykSbRdViJ5rZGkSBub3sNFgkZdOlfl0w4Liy8jqeh9
         LUKJ0xlRP2qvQUaxRrxtP2LaLNb/EN+XPxGlc0Oyvxc03SgJUUKVrn5ZfDGzeDoGF15P
         uZ55rEDwPvJDGcF/0zlAPOI0M8kASRqZPGNQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525666; x=1797130466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
        b=VNo+g6egI47Mb5aCFZEdhOWpVzWkE2ZAmzfaWT8AtkouCV5K3FDJ5guEClgq13wjuZ
         Z2zBvnPALhwx/+IK+0xBlLPiUnrPEoU7iwnTkwMjO1o3vhGZTXXFGFjazXaaqbBdVJDV
         Y9qQtAaJ/zi8J8zidNji9EQqKGkIynAibNBI5CmQh1C5PScfR6w1FumgWzWGckI253ic
         2iro0uVMMqZKlorffa4lXQDJnSfqy5hJksmrmqsxXShZaG3kUI4+5Do5jvYHYD3OfSrv
         ea1SSpHqoSOqloYU35p/QGADaQLp+UuyVSQfO6Yh+jri1SiHlSiF2Wn4alwfHD2Cs9HA
         ZCDQ==
X-Forwarded-Encrypted: i=1; AL+hErEdXgWswCM4oRCIAVbnUukWbEDtxykRsb6CRCy946aOK0MnWfKk4j+tJavTa4eu/SRA8FTOgkwWgxXmtXpjpg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhOrQSVG6yXHtot4PNkvimUN33jRfX3PEBZOzqobvCBPtqhAJ6
	KTYrzLMulvaiN3ALzqY1GfhBnFjngJzCsrqy/EFh1KsES+SDIcu8GGcemyIJRzkULKR/aQmrLPC
	akKq2Buw=
X-Gm-Gg: AZFdTZdCQJL9ZOL8ngyFXDQaD0Pg5dcgrpYkQ1N5rfcrSBZhDireyhzvE3bwUrx+c5F
	ElswPuipG9oG0RTrfeeTvm/3D6RqPoUblNfhmr8igDVTG0G0JStpoX+7KB+/hvmjil6qTW+ca6E
	Q3UsJN4VsU2nlaCfh+8HfagCWxHX3UsmBUqyb7O+xqjHOFWfkEoXdDvvmA4azjg2xkskeXPEeSv
	AHRE08C4uOiYRvmEtKJCBucvst0Ygkbl66pzKyJL0v/XtZySU6Vde27yuV8ER6y/ajUiTQzG/6K
	v3czXWYIRdilscNFTNd815ukxIGx2KxthxUjHSqp5uJ8zMOgSa8vcqXtmdlHqPaKLsRvTBwGauX
	Om7iXEMrsugaQtnnEO+rlpwSkVOMrhZmAjKb/wI12IVELD3nXMw9n329h+Ou/mw0y51m54Rjn6R
	B3ajx4c8/8p9kcfLKVycM9s1CJNN9ZUydOzAEfkwwe5MNquYFDk4jHOuLrvFiP7qZp7YhfNNtx3
	p4XFkPl0OiiLCW9IC+AcPbxWNh2pD/r6zvB04ciO+WYTaa0HGhOE3ijcP9xWUGP3KwT2/Td4WVG
	hfDC6mapWhbebEmnnGmuAMILl+wKg3kkIMJm38QD94vo0EiBBKfLLh1ZYAJsicekfbBxRQK5axJ
	UWfqYOl87zK8J+g==
X-Received: by 2002:a17:903:2284:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f1ba13415dmr62046635ad.40.1796525666083;
        Sat, 05 Dec 2026 18:54:26 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm31832785ad.47.2026.12.05.18.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:54:25 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Sun,  6 Dec 2026 11:54:07 +0900
Message-ID: <20261206025407.560876-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_185427_508995_1FCCD6E2 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rocket_probe() increments rdev->num_cores before rocket_core_init() has
called drm_sched_init() for that core, and the DRM device is registered
when the first core probes. An open() during the probe of a later core
therefore passes an uninitialized scheduler to drm_sched_entity_init().
That is accepted today, but [1] is going to reject it with -EINVAL.

rocket_job_open() also reads num_cores separately for allocating the
scheduler list, for filling it and for passing it on, while a probe can
change it in between.

Count the core once rocket_core_init() has succeeded and read num_cores
once in rocket_job_open(). A file that is opened while cores are still
probing only gets the cores that are ready at that time.

Link: https://lore.kernel.org/r/20261203140128.6813-7-tvrtko.ursulin@igalia.com [1]
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_drv.c | 14 +++++++++-----
 drivers/accel/rocket/rocket_job.c | 10 ++++++----
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 5d7805c41dc3..9252bf51ba34 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -181,19 +181,23 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = core;
 
-	rdev->num_cores++;
-
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 		}
+
+		return ret;
 	}
 
-	return ret;
+	/*
+	 * The DRM device is already registered: count the core only now that
+	 * it can run jobs.
+	 */
+	smp_store_release(&rdev->num_cores, core + 1);
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 9dc3c1814ceb..c9aca3fcd2f0 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -533,21 +533,23 @@ void rocket_job_fini(struct rocket_core *core)
 int rocket_job_open(struct rocket_file_priv *rocket_priv)
 {
 	struct rocket_device *rdev = rocket_priv->rdev;
-	struct drm_gpu_scheduler **scheds = kmalloc_objs(*scheds,
-							 rdev->num_cores);
+	/* Cores can still be probing, list the ones that are ready. */
+	unsigned int num_cores = smp_load_acquire(&rdev->num_cores);
+	struct drm_gpu_scheduler **scheds;
 	unsigned int core;
 	int ret;
 
+	scheds = kmalloc_objs(*scheds, num_cores);
 	if (!scheds)
 		return -ENOMEM;
 
-	for (core = 0; core < rdev->num_cores; core++)
+	for (core = 0; core < num_cores; core++)
 		scheds[core] = &rdev->cores[core].sched;
 
 	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
 				    DRM_SCHED_PRIORITY_NORMAL,
 				    scheds,
-				    rdev->num_cores, NULL);
+				    num_cores, NULL);
 	if (ret)
 		kfree(scheds);
 	else
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
