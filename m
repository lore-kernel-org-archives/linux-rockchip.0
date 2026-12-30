Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBA5606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l0nArhZE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGowToMd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a+382Mlj2QsJGQ9/aEsYAKV5nIjG9cQOemmb536sM+Y=; b=l0nArhZEVOtcb+7hZv/6mqLQR3
	FYUd3PYLg7HArrVPsUbfHjS/pD0gEA3OUJtkU1hNLZftpK0ZYATKiOQfBOUM2N9jwmstPB9X01QUi
	43HxmW46t+y70y7e3+p6dgFmu7fFy0iKo3yIx3l7X9zTS3lLQ3CTo0/pzsecBFfn/WFhXflbTXy0W
	38AUHdOTHYz+ZWG/dy25LXs9EXO/j+Eqd81JaZEY1RMtTO1sMW+BRkf6/7ISufP2d+HysiAk/dVlu
	AR0YIO5UNmFo8fHi9U3I6yWgZcDQJwviSLZHctJ+X3pOMIQJjGgnf+FYVhdGogfwy5Sg5o7Wb1BZj
	e8mQiL0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDZ-00000005TRq-3M8I;
	Wed, 30 Dec 2026 10:47:41 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDJ-00000005TLq-0Qss
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:47:30 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38ab327ff1bso4548900eec.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627644; x=1799232444; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
        b=hGowToMdZM5nREjOn7+OwqMLciqUA1te+y/S2C5q6DHR5zxGNGA50M2PZV0HNnuU+i
         9wZYVHQdfeLxPxrFydv6YUIukrosawp9AfB/NCugwfZ2+QuVwQAQTD/6L1SOJlXGz1Y3
         qlJTBUh0G42rfUrfL/CNqqNyNCDf9qPWv+uxLZkH4+/mKymUSSt//Ut7QpB/OfJVbg1s
         HqefYC8plVems5/OzOjvTu1m73Iqy1fYaLaA/hWvGGUHNRXAXX0qpLnB3mkyDd7ziZAp
         E2pW8fIMIwUYraXqBdTGm2O+a+xz16BpAzbFvTZuPw8FFSAMp2sild8d+gxcCwVR1XqD
         WK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627644; x=1799232444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
        b=jglNl0omf+ExXXPmGIzwzmk7HTwI6B1ktPeROcqNsmEyecHl4XGPV59WTzSUWpk5Lk
         xYurhiIHC0JqL+p9oPlBvcq+PP47/w016RruTwt8E3hL8w8fNxF6Roh6ujisorsrOKRy
         Rubbynp+2K1uow7AtPJSUUlGY9Fhev+zyfP05ZfBIY/i8DJwmdb221J+P7KDpAcMqG6w
         O4/F3Vqo9W8+9IndjgqkgqXlabXDNjm12AU52z7SeOtHgGzfNFcSSZwLXWMrH8/Qvu5u
         sbbVmUJW4O2lJpFt3JrZN7HzOuJ3iH7N+J/6QyjXyka7CL4oKAC23iMxO1DlL+ktP2Dx
         VjGg==
X-Forwarded-Encrypted: i=1; AL+hErFpDTHkQYSPy4gJ0EzbdMtRCDrz59b35/sLMGr+7QU70UNQ5eOAQ/kg/eyPrbKdsqg7CFvlWGHEsMKMvP2Isg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHTgFkoSkQazAbN0ZW7daamM8NT4o5NQz6atVo7JUEqXhJjW0Ql
	+VoxflfDQ66Rk+pPoEHnK4kJAvUCNqTx4paiO3WXqd9agF0V0Xch7pEM
X-Gm-Gg: AZFdTZeKwpuYvzmX7wA+S7YcZTqVFmqmcnZbODd0juFFvRA36IPGAuU1IiIMqOetGuT
	A5DjjU6+gYfdO/2W5lcCAEw/hpk5X5Tvtwe5iXm8+QekfAOP3YXL4/bA4H0piU5+1rgVlrvsevB
	CmRlsn2+VffKY3GmTa8eK6+wTI8tkUiwDieHB9UtZuB3s4nuWvQlLZVSaNJo5irbCtpdhA+R3FX
	QONch6CSaBZodv9eUtkS23/EeGjCn3Ox9SFVp+FNvHkK2b5BHzAPDeJrswQuM5qY1R9VBpRlV3c
	m7agIFXPstZu/gOkc8xv6wtGdtupGMVdi9z6P6G8LTnTqv8q8Ou44y5KoPk8Sn0ijbkXbgp6X/G
	BV6l87xtRlQe3JLSqOiSjhlWerMO+p8cotJBcU4NojWUzGbLEVXmXFS2owQeHGadiBb1qsG4fPJ
	8A/iPSy7TI5CUEO62drBLsg3o0PCylUUjHXW/G89ryZ96hVbhdd+GWCZcdTZZJV0tQL5oN0We1j
	dJ/GfDXcJQgBNrTGmi5/y+9ig5DT8RLffQ8wgb9TSfVP2Hr2shmuBGm/QuKuA4h/HQZ4HNwj9Va
	i7leqMloWybDNkYaP34w+xMchluS3zAwyq+dcMfz4By81A6yFoMj8qwk3RU4Tu9abEljW/wuetH
	EtztXC+FBwhqOUvLw
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id 5a478bee46e88-38b278ad987mr39953984eec.5.1798627644042;
        Wed, 30 Dec 2026 02:47:24 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm56353949eec.7.2026.12.30.02.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:47:23 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Wed, 30 Dec 2026 16:17:17 +0530
Message-ID: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024725_166550_92874EC7 
X-CRM114-Status: GOOD (  17.41  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The resets, the clocks and the interrupt handler of a core are devres of
the core's own device and point into rdev->cores. When the last core is
removed, or the first one fails to probe, that array is freed before the
driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Without KASAN a failed probe ended in a NULL pointer dereference below
reset_control_put_internal().

Move the teardown into a devres action of the core's device. It is added
before everything rocket_core_init() asks for, so it runs last.

On an RK3576 with KASAN, loading and unloading the module three times and
unbinding its two cores by hand three times gave 14 of these reports. With
this change there is none.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on an RK3576, v7.4 plus Jiaxing Hu's RK3576 series. The bug
does not depend on that series.

Gyeyoung Baek's component RFC would also get rid of it. This is the small
fix for v7.4.

 drivers/accel/rocket/rocket_drv.c | 35 ++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..96c96912c977 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -172,6 +172,21 @@ static int rocket_core_hw_index(struct device *dev)
 	return -ENODEV;
 }
 
+/*
+ * Runs after the devres of a core is gone: its resets, clocks and interrupt
+ * handler point to rdev->cores.
+ */
+static void rocket_release_device(void *data)
+{
+	if (rdev->num_cores > 0)
+		return;
+
+	/* Last core removed, deinitialize DRM device. */
+	rocket_device_fini(rdev);
+	rdev = NULL;
+	devres_release_group(&drm_dev->dev, rdev_group);
+}
+
 static int rocket_probe(struct platform_device *pdev)
 {
 	int index = rocket_core_hw_index(&pdev->dev);
@@ -197,6 +212,10 @@ static int rocket_probe(struct platform_device *pdev)
 		devres_close_group(&drm_dev->dev, rdev_group);
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, rocket_release_device, NULL);
+	if (ret)
+		return ret;
+
 	unsigned int core = rdev->num_cores;
 
 	dev_set_drvdata(&pdev->dev, rdev);
@@ -208,16 +227,9 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
-	if (ret) {
+	if (ret)
 		rdev->num_cores--;
 
-		if (rdev->num_cores == 0) {
-			rocket_device_fini(rdev);
-			rdev = NULL;
-			devres_release_group(&drm_dev->dev, rdev_group);
-		}
-	}
-
 	return ret;
 }
 
@@ -233,13 +245,6 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
-
-	if (rdev->num_cores == 0) {
-		/* Last core removed, deinitialize DRM device. */
-		rocket_device_fini(rdev);
-		rdev = NULL;
-		devres_release_group(&drm_dev->dev, rdev_group);
-	}
 }
 
 static const struct of_device_id dt_match[] = {
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
