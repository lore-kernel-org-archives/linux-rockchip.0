Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B540606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 11:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWyUw66x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=L/xW92do;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=1nfr4.red header.i=@1nfr4.red header.a=rsa-sha256 header.s=MBO0001 header.b=sfUHYdX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7mpm+bsUh2X2No2PUvzQUb078EbxUJ2Wy6WCp6CHHSM=; b=FWyUw66x+nGkxn2vYsp+Fcfms3
	xAjan7MiA688iXGChPer/tjfVFXjO3gawMkn1atCxQTRczZB/t+XK5DRDDWt0VBBFv+LoMcWNma/a
	1KGGwQkr8CAqumLmEQda3Pl6VG6LEMHsSqr2T4pYQ5DXd8g2zi6hCx3lyoqngPjfBplkTe1pxzm5P
	eqw0mGjvv/rFcUYK6P2/TaxRLRyd7snpwLZKJkANl82p6rhbHaQ5/tFyu/5rw3Ijj+uwyklHh0/yn
	DL9hIFx4s+sMYhPb3NG7HYiDMUWke3Z+zHVeLTV6T+Yu4EHZQ+u3qkit+6943gyb9CqPPg/cK27Fn
	5iv6lbhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDz0-000000001yx-2Jrh;
	Thu, 31 Dec 2026 11:06:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDyz-000000001yS-1cZG
	for linux-rockchip@bombadil.infradead.org;
	Thu, 31 Dec 2026 11:06:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=nSESqdMIu4sSO5GrUg4df8qT54e+VJj+tGjVIzk2WwE=; b=L/xW92dosv3x0eZ3jFbQR4759f
	u5O/cKhCRM1ZfN1HgVgREbxthF1FBes+68Pj6TYImwkXAQJoRDrh+Qx3Jd3l7aXm6R83r/IQMEZ26
	H5rZAs/GzTdn2CziZYVGJCYWc1pbLr4K1pSiWsLVsVBs6Mxc36CZo3VXpzJpMo81UmxpSMI/kAHZc
	Hb777RFygnVKOoHPX6Y3cRK9D/IF+qILeL7eWjwkYG3FuyFLoLcF0Tzyi4PGhU1s7K9oYdb8n8gQR
	s2z0OMw9dB64rwA0HXCmztCL+iUt9wsy8UcBTp2VQN/SOrGRUVNpmQrVc/XBz9uM01L+8uvq46icR
	Wn16kHNA==;
Received: from mout-p-202.mailbox.org ([80.241.56.172])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDif-0000000GrMs-0jfM
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 10:49:19 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0Nwj3FyTzMljs;
	Thu, 31 Dec 2026 11:49:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1nfr4.red; s=MBO0001;
	t=1798714149;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nSESqdMIu4sSO5GrUg4df8qT54e+VJj+tGjVIzk2WwE=;
	b=sfUHYdX/htMb2qKpe5cO1y1CIBoQntTYPx1KouYbDut55BRgD8YQsWtJJd0eu/0UPK1+ht
	qCNhpSCz7/CWloOi6h82rKVk3tIgyJOnTeGDVhOIcdpkwtuIfK53y5n6ryexQ0Vn1mBX/Y
	/k0snoynjz8ce9dgBVZV2o01hCiplWK6YhfA7P1LM39WMQSKK03yKyMf10cMRnkSciXcBB
	X0/YSPj2d2CTXBtH8aSD+W4wUUKg6o6qieV/HjvfVOH05TSQ7wcruqACCf//QKB0WZ591j
	kxh4SkpO73T/OuoC0MTFs2Jc7WMH07kq1DCg0tTYNB4gdF4AX/cc73cmUAzLwg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of git@1nfr4.red designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=git@1nfr4.red
From: Kanishka Purohit <git@1nfr4.red>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Kanishka Purohit <git@1nfr4.red>
Subject: [PATCH] rtc: rk808: Only correct for Nov 31 bug on affected variants
Date: Thu, 31 Dec 2026 16:18:56 +0530
Message-ID: <20261231104856.2345078-1-git@1nfr4.red>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4k0Nwj3FyTzMljs
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_104917_416038_25E3CB52 
X-CRM114-Status: GOOD (  14.73  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Elaine Zhang <zhangqing@rock-chips.com>

The Rockchip RTCs in the RK808 and RK818 have a hardware bug where November
has 31 days. This driver previously erronously applied the fix for those
to all Rockchip RTCs. Per a commit in the vendor tree, this bug has been
fixed in other variants.

Gate the compensation of the bug behind a per-device `nov31_bug` flag,
enabled only for the RK808 and RK818 variants. Also explicitly handle
all variants during probe, returning -ENODEV for unrecognised variants.

Fixes: dc79054a64b3 ("rtc: rk808: Add RK809 and RK817 support.")
Link: https://github.com/rockchip-linux/kernel/commit/c44e5e04a470d8aae3d24cf29e83afd02cd42aba
Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
[Kanishka: use bool instead of flag, handle variants explicitly]
Signed-off-by: Kanishka Purohit <git@1nfr4.red>
---
 drivers/rtc/rtc-rk808.c | 36 +++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
index 718f19b59..37cc3133d 100644
--- a/drivers/rtc/rtc-rk808.c
+++ b/drivers/rtc/rtc-rk808.c
@@ -54,10 +54,11 @@ struct rk808_rtc {
 	struct rtc_device *rtc;
 	struct rk_rtc_compat_reg *creg;
 	int irq;
+	bool nov31_bug;
 };
 
 /*
- * The Rockchip calendar used by the RK808 counts November with 31 days. We use
+ * The calendar used by the RK808/RK818 counts November with 31 days. We use
  * these translation functions to convert its dates to/from the Gregorian
  * calendar used by the rest of the world. We arbitrarily define Jan 1st, 2016
  * as the day when both calendars were in sync, and treat all other dates
@@ -136,7 +137,10 @@ static int rk808_rtc_readtime(struct device *dev, struct rtc_time *tm)
 	tm->tm_mon = (bcd2bin(rtc_data[4] & MONTHS_REG_MSK)) - 1;
 	tm->tm_year = (bcd2bin(rtc_data[5] & YEARS_REG_MSK)) + 100;
 	tm->tm_wday = bcd2bin(rtc_data[6] & WEEKS_REG_MSK);
-	rockchip_to_gregorian(tm);
+
+	if (rk808_rtc->nov31_bug)
+		rockchip_to_gregorian(tm);
+
 	dev_dbg(dev, "RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
 
 	return ret;
@@ -150,7 +154,10 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	int ret;
 
 	dev_dbg(dev, "set RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
-	gregorian_to_rockchip(tm);
+
+	if (rk808_rtc->nov31_bug)
+		gregorian_to_rockchip(tm);
+
 	rtc_data[0] = bin2bcd(tm->tm_sec);
 	rtc_data[1] = bin2bcd(tm->tm_min);
 	rtc_data[2] = bin2bcd(tm->tm_hour);
@@ -206,7 +213,9 @@ static int rk808_rtc_readalarm(struct device *dev, struct rtc_wkalrm *alrm)
 	alrm->time.tm_mday = bcd2bin(alrm_data[3] & DAYS_REG_MSK);
 	alrm->time.tm_mon = (bcd2bin(alrm_data[4] & MONTHS_REG_MSK)) - 1;
 	alrm->time.tm_year = (bcd2bin(alrm_data[5] & YEARS_REG_MSK)) + 100;
-	rockchip_to_gregorian(&alrm->time);
+
+	if (rk808_rtc->nov31_bug)
+		rockchip_to_gregorian(&alrm->time);
 
 	ret = regmap_read(rk808_rtc->regmap, rk808_rtc->creg->int_reg, &int_reg);
 	if (ret) {
@@ -257,7 +266,9 @@ static int rk808_rtc_setalarm(struct device *dev, struct rtc_wkalrm *alrm)
 	dev_dbg(dev, "alrm set RTC date/time %ptRd(%d) %ptRt\n",
 		&alrm->time, alrm->time.tm_wday, &alrm->time);
 
-	gregorian_to_rockchip(&alrm->time);
+	if (rk808_rtc->nov31_bug)
+		gregorian_to_rockchip(&alrm->time);
+
 	alrm_data[0] = bin2bcd(alrm->time.tm_sec);
 	alrm_data[1] = bin2bcd(alrm->time.tm_min);
 	alrm_data[2] = bin2bcd(alrm->time.tm_hour);
@@ -386,13 +397,24 @@ static int rk808_rtc_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	switch (rk808->variant) {
+	case RK805_ID:
+	case RK816_ID:
+		rk808_rtc->creg = &rk808_creg;
+		rk808_rtc->nov31_bug = false;
+		break;
+	case RK808_ID:
+	case RK818_ID:
+		rk808_rtc->creg = &rk808_creg;
+		rk808_rtc->nov31_bug = true;
+		break;
 	case RK809_ID:
 	case RK817_ID:
 		rk808_rtc->creg = &rk817_creg;
+		rk808_rtc->nov31_bug = false;
 		break;
 	default:
-		rk808_rtc->creg = &rk808_creg;
-		break;
+		dev_err(&pdev->dev, "Unsupported RK8xx ID %lx\n", rk808->variant);
+		return -ENODEV;
 	}
 	platform_set_drvdata(pdev, rk808_rtc);
 	rk808_rtc->regmap = dev_get_regmap(pdev->dev.parent, NULL);
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
