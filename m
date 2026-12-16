Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2985606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 12:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2Eb9OnK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgD03Ndp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xFqKqYx3In2UAwTnBD+QgNU3lDr0g7UFOkj9nIb47r4=; b=t2Eb9OnKPPHMbCvHacNyXSmxcv
	lpyGQEhBPvuWi4lGooeXmLSuWTislN4YG8JjCxM89tp5pgx6rHELd2C/hez5NRIjbciIQBnU7YO+H
	AuxTGEUAAexmxkL5vd4dTCnsoCibjq5TqnHUpyKEHJZKrWc/nywC63FFtm3RNn23Y0nUwK6W+Y2m+
	yX2eyYYrLltxkjwLTS+RFioQRXF+0TgMHIRq4zcx84zmf6Cy5uieakBJONTuMcSkfMzi7MxwiAIOD
	xGFvWJBjqmBiKvlndgEjpmL06qbiVPRJDvDNKlzZOljxU2gPEwpOv73noqbEdCZw5e4lwcWalFMwE
	TkWEnh/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoO7-0000000DkYB-1s81;
	Wed, 16 Dec 2026 12:45:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoO5-0000000DkXv-2kTN;
	Wed, 16 Dec 2026 12:45:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 558D240F59;
	Wed, 16 Dec 2026 12:45:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CE11F00936;
	Wed, 16 Dec 2026 12:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425141;
	bh=ZI4JsXR9kFFJJScbzXwvKGF2g7OqkA94slbD3CKzj0o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZgD03Ndp4zuD8tgWJy2x5utyo+VeoR8H0d1s1oelE/XkFYm47A3epHG6epdiBurPA
	 1yC78yUf+2zm+QN5BDPJ4H27pgFVqwbkVKQWYXua9GYzrnNZzS5w9wYzouKbr5Tune
	 9TXla2+6w1fbbAVh2mFeVY9O1Zudp8CCzCYxlIX/UD/UzAFyKevOLk/U4kASzEn7Hc
	 nUftxJUvSjus9JBW85ICxNKzcjz41iGs8S3RX9m3yoJWvROIOPLk+nTKqG5CDJiKnC
	 umOVo/vCMMmVF/jxftQN841EbHqfGPq7eXbrMfDkQswQB9OHb/C7phJBHPBJr/fZfm
	 FzpgM+5h/zcIA==
Date: Wed, 16 Dec 2026 12:45:35 +0000
From: Lee Jones <lee@kernel.org>
To: aiyengar1990@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/2] regmap: Add an optional lockdep class to struct
 regmap_config
Message-ID: <20261216124535.GM87716@kernel.org>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
 <20261128-syscon-lockdep-v3-1-2c786aa075bf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261128-syscon-lockdep-v3-1-2c786aa075bf@gmail.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Needs a Regmap review.

> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The lockdep class of regmap's own lock is per regmap_init_*() call site.
> Maps made at one call site, such as all syscons, share it, so lockdep
> mixes up their unrelated lock chains.
> 
> Let the caller give each map its own class with config->lock_key.
> 
> Suggested-by: Lee Jones <lee@kernel.org>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/base/regmap/regmap.c | 3 +++
>  include/linux/regmap.h       | 3 +++
>  2 files changed, 6 insertions(+)
> 
> diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
> index 0ba82fcc55bf..3534d27909a0 100644
> --- a/drivers/base/regmap/regmap.c
> +++ b/drivers/base/regmap/regmap.c
> @@ -720,6 +720,9 @@ static int regmap_set_lock(struct regmap *map, const struct regmap_config *confi
>  		return 0;
>  	}
>  
> +	if (config->lock_key)
> +		lock_key = config->lock_key;
> +
>  	if (fast_io) {
>  		if (config->use_raw_spinlock) {
>  			raw_spin_lock_init(&map->raw_spinlock);
> diff --git a/include/linux/regmap.h b/include/linux/regmap.h
> index 6194948ff9ed..872de9b3dcd5 100644
> --- a/include/linux/regmap.h
> +++ b/include/linux/regmap.h
> @@ -347,6 +347,8 @@ typedef void (*regmap_unlock)(void *);
>   * @lock_arg:	  This field is passed as the only argument of lock/unlock
>   *		  functions (ignored in case regular lock/unlock functions
>   *		  are not overridden).
> + * @lock_key:	  Optional lockdep class for regmap's own lock, instead of
> + *		  one per call site. Must stay registered while the map exists.
>   * @max_register: Optional, specifies the maximum valid register address.
>   * @max_register_is_0: Optional, specifies that zero value in @max_register
>   *                     should be taken into account. This is a workaround to
> @@ -445,6 +447,7 @@ struct regmap_config {
>  	regmap_lock lock;
>  	regmap_unlock unlock;
>  	void *lock_arg;
> +	struct lock_class_key *lock_key;
>  
>  	unsigned int max_register;
>  	bool max_register_is_0;
> 
> -- 
> 2.55.0
> 
> 

-- 
Lee Jones

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
