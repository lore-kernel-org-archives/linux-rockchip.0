Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CC7606A320
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFmzA6yx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3WBptzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CDC4lpHW+iQQeJoBw4xvqA2MOh6erD9zK4Bp/sRnpfE=; b=iFmzA6yxVdElstTViOs3TmYgKB
	4eMYYj6hAryUXNdvAJsatN7xXiOndt4JJ5lm+87ZjbSJ71IFk14uIslfDlX5ZNE0OMYeCocIrpDop
	kzt8dMS7tprJ9ZKtWVQAbM/R4lxPUc6AXhu50ugCUNXDVlQlaUD4e+/ZdXh0YUqlmcMwNT5c/nkFo
	nN4rgZse/Oe/ywjlPhvIl7b2t4XwEonk+s/vxscj8ShzMXbXFsA14zHE7B/QbJGDD9YNk2dvLhnhK
	tkQTuh2F2wapnp9FRFQPnxTgaVHlzztkNA7nw+xpSzmqxx+ik2H5DFoyKxTaAPvTVOjnAfqppEn9F
	TSzWsYMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdliu-0000000DEjg-3ZSs;
	Wed, 16 Dec 2026 09:55:00 +0000
Received: from mail-wr1-f42.google.com ([209.85.221.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhq-0000000DDUp-1qPW
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:59 +0000
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1370762f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=I3WBptzGOQHraSTilFDrF5wKvtDBnADS0+QzMQ7lFdi9CIoqkOKPTX9iyaf5MZCiMy
         hWJkLFAtZWi815Oj2sG1MXedQ/AVjALBxLyIKvAJPR/iZrufn84+6xc5m+L3vsdILnYx
         T78mUWWyj+s3qZRQsr3bocBcMcQSzD57GPh/KzicAOwOHYn40MeVgMDf+Icr2tE4Uibc
         ybIb8Jo0MUhYZBikSbfb2Yqc0Q+0EGq1OxIOC6btrgBTVtT2n/qHZL99nBDbXOZWuiAA
         KJzkMa02kLbROrWa2g6HrA9XuY5dP4d4iKqsj1HkQycKBG70CmsMh4zgYD/Z0eZlu+MX
         W2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=tY5cBxbG7oQaGXtwNxoAnRiqNhWgYuqhqNVWeFa360qDJGHSb4usmDqvaOOqr7JmjH
         p2PLQLZ96smV9Z6pnW9XYfPJT50K/XvUgHAe+AsuhWtBtKvnRFJZmvC+CVeSTseLBN8F
         btKCDktR4RzwRUtztIJiuxtSQK5FqlLlMDZM39MI2DIhcPN38U/eYmEFZBfWhHiBLjV1
         f85wWooYAW0+alcK/aHfJ3NuEdm4dNSC6CGdB3wH5OUJklbs7xUeig3OzYboty15D89x
         UFvkHJ52TuH4WH0Hs5OG7CBlSXmYR+eA2rj0ftiuzWTLA3DnJrGLvW/tHWPyFRT6K8SK
         LIPw==
X-Forwarded-Encrypted: i=1; AL+hErFsKFkMNlHsFargyp8tDnJsGu02XgsSmE/781adb74r0WfOvbL8VhpcUyeC2S1a5CfNYmwQ6+s7U+CiI65fHA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmbW7Mw2s0Ad4Ql3dHYhYs7oQ91bLQWTtdlbnMgCPSJuOg5WDQ
	DQ124AvGAWXG+kM6h2kYW0Wz0dVszVw2YCsOufl1qtQngZLHsNSUQCmR
X-Gm-Gg: AZFdTZfl7wj0dtfNjudDhPUJ7jiFrZbVQxFoLNQ7/9JoK2duMzCroTFFkwqPe5CkowL
	mOA+UJYY12QGwgeMxGEFXV08S/k/rfEkgeo5yYbeGYf4FZK4cBU0p3meuoZGvv31NrxUf3YS1l+
	fI7Vtbwz3kPUnNvlN13v/5eJjbR0RfP4d6CzHnRL1ncjOAj9tklqQi6g7vuSeybfN33n7hF5Br0
	lwwmv28sU8RVwnzL5Neyezptgy9jyN5rv+UDaRFbgcFPL5jEKTV0plBL+TgokFS1qo9BzFBjZJD
	Td3mlahCr6bsII2ju/OkgHZQxV97+UqUMkxZBHXYT9kcekhgED5A9bkD/7LmaKogfbfXCCL53vX
	hXegPi89+4rhcqEG8ccP/1JzSOWY4a+wwfbv/LkdwgdAn/xyUowfvzjteejgwW2YsX8h3sYo1P2
	rCBQZ10hZreEJD4Rzl1i4HfafS9RehHKxV/ky1WSWUBHKjxzBA0ICg/ARkM+e7TZOPVgp0nenb8
	azqdQSnATC2ctmXIFCH1LTeugQO2esm3Jn3qwI9WW+qZpCL24Os1W8Sg8pXrcmtdzT22i4Z5TCd
	xZkS1LCh1jRksnpDwR3pIfxFanYJnLwerIm9HXDrKHbsQtQAcM5EyTEBqtsNwGEdwkbYjQUyB3Y
	A9o+9DY6r2vGVLttt8rbToK6i9vStYyx7HvgGW7FsCA==
X-Received: by 2002:a05:600c:698d:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd92d26193mr35602865e9.23.1797414832064;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Wed, 16 Dec 2026 10:53:42 +0100
Message-Id: <20261216095343.2504526-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015356_272771_B3F79142 
X-CRM114-Status: GOOD (  14.14  )
X-Spam-Score: -1.8 (-)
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before, so the returned
error must not be one that makes the DRM core restart the ioctl: per
Documentation/gpu/drm-uapi.rst, userspace restarts ioctls returning
-EINTR/-ERESTARTSYS with unchanged parameters, which would replay the
already-queued jobs on the NPU and can corrupt in-place buffers.
rocket_job_push() -> drm_gem_lock_reservations() can return
-EINTR/-ERESTARTSYS on a pending signal, so map those to -EAGAIN
before returning.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d37a235e6..a594d50d4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
+	 * ioctls returning those with unchanged parameters, which would
+	 * replay the jobs already queued in this batch; report -EAGAIN
+	 * instead so userspace does not restart the ioctl.
+	 */
+	if (ret == -EINTR || ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
