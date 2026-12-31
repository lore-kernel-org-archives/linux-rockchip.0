Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DBE606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 17:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y5aF5v+5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJvEp1Wo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GMx4Fm+5GWV2dE/NJTmfnmRuOVEoGgoS1AyqKSDEFkE=; b=Y5aF5v+5WxnLWXVd8VU+hdAWx9
	oitBS1SHREqh04G3qWBO+7sMETzyrlQYAbUVA+uYw5PC1v81VfxqoCOi1HIZD7X90i+DCuLqa+0Nd
	oAAEh4CdnlIuxo8+csJd4cUmh3tONrOqvpjZKXEARM+Ut5yKQN1JvFH0M8B09AexjIZqEKSYYmzxA
	uOX5i6fKW8Ad8nDS7IQfcSJ1hhKzyJ6cWl4TYX3gGUdWxW7kghRE6mGqgkpJ4AYZDotUgL5X32ilX
	NCe+mLO3UFWECJw+Urrpr6XT0qrmMiK/1vwIq/fQGt2igG7Pe2QQiP0hK6VNnodj2s77AdPz8TZuc
	y3+t5zLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJvf-00000000LfP-1IWv;
	Thu, 31 Dec 2026 17:27:07 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJvb-00000000Lf2-1GOu
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 17:27:05 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E6A8C4E403A0;
	Thu, 31 Dec 2026 17:26:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5CD4608A6;
	Thu, 31 Dec 2026 17:26:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5C6B211550051;
	Thu, 31 Dec 2026 18:26:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798738013; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=tllluvijBF8G/Wu1Eow2EijovA2R6tf4hlW9xGnFKTU=;
	b=JJvEp1WoNL7Glb4YOiz+yuzKwfQwbrILWugAHeu2tJwxuDbnBuU8DiwPhtfryDqXxLM8uk
	Z60g+osTOVnD3gfiMVdmBX2BAA76gXT7CkZZLX6XffJxFVjFpSegeRy3vKGTGBKy7nbKeW
	fDG6YmGntGTV3kueIw28WcVC3QXIGx5G6BQoCs/iipJ7OsUt3uMiUThAnW9+vF597/2Ups
	LqeTh9RwykaWtrwXJJTRS7707Brr5BilD5HugzRjPHJrmEpnLZWHIGWcpM5svrordZDtkt
	pHm9c4sDKZJ0ll5h2yOzLsp5kQe+Oy5agxteRrqM3TPl+5MSbQHA347r48d9NQ==
Date: Thu, 31 Dec 2026 18:26:47 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Kanishka Purohit <git@1nfr4.red>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Elaine Zhang <zhangqing@rock-chips.com>
Subject: Re: [PATCH] rtc: rk808: Only correct for Nov 31 bug on affected
 variants
Message-ID: <202612311726473eb9e4c3@mail.local>
References: <20261231104856.2345078-1-git@1nfr4.red>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231104856.2345078-1-git@1nfr4.red>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_092703_622312_7AC39257 
X-CRM114-Status: GOOD (  22.87  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 16:18:56+0530, Kanishka Purohit wrote:
> From: Elaine Zhang <zhangqing@rock-chips.com>
> 
> The Rockchip RTCs in the RK808 and RK818 have a hardware bug where November
> has 31 days. This driver previously erronously applied the fix for those
> to all Rockchip RTCs. Per a commit in the vendor tree, this bug has been
> fixed in other variants.
> 
> Gate the compensation of the bug behind a per-device `nov31_bug` flag,
> enabled only for the RK808 and RK818 variants. Also explicitly handle
> all variants during probe, returning -ENODEV for unrecognised variants.
> 
> Fixes: dc79054a64b3 ("rtc: rk808: Add RK809 and RK817 support.")
> Link: https://github.com/rockchip-linux/kernel/commit/c44e5e04a470d8aae3d24cf29e83afd02cd42aba
> Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
> [Kanishka: use bool instead of flag, handle variants explicitly]
> Signed-off-by: Kanishka Purohit <git@1nfr4.red>
> ---
>  drivers/rtc/rtc-rk808.c | 36 +++++++++++++++++++++++++++++-------
>  1 file changed, 29 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
> index 718f19b59..37cc3133d 100644
> --- a/drivers/rtc/rtc-rk808.c
> +++ b/drivers/rtc/rtc-rk808.c
> @@ -54,10 +54,11 @@ struct rk808_rtc {
>  	struct rtc_device *rtc;
>  	struct rk_rtc_compat_reg *creg;
>  	int irq;
> +	bool nov31_bug;
>  };
>  
>  /*
> - * The Rockchip calendar used by the RK808 counts November with 31 days. We use
> + * The calendar used by the RK808/RK818 counts November with 31 days. We use
>   * these translation functions to convert its dates to/from the Gregorian
>   * calendar used by the rest of the world. We arbitrarily define Jan 1st, 2016
>   * as the day when both calendars were in sync, and treat all other dates
> @@ -136,7 +137,10 @@ static int rk808_rtc_readtime(struct device *dev, struct rtc_time *tm)
>  	tm->tm_mon = (bcd2bin(rtc_data[4] & MONTHS_REG_MSK)) - 1;
>  	tm->tm_year = (bcd2bin(rtc_data[5] & YEARS_REG_MSK)) + 100;
>  	tm->tm_wday = bcd2bin(rtc_data[6] & WEEKS_REG_MSK);
> -	rockchip_to_gregorian(tm);
> +
> +	if (rk808_rtc->nov31_bug)
> +		rockchip_to_gregorian(tm);
> +
>  	dev_dbg(dev, "RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
>  
>  	return ret;
> @@ -150,7 +154,10 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
>  	int ret;
>  
>  	dev_dbg(dev, "set RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
> -	gregorian_to_rockchip(tm);
> +
> +	if (rk808_rtc->nov31_bug)
> +		gregorian_to_rockchip(tm);
> +
>  	rtc_data[0] = bin2bcd(tm->tm_sec);
>  	rtc_data[1] = bin2bcd(tm->tm_min);
>  	rtc_data[2] = bin2bcd(tm->tm_hour);
> @@ -206,7 +213,9 @@ static int rk808_rtc_readalarm(struct device *dev, struct rtc_wkalrm *alrm)
>  	alrm->time.tm_mday = bcd2bin(alrm_data[3] & DAYS_REG_MSK);
>  	alrm->time.tm_mon = (bcd2bin(alrm_data[4] & MONTHS_REG_MSK)) - 1;
>  	alrm->time.tm_year = (bcd2bin(alrm_data[5] & YEARS_REG_MSK)) + 100;
> -	rockchip_to_gregorian(&alrm->time);
> +
> +	if (rk808_rtc->nov31_bug)
> +		rockchip_to_gregorian(&alrm->time);
>  
>  	ret = regmap_read(rk808_rtc->regmap, rk808_rtc->creg->int_reg, &int_reg);
>  	if (ret) {
> @@ -257,7 +266,9 @@ static int rk808_rtc_setalarm(struct device *dev, struct rtc_wkalrm *alrm)
>  	dev_dbg(dev, "alrm set RTC date/time %ptRd(%d) %ptRt\n",
>  		&alrm->time, alrm->time.tm_wday, &alrm->time);
>  
> -	gregorian_to_rockchip(&alrm->time);
> +	if (rk808_rtc->nov31_bug)
> +		gregorian_to_rockchip(&alrm->time);
> +
>  	alrm_data[0] = bin2bcd(alrm->time.tm_sec);
>  	alrm_data[1] = bin2bcd(alrm->time.tm_min);
>  	alrm_data[2] = bin2bcd(alrm->time.tm_hour);
> @@ -386,13 +397,24 @@ static int rk808_rtc_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  
>  	switch (rk808->variant) {
> +	case RK805_ID:
> +	case RK816_ID:
> +		rk808_rtc->creg = &rk808_creg;
> +		rk808_rtc->nov31_bug = false;
> +		break;
> +	case RK808_ID:
> +	case RK818_ID:
> +		rk808_rtc->creg = &rk808_creg;
> +		rk808_rtc->nov31_bug = true;
> +		break;
>  	case RK809_ID:
>  	case RK817_ID:
>  		rk808_rtc->creg = &rk817_creg;
> +		rk808_rtc->nov31_bug = false;
>  		break;
>  	default:
> -		rk808_rtc->creg = &rk808_creg;
> -		break;
> +		dev_err(&pdev->dev, "Unsupported RK8xx ID %lx\n", rk808->variant);

This message should be dropped, the code will never be reached.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
