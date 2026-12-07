Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1507606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 20:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1zIoGeA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyjtUOhJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Da4Qy1+Nld9xD6kX7vNIMWP0ioj7wUg+XTlwVaLnaZo=; b=X1zIoGeAYH8kgYMlC6NrNleIhH
	hGQmxjNzNuAqGvEWEicwObAmjDjdUWHLSCrROeZR2Y9KlXfJaFv8Hl9H9hHvjLu1z8N7nqbyrpmmV
	VB3QFwVDwgxyQIgEaCCcMrrxgofVvS9DWHMj41wO4JFTGANCzvHfuBerQHtp43ZmZlYhnk3KqhDi1
	30wg9t6Mt5rZUKXXOWj/KKSDlvUA4xFahV6P03V1neo4dem9TR2/uDuBpV5EuMFWRRpQsm64b3xoK
	S9UI7Lt9rY/0hKwX5/HMJQ4vKQrvdB0CWIAEPZ0u4rXATJJy7mfQFdv68DqqGuWeGZGY8++Q4T6Zm
	ApddZ0tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf8x-00000007CS7-1rWa;
	Mon, 07 Dec 2026 20:17:03 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf8u-00000007CRH-3BnT
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 20:17:02 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so389261a12.0
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 12:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674619; cv=none;
        d=google.com; s=arc-20260327;
        b=NV94yDqyDEqOPh9LTMiL319RfnCQt6GCBo/OszmlgwEGNUjyy1qMRm8yzPOqvjWF8b
         0EpcNazeybSF5avlp8W+E+4Q1EPd5W5H4LbBz0kJmNgrIvIM/V+9Vb6FaTQwLg/OSwHV
         i+yWMf0eQlhTbsarWr/SaSjgMyLlLvDDfiOqZ9Crqe10OBSh1B5NJ9+jwbiKvGgtt2Qm
         +UvgM9xxq8QJqXWBT9UzufO4D2sx0lbAX5J7KAU86N+CNmwbS6NbvS/dbeOCx2Q7P6M2
         +2aGATvYJw/mXugYzYMekQW6CEduiywCA4AAXXwyihKL/W3MSCWcOt3kQNX2CtmhK5r/
         I75A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        fh=pgcqHoXkhLJQUNjxrr+dbtBImdy2YoHwXshY1/5rPtU=;
        b=nY00xiGA8IMlUtM+7RlpfmpeKpNd10O6X4DYY9Mea9esRXghy3I+Byf34ZYf3FIHKZ
         R0ijnTEaH/HrWj/5q5J38/h+iXTC3pf7Y10XcsCBUuAEWr1eLagsxylSvQAbx9wFtjeX
         kf4m2xZ7BClC83AdMpdYnTsVKK/4cRBbS/zIjLUjCBSiG8PKI4yfBPGq+vbtDQ8wBU7/
         fC/dHxLMGDu7YwWLodEzEp13BGPwQMSqPQKblhYeqTQ0GLF3RcmPUPdW6nOJZFIeREuo
         H7xwQD/Mr2bPEjzRLwY/Q/I3PRKeeu1fRY2/V+bF/Ra1poSMglKRxfXtzaEQgBg+iZR/
         71Og==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674619; x=1797279419; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        b=wyjtUOhJCFq34LzC0e14OwSaPDyZPxdvLQRgziCxB0hVO8jKCQ9hCyRioy7whkmkUs
         GJjiCovhf7VT0tqANw5r7sof7NBYL4uwQmnB2SRn9jdwp3jeDm0U8eYk9ARqnPmgjlwB
         +7cGtwa+XhcJTBKShvwMfNQBO/9rF5pS2WwGXE2z1XmpiUjE+ltkLs2yEL+rY5oEQs7l
         Nf2Q7kviUP/qQ1Cju6eQPS6VnndOV3U9O9deNG7pXcANkZoDPb1Li7dLRsQL3QwkORGM
         rAolcBJZXmdOXnF6mJMZmriLe5zWEI+Ke+9Xs3IfgQBj/8PdXMf+NEe2V3jL1nnSVcBO
         DK1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674619; x=1797279419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
        b=hjmxcqa8pTuc/1VVXG+B1+qFpBi4A05N1wRSU7UFx4FLiyLSDT6gQm5DKIDKCVMe/w
         zQY7xfFjxQFgCNqneiif8PpCpkFfCJ7yChtHyunbLWYmblG5+82HHAqC/daurxa8kIt8
         cBD9i3OviJo+cSUZblM0ZUORvsp9ma1IcMm/ibYAw5QOFE6npfilWwb2RD2J+YdcTnnt
         rmzuzGN0fA013oq+wh6CQuBuAno6mZyJCtjBWbYfxMsXFzMku1Qf+I9ty5bNe7uEqkpq
         OVUTo3pUKAZIlbJ/iCq3R00LyPxD+/PrzOL61CYKdnNWQsY7nVbnf9fzkYbPTm6HK0OT
         9CTg==
X-Forwarded-Encrypted: i=1; AL+hErEjlBUhYHZNAvk95RQGoGEspQcNwFpOyGlMziRxgwIpOaOdD/vz4FvrGJok1CvkARLNxN2qDKMTs1PYRwAz/w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8PgVyEWJZerUjuW9NsJpZ3waBv0M8akQnw98arV2S14/MdVPSm
	wHpkejWPUnAwSVk+v3H0vhp8NiuR0Jnk83JxRa6n+HBPmHqF5v0ITEQ1eZ+bwHzvY0zA8qW2Gqo
	PZpPmO4cy6xL6rznJoN7QuwnS9CkowP4=
X-Gm-Gg: AZFdTZfBG0aO810oqLn4dxOH3l8nrDMePbTExIHdndugR07fl0YXlQmbEARud08+3jp
	VNxA3WTk83zIPUDaiPeJdWf9ZNo5sWsEvDiYvhE6DpJxRGaK6ckhK4xF67HV3bAeLgQn/HonxrR
	0I7gGzkTDdIEBJaoARuBzC9p4qyoSKIO5k+lU5OZSoHQ3qAY9sTFhmvocvXPsyti+y7vCUjRXCI
	mZghWRpU1yFi3QblKtbvFeUPrhMDdP2dl34gZJetm/bT0Bgl1XYPeyraWZIKANEchJ+P4AHF6gO
	Ckz6sW7pHurJZMARonvBLhNTnPh320GTyVBzE0r4alWhJEZm99LNEPlKtiXcaKIjuSIZA2+VvjH
	xJ05qYjQEX7UNnFt/VGZV5N10CpCQHKRNwzO2HWv9HcC048ad/pTJRbk7fdDS4sOvZFyQyi99lU
	e8qG+FejpWHCMmsbgElI9ejRcSiSXhw0FktBRDtelMWwkxDZbq3jwFBkvKB+iLbZ1m3QvjyPTA1
	0YTYBsr+fRJfk4OBGfx/lh6V/iniIMdAadXxWo=
X-Received: by 2002:a05:6a20:6a0c:b0:3eb:5240:b62 with SMTP id
 adf61e73a8af0-41562f108b6mr11349255637.78.1796674619036; Mon, 07 Dec 2026
 12:16:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com> <20261204111712.14198-1-imselfish@stek29.rocks>
In-Reply-To: <20261204111712.14198-1-imselfish@stek29.rocks>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Mon, 7 Dec 2026 21:16:47 +0100
X-Gm-Features: Aa3M54o14ZBhqD4wCgIPmtB-cmueEWfLPeofZBYm3xJzJN8M35w6vulvAj1e5J4
Message-ID: <CAPSPb=ss=ztGPg+cROFA=7k9a-tDoE5PLUxgHH9dj7oYgyToRw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX
 V58 board
To: Viktor Oreshkin <imselfish@stek29.rocks>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_121700_810831_844BB9A1 
X-CRM114-Status: GOOD (  33.59  )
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
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, dri-devel@lists.freedesktop.org, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>, Alexey Charkov <alchark@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Viktor,

On Fri, 4 Dec 2026 at 12:17, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Hi Joachim,
>
> On Tue, Dec 1, 2026 at 16:34 UTC, Joachim Eastwood wrote:
> > This patch series is an attempt to fix the broken HDMI out on the H96
> > MAX V58 board. On this board the on-chip DDC controller doesn't manage
> > to read the EDID from the connected monitor. The root cause of this is
> > not known. I attempted enable pull-ups and lower the DDC speed but it
> > makes no difference. So the solution is to use a i2c-gpio driver on the
> > same DDC pins.
>
> I ran into the same EDID timeout while adding this board to Armbian,
> but on my unit just enabling the internal pull-ups on the DDC pins was
> enough to get the on-chip DDC controller working, and Armbian now
> carries this DT change for the H96 Max V58 [1]:
>
>         &hdmi0 {
>                 pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
>                              &hdmim0_tx0_scl_pu &hdmim0_tx0_sda_pu
>                              &hdmi0_tx_on_h>;
>         };
>
>         &pinctrl {
>                 hdmi {
>                         hdmim0_tx0_scl_pu: hdmim0-tx0-scl-pu {
>                                 rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
>                         };
>
>                         hdmim0_tx0_sda_pu: hdmim0-tx0-sda-pu {
>                                 rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
>                         };
>                 };
>         };
>
> Tested on Armbian's v7.3.7 kernel, with no driver changes for this.
> With the pull-ups, EDID reads were reliable and 4K60, 1440p144, hotplug
> and audio worked just fine, while with the default no-bias config on
> the same setup every EDID read failed with -EAGAIN.
>
> To be fair, I've only tested this on one board with one monitor, and
> without a schematic I can't tell what else is on the DDC lines, so it
> may depend on the setup.

The pinctrl settings above actually works for me as well. That was
surprising. Thanks a lot for sharing this :)

> Do you remember what your pull-up attempt was exactly? It would be
> interesting to know whether the snippet above works with your setup.

I am pretty sure I tested with pull-ups, but I guess something must have
been different. But this best outcome I guess. I will respin the series,
dropping the drm changes since this board apparently can use the i2c
controller in dw-hdmi-qp.

I have tried it on two different TVs now. An old Samsung and a recent LG.
Both work with no issue.

> > Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.
>
> FWIW, my earlier workaround also used i2c-gpio on these pins, but with
> the pull-ups enabled; I never tried it with pcfg_pull_none as in
> patch 3.
>
> One advantage of i2c-gpio: the internal controller can't do DDC/CI.
> dw-hdmi-qp returns -EOPNOTSUPP for address 0x37, so with only the
> pull-ups, tools like ddcutil can't control the monitor. Over i2c-gpio
> on the same pins it works: I could read and set brightness and volume.
>
> So for me the pull-ups were enough for EDID, but i2c-gpio also gives
> DDC/CI. I'm not sure which is preferred here.

My main concern is to get EDID working as the H96 as a TV box is kinda
useless without it.

Have you tested CEC, btw?
I kinda suspect it is broken. But maybe just adding a pull-up will fix it(?).

> Patch 4 is the same as what Armbian enables for audio.
>
> [1] https://github.com/armbian/build/pull/11671

I see that you have some other fixes for the H96 as well. I would
be nice to mainline these as well.


best regards,
Joachim Eastwood

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
