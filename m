Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F848606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 17:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K1LiEo1P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRPHOvVc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S7spHReVhwpMk1mnEL4INEzBiUZhUXb1hhS1FQyds/Y=; b=K1LiEo1PRMhRMjt+RxCExMjlCj
	eY2y7mu8ZTcqtQZXQ4h1aYn8LcDS7qZwN8gPeMw3aajrWB1PLHPIhUqhB1nT4V3R/8SEwy4iC0Y0q
	xQske3mJyRGSTfWsPJIZ7uLMJf0bWkbIcKLTK/PFL4BZLhNGoD4CtX82vzM9BlJjUgQoAtsV3j3Wq
	W3xxvGgJp+BuPcp56XfR/IGt1wTngAxI2ABrSsXO299B5zmM44t9p6rhz4rAE6KwmGuGlbaMhI+GQ
	TUXGuF0Cg/jxC5s6NYdsgXuUA7qBc4DTLN9E8C3oKXI1w2NY2ljFkegnvO53bpETASBXyBCrHnNie
	wfvMNq4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacMu-00000006eps-32vM;
	Mon, 07 Dec 2026 17:19:16 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacMq-00000006eoO-3BXP
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 17:19:14 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so1427232b3a.1
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 09:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663951; x=1797268751; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
        b=FRPHOvVcI9ziKO1mYdSXovvNTihn3XzgXQdkeWYY+q7VbCb0KtpdYw8MQWb9Myit7x
         iTKff25x95+VQAwnR936cOR5Bkd2ZRYLnZUVtTFoykOXvTRiSDVLSyrwM1xhpWpmaMpv
         QEaKFBC3i8RGvNSvEopvwyF+jdhwa4HuNxFPtjTkCmyehLfSaKrj+3Vly0YBtLIPulEZ
         ZAO8AXvZo/Unz5DUf6V/6ks7e+LZR09OuXt0OUBu2iIzNjS0fC+bf7hjqRHLQ15Du8Wd
         NFhsyijxycMrCaNF59k1JG+7qnTpOwPnm6OLBsN9SA6bZMSp/6wDV+FY+us2FmG+Zi5J
         Hq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663951; x=1797268751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
        b=KYXE8AkadJnEMatXdsNs8ocWZMpHkU5wGq2cjbOsgJfgqkknDAjtEExqSyc9jt0QNb
         ZSplLwNZFBLLN+Myc0bXGFHD7Tu+cPXeQizu7AwO0o+SLnfcm5AMDCqyMcAI/fP2O7GZ
         Jg3mmcugU62HxIFCSVlGuyrn/5KYNiADX/IwUP1ungBqyw9aCAQzfHrRn30IFrNu9p2x
         YexoL5Bcwow7i4FH/qnwjQSnuFqE6Rm10b1UfasWcCChUjsUuSBtp8Q7xW3cqP2zUl93
         Kv3iOcXX3Cg2kERtFU8nEFpycgqfF3/HNkjg/4CBQ0S40VqoLnJHNa1VkaEE4xp/FHQi
         I2SQ==
X-Forwarded-Encrypted: i=1; AL+hErHn6BO3GOVuLIa3m7yyZ8dlgHPW3mKt6GgMNtaZjiikq6kLy9EMdIaVOP772S7MjX442jnelPYfm2kmCQV4Zw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9qeCtsX7wlntV2h6kfA/BgYKHn8z1boI1fxj1FkroEbRN/UZ+4
	+VauZXlrGOB9s+CMaM35yH3siC1JEfO5K8LsyL/9xY8+txGs9aoMmChL
X-Gm-Gg: AZFdTZeXuHJZyoUK8Ag2U2CPpGJq6uJ0/OByvYT7VhXa12NWJq4TAT6qsmc3JFnpqfN
	31NtdoR1Ykuas5FJTYOEPBfKZUWrmItH+7KrEfQ0Zw3Zf7Ki/+h1h97St8JpBuncHJ4K83z+eh0
	kjcWJGSFhvRMCZW7FCTTVdfYoAszqd774r76IWKbUwurEzWYGKBSfY91Amv/V9azZOBgbTKsydo
	ayveYsj6rDKP4Jg2q7exzQEvQ38LB3i1Vwp97sQQbiivzy4w75CT4f/N2SYKzTYOLB4ydoIrHsG
	6OsLEPPQW3GDcfaerCUrWbaHff7+pZPoprvPaTilpY3YSo+dH8cRlUHRnGGvI6kLiFgBFJpOHzy
	qwNNXO5IgcaIwkPdXiTU3na4F9cXeMH5RQ/7jY8/OIar1xc/+nC2SDfJBLuyKk+ZBzt4Z6NPCyH
	HQQnB3TBARU/64g9f3gyVT55CvY0JmZ3D7EePA/n5uTP4/ngn4ok4dQ/4slnAhZlaNIdwbWEQpU
	oIKycQpRr7CqmXV7dLXbn/CpHV8tfvxzcMgbZKJpXHb1ZSq1OTUyNfd3cxxC50gpjVBpjOU9u5Y
	pO6He9LhJu8I22WNfp72cAmt77NUq4NrmqYEExFZ7rz0UpChhD2RpWUDbHwHurBqFybPlh8PJ29
	FmKHdOwF7RkLlj1IeI5/Bshg2fSbUF8jzPluiLrdotPgw9r4NjBjax8nHoTKYVJwT
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr8909182b3a.48.1796663951207;
        Mon, 07 Dec 2026 09:19:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e03a36398esm3382231b3a.40.2026.12.07.09.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:10 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: linux-pm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/rockchip: cdn-dp: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:18:25 +0800
Message-Id: <20261207171826.59058-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_091912_799204_43ADD0AF 
X-CRM114-Status: GOOD (  10.64  )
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/gpu/drm/rockchip/cdn-dp-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/cdn-dp-core.c b/drivers/gpu/drm/rockchip/cdn-dp-core.c
index 335177aacdef8..6fbd2fca16533 100644
--- a/drivers/gpu/drm/rockchip/cdn-dp-core.c
+++ b/drivers/gpu/drm/rockchip/cdn-dp-core.c
@@ -107,7 +107,7 @@ static int cdn_dp_clk_enable(struct cdn_dp_device *dp)
 		goto err_core_clk;
 	}
 
-	ret = pm_runtime_get_sync(dp->dev);
+	ret = pm_runtime_resume_and_get(dp->dev);
 	if (ret < 0) {
 		DRM_DEV_ERROR(dp->dev, "cannot get pm runtime %d\n", ret);
 		goto err_pm_runtime_get;
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
