Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9664F606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 12:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OTY1wKaV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Uxzc7I7/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cjtp9VmzKyRIRRSnsA9K8GbFJhbvHHMLfNbFZWR+zac=; b=OTY1wKaVtTzuZ52B0oAYY8hviH
	q4pwZuxOKnHM3+W6SnTcWn1ER6vuuQ3Gc7Z3zJ/CnxLTuzYogx2o4I5FOpKL/Aq9V+wHl7ohMBGps
	wyUfr+BSOJMFKNPvhtmuId9TjqwAsQLSwkGt35xlw6JOUkf7dxgHelpWZlC6iFWQtv4L3t9EeLWYf
	oZpTEAwzR2f613oqiCWNtbQMlnJfODLwi/U1+cmN10KQrj0UvxjVPfMLYlg1m0B1puGyXStkEEioN
	UH8bSdewDdDnGuiNHn/nfP5PNU5M0q/qP+EWg8B9SXhi1agXrp8q2XTTFQREhX+U4YT4Y9HddQe8n
	3I8xj21Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS5c-00000000ETb-0Yi4;
	Fri, 04 Dec 2026 12:08:36 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS5Y-00000000ESd-18q8
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 12:08:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796386109;
	bh=sXoYeYAlGSAtZ7dbltPr9XajpeiVEu4g+tKcNBP01Jk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Uxzc7I7/nG/LW/17/AeGGiTpQJW9K2ENQlTpqKqZLzOcSRO8G4J3Pr47g6SmXrL6k
	 nbOowAqdm40HfjIKZxyteNyFwdYZjnfT8RHK9W48qG3BlCTMDMe+U7T9NPOfAZw04A
	 KS5omNEGSbL9a86BqCZX5ruVpSyR0m1YQmxW8rnfNh+9PEBpnq88rJwUl66OcRhxAo
	 jqvERBl58tW5MXWkp+ES+eJz9UEEKpAtEF/1fz3l7OD/8bbEnvwpZb+93ARTMkrOp9
	 dsdidp+V1ZjY7Mm2PTw3FcvJgX2o2kRWFLPSKVNFNvDDl+6uUQQJ3nanottuVzUboV
	 3fbTvZAaSX+AQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0375C17E0192;
	Fri, 04 Dec 2026 13:08:28 +0100 (CET)
Message-ID: <5029d8bc-1ed6-47e8-9f1c-45c33ea2e93e@collabora.com>
Date: Fri, 4 Dec 2026 14:08:28 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rockchip-devel 7.4-rc4: no HDMI signal on an LG TV, fbdev client
 involved
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-rockchip@lists.infradead.org
References: <780DED67-E098-4F6B-AE69-36BDBA980F04@gmail.com>
 <f1c0401c-08a5-4bb0-9630-ab6e6b0fe16b@collabora.com>
 <6064D479-9DB7-46F0-85AD-636937BE7980@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <6064D479-9DB7-46F0-85AD-636937BE7980@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_040832_568871_F14FD154 
X-CRM114-Status: GOOD (  26.33  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

On 12/4/26 8:16 AM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
>> It would help if you could give it a quick try and see whether the
>> issue is still reproducible.
> 
> It is. I built cristicc/hdmi-frl at fa08aea4573a with my board config
> and booted it three times on the ROCK 5B+, same TV, same cable,
> 2560x1440@120.
> 
> With the fbdev client on, two boots of two: the kernel console shows on
> the TV, then the screen goes to "no signal" when the desktop starts.
> The log has the same lines as before, at 33.6 s and at 12.9 s:
> 
> rockchip-hdptx-phy fed60000.phy: invalid hdmi params for phy configure

Hmm, that's totally unexpected. I tested with both Weston and Sway and couldn't
reproduce.

Also verified all the modes supported by my display, including one that is
similar to what you've been using, with both 8 and 10 bpc:

* Mode uses TMDS (+ scrambling) for 8 bpc

[ 2120.722272] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_configure TMDS rate=497750000 bpc=8
[ 2120.770691] rockchip-hdptx-phy fed60000.phy: power_off
[ 2120.790482] rockchip-hdptx-phy fed60000.phy: clk_unprepare
[ 2120.790506] rockchip-hdptx-phy fed60000.phy: PHY disable
[ 2120.790778] rockchip-hdptx-phy fed60000.phy: clk_prepare
[ 2120.790806] rockchip-hdptx-phy fed60000.phy: rk_hdptx_tmds_ropll_cmn_config rate=497750000 mdiv=104 sdiv=1 sdm_en=1 k_sign=1 k=29 lc=84
[ 2120.791372] rockchip-hdptx-phy fed60000.phy: PHY clk ready
[ 2120.791603] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_clk_determine_rate req=497750000 par=24000000 cfg=497750000 dirty=0
[ 2120.791633] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_clk_determine_rate req=497750000 par=24000000 cfg=497750000 dirty=0
[ 2120.791655] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_clk_determine_rate req=497750000 par=24000000 cfg=497750000 dirty=0
[ 2120.791679] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_clk_set_rate req=497750000 par=24000000 cfg=497750000 dirty=0
[ 2120.791700] rockchip-hdptx-phy fed60000.phy: rk_hdptx_tmds_ropll_cmn_config rate=497750000 mdiv=104 sdiv=1 sdm_en=1 k_sign=1 k=29 lc=84
[ 2120.792190] rockchip-hdptx-phy fed60000.phy: PHY clk ready
[ 2120.792240] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_clk_recalc_rate from_pll=497750000
[ 2120.792405] dwhdmiqp-rockchip fde80000.hdmi: dw_hdmi_qp_rockchip_encoder_atomic_enable port=0 tmds=497750000 frl=0x0 bpc=8
[ 2120.798332] dwhdmiqp-rockchip fde80000.hdmi: scrambler enabled
[ 2120.798368] dwhdmiqp-rockchip fde80000.hdmi: dw_hdmi_qp_bridge_atomic_enable mode=HDMI:2560x1440@120Hz fmt=RGB rate=497750000 bpc=8 scramb=1 frl=0x0
[ 2120.798410] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_power_on rate=497750000 bpc=8
[ 2120.798992] rockchip-hdptx-phy fed60000.phy: PHY lane locked

* Mode uses FRL for 10 bpc

[ 2083.998562] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_configure FRL rate=4000000000 bpc=8
[ 2084.001833] rockchip-hdptx-phy fed60000.phy: power_off
[ 2084.006027] rockchip-hdptx-phy fed60000.phy: clk_unprepare
[ 2084.006042] rockchip-hdptx-phy fed60000.phy: PHY disable
[ 2084.006728] rockchip-hdptx-phy fed60000.phy: clk_prepare
[ 2084.006748] rockchip-hdptx-phy fed60000.phy: rk_hdptx_frl_lcpll_cmn_config rate=4000000000
[ 2084.007245] rockchip-hdptx-phy fed60000.phy: PHY clk ready
[ 2084.007640] dwhdmiqp-rockchip fde80000.hdmi: dw_hdmi_qp_rockchip_encoder_atomic_enable port=0 tmds=742500000 frl=10x4 bpc=10
[ 2084.008285] dwhdmiqp-rockchip fde80000.hdmi: dw_hdmi_qp_bridge_atomic_enable mode=HDMI:3840x2160@50Hz fmt=RGB rate=742500000 bpc=10 scramb=0 frl=10x4
[ 2084.008332] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_power_on rate=4000000000 bpc=8
[ 2084.008981] rockchip-hdptx-phy fed60000.phy: PHY lane locked
[ 2084.015250] rockchip-hdptx-phy fed60000.phy: rk_hdptx_phy_configure ffe_level=0

What's your exact use case, i.e. what does "desktop starts" involve?

> dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
> dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
> rockchip-drm display-subsystem: [drm] *ERROR* FRL LTS:2 configure failed: -22
> phy phy-fed60000.phy.6: Runtime PM usage count underflow!
> 
> fb0 is registered at about 0.45 s without any message from the PHY, and the
> console stays visible until the lines above. SCDC read from the TV
> afterwards, in the first of the two boots: 0x20 = 0x03, 0x21 = 0x00,
> 0x31 = 0x00, 0x40 = 0x40.
> 
> With drm_client_lib.active=, one boot: no FRL lines, the desktop is on
> the screen, and SCDC reads 0x20 = 0x03, 0x21 = 0x01, 0x31 = 0x00,
> 0x40 = 0x4f.
> 
> One more thing on this base, in all three boots: a NULL dereference
> when the sound cards probe,
> 
> pc : mutex_lock+0xc/0x60
> lr : snd_soc_dapm_add_routes+0x2c/0x8c
> Call trace:
>  mutex_lock+0xc/0x60 (P)
>  hdmi_dai_probe+0xa8/0x1d8
>  snd_soc_pcm_dai_probe+0x68/0xe4
>  snd_soc_bind_card+0x4b0/0x86c
> 
> between 7 and 15 s. The udev worker dies and a normal reboot then
> hangs. Your branch does not touch sound/ and I do not see this on
> v7.4-rc5 (17 boots today), so I take it to come from the v7.4-rc2
> base. I build with GCC 16.1.1, so it may be what d00ba321499c
> ("ASoC: soc-core: reset rtd->num_components after allocation") fixes
> in v7.4-rc3. I have not tried the branch with that commit on top. The
> boot with the client off has the same Oops and the picture is fine, so
> I do not think it is related to the FRL failure.

Yeah, that seems to be unrelated and should be investigated separately.

> Tell me which debug options you want and I will run them. The three
> logs are ready if you want them.

Please proceed with the following steps:

1. Build the kernel with dynamic debug support (skip if already enabled)
CONFIG_DYNAMIC_DEBUG=y

2. Add the following to the kernel cmdline:
rockchipdrm.dyndbg=+psl dw_hdmi.dyndbg=+psl dw_hdmi_qp.dyndbg=+psl phy_rockchip_samsung_hdptx.dyndbg=+psl

3. Deploy the updated kernel (if needed) and reboot 
4. Unplug the screen from the HDMI port

5. Open a console terminal (via serial or SSH) and run: 
echo 0x4 > /sys/module/drm/parameters/debug

6. Plug the screen back
7. Start your desktop app(s)
8. Wait a few seconds, confirm the issue reproduced
9. Get the kernel log for me to check what's going on

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
