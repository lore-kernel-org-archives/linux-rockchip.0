Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D993606A680
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VYoqlHIr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMj4GnIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F4IM9J7DZOZrXRkK1ApedZfHIUuJLAngBQASqEfTEG0=; b=VYoqlHIresJuQq3CzEKQSoOAz7
	bvipHBT8nsFa5zG0611azxxiZg6aXoXKYFcSy2mFsjfg/ogkBBRlmVa6Bz23KesR1rBzEFrw4eF2B
	zIyKjs4YhTh80tMAu8IhYBH+M9RdOoKj6XwydzY/lsI4RxefAMADHqDZGoh3VGABZUt6C6dgQN3hz
	64bJAQ0oEdt4vrSzUnrwGLftmhSMt7mfIynDeH1cPHEDMmT7A6YjwzMD/9gh9VSZEjm3bvvvik7pf
	M+uhbcPBmiB/lD/YAd4KKqUbD0VbE+9aJ/MFaG1WMw+nXuMuvUsT3NtLIQHehjKwVKJNY1TKmIfvl
	uut67nBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Au-0000000An3Z-3fID;
	Tue, 22 Dec 2026 13:45:08 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AU-0000000AmZn-3hso
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:45 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso4089945e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947081; x=1798551881; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=MMj4GnImH+AahSDjUwd74wxmmOWcjqK9YjEMng8mFbOyl1HHXl4eksrAD+6FHro4z+
         HW034wofgDubOu3h05EMsTlf90BLfoGd5ayskScR1pBJR0NEfEv8nDxfeaqCq6DabBxP
         CGTEd89ZYbG6ECAWByBzbreGYByS6HlV85SkMhaTvJ05/9Swmh+1jmGN7l83s8gs7bbe
         NbTwP31DESCmyzakW+zw3iOGoe16KdsaoGK1zVqkDRuOfSvX/q+ehh3F4s8jZxBhUXyu
         cLuWc/aTVUPK7P9oiBL0+oQAvP87duNAbCHbQJn0GPYYJocl0kwH3LcP25GbyN5iNB2I
         yWvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947081; x=1798551881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=c9lJjuFJDiTLoQlTBbrjZgOfSUGtXl8KOC/gJpkP+/8kEkfAGwuRwdxS2rqq9+b6Hy
         GimJ2lc0hRqGZOdRZyzXmqMQUiqGiMSY7tMxCZl4pkiwzGntPmZYsS+m3lcVTBdERqdz
         xkMxh15FyPyuNPTcfkgru5oPgWB3MVNxODbTB6NsL+W7wlHn5H6AXNcVJ3TwfXEWu/QC
         bkErVn6jtbndwdnmtWlhVqKEgC9+PeWIkT2eBjNxdirM35Bxc+mfGJ8Rh2sWn7KUN7er
         9tO8dtjx6TnROwvk2WmN9VsULCQuaX5xd+OlCUxoDHiibRimbVqf1Y9QDskAJpkygW7c
         Nvbw==
X-Forwarded-Encrypted: i=1; AL+hErH2a98UrZFVTBBBUPNBya2WETG6i3eO4pRTLADu0iRMzN6XnRj/OmQvmf0KztV5dVhR0Pf3zA7q0lkw1PsZnA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFNkNYa+ube3f8igugnTBwZHXaw0PfumrBxYQHVH7v557Ey/2d5
	e4tEKVKSRF6VljYRWPa8yWlEVvDinJLwV/jvlpokv/RP2+58lk+Tjqf+
X-Gm-Gg: AZFdTZex6+Joocaa2bZHc2nZjOi9XvGfRPIUc18hET5LRsX1LCiSM499H5M8+790+Th
	xBggJd2dKMNwV+nIUa6ymKAZDl+YXSuHe+z8lZ8Wvu/Ga1YUOpRpjBG+rCVVBzXkBW+oggWGa10
	Ukgtr7iAcAMN6ygA6VXS0JEy7cHm6IeZoxirwtPYoAFjL1s5DkZlQjvQgXOVGImckzBR6DP61Jx
	ad11Z1mWhpa6AyQInVio5bPYcv3NQjPWFbCnq14nmvpBHjGV5pL+YjjZGLJjTw5fzFMrpHARbbi
	w1O9npJfuZmyC6PxD+LKct5wG5ffegv9XdU+1fZ+YnzOltOKH0nBi7NQUUoBKhjZlIUR/6SkS0E
	hF2NV0E0hKpTO+t5KNvpnBQfIvUMP6qhVIbclfK/7ULCkCcWkuErv4mEh7kTs/7G3YhXblmv4gZ
	5ephhJJ8M0rNFaWqFLttFLTJjbpR5A1350Unye5CwwaY82q4l2EPFJedYZwkqVVZPIDfjduNcjT
	tB1+435N9bDchWDq4lhFngduzhWG4XYLlpKWt7ZPxphwPXV2uGly/+E+eHAtjy/kq6kN6niIzDt
	jm8n4k82HJ//Qi1BXoFf0yYkvr+eLA8wDaLyBkFD6be1eToo0sN6uyZcrvGZYXkYcHHKEEGgj0L
	yy6JtqK1pOSgFT5Yjj64G
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr38896415e9.26.1797947080841;
        Tue, 22 Dec 2026 05:44:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:40 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 07/08] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 14:44:32 +0100
Message-Id: <20261222134433.120031-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054442_975212_CF5E828D 
X-CRM114-Status: GOOD (  13.03  )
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
