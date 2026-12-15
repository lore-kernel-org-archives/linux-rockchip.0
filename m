Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C86660A3833
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VRLFA16G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMgL5nWO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aCm64PGjU8yZsXwAOvZ49p8SblH11DRCincwBu9QlUU=; b=VRLFA16GbcJi6BaWuSgy1kfqJI
	uKifGgX33/O+s1oSDI5+oezEtV9Uhf8kAyYEep4Q9hjNL0bu7j4qhSheFVVt/3zfrPKCwr+WSod06
	y8g2TmiGPDQ3lRt4gfZ6a2GiWrwBlK3Lg/v3M6NnsDSq+90CuEjb6/l8ZnrtxhQdLoL7RVa8GMrm6
	St5NVHDIPe8fXc7iHXswxBFpDxTxZO875q+M+lFPKPe3pG/gMizFpwEpLVkryzCayR1AwA95ypzoO
	J7nVNSy/PJ7fUDVh7rmyDTpxfOnNe7QoKvP7B+e1e1RICRYNTcHt4vUaMy2FMh/p3SbXPF1wb0WJJ
	OBe7q+Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0f-0000000ACh7-15bY;
	Tue, 15 Dec 2026 10:43:53 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Q-0000000ACQz-0Nno
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:41 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so478847f8f.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=kMgL5nWOHREfG58oSa/8j2IokGd+x+QA2WjhB5U4P20YpOcCAdSQ07s7YJXTswKwkF
         3Uoeja1DJHPczjSgZ4IPmQzXBq3yigmEzYyTR7MsV4tNdHdct5BN/2U3pb9H820JRaSq
         jHBAzZ3Sx/0RkXqcjG8ima+fcihT6rp+Rpt4QjHV5QGbBQfQMxxFd/46pcypxHY2zz6B
         ZI7iq90D3tvhUK9HbK3/AOa/dYYCgMvqNMd0qg9ZZopHDup1ZMerbDyaAtWvxWmx+6SE
         mjvXtsakziFFmvgdvZ84RHLD7po3drVhoxG2sq7eTUpGrUBweAQcbCHPYQux+0Crl41z
         YipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=J1iG1i3+YTM66ROySFE+c3IcmEt15cDS2qzRLRy/Cptdw/CX3os5/Dxb1aDDitMA7x
         TV57AslUaGsMn9jnigDm2EyXI2RnByaTMIx8kjmNLAYZfC5YM9zOqWRb/C+4XjHMSBID
         P20uySavVEOK2UKWGU40efPUSEGQhwgfPwKnQ8jj6ErQ26iGi1H+BJMsGjPE0xgSyidY
         9PofMDaKURStefS5IDetH74csfnuwV0C2MX43+7LTzRbggCdKzWjxhoDikvZeDqMUHXK
         /Tfq7wz9ISCz4T/62vpZXbxN3KH0UGX79+45g2w76uBb9NpGd1BSfbmGi/a4jF19DRNM
         xi+g==
X-Forwarded-Encrypted: i=1; AL+hErEvzrZX/YOIDKkRddutn009HPNKjUcKcZGScvkJxL8XSqMgB8KB7eMOEbC/ntcS3D/n+3xd5jPRjhncig98yQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFfUqAP0C49QV+OzWhWUqwIT8fZN2rp7MKq910taJx4bubmSiQl
	jmlk/jIpSCRO8tDseixhBIMc8y/aiPg4yD48I0n3WEW0lOWnn5sR0R4X
X-Gm-Gg: AZFdTZddWsB2j5HK5jC/i3ksYq483kcoQ0fUsoTk5aXw/sd+mkyk7eF6W6QFMDjjKU9
	wxOXtvEN1t5SFCI3GJ4zIkb+HMRXm2Rs1eSxn0iTEdAAGW13IK7huZqyhsGul4vG0zvjo7fE3I1
	A+yGFbKfc96Fz8N/tcaa/LYGS6R+7DrLicFkpq8yHGbr7z7qCmtiJudWLy7LGwf2trYHGF5mWaZ
	5mrOezFgP452OIOsmtczympcOOJ0f0i49mjCnEbholVYhzBFR2Ck7ExZMawX9DDniId2XdjcNyN
	NPSjSJlrTWiDgmgdtM02tUDYeXpjKQsIK1nTlhSQ0YoTKEhEjmSroT1d0qzDEfrAJ746FNi2JFL
	MLSLG0agORXFr/4TJFWnh0ZW7rKebNrLSY8/HJPOSJeg2SR0iozOMHoTm+XPNx2WGsmWE+5YNMP
	N0O1L+os7IKqONhWU6OU/d7FRNUzCdRk87/ARHfLoLG7BZXTnPNGCVA7ka0DuoZj8ILOwkFiwjz
	OADicBNM7Sk8EbfhZqTR5YM+VCWPge21curMWEU3cPOIB9eHbk6x696dNFfdZYXc403LXnxK23D
	tWI44V5Mi7CAxSPeBGYPqPF5H0cVMsBK26nsmjoQ3c8ZK6OP5Flq4eFICMl6WC/3msTQvVGUcm0
	=
X-Received: by 2002:adf:e002:0:10b0:4e3:2d11:9f38 with SMTP id ffacd0b85a97d-4e55a2126a5mr11816284f8f.40.1797331416364;
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
Date: Tue, 15 Dec 2026 11:43:21 +0100
Message-Id: <20261215104332.1959585-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024338_405741_CE8DFE1A 
X-CRM114-Status: GOOD (  11.87  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 the IOMMU on timeout

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..10ed89725 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
+	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
+	 * stall request that never drains and times out (warning in the IOMMU
+	 * core). Asserting the core reset first quiesces the master so the
+	 * detach completes cleanly.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
