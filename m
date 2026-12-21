Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056BA606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLiXezgX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nu9qCZg9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6h+p7fwLhFJfmoNWlDZig/sgLompccNWAtczcE4Xd2E=; b=uLiXezgXEqf/yAbHzBcMTAEfLo
	sXkrH+Xo4Y6simLltwFFgsGekiy8Xbf7ddsXghKmkmIfUxkttzaV3taceMn8X57LVA4p/iY/aSVzE
	3VJzCORy1ZVUsfN9RxFyvDHHCSWk+3Zg32jNYWdXwfAHg5tU2mfMpDmB+DgP3eDoBtjXwneK8vgHS
	8BhiD8pCbYI6j7YhSQ5d/HO/vACWhoJeg6EzZk3W9tidbCFs/bh1ZRr3UBlpVVxE0Prb5KqFduvSe
	Qg0tyEO9E0AqsM76kbTODYyyanyLmc0Ej6yFjlVDh3fDw6+5vq+zOpjVmUV2nyt8KFXGrNLg84eIU
	B2krsWlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1X-00000007tgg-1ZCH;
	Mon, 21 Dec 2026 11:57:51 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0v-00000007svy-0TpR
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:14 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so36850535e9.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854231; x=1798459031; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=Nu9qCZg9oKaCSnpq0jufzGUqCL+DgNJbKnitDcz102LkHbvGHphT1YyEhRLooIG+X6
         3GzwP43mCQwKr26WAuvDIo2q1Px6Tnmq2hpg8IyOnElMLn8bWGCG+sazCyVaV0zEEE/L
         99WfHjdU+hPN1w3jyC8FL3yilH4b+WU4jnfstdRJwvVp6AdHipZWZjDA/Vh6T+uayNNK
         13fgX8U1xDXNBy2ccGqpLL+XTH2y0rdwOIuRfHGdqSgGI2wOccKptmDw0+9omA4xtXTS
         mRnDMbN4iIlRlrU4O2Ge/bcXbBwrom5j4ELoPBjG5eX7IErYMzpOXzmr/HR6+AjHp40T
         PZlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854231; x=1798459031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=u5Dd247QRQimQSMig24NmbGPnyTsUNi0ggqw/GMu3WWiyJaNn09iPAU/sRp8q9FXDe
         6tJoG7Q+fXYYMKjHtmBKqVMJVzBdw1AKAXg3IgOlOXnWFW6/kUs6lB3x1VKgZDlsHhV+
         YNgTLAhIJVkXMkzvwkb+04otkTGbkoiVQYMPGF7E7A4l9Z3/yUksxj1eHGxk83AYcEZr
         ddwRTjAlJ7RKCoJ9AYXp0wHehrDPpk961p/oEM+DfCNXW8w7kxWlT7AK2pqS1g2DdkQc
         h+LKANZr0Ci3L/bS9eBOYSZztkRxKhXMQA/NDiursfxc2dAGLnVA/aoev3akR/Sxx4Bx
         27mA==
X-Forwarded-Encrypted: i=1; AL+hErEgu4fys9WdeuXy4mLlqciQUDIHCc26lUFel3Hqx/t29+L0EjYoBvHCk/gRmSLOblFKx5JiF1eYYt85H35Cpw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH2U12/navSxF4bZyiPKXbsCUX9oWT15KoguqSpL/GBGcXgB2Bz
	Pm7XnT7omvpw/gZ0AwcoJUu0N3ixVMQQWavmwn+5btfzlTvt8WZ5tJ1I
X-Gm-Gg: AZFdTZfTZCLsUFuPQRcr3ZUh8bXhZqsRu8ULG+KolSC/29Tzxqxmu1XMq4o/+fIIgUZ
	umiIAmSGoaWRN0rSUQEVcpf6FakUzil2oDkznwbSQoEZwPndJN9gAF/Q53zp2CcKvnsvk+vdZJJ
	/EJ3POd7yKg2zfBJyxKMJ+UQCo8/HJdjVx6v0ZPv8j+gwgxHc3auSpoYbIOmlIVK7ibcjYZWBjp
	31St/XHSiAaOekRZRQrn1ePMhVvdDKs4gEOmJgbhF+jd9PYV+NmbFNm3XYmWKBzebcVRNWST3rn
	eAT+0wLrA+udjegmbTeVi6i22G5o8hr3qLNGXQviIq0q9NfMFonEQySZEn/VsdqAA1nd6hnCDX7
	Nfu56oz6TgzCnzLt77njToceI/i9NUXhAbjxdu3XHpNmAk0bJWD4DbSBDJ33yr4JNdmGR/mOerN
	qftmnO4Y3DdtTLpVBw8JwL9liZdmji4l92dkfNWYN9zhDU/UiX6gD3fArPDC71HarDy1YoK9w8Q
	mIZ2KKE0DL0lYnEvZwyRyXRNFxnhjyfbXBu53eoGQU+9jCxcqSmdirVU3Y/OxNtXvAF8fKqiMyU
	X5EtlOT4WRwQB0qoo30ol6au8S0ojmnKVzGTK01MRLfdCYWeu3lmUw7wJxMkh+2zEN9gW8XkeJk
	Res89M+JdBT0SHYZNbR5TmhHNghSm7OrZhiSG0f2VBw==
X-Received: by 2002:a05:600c:8b81:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdbed9247fmr61074375e9.16.1797854230657;
        Mon, 21 Dec 2026 03:57:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:10 -0800 (PST)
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
Subject: [PATCH v11 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 12:57:01 +0100
Message-Id: <20261221115702.99742-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035713_194038_55446C7B 
X-CRM114-Status: GOOD (  13.06  )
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before.  Note that if the
returned error is -ERESTARTSYS (drm_gem_lock_reservations() inside
rocket_job_push() can return it on a pending signal), the syscall
layer restarts the ioctl with unchanged parameters and the queued jobs
are replayed; fully avoiding that needs a two-phase submit (prepare
and lock the whole batch before pushing any job, as panthor does),
which is left as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 851166af4..3b66bd1a2 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -732,8 +732,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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
