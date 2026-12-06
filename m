Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A29606A321
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 22:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0uqTwtPH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwApuNVy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=teTkRY+9iJil8VLezUqA6sNwnwU/NvckE5Chrnr9EMM=; b=0uqTwtPHeqJep3v1f3oR2hiwdW
	+onKeeKJifqg45tz/408zhzvBQ8egzASLrvcCQhTXqTk1urmj1Jy3wgGUDm8ilFcvv8UvMDdXHIDo
	MWRvsQoFtmaNZ28PupUdf6bYZWfmtIXhPKyZ4tNSUCRmm+2cXWcXUNW2mOMuzoZ0iZ96i4CmrrW0C
	YpEz6VTumxaarWzeOUlbQ/jnO6XZeUqH7nSOlK2J6v4nLoOUCducFozrYjvgdaGHDt41+trrsPHhx
	tcHHw1euCc9WxF5Bp1OXy9d0fQioTaZYVfj/7TFV2VrtB/dgH916rxx2jdyCi+tYlH+UZXoIKSRv7
	rFBhy9LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKzJ-00000004BFJ-37Ee;
	Sun, 06 Dec 2026 22:45:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKzI-00000004BEy-1HKD;
	Sun, 06 Dec 2026 22:45:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2AA94433A;
	Sun,  6 Dec 2026 22:45:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F201F0092B;
	Sun,  6 Dec 2026 22:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597143;
	bh=YmBDV/vSvtmTNLPfHK1XdXE4clk8Mvmbf+acdqrx9kY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nwApuNVydNJCBWo6CNvAeixqxr/RJMDzG84XhnS6CvGZnwKQUqKyL0dBdMu/4HeMI
	 esdx3SAzLgYQUpIiDBix8aR+ovQNMU7OMRQ/WVBEVh8DJRYZzZyyljr7O5mb8zRkC4
	 R94VG9vhGnrztKQejNtfSYhohJ+ojNndWo1zEurKy8uHXqvxt2VppbRJbpEn/2TUCc
	 r/U4mF8mePTTDIEKXod9Ts6jVGzklAVnyzBkxx25u9Kk3GuqrBajWlqdtjYINjxUQw
	 tk0zh22Ueuu8Wl9nEwECZ2ZWgJIwA4jerwmVmmOby08s1/nt5CvDPIZrRqwrSLj7Ey
	 5AZaWVEXZJxVw==
Date: Sun, 6 Dec 2026 22:45:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-iio@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume
 failure
Message-ID: <20261206224538.69e46b41@jic23-hlaptop>
In-Reply-To: <20261204111238.425-1-akshatrawat095@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 11:12:37 +0000
Akshat Rawat <akshatrawat095@gmail.com> wrote:

> In rockchip_saradc_resume(), info->vref is enabled before preparing and
> enabling info->pclk and info->clk. If enabling either clock fails, the
> error paths return without disabling info->vref, leaving its enable
> count unbalanced.
> 
> Add an error unwind path to disable info->pclk (when enabling info->clk
> fails) and info->vref, matching rockchip_saradc_suspend().
> 
> Fixes: 44d6f2ef94f9 ("iio: adc: add driver for Rockchip saradc")
> Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
Applied to the testing branch of iio.git, so lined up for next merge window.

Thanks,

Jonathan

> ---
> 
> Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
> CONFIG_PM_SLEEP=y and CONFIG_PM=n; not tested on hardware.
> 
>  drivers/iio/adc/rockchip_saradc.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
> index 5c45fae11890..f2f901017359 100644
> --- a/drivers/iio/adc/rockchip_saradc.c
> +++ b/drivers/iio/adc/rockchip_saradc.c
> @@ -613,12 +613,18 @@ static int rockchip_saradc_resume(struct device *dev)
>  
>  	ret = clk_prepare_enable(info->pclk);
>  	if (ret)
> -		return ret;
> +		goto err_disable_vref;
>  
>  	ret = clk_prepare_enable(info->clk);
>  	if (ret)
> -		clk_disable_unprepare(info->pclk);
> +		goto err_disable_pclk;
> +
> +	return 0;
>  
> +err_disable_pclk:
> +	clk_disable_unprepare(info->pclk);
> +err_disable_vref:
> +	regulator_disable(info->vref);
>  	return ret;
>  }
>  
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
