Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C44606A32C
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 18:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wb42aIvk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TLQTikcP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IZpTYxQ5GBhAClL8Qyq2TfBiSLgn9WGusi690Sz1Abo=; b=wb42aIvk3qpn02U68n01SFVQH8
	wjCUSNmhIneHbwVbVIokRxlTqS2du1+PxnoBesq/vFxmYiQe18h6hgfv1tCaYrFOghkGh4hmvZsRj
	d5PCviO8mhtU7hxRKYlS4RjdgdxZD0u4GCBc4ZZN6FJZmXJ5RM+QTJXdH8yzEqHbl408hizUpV7J3
	DbdaFxGnsTbk8kz0HuuGAV9A3I/wIOSFv+Wz6R3csYEKYih13v+kmuct+OpNcmMZA5EudxP3S2pvi
	ManBM2zZds8q67MxBm+43Eq13el8AxU0u5epiuIxeGGADJiaXh4Qf8a2qJnB+vxtQrgEcKjCGQcZE
	23lvawug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoyK-0000000CWhp-4BUf;
	Wed, 02 Dec 2026 18:22:28 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoyH-0000000CWh5-3ivM
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 18:22:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796235743;
	bh=H5J/vcuoOPLr3BSAeo95xW4rHSeY8UqzMuJNOQj2rcI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TLQTikcPoSvhaCVUfDRdgewziiLugxIsB/sb2+qZmkN70Oyt1Io0VWGbN0AaXg4eK
	 ZHA3/wThj0I0CVahpPVsF/e+mHCCxsQ0eV4yBLhSdQzcSsihWD5MEOqjiApT30D29s
	 QNyKpMtGJgqD1slYVNGfYewoM6oA0HgLbonBgAQsebjUsv0W4aVbnTFBt+oFa/FOTQ
	 aCag84x+KzsQf84WRsMJMfNKs1kSyCND6fy+aAhakACZUC2ij1ZITOK3/7R7xJfdHh
	 gA3qRxwHxAU+BfP4spyrd2vyCPWbl5Ddc/qmz7NIL5YqDzKttys1ZTpfHfwU8NCTzm
	 Qd4gErRFskhTQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A4F4E17E079B;
	Wed, 02 Dec 2026 19:22:23 +0100 (CET)
Message-ID: <f1c0401c-08a5-4bb0-9630-ab6e6b0fe16b@collabora.com>
Date: Wed, 2 Dec 2026 20:22:23 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rockchip-devel 7.4-rc4: no HDMI signal on an LG TV, fbdev client
 involved
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-rockchip@lists.infradead.org
References: <780DED67-E098-4F6B-AE69-36BDBA980F04@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <780DED67-E098-4F6B-AE69-36BDBA980F04@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_102226_089503_87C1881B 
X-CRM114-Status: GOOD (  23.11  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

On 11/29/26 11:37 AM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
> On a ROCK 5B+ with v7.4-rc4 plus a squash of rockchip-devel at
> 98ed5f9da2de and my board patches, HDMI0 to an LG TV stays black at
> 2560x1440@120 (RGB 8 bpc, 497.75 MHz TMDS). The HDMI files are the ones
> from your branch; the HDPTX PHY differs only by removed dev_dbg lines.
> Same board, cable and TV work with the July branch (21fb387f5888, on
> 7.2-rc5). Plain v7.4-rc4 with the same config and command line also
> locks at this mode.
> 
> Most boots log:
> 
>  rockchip-hdptx-phy fed60000.phy: invalid hdmi params for phy configure
>  dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
>  dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
>  rockchip-drm display-subsystem: [drm] *ERROR* FRL LTS:2 configure failed: -22
>  phy phy-fed60000.phy.6: Runtime PM usage count underflow!
> 
> One boot had an FRL LTS:3 timeout instead. Later modesets look fine from
> the kernel side (TMDS, scrambler enabled, frl=0x0), but the picture
> does not come back, and 1080p60 on the same boot gave no signal either.
> Reading SCDC from the TV in that state, status flags (0x40) are 0x40
> and scrambler status (0x21) is 0x00: no clock detected, no channel
> lock. On the July branch the same registers read 0x4f and 0x01.
> 
> Booting with drm_client_lib.active= and nothing else changed, there is
> no FRL attempt, SCDC reads 0x4f and 0x01, and the picture is there.
> After a switch to 1080p60 and back SCDC still reads 0x4f and 0x01; I
> did not look at the screen for that step.
> 
> I do not know which modeset starts the FRL attempt, nor why the link
> does not recover afterwards.
> 
> With the changes up to the current head (18db57aaeb6c) applied on top,
> the log and the SCDC values are the same. I can run patches or collect
> more state if you tell me what you need.

Because of some external infrastructure issues, I'm currently unable to access
any of the CI build artifacts.  It's entirely possible that a regression slipped
in during the rebase.  I plan to reintegrate all the HDMI patches, since some
newer versions have been applied upstream, and I also have some FRL updates in
my personal development branch.

Until that's done, I've pushed my latest work here:

  https://gitlab.collabora.com/hardware-enablement/rockchip-3588/linux/-/commits/cristicc/hdmi-frl

The branch contains only the HDMI patches applied on top of a recent
drm-misc-next tree (not the very latest, but it should apply cleanly if an
update is needed later).  Since this is still WIP, it's not well tested, though
I haven't found any obvious issues so far.

It would help if you could give it a quick try and see whether the issue is
still reproducible.  If it is, I'll likely need your help investigating further
(e.g. enabling some debug options, collecting logs, etc.).

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
