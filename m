Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FCD606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kw392ByE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7XeoNGA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hf0usrLysHx16V2uZTXB/IOEsa/nso07W/6X6yYuuY8=; b=kw392ByEbyVQcqdb9oxF69oiHF
	9m/tGVSCGLz/Kl/CKWnPewNBCbK9+euy47OSo4plNYrNBGaodPbhb0likoqfuSSQ8zcrzAwdrLJ4Q
	R8v5qjrymGzf/KO+ftL/AiUXEoboTJR3M7d2Wk3lTIzWCc123R48w1goqXNmmMj/l3RrpZBxSPzlR
	x/KkjQrBTerh1dZEmN8DPbIC4KPUQfxkSFJKhHB5LhsZZ1JJwFdRDalFlL8Ddiow3+MyHWuYu13TG
	AmP9Xc2xXDHPtevmt2Jypg9Cw5xiuz9pSxxngfJBjZ0IyeuirJwQM9SjtJgbsXTCAmyVCabz/XuDN
	n/UCNqcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartf-00000008g7n-4Awk;
	Tue, 08 Dec 2026 09:54:07 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartc-00000008g2b-3LUb
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 09:54:06 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso38261255e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 01:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723642; x=1797328442; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=C7XeoNGAFyF05WknwkLI6mk1tnVo6mPqpa4HUxjG2lITKL3+2KPko87IBqsfjWsAk3
         b3cRlT7+9qlY4TCt3Z+/0kAoAnx3FKZFoamfRFYuSITC08wkMuiCHwZoR27kBYN1TeVs
         4iRJFokhyNfPPfylFlKr5Uk9ANeAX+uyYft9FenIqUsLzU4QM7gvJWLTAuBPDWcQiUtx
         Jz0U1JBwc676LvM/LIBBSnWcaaitNV9a7ghuZ6FpW7BBiBY2roG8QE+OBoVGzeTjpFCh
         tnMwDJGeNckOAKgOF+aoPpuTEjo7HNLf/KJc20YRJpqzt4oGnwKZL35Xo+j7Hl2eaMJc
         0fiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723642; x=1797328442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=WUuZVkZEWsrtGwcrEGLOiUFYSpxkzFqsVAYKO+0BReZkM8URVsIjz8ix2pFBiDF0Ev
         z1zU3GEEc8OZ7YgRrL8JTpU5aN9y6r8EM3bzwg6MErklrheZuoE4Fwhu+ez8JmWqqTCV
         QqQNhbBRWvU7jX97iy06PaDxb4FkhncwhUBDp7B3Ad2PJ+3iuH7yy88A9fZS6fjbqAjq
         p7Z4WT/LI96Km2m41E6Kn/8QQ8Ns5sAJMRayLQfRyjHlsbFsgkdJFSy3kvPW0IhOTl8R
         g/YbFPKrBqeKUy3LTUvba/a1tOAOyPzDaNtH7gPfZKFbXat2V1Y+tV0Mn1afWgE2NA+9
         UloA==
X-Forwarded-Encrypted: i=1; AL+hErFcMPeHGKU6eWMBcXga8O5ZptLj4hsEA/3pZmaUWehSmkTrCoXi4ygpxBGcGwMzQ25zja+4UMkmFIR/gIyPsg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8TxIYKh0DWywA40TPEKIYHwHmfq5A0N5IDDbsjmR5676oUWCnh
	DHXKTOnGd7khvozevZiJxnGVTNCUBSzWQ/r2+33RqnERbWf1c5AaDVk=
X-Gm-Gg: AZFdTZeIV5GEuBS6SY992ensQLQ7dllkqNuGTQHeMHQiDooHlodcWrQ4EwyH24YaRap
	wy57q5e1iexudSCob2wUYsPD8xTES7Iqu5ef2WNv3uCY0w6Xy2x7Irm/6dEZ6JjSqK5DYfmf477
	lIm4JOdJLce4aSIVpu6wQB04O2zBGOXMSpk7cJSP/KCxD1gga0jIKOkKlbmkEKjA21A+RRxV2ga
	rtSnOEGA1ATavtBa/pV2lsCJQOzAjhxjvgGvG9Vbke3HIto0HwJSAOsow/mXk3mZlzwFoOn/zSH
	J7zO5HrSTt4TyKiQAw/5msWkxd32kHA4WBxNZA9MbQvM+y9N6Hqyn6doXQrBSQhfpIREe0hJU4H
	TtiKEKAz6nUv4+AXeM8YLoj356wQ3e0CiiOHAGMQGIdIqyGfwO1GjG1EbdzKBc/Tvdeauo/QRoJ
	p5BlzS2lHul29t/M+C6TeO3dWf3gp6mZeBo4bTENLdckctsPODiUQ03NHc5x/oC4RK7uf+Fx3SJ
	lUphFJrLRu1PA0corsKXGnUCFm6jvvPYZs9jX6+HJXiEC6kmvMXd/gxf0TaEdtGgvqvDIUO628v
	y3aRIZ83ecgiWpClumuzPS9nQks8p5GepHJuzoVUUUC7vKIrLTh5mWLm9YPIwftj300ntFhnZfA
	Me0d3bgVU/vAhNv25R3oIlKAnCdGVzgXvJBB3rg==
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr288675855e9.8.1796723641830;
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.54.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Tue,  8 Dec 2026 10:53:40 +0100
Message-ID: <20261208095342.67877-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015405_199905_923CCCDA 
X-CRM114-Status: GOOD (  16.28  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkvdec_remove() counts on pm_runtime_dont_use_autosuspend() to suspend
the device before runtime PM is disabled. That works only when the
usage count is zero. If something still holds a count, for example
power/control set to "on", the device stays active, the driver core
marks it suspended without calling the callback, and the clocks
enabled in rkvdec_runtime_resume() are never disabled. Each unbind in
that state leaves the enable count of each clock one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active. remove() has already waited for the running job at this
point, and a job drops its usage count before it is marked finished,
so the count overridden here is not one held by a job.

The probe error path is left as it is. It has an older bug: when
media_device_register() fails after adding the media devnode, which
resumes the device, the suspend callback can run after
v4l2_device_unregister() has cleared the driver data.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 81686fe322cc7..9b22dc6a808a3 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1921,7 +1921,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
