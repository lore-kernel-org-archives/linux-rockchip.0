Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77787606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hochWTM2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDyy3G9I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4BuV+RJvspBwxBDtzWQZBxal0e1Mom4f+cSshLdTlK4=; b=hochWTM2Cs3ccZ8xt2UJY91BiT
	GnkomTWsAdpwX0GsPLlewuWqjGX27RFCUTpci2egQ9APcCtQnKz3s56KtFVyFJPSAg4fUApTYIM72
	3e2hJYM7wDJwTT2BobJvF5ylkRs/V4Twra5l1jwGe+Nxb1l9/+EGT8ZsD+2V7I3CzVO+KIdMvplFu
	ObOADeMIlXAflqh1UGinrpHnfMKAB6yq5c8UEeiRRPuR9ZMSQKSJW3xrHTgHWDVsqfg9S3jxIqShD
	IvAHqw3Ja1jk2nueEtzVIoZGIN9jYJrhNUU1uSiQ0K2ZX19rNPuwU/DkQdyXXbucKjLnQq+YHbbh8
	8w8SwRoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdliJ-0000000DDzp-0Yzn;
	Wed, 16 Dec 2026 09:54:23 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhm-0000000DDPm-2Ngr
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:56 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15188025e9.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=tDyy3G9IaUhLi+BGWaa68jbInooUEr/pJPVa8oan6YQoSBO45BSoEhouW4Twv8VXQR
         XuZVZu5ih6oDk8kcPJv41YfkUZIuyyhj5ChCgTUqHzZWK/MWQPC/bWpqQZ1wJPRqgywA
         ndkCt4r4V9KSHZvH/pvzSM+S5ui/jvThZm81gNJoFkDIUnRjwZmJT3qxs3Cs2KTGaWSP
         6ur175xQuvmeLvRAL1IqWOXj+D93+9M8G0NKVdl0WDxkxillABxwcYHJQt8i6OkxT2bK
         shOegbttjGJfQsalyj8kGmSsZjSX13IMiOIiDlQSw61vfsbMcw/j8OtyFWM7nk51uGF+
         Jr2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=Nsm7nCfvGmlr59llq/R0Up31GDI2K3bpyKYcCgJ00r6id3Dez24MPBrTRiA/X+Oha9
         KrNOnsCom06Bol3wjU0DhlO2ommZ3K2EgoNJjh0r5ob/fIbGrzVza3d+QIqoQG9rE7H1
         YsC/apLdN+q8+GDOFvZa4spriXrOhvlZq+iNdMLO5ngkrUCC5gtrqFtVRgf5dwmue6f7
         GNKJy8gpmduKRQXB5gV+OE4W41HwuN/llYRsMsbL6BbGjeJ39z3ObWbO7L2573uDXR+H
         9cxIIa1dNbn/q9ZBMFxHnZzUUNlPd5Muap3vymkiGd8RJ24qhTlRzHorc9ej5I3Ngbkp
         924A==
X-Forwarded-Encrypted: i=1; AL+hErHu8VuV629vLLg91MM4vopZvcAsmj/T8dmiJypfb+nuAVxG+ViSSyZXhWox1HNZSD1vri87vatJmfZ27S1guw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHfpHYy8PQHR29vuu20VLUy/liMoXgEpED7J2/iIgxTHY5kLfeY
	QWGL/5pdD5atyoSk+W/eB9OP3A624jWFFGA/VPWvBqF5k3UNU6f8pplE
X-Gm-Gg: AZFdTZdr68F7G+FJjaV+FKw9fobyvmKIGzwDQ3hECLwMV8xwEgdmELsudRwEeJFz3Yn
	AuR3RNsT5lPmUMuc5c/TX4FYvUut4rmEINmNX4GvvYMX20sSdcMWqgsWJMSCIO/TPAw8OLJs1/7
	tLbSEKSJ/VBiXmVZ1FAcAQ3RAnNrOznuSUQkojYI0ptHBnQA7tg0oqAZVSR3Zp8ceR0v0AVlZ2I
	jeNrgnnMxjidVCVLs+yY6sSNp2SxnNXI8fpDmlJ5YUz/XyI0tlHkdPK2PPLDs9DdnvYuIFFWY5T
	HJNfnVb2L30JJQI/+YCWF9sl5rHoNSpahfW3lALINYB9ZdJ0KG76x2yvkxktPqQ9qQJ6FJIFcto
	MVwf5eV2OJaflEeA0Faw6WQrjCJmCr2DaoA422hvi11IJGoJvC9YSgGA0qrh16YXw8gOGx6DFef
	jgYhTy2BiLn1ZDbYtDVY06CZQcAJrW3BfsZBnsHnIiIKL8nOgo62xb1hJF5sKyPt5eIMAPGyZgR
	yCi+YcUhP4yNuOxHmxBaygTD1FoWM16su8i5ERXd6jfoyU0d/qahHv80nDUfXot6mPm9oAXzkWE
	LkzMxEaAxHGN3pVpdfsgAd5/3A7Bc1+sc0cZkiCspcaKYfEIfZLDCKCuHN6Vu0+Pd0+UDMtOGhs
	fXy676TRCqIVj081MpN1h3A==
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd936cfba0mr26651075e9.34.1797414828630;
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 10:53:37 +0100
Message-Id: <20261216095343.2504526-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015350_840942_83A02F8F 
X-CRM114-Status: GOOD (  13.28  )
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
