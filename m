Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB847606A6B0
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1N53L3Ex;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJT/jPxu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MUMhohyU3mPMVaZGsp+Ob5qN/FLf0c4O3tTTdHVu7no=; b=1N53L3ExOV+o5kO1yFMXFeGbNj
	VBYsXI6WU7lf/QzY+VmdWpOyArrWofufLrZdXkOBHJe+urm+X0S2KYUMQvY42+SnxWtzHo00o+r0c
	GGn/lxm2zRYM0sRkCCVU72g304xtCW/71Slz4W8WVr1EfREvC22C/crkFSD441bPmDrLYG/HFKnm1
	X/a+4UL9qY5tFUYTyAQpe7JpfUVqXSlVhwos/nkhaWd5QDfWKcXvCyrkLk2C6A8gQD/BiVjUdFYOR
	bOIOdLVtIKtJEQhV61aLfCC/chSK1OGAOBlZswlYr4+uE2iV/01pvTImNTB2YLGA9Jo7Y28Ou5js+
	jjNa4nDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7I-0000000CuEZ-1KxL;
	Wed, 16 Dec 2026 08:12:04 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk77-0000000Ctun-2Gnu
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:54 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so15416f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408712; x=1798013512; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=MJT/jPxumjnwhFtMqZVZY/J4PF4Vhl9XXuzJTZ3QNF1B6TmRJOR700atpYuAm8kv8H
         rVKp9CIkhbr5vvvbLIC5GrzwNTrWKuS8XnvLvzXsPkL3X6nQA9EK9tQr3zzRmJm2RlRe
         s7mG5J+KxYYp/ItCiwBJf4m/f67YeS0ywV56rw9LvOPpsB75+k8j1PqaJLX65TFQdzlC
         pXyKPwEXjYBtWbyUi1ZCXTI8o6QBxiboeLSm7jd9bFBWnUQlYAz09eAWGqCK4RyPOORO
         1SldsxzHoXPWaFbNIqc5mRiJAMVzezQPi55vVlleCRIbyKnlEh4+Fu/c44fHKnZb5gP6
         MbNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408712; x=1798013512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=m6mTK/mREiLtkYmRIv/GTErycwZ4oMzUR+oXlIDtJtPs4cqaBS5cUdMiJRTpjZ2KES
         /I0VcmD6WftTG6/VP3diAP9loSg0SPJF9uCh79c6MUbH0Ckit8TKs++NfSkpn+SqSL3m
         8V3Bxccpbio5paTQi/S8S3lEMa20I2/4/hNIx6KnqmuKoK0xNqxZ3+bjPGVZ2BPgDBjV
         BRDrOO6ecoS7umvukG+axZbwIzfMkJSQ9ePbXCooOckCY06j0lYZzcmf4zk0cMp4JOy1
         2uAbw635Oaii6/SEWEi/mNGNGY2gVoIe24QcbB1V0QNCE6ekrWFpl5HIV6AAjzoIJFAy
         PC1w==
X-Forwarded-Encrypted: i=1; AL+hErH/YA8Am84QRxdx08bS9ageSdmwe/WlDVW0Ilx1kzmx01fdoyIR/dRRfy162/hXXTaVGXXsIky5/5zjP4opMA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFVEAtI8Zo39Lmmr/qMPIJ8y4m0i4IMAebYaLvAHw3gWOwce5M7
	dHSl8s4HmbK7cXA5dB6h9Rpgi1MAublSXkj0XVE6cVRjmy4dMwzYWk3X
X-Gm-Gg: AZFdTZecHNa+cmdF0q4Krw3FcUsWcje4SDtH2JsHLeuM9UST1nWIkX4MxdGfGWZRt38
	l4TCl5L6N6uQcIE7cvRKxmCb8TTCgSjwSfY6wRFzFsQQO/tkeIVtm8yl/oTYs1t/LLKaThcfECz
	R6C69S0lAbBZB4/Tui2pRaNT2saUoUl/UuppjsCdZC7S1y/pdxCIsrOadrR5edXAbEiBnEaoUWS
	jroC1+kVm1b4+xTEAcTRICeLzYFvzKZQYAomx1r1ju3r/iUWsX6/eyXU988KMNbYJjb4zWiU7Sx
	A+SfGm3WqOCRM8g8hdr0KJS1I37hUOpkRDXgtT2wA01zecva/UEfimAics++QRyT0pPY7TmYDP7
	ZvfaR1vQQpwWIc/mW3eYsy1Cs5TGcmZokMASi+rR1772prwUbpY7v+W7u1s0IbAxutVKZ8xeZOv
	lIjVuX1ln08FbddEi8r8LsDPCz6dRo3py25Gct9RyUgmXRhXQFDbdTYjHly4AJkpa7IY44NXC7t
	OlqTFLwYhDWM5GmNE3tPASIxul6iDE1/6eXA6J2WhVuPch2JiG9z8DPTIeD26M/l3fVg8ObNjV8
	CRPkDjI47Yz+g0U+hggWmDO+vjcUnb63STvw8VePpqHqB39DBUiVCKDOlBU1Vxr4LH3iy0z/AqP
	2d1ChVoZXuOJT7GrVDHr0
X-Received: by 2002:a05:6000:1869:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4ea7bfaaf75mr2483849f8f.6.1797408711813;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 09:11:38 +0100
Message-Id: <20261216081143.2332759-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001153_631872_18E5A8B1 
X-CRM114-Status: GOOD (  11.73  )
X-Spam-Score: -1.9 (-)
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

From: Midgy BALON <midgy971@gmail.com>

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

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..9bc66dbdc 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  The reset also wipes the page-table base, so the attached
+	 * domain is dropped below to force re-attach.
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
