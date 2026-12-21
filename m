Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B13606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RO1YpkA4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtomZKg/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6h+p7fwLhFJfmoNWlDZig/sgLompccNWAtczcE4Xd2E=; b=RO1YpkA4tNFkk89byNLuBnaV77
	Aya6AN4zzoKqxUx2cxYBdYGNv9zAgvnGiQtsGsHgcjWg7fSNUekEGxbWHl+orINZ0CTw+5GxvAbmz
	Y51WOwNSpalNvd6JRNDKIHVdnUDo4i1wQmfWUU3mxS9NGsBVY23fgf+SlPbso0AyJEJRf0Z41/VAf
	KrU/N6qy7gEeFGO2kSYGgDjA3e9K7XlGK+M7LDP6Puxt+M6s7r9jAdLRiccCnsuETmA6k1nO3ZQh+
	SNCRTJeVfNAmtVHTwvX4AGWXnPItOUZ4rGdniT6Kh4DI92WD82WzTJ7OWYCF45f/t9yHot3pxwibS
	f9HW2RBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZWJ-00000007a5h-139v;
	Mon, 21 Dec 2026 09:17:27 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUh-00000007Yfi-0U91
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:01 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso538025f8f.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=WtomZKg/fpP8gkaGG6j0hs5lfx+ACaEPBSnRvTouj0OCpDpkmZadPoaeqT/Vd4cTJX
         kp+wAVcfnTdonmHtyEVcY4SBBM7mADxBRwluuLe69I65aMVN2cVlsoVltss2nhtEjJw+
         dezFPxGADoxwHxOg1wQCrcUThQNXPdPqgayQFJuRwR6IrvFq1g+zztac7JDANEWmf5Q6
         p5efRUEukhQ+QmuMHrkw3a+w6D62/AN1KRzh01NrFmPIWAovxxl3FGsOm05tmrv0yaCP
         q7wFBn+guPlHAm4wWexWZ0NNB+kYIDJIPXui3RlUybJgZ6xIcrR0GQOUGpBVpKT5avHg
         e37g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844545; x=1798449345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=f5Pr24vdYHm+OOnSAAXXHuHp54Nb+W7+TR2L+4A0EsOE69MRQ7loYH+u0yAAen92sc
         YqDOG14Jy7n/9Gc7SgJFuK0uWG9gALcBgaByXJlVb6NFsTizrwaI5JGsxcjtchtR4YzZ
         nZmmQPIN5k+DqVVuNAZkpHt3bKiuvUl2t2zE9D/VWMfDe4Akh3qSEhSx1VgQujfYHIrr
         wmsLjswR5RqGBkOc8Bf6BbnWXzFrNo0GlqyM+I/5Y2pvU1e2n8BdArXpYFy9fP+wLHsY
         2/fNkS86HK6S9QwKOU2ifQBBsfzAmRlJMcQ3+YR10ye8Ec7Pz1bxE+WsHynlSqLJkuko
         XKcg==
X-Forwarded-Encrypted: i=1; AL+hErF+7tdDZ7oKka2PQXWwnprwOXzehrQsjj2Zz1HPUFmqnc2RzSTKuBSNi/Q7G8jWzGexk3zx+D4cwBZxe/lGsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG6AyIWWtENz9xFDpJIcqyyXQkFZ8B9Jrq8MxvOPKIJh1aYr8Rs
	wtzlqgUFGUo0A5rBw8y63AMN4STJhkJ9JXxEdPRztkRL0jY12GAp1ZTA
X-Gm-Gg: AZFdTZdfqwxT0smmBmzX1pRVtgoYnxJHgst0H/Mu9GQKumGRSc7hLgTep6etzP/okL4
	su8s84hc1TQXqP4KfqL1dZAD/qLGliLoaCiOEJPnvmDKpjlmUVWH6QMtVzcRRUn3k3FuImDd1hN
	kL3HxSb/kKBlwQ+Xz9NQh2pChbtIj6HvM9LUTkYpCOqWqF5zjUsJJ64xEJBGkn3nr1mL3nVl2f+
	vvBjGv3r5gzeN148xAX/zK0dz3ETvkewhedpM9A1pwHa0oTgJetmuJ9wkezuuraNlzfCe6Mq4Nu
	nsm3elzttng/M/yauVaVUmMH8jF9AbGAmWn4A66kCKxmkm+9BYkv8ivZZpkx+rRTJjv3UDhCkWm
	/akXaoaGIMn0LnESLLhk/BFddPf9pr1LZLYTTJFpsPNTa+utvuK52tqe7gNT8PL+A27SdtnTMv7
	+DrTJtVsxNkqp4oIxa1V5uBVYHtKj+0EcdTdsaPPdtrrJe6/AzkYZIbUXgAnLgcX4xn0F32RVoA
	8uxHDSQqNYwcYFae8c09rOhqG99w3LsXJaq/1r+yyX68xwQceJ1AjvpBWL9hN61/pHaUpJ05kd2
	7YLpa+65zwULqZ+u37wyJUc/Mju8cz+c2mCSC0yyZhCx7oCL/+2XccxEfMmbi3z48y8Z1L4XK3U
	81c6fsiZHrwirPxvSWj9C
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4eef7b76ee7mr8300175f8f.55.1797844545339;
        Mon, 21 Dec 2026 01:15:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 10:15:37 +0100
Message-Id: <20261221091538.17135-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011548_088723_C29269C3 
X-CRM114-Status: GOOD (  13.06  )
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
