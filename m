Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FDD606A32C
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 21:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fqmkLj/x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4YTe5ai
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=APQ8cRsJo/MappD6n/0WF29KPIlnU4MorC++GHegC9s=; b=fqmkLj/xBd4vo7rCL5BsMqM+1A
	oJVm+Rfalqz7k6qQU2YXpSDuFP9+ziec3yrq7aY98ty8/F0vuF54ikNZiV8yblmytsdiuXeNNP1Pr
	N5PLvVRgS1khdlJhfiHenJr1ooQ03e12OZcJWBw5P6H8eBTboMFz4TNQV15Nck5Rw1gtZ5pAGymI3
	BWDurRA99543zSBCf54XU7s/VU728hhD+9EfLZXxB7vKOJy1sRWY9Oya8UeIh6kWo+gqfCc1NwnnW
	4aa07ojhkbyn0jx4qBJ7aJBvVLc/PosMRba6+1xz95r4jBNdMy5hZQRB+liL/7CqB56edNM1+n11Z
	yrnHssKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrer-0000000Co2c-3Ais;
	Wed, 02 Dec 2026 21:14:33 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYreo-0000000Co1s-08i5
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 21:14:32 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso165081925e9.1
        for <linux-rockchip@lists.infradead.org>; Wed, 02 Dec 2026 13:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246067; x=1796850867; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
        b=M4YTe5aiw5QyF6yKDzEner7/5hGNGq2InGcT8gh5fmZvhXaAcCk9buJOnZ2bjXGHPj
         Jpz1w7ee6goPBcE5RctsLOmdTlLSofuPlunCAXccwYti8wrXZpSzeflOe66kH5EaQS/p
         2wcs0/oeVFvQVzqTK18bmoR6ASRGB+RXBlPvcLXx986Oiu4gGfPpJNx7nPNfZuhm8MWe
         SjUZVm74E/c0ataMGPo3xtZaPjUO03KM/yYBcTICNfKTuOMPd7QsIkMj8/H9hrI13HuT
         Yax7J7jj1eNczPrmmyaAGI8xFK2VfnSzZk8tPfoFMm3Cb4t/6ytz2H5C0/KI+jrnAudW
         3hQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246067; x=1796850867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
        b=wg+rZ0iuAGCq+CTsSwZdXycLAndBctWiKP/PLwClYMy8YVPa+wGva1mQ/T+RT+0xDU
         A8n5r6UFgP6zGdj6BeUlQZpNICFPRu+G2k7Whp5k7WEEFsc4pfpcsE2K+TI1rlDkEnX+
         3W77pLRc8dv2K3iaNoU3I9/EbhnVPvTgqbzK+n7/zSnURGfFDkelNIfesOaqk6Pg8WoW
         GP0lkbIpXttDrz1uWSVXCQibR69a+HXzAZy1evtCaCs2QkXS8kZSbFqTgMv8YZfqWoH0
         V/5VpA531Rx+WGeRL3IY4FHbEvfAT218HRe/Mwezk0tveOTjOfya2kFCwrL43RXZK4Te
         0NHA==
X-Forwarded-Encrypted: i=1; AL+hErGPNCrJnE4LBzmNuRxbQUdsBGz+KVJmXGNuB3tyZuJJYm8BYR104HKUlmFZKhlIgt3z5vuHiFcxY/l+B4mQkQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+SxNVasRZ9lsONmi7q8IqaMzHQDwLeAoHoDlV2U+41R2pTpPWI
	CH05MKiPGbK2heEK+FkS/MX/ZWBOpW/Wy4ju6MRQ3GXSRbDGNqDOW81l
X-Gm-Gg: AZFdTZdmX9622oDFATyY4UsOJHvtJaXXi5TrSAmGpkGPMCHDQh9HLnSDBuzcWTgZT4t
	9H7Ci7S8o5lhVR08rW+cftWhmkSRxFCsGfy2B9jP7DdqsaIX0wbyWiZE8J+zUxmDo5ZVk1gM1+C
	6dgETgdvFBJc/VVui3nsK14RXG148J40f92PWhs90uASFqwVDNKDQhbOxyFhAGh4xlhfQRy6r/c
	kckFzYncMMwo2K+5YK3tdyEXLSwCsHLceQe2z3j/nqCs+4GLcfeD1MGYeiYyNvcOKH8d4HSm92f
	zbhBWf3aaCMloy2ndGXaxRXmITWfXLj3Iyg83r1TJcEEWQ9HOL+z+8z9r+V+NhcvNWgtzGfk3HY
	QUBnhU5qCk/m+sm28Tj5Q4kngQIrD679EWTLKinda2iFW0+mEzSBA8kTeGOv90YoPegnN62eMGO
	lMgRCQRNnbYnJCzX9eMtL+gK4Ddv88GW10+dEyUpbaMeJRfW0des2luZjsDcQJdK3mWo237YdBl
	apWEaPjTX9GKA7dpQv1rVPtjvMVayCddvCqWHmoHCt6jDv5Sh8xDty+rKhQ8xbU2cbyevTm1ejb
	KgMCzjPWLcfeDFW75pIalFoDB7Y/rtUOx4SSQPKN+7AenNZxyk/xe6NFIauOt3bDs+LH/e96t8A
	qjw4NRfDBEhZjUR9u7t0Lw5Z57kOY6MmVpN9gOJoU0o8PKOUKNA87wx9kTmNFaWANhNlG5Rg1RE
	GSJ8lzFs/dGgHB
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr812530825e9.3.1796246067403;
        Wed, 02 Dec 2026 13:14:27 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm16085235e9.10.2026.12.02.13.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:14:26 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andy.yan@rock-chips.com>,
	Liu Ying <victor.liu@nxp.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the hcomponent lbcc
Date: Wed,  2 Dec 2026 22:14:25 +0100
Message-ID: <20261202211425.3026105-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com> <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn> <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_131430_111810_D6F4DD2F 
X-CRM114-Status: UNSURE (   7.90  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Icenowy,

> I wonder where is the panel driver available now.

Just posted, you are in Cc:
https://lore.kernel.org/all/20261202211233.3024959-1-romain.tisserand@gmail.com/

On burst mode, I tried it again today on the GPD XD with this v2
applied: the panel no longer stays black, but the picture is striped.
Non-burst with sync pulses gives a clean, stable picture and survives
suspend, so the panel entry stays non-burst. If the datasheet shows a
flag for burst mode, I'm happy to test it.

Thanks,
Romain

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
