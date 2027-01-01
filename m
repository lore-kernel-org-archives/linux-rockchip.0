Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D14606A31F
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FnSqU2Ef;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZcbHVu/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RCV2ztSmNzdf6hh4yl5iTD186hHvhex/XEizk4PHzhE=; b=FnSqU2EfvGZG/L5vVNnV+HeBgS
	nOOYer8YIR/hsdLG3no0vAMOo56PkYEGHY17BmAh5BwzRe9EdAr50uQdRU6Ug1lVILk/kcx6ykmJX
	Q3rjOCINWgXPSxKKsvcrXezhnf47yTKjiwKi7+vu/dv1tVNNr1BG2YrykrItzPQMsQRiE71fqzInp
	w/KFip0w1VYQssc1dhbeUuhItA4UghxYLA/q6kVx9GHIa3wIgPJ6U8wtf1a1ci3csFbDleEYo13i7
	y9ULpNukmzFrgcIyXmBuER0A6m8kbAK7UwkVY8mmw+9/S9voV14rYhCET54V5qUh0Om2UOwF36RvF
	OIt8qO2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWn-00000001bbH-0zzX;
	Fri, 01 Jan 2027 15:26:49 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWk-00000001bYj-136t
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:47 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38abd922fc3so14142145eec.0
        for <linux-rockchip@lists.infradead.org>; Fri, 01 Jan 2027 07:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817205; x=1799422005; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
        b=JZcbHVu/dlPxwyHlSGRnb3KQh6/DpYIbTngKotUdqOUxK0M5wpi5eQo8Ub1of36lGj
         AoBu5+xqCT3bQQOmhamUqGMug5Eeiph1VYDqVk7UJZsr/HwDL3czLhM0Cxj4w/2kvXnQ
         /Y0n1WKfKKJuGTgFARfecG70NuMJEUSleu9V0XsrVcF3FinLBkp/euiJ/kOP4e7m0YRd
         4owh0eMT0+a0TMq6J+3le6DDb+JGRwy4NV1WQVFmppP345OeGtwRpOuE+fvMJN7j9mgw
         kQksjg9HwPRe7+LmoV7PepRgltFKF6s6zf6us+OjwrWCDOB288KmHrPQ8UiUP8Am9fhO
         3g/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817205; x=1799422005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
        b=pqR1yg/twQDo5tbDhI1gomYd2Du82WB1rfhhwI5CWwPYIdTTm8PY3TGiLbEHD+KlWY
         dAXz6w4LrgsYXlVIDjHkf3gppZccNbfahJIEadtrSzthl+UsHks9PmOsafmmjt0gGy9d
         AogKCEuV0hEpR/tXPf07SET/d0US2jmUpcWJKxYwiUillKsD2+LuUEH22DZFr6uYzhjN
         kZ5LnyRJO/5w7M6AvvBxUB8cyy4fdjXxsT0PeU0t/c2wucakA0WzyjS8vR2HLAaZ0usI
         pLxWMtWSBjVzKuZ1eOVnesiyY4aY6cBUqM31frZMxjMNCNpmnpKjwCT9Is65s8LT8FbX
         GsZw==
X-Forwarded-Encrypted: i=1; AL+hErE71ryhjrLO4ndaWH5hPWQUjJ9g7ZEJ8wKSOMQ59RhM/jrN3+uMcgKU6SoF9qCcpFgJgfLBUrSK+IqlXpT5mQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEt5lrpk7cm4pnBNDKsiKx3HMxsgPdQeLO9OP271i5BpinxgaY3
	2D3GJ8K8l9IZi4x83w+yijmuMDTOVn1NS/ix+P0tcc+giQMn6izR4Tct
X-Gm-Gg: AZFdTZfZWrxRuxH5Q1y52+7JoV5G+HgwjreU+reP/AQ7hLUZh78XkOzNYEP6P78PqXk
	oxaO+3uxFVoAx8ucFD0rDOLjOia/JDidcts2TuzHWkHBGyW7IuVMzlICrOMculdajwgvm6yVDE2
	cML2CNMwYniJ6dTscHE6Ln1Bj5uiKVh75A/Css47jn7vdtK6zdgCpKtBWMF2+2NRzHifSxeBoiS
	GPgn0Am3x90blvm6z6LQvioa/BuUAGrkPH/qasx4ipriaN5d/Txf7IWbAQKQFzj6sqValRgCNh0
	QIevqtgkdLLbog9DPfsxuKmFmVQDfu3bpJ9mNNx4b8ZLhtt0nU8ZN7YRfAXLkjGjUE1iXncbWsb
	ay2kHXmOqFRF3IbJCddHssGt/xTkbcLEtWuuyf//agPTPlt8c8m87bCUldvzHcmJCdi8+qjO81H
	Q8QEdaQX4spTeIPfaRRhFHOBS+1zmqmUCpH9FEWGRCcp7Prrv+o+1yceFRnDW2tvNSKDrRm97bS
	4qP7hvC6OolBAtnaaFBEb9Y65+RABS4jevt3wvP8+EgrSmHY1/3OUQrD2zE11IoUm8+5fFmC3Yn
	RbshGLujSgXp0jEt7PKEFaynE567EnIdFc8e1IwTYUl7c9k69wJv2eMvxKIDq/cOakXHSq1EMao
	cjRnE1vI0jujDEcjQ
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr46345479eec.10.1798817205249;
        Fri, 01 Jan 2027 07:26:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:44 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] accel/rocket: Release the devres of a core before its slot goes away
Date: Fri,  1 Jan 2027 20:56:26 +0530
Message-ID: <20270101152618.a7f8f0c4ee84b9d2@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072646_291272_422DF7A8 
X-CRM114-Status: GOOD (  14.92  )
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
the core's own device and point into rdev->cores, which is devres of the
DRM device. When the last core is removed, or the only one fails to
probe, that array is freed before the driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Open a devres group per core in rocket_probe() and release it in the
probe error path and in rocket_remove(), while the array is still there.
An early error return leaves the group open; the driver core releases it
together with everything else when probe fails.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 40d2966f767b..816248b62628 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -185,6 +185,14 @@ static int rocket_probe(struct platform_device *pdev)
 
 	guard(mutex)(&rocket_cores_lock);
 
+	/*
+	 * The resets, clocks and interrupt of a core are devres of its own
+	 * device and point into rdev->cores: group them, to release them while
+	 * that array is still there.
+	 */
+	if (!devres_open_group(&pdev->dev, pdev, GFP_KERNEL))
+		return -ENOMEM;
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -213,8 +221,10 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
+	devres_close_group(&pdev->dev, pdev);
 	if (ret) {
 		rdev->num_cores--;
+		devres_release_group(&pdev->dev, pdev);
 
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
@@ -241,6 +251,7 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
+	devres_release_group(dev, pdev);
 
 	if (rdev->num_cores == 0) {
 		/* Last core removed, deinitialize DRM device. */
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
