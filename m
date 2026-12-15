Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12D0606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NcPoq/ZO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySn1qrVI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v+Ki8WQaBbNZbtbO3FvwmqxOosYJy7X7OgitvmHXnkI=; b=NcPoq/ZOcyqAIy1LvtQs4I3p1H
	bxMdgQ1aDvYsH890NrOsFnYmzLNWzrVfYk3tp/sEqeNIk/WxYDHHHT9rVH9b4317KDFWkv3ICBlJJ
	dqsDmsu1vZvOkAWJVbqFnXILp7QtUwtlY0kPiOI99YHJccNlutV39g/ooQZ/Ae+zQz3anMfptNF9p
	R/T6BZ3PK2090/kVw7d/bjhpOgaES02ugi5JerXFJIy1FqEIdQc1mAGjcSsaDqvo6hZA2nmQCR+8b
	QMU4hBxeiA+wKcbt0ZlCq3oVDRYLPk2k2GvE1okPNlu/ohgRq/77J8L4I8O7baisOmIgGz1B6XwX5
	h54Hyk3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPwH-0000000ABdE-1Ple;
	Tue, 15 Dec 2026 10:39:21 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPwE-0000000ABcX-4951
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:39:20 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5570585e9.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331157; x=1797935957; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=ySn1qrVIXSCf0u8pKpzVLq2snHF5VmAINiNlDZY2x292/zPmMvlOijYXKLs5B0+rBm
         TLrgDaJKIZRwB94YWNrccHGJWMSRMZQ43wiPJOVX1J2NeoSHCDVTxZIFPjaf6KGAq4Ie
         JDO6KhlbOK0AbeVq9kduTXkXao348/wrmHNJW5faSLOJGHpMMgdgU0wcRdbxgNUE6fRz
         zY5aiB8yIatK4J0rPn9uIupS8eLwpSUSl8rlTj9g5d2ejAqu/j2UNJbSzMmd/KyPS7gb
         PNOxOMmm44eYGIcaGt6+Cz5/sXVs9Yk1649Sq4t3G/mBvB69AuY2AQJEP/aTaFT4Z0/H
         Z9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331157; x=1797935957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zT8vNjSEDznpEJ86cO2LxMT7DZMXuUo5c31hUd55L/4=;
        b=dZupsS76dw6VnkK2QqfqZFiwcxex/3aKOP+5TtOwkbwApA87i9NG1C4hKG3qnym69S
         ibpH9xBE/Yba9EAOHPv8x2DzoStK1EaIjSX95SC8tw64jW8ksJThb8fcN86Pwpk96gpT
         K9KDAvSPNhGErHn34e12tXx2CskUw+itcinqoWK+2SYRSaxuhHwxIQcmf+3Xj8a1CUgI
         ELlU9T1em6/zad77tRwgqhS95mNEclcU6Ygzat3xWF8Y+bqXu5BtwUCgIGxRLPuXD8cw
         OapT063d+w8fVqMpnzFqo0p29lsR4P8w2NndcZBhvxVIXNZnKOnO4seHVVoCUTr6yQhl
         4ydA==
X-Forwarded-Encrypted: i=1; AL+hErE5WLVjWpH4GIrRnESNZj1flnaJmQS3ITauRSHmKROk9t03T++uVbro9pVUEQN4FfKCE2nkDWcoIUI+RHxrhg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8OMALHsibbQzzcXUCxKrxL/90vplrvvt3FSA/bdyzroGEX34E3
	c3nf81WpvWOwyEl6cfxwKdJwP9npUZfQCgLvgKuy3awx5jRnf5exi2w=
X-Gm-Gg: AZFdTZfmObFZRpyulCiw9SY/ozovTT2vfx6QSQuMmVVL0Wklr1valqWYr4MGg4DT9aT
	Re/xIOcsfDJDm83ceSeaTV3/E4wzQtkz9pCodI+bM33R2ZhcaIfFINey+x/qmoq93LUK4A593r9
	PGF/g7UwTD2mvEcTYYwbsTdHKxjJG9EyoN43mE3QySvX9hVAiD8bUzqg9kehY7UP25SQEWVsRR7
	CO/kOCD5aU1L8kvSVs9J9UekeVgQYwWOWQZl3zPcw/s3E3ehPHUHUwV6fdt8fO05x3I3Db3Xybl
	jaT8kLIFvwB5UM+uXK3F+F/qAk2AvWP+dYcaSaFRlAnGy1hkuGmEvn515cFzwgVs7jfbG48/bdt
	5ZJz3z1xL6pUBcfF3Q+X5tLtQPdbVuklTZcaIqv/FXhdoFL8QgzRlIfD1GTS+hPlQWDy4nbJJXA
	d8DPubs8Ygowht+lh/uK58yjDMwx+/nb54/C3yzQXCJ4LVzP5+work80LwAnYeExSYC8xpy8WWo
	PafS83edEAlHnFnsu+nR1KzqivecQmrHwBo7qMguSTmvRhIKQ8S4kQN27uDpLy/XP2mA4OPeHOI
	Ge79m3YYiN9BF3gePU90GgFZHuXYGkLivcnvnaDzlOOynHM6Vo4aLhiNpf0wmA6SU52e6cUk9Db
	qlegbdLEyNTam6KoOegr3O6Q892+URwPy+YvcEDYI
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr166083515e9.35.1797331156916;
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm72021595e9.7.2026.12.15.02.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:39:16 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Tue, 15 Dec 2026 11:39:13 +0100
Message-ID: <20261215103913.10914-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-3-gianfranco.mariotti94@gmail.com> <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023919_101592_13EEEA1D 
X-CRM114-Status: GOOD (  17.31  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On Tue, Dec 15, 2026 at 02:30:12PM +0800, Chaoyi Chen wrote:
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> > +	usleep_range(10000, 11000);
> > +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> > +	usleep_range(10000, 11000);
> > +
>
> Wrap this code with if (r628->reset_gpio) {}

Makes sense, that also avoids the 40 ms delay when reset-gpios is not
present.

> > +static void rk628_cru_init(struct rk628 *rk628)
> > +{
> > +	unsigned int val = 0;
> > +	bool mcu_mode;
> > +
> > +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> > +	mcu_mode = !(val & I2C_ONLY_FLAG);
>
> The mcu_mode is very likely 0? In this case, no additional read is needed.

True, when driven from Linux over I2C it is always in I2C-only mode, so
I'll drop the GRF_SYSTEM_STATUS0 read and just check rk628->version.

> > +	if (rk628->version != RK628D_VERSION)
> > +		return 0;
> > +
> > +	if (adj->clock <= 0)
> > +		return -EINVAL;
> > +
>
> Do we really need this check? It seems no one does that.

Agreed, mode_valid() already checks the clock range so I'll drop it.

> > +static void rk628_bridge_atomic_disable(struct drm_bridge *bridge,
> > +					struct drm_atomic_commit *state)
> > +{
> > +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> > +
> > +	if (!rk628->powered)
> > +		return;
> > +
> > +	rk628_lvds_disable(rk628);
> > +	regmap_write(rk628->regmap, GRF_SCALER_CON0, SCL_EN(0));
>
> I think it's rk628_post_process_disable()? Add a simple helper inline
> function for it?
>
> > +	regmap_update_bits(rk628->regmap, HDMI_RX_DMI_DISABLE_IF,
> > +			   VID_ENABLE_MASK, VID_ENABLE(0));
>
> And rk628_hdmirx_disable()?

Will add both helpers in v3.

Thanks,
Gianfranco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
