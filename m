Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C93606A685
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZlQ410g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/0ipQbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GxLR6c6yo8lqfVylDmifILwXCoGta0dSQe1wdTyuq94=; b=GZlQ410gKOIk+wixgke9NirsYP
	gc4uoVPxeyqasJfjOWijqrE3gUahz9Xr0Wt7ske78rGoJO/i7L6zaWuX6asjmyeDxcBVt4YhBUsrm
	MFy0wte0mWPLWumKarhBZq8gn5zuc4t9kadL1iWZ3KcRqVjOPUew0we7ITZEXvDJaWhHN7Whs+mNw
	M9+C5JNKkOJ2VbBiGpZpA/+n/32EnsZbJ/553LAr5BjCaSrD23nasV3VO38gjaj6K28Cbw7KQ3NqQ
	xRTJWGnLIjjRbGrcWudMe6SDiT62a2QZK6tnVvqTCLuN22nuVZdwkFHGThad3P8sUzvpXx3Dwhax1
	Ioh2XDbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWi-00000001bXA-0N63;
	Fri, 01 Jan 2027 15:26:44 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWe-00000001bUY-2tKB
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:42 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1d6231bbce7so6987093c88.0
        for <linux-rockchip@lists.infradead.org>; Fri, 01 Jan 2027 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817200; x=1799422000; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
        b=Z/0ipQbMxXK926lfef0j7JaDCS5uAdSvNU4DPYHyuZlEa0X31zJnkl+86k6Qa5vNZr
         a4AeXB86xgXyUxoDMYAZi7aKESsW4Yrc0aDEejPrwgpelHtGm/cM+vJo3lwG0qg1Iqau
         uHx6uLOoWyGAaYodhobGM5sCUkO/g7NRXaU06gZYaQdB6CV1drygArZx4M0wUtAD/E6/
         v0AayV4/a6XIyjnf8+YdUd2tdnEOeHZ7zdb7UZTQvsDmZD5pRyK1x93UN/EndSuJnIFU
         1HHdx+sHi2WpcEWLC2v/U/m7ejzaU4scQDpQJ9oOx7RdS1ttCpbnyfdIFXeXU79drqDV
         ODYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817200; x=1799422000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
        b=yG2+TiEEyCuvKgZ9xBJ1w2SP2AnOHmzWIOr/JAIJgYsWPJcAsN+qiyYMPsRuc2dV5X
         QO9ryXxkaDgMSr/ox4Q0Q6gYxkWhpyxT+a9/cJrNZY2YoLHrRHqde+veVcxUDczRcfbs
         lnxNQF+sitQUIV0cOJZJT1OFhGQlWztTQNsXMnG5eT7q1YQ0ahQuedHR9M0RHecFW4QV
         iJelPvnao70Qc/ywTyjfCzksaYnumeypN6xPc37JoCk88fUpIF2lDqsHyK/4BxYK3F6S
         y4JUAnOYZL/OR6T/vOi6SfREA7FnPK6apBuTy/PFs/InhH/Z3zN6NbjfyWsd0Pqo6Rf9
         gpTw==
X-Forwarded-Encrypted: i=1; AL+hErEb8PwqpM06HjNhef/ow8U4iksbLU1oNsI+jogZ3/hdb2Oa9PKMSOwavGZM2C140wTVr+aJF7ctk0q9QnDHAg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEI/dFDlhQddPZeT2F8aSZtabZN7xFdGg7YbSTYjtrXwMaE/ZVW
	W8SPXBDkl9JpzqIEf3+AizqfvgmvpQUmeCGZnpP6SZHIFpykDhj3bEkp
X-Gm-Gg: AZFdTZfwr0NRQy3P/voZ3A1I+XvPBClWlq5Ql6fMfBVgBIIz1vXTP5Nfns1HR2jDzq0
	Jbts+oGYwW7BGrgZxTAYFC8TzGqB3lgb7Ja5i0iHGQAWl6kE6sNiQaec1YL7xv1MoDu+uHyyC1u
	28pJOvfjywbKk6caCDc2vQqw4/I76l6qS0SCeQOirRXJgMgxtc+xGfxrNPQoX1NC9xaqYc8+f9v
	44kgcVwkljHAJjjHau97cWWSNrCefMjAuZa0yWxvkBP2tTtNUWoMl/ODkKLAZp/xg2WFEP3bh9P
	GFEvDafM46X3dGpC1PcujAyCX0XaHNyajrNxOHr1J7AtCYWHXGXznvPAVfEOD35sZEuQCivLu5c
	8NeVE0EvZipPWGGeS4JzTtMnY4AcGoxN+FHHE3pMv069hj7FqHGY55LuEa0X8kFqR0sopBMeQt/
	t+zqOztTdemBpMBhS0zTp8d68uK57y2LXmSzvgteQEAK4RS6A9y5r1YSiP+fdBH58jH4D5GRRWl
	msRMEz1wwi/vfT/NcRN1RxPo/8czoOQ7RnYCK6uPYXzocPDAqOcAR1M35eynmjeUicGGc1LvM6P
	dmabOqBgDeTng6jBpw6vjEnK0C13YcHITJI50ZqIt9e9uEK+EyB0h8OGd0d7rK0Ytrdl+Qtwiuu
	E0qlAutlUbmEqb3jrQD4Lo07c39CxnG6MnH2zhg==
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr48285939eec.13.1798817199710;
        Fri, 01 Jan 2027 07:26:39 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:39 -0800 (PST)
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
Subject: [PATCH v2 1/2] accel/rocket: Serialise probe and removal of the cores
Date: Fri,  1 Jan 2027 20:56:25 +0530
Message-ID: <20270101152618.8a3a8356efb90db9@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072640_730804_952D3399 
X-CRM114-Status: GOOD (  17.56  )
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

rocket_probe() and rocket_remove() change rdev, num_cores and the core
slots with no lock of their own. The device lock only covers one core,
so two cores can be unbound through sysfs at the same time. Both
removals can then see num_cores reach zero and tear the DRM device down
twice, or one dereferences the rdev that the other set to NULL. A core
that is bound while the last one is removed can likewise pick up an rdev
that is being torn down.

Take a driver-wide mutex around both. The lock and its name follow Arun
Iyengar's "accel/rocket: Serialise core probe and removal", which also
reworks the core slots.

Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-292736@kernel.org/
Link: https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..40d2966f767b 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -9,6 +9,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -25,6 +26,8 @@
 static struct platform_device *drm_dev;
 static struct rocket_device *rdev;
 static void *rdev_group;
+/* Serialises core probe and removal */
+static DEFINE_MUTEX(rocket_cores_lock);
 
 static void
 rocket_vm_destroy(struct kref *kref)
@@ -180,6 +183,8 @@ static int rocket_probe(struct platform_device *pdev)
 	if (index < 0)
 		return index;
 
+	guard(mutex)(&rocket_cores_lock);
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -226,8 +231,11 @@ static int find_core_for_dev(struct device *dev);
 static void rocket_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	int core;
+
+	guard(mutex)(&rocket_cores_lock);
 
+	core = find_core_for_dev(dev);
 	if (core < 0)
 		return;
 
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
