Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91936606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=omEnEogv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmIT4mgx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/dzRnWbRABhkPmjJ5h2+caKZ2Qg+8xe2DmG4e64880M=; b=omEnEogvDNpTG37wautlz/MALS
	5RJkjwo5KMTCIwY61uNfT6yGbSLjI61djJ1tn0jxOn9iKwZ2eShe45geh1gVcZ3Gzn7iVBcpoQyaj
	aF6wX0k6Y/0P94q+z0/uZ7lZWX7U3yuMjhS3NiZEw0ZmX2TjqgTBTcXYYLvfvUVY3EDszpQYe6E4w
	BDOMGIEV/TJjd7ZdMXD/wgohtHygo6lWePwM1/FEoMK3yutidmRJTXsLhj2WdIT+ChLQlUVOgC7Jk
	Ntmu3K4oQ0cT1gmZ6xQhwKmVruQP7eZ+I7O3JmKSlz4Nv3u8StxMcrgbG6KCV0kz1TImquRVpT83v
	FXfB6Tog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOiL-0000000H8eG-1orp;
	Fri, 04 Dec 2026 08:32:21 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOhf-0000000H8Rb-3H2c
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 08:31:47 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso5172825e9.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 00:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373098; x=1796977898; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
        b=QmIT4mgxbrz49Z/ggdkpkMjMSKZ8TEVXaF+OspaXc3JjkcxldJH/gkOuPsvmWeOhLc
         yA8Al4Pf4nbOlOo5Hs0+HkWAtLIduFDC/EF13WWr4gbu1ztG6wbLPoJEZw77tuFL1jGo
         A2iKZMRLDgRCAVP6fmcfHqL8oXirF+fqjKqQZkIdpFLXlfThF6x8aHsSTZ6i2b+cBXRr
         1juQfwm64onirLKEWUO8ULBwNwu4gJOmJ6qP+YLSUr7CzL4fxMsBma+7qfz8mrZ3g6jp
         Tm7gsjCNgLXzsWPN6FBLWMig6GKOM2RBZL9DCgDgxxx/hcLHLOXIjIKvFShWTcgbQRzB
         EWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373098; x=1796977898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
        b=gy/3MRcIRdKvYecwyBxFGZ76i+9fLHtz4xBBXgzERNKPj1Z+A+bt4WPC5hICBXdimp
         h5+zdXLYEQSyZ3oxOxgi00YdQLN8/Fj2atboMFy02d/d05J2W2sGA+scjPbLPZzeo5D4
         xAM6od8Ti4HLVEjAfmFw28neoOS7x5AYzx7u1FOvtu7HIKUu8/+CU1E1Gsnzh1qTF7tp
         qox7075CwqHecNwSPMesTWEOZXr9SqDEi09kI9bhH62oQM2HkOYeZaDnA6WxRhYgBpL6
         hLrG1RRAUm4r/Xziae6tmnBz6PswjH8vgh8dUP7HHGovVM+HRU0+aGKJ+dCIkLLTVbzQ
         j9yw==
X-Forwarded-Encrypted: i=1; AL+hErFL8m1Be+x3VU9kCFSRTG77umPaFiye7iP0OViiB72fUPdwyf5CGarSLmXMCDtjqMVUQncMYdnFskWCvFQpOA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/gFQEghYS7bPRTh7UA86uUBl74HrCvjjg7E7CbnXJD+Lj2sRpS
	QtsowoxmWikTZpELuZMCQmi/HTSm3NQrV1hSEZa/NeveeZns8t9fmqM=
X-Gm-Gg: AZFdTZeoeVh+QIydYdLGLTAD0tOl35APEthRIPADw1D0d+T1O8Hbk+8FALhuAyNfi2i
	Py+ZYw314aofHog/gmEzzRB3odBGV4m+Uop5ft7kaSgCYMa38lKdAB5bWprO7yPbwVKtX+9r6V8
	I+gwB6aCWblZSRrn25rODxZveLWg5KlBC//sPm8ZV1s8BZblNhYu5e5sZQPTs2sQWNOQz1nRrPB
	REUvipCPMNCDkXmzP97tb84yFy4hagxyV4G+gP487vxEl4Zt8A54gFyJGn7Ga9Fx3Jbnt/WYhOf
	NRnZOGTjpxNJ69o8xCScpwXcLspxO4hK/7ksiVTDjAW8ndbuu352pGtoB9snc/8qlszrrxsM6hU
	ICBPAoY5cpdWJ/R5pVDOiDGpSlWMqnmgpbSCcbH3ignyx9doSSO81kgN4gMg7uMHOp70Pzc31bj
	5zEJ/O+6PuUhW7qCLCWVQclVmbAv3lqBsimnIlZrJH3nkEVzGXfqkl4VJHKuiR6F8z/WPJQH/n/
	YPaBONNt/nAenliJvtICLp/QRRGDhzYJPxsHvKm8Ikq30awS1eUXkfx7xDxMhLJhq5CozLHZJYH
	wRKKkieyF6ZGGdKcSnpgsmjzzwwuzZxoUl+3AvCklwfMRsFW8vHuuVG9LRrZE31H1k4d09wI8j+
	TZiGWb18XVJZWapEh
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bbeb8eb2a0mr15010075e9.26.1796373097762;
        Fri, 04 Dec 2026 00:31:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:37 -0800 (PST)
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
Subject: [PATCH v5 1/3] media: rkvdec: split the V4L2 teardown and unregister the devices first
Date: Fri,  4 Dec 2026 09:31:20 +0100
Message-ID: <20261204083123.30740-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003142_817673_61C80226 
X-CRM114-Status: GOOD (  12.14  )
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

rkvdec_remove() tears the whole V4L2 side down in one call, before
runtime PM is disabled and the empty IOMMU domain is freed.

The next patch lets the runtime suspend callback run during remove().
rkvdec_runtime_suspend() looks its state up with dev_get_drvdata(), and
v4l2_device_unregister() clears it: struct rkvdec_dev has v4l2_device
as its first member, so &rkvdec->v4l2_dev and rkvdec are the same
address and the check in v4l2_device_disconnect() matches. The V4L2
device therefore has to be released after the PM teardown.

Moving all of rkvdec_v4l2_cleanup() there would leave /dev/videoN
registered while the empty IOMMU domain is freed, and a job queued in
that window would reach rkvdec_iommu_restore() with a freed domain.

Split the teardown instead. Unregister the media and video devices
first, which stops new ioctls from queueing jobs, and release the m2m
and V4L2 devices last. The PM calls stay as they are.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..262ff6a407986 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1432,11 +1432,15 @@ static int rkvdec_v4l2_init(struct rkvdec_dev *rkvdec)
 	return ret;
 }
 
-static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
+static void rkvdec_v4l2_unregister(struct rkvdec_dev *rkvdec)
 {
 	media_device_unregister(&rkvdec->mdev);
 	v4l2_m2m_unregister_media_controller(rkvdec->m2m_dev);
 	video_unregister_device(&rkvdec->vdev);
+}
+
+static void rkvdec_v4l2_release(struct rkvdec_dev *rkvdec)
+{
 	media_device_cleanup(&rkvdec->mdev);
 	v4l2_m2m_release(rkvdec->m2m_dev);
 	v4l2_device_unregister(&rkvdec->v4l2_dev);
@@ -1897,12 +1901,15 @@ static void rkvdec_remove(struct platform_device *pdev)
 
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
 
-	rkvdec_v4l2_cleanup(rkvdec);
+	rkvdec_v4l2_unregister(rkvdec);
+
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
