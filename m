Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EB7606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 21:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z0AR5u3K;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nJ2SEwty
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=drcHSbGuscTg7MLV98wK9CZUaL8El+XW8xqvt6TNZTs=; b=z0AR5u3KCWCAGPgTBlws+4b7NE
	9jbywmsb1GJ5MKlYFFXaK0H2/3jLR2QI7vX9uFclnsziFRV0OvvgtNQVjdmmZLzHGWnj90rpYO2Kj
	XxuaA+gTRxLx/XR9p57cZpNFsJliy7zuJ4+JeiNNmOv789yX2tjZF1FdfNsJpKD8lScpgumiB8lS/
	jbWtXfuNxaYuMp/FcMkh0YWFYWB/d/8r/Gk+w2qKxbTpegheWa4+aArmpV4r/AOIfJhJ8knik2r/i
	EvWlpDu7JL01A6PAITeRr3xshT1gdn+qVXLeNIzaOMei+Y8cKqhkxgQ64209kJGOSSPf/y9jiN4Me
	F8wXY31w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc809-00000001zzs-3hnh;
	Fri, 11 Dec 2026 21:18:01 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc807-00000001zzR-1aOT
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 21:18:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797023877;
	bh=Qn73xdo9Uki6zyRLx/8vQ54nuVUtT7LrfNGsw3/o/vs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nJ2SEwtyDOo8+7PEDY7MazUMcVhytmDDGI8KrH7axrIx2u+uA5JxNEaOiN/nCjQ7d
	 l0jufPFOSv8TxI04MIowz6KvlEbd9rdForFDQpBHhX2280XaPQqGxyOUxEYP0ctX9C
	 Co4WGhtiXWjndX4KTsUhK1HnN8eUEmL5jlpvm5yr1rjvCnrCDeNVG6jeZlNbdjiI/4
	 TxgcqPqiaKOtOWXVm4c+XRY7uEUhvKCNBrneipRe/ODs0h3yr9CF/US8+vf2URk9gg
	 mVBcnV+L4LAEN8vo4zljylf+kVBSFLmyXM4TkmyPX3thtW30OybjQgygBjJHZKs0tY
	 dfG3vV8wwQZLw==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E2BB917E02F2;
	Fri, 11 Dec 2026 22:17:56 +0100 (CET)
Message-ID: <11ef0bb2-f12b-438a-b612-f8198267f795@collabora.com>
Date: Fri, 11 Dec 2026 23:17:56 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rockchip-devel 7.4-rc4: no HDMI signal on an LG TV, fbdev client
 involved
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-rockchip@lists.infradead.org
References: <5029d8bc-1ed6-47e8-9f1c-45c33ea2e93e@collabora.com>
 <20261204163221.20977-1-pavone.lawyer@gmail.com>
 <94a6ec0c-8f5c-487e-b03c-c24ccb45c2c2@collabora.com>
 <20261208085508.56715-1-pavone.lawyer@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261208085508.56715-1-pavone.lawyer@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_131759_605282_7C3EAFAC 
X-CRM114-Status: GOOD (  16.29  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

On 12/8/26 10:55 AM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
> On 2026-12-04 23:58, Cristian Ciocaltea wrote:
>> Regardless, I made several improvements to the code and it's worth giving a
>> new test run to the updated branch.
> 
> Done on f462b36a0418 (7.4.0-rc2), set up like run 2 of last time:
> fbdev client on, sway started by greetd, drm.debug=0x4 on the command
> line, cable not touched. The desktop is on the screen. This is one
> boot; the old branch failed three boots out of three this way.
> 
>     0.385  fbdev client, FRL 10x4, 10 bpc
>     0.390  LTS:1, then LTS:2 "set rate=10x4 maxffe=3"
>     0.480  "FRL LTS:P training succeeded"
>    15.465  drm_mode_addfb2, "Trying RGB output format with 8 bpc",
>            rk_hdptx_phy_configure TMDS rate=497750000 bpc=8
>    15.467  "Disabling FRL"
>    15.493  "FRL LTS:P link disabled"
>    15.501  TMDS 497750000, 8 bpc
>    15.510  scrambler enabled, "PHY lane locked"
> 
> None of the -22 lines and no runtime PM underflow. The old log also
> had "Resetting CRTC to restore SCDC status" at 10.90 and 15.28; this
> one has none, so no training is running when sway's first commit
> arrives. From one boot I cannot say whether the race is closed or just
> not hit any more here.

That's good news.

> 
> I have not redone the replug steps from a multi-user.target boot.
> 
>> I also picked a few audio-related fixes from the ML, though the symptoms
>> they were meant to address are not quite similar.
> 
> The Oops is still there, at 7.80 s, NULL pointer at 0x60:
> 
>   pc : mutex_lock+0xc/0x60
>   lr : snd_soc_dapm_add_routes+0x2c/0x8c
>   Call trace:
>    mutex_lock+0xc/0x60 (P)
>    hdmi_dai_probe+0xa8/0x1d8
>    snd_soc_pcm_dai_probe+0x68/0xe4
>    snd_soc_bind_card+0x4b0/0x86c
>    call_soc_bind_card+0x68/0xe0
>    snd_soc_register_card+0xd0/0x100
>    devm_snd_soc_register_card+0x18/0x24
>    simple_parse_of.constprop.0+0x308/0x408 [snd_soc_simple_card]
>    simple_probe+0x60/0x78 [snd_soc_simple_card]

I'm still unable to reproduce, but I investigated further and found no
indication that it might be DRM or hdmi-codec related.

This seems indeed to be related to commit d00ba321499c ("ASoC: soc-core: reset
rtd->num_components after allocation"), which fixes a recent ASoC regression
that is compiler dependent, i.e. it affects kernels built with gcc 15+ or clang
19+.

I've been using gcc 14, which would explain why I'm not seeing this.

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
