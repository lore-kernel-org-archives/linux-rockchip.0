Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37355606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 21:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0VryE+80;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ampiQfkS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cLTYNNvM8FkGji2w3yI3mdQ3bU4Vc8PQ8N+dkI2QTjo=; b=0VryE+803u5vcC4iqFNHKCpmcp
	s5m5GYQeKF2p1ENLUlrv1HQO2xsdIE0GmMZox9px7syLktld5HQcl7Y9ZhXHWO+vVyazV3QrXHRQ/
	1MuLxYMgP9IUhVFblRRZVrbeH+tFYfRV79yDr0V0yj/xc6yLKsMGKacagGQuLidohlY4DZ/6q9ZUW
	CKMHCzVDq7TP8EEvv390CgpTN1XWi4eKpoBSznRUUSW9GGlhZkJRP+OX3vaqPzvxMREZGjFNoGvKb
	h42cBA2ii7vwogN9OKqi8IlWqVnxuEplMYBOnem1p15ky9JwdxgkOebVMGgkbeky/ndbqzmpHHVC0
	R60Feyog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbId-00000001c22-31v2;
	Fri, 04 Dec 2026 21:58:39 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbIa-00000001c10-3Ucr
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 21:58:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796421514;
	bh=8/7Nc9nVMX1DAUMYvBh2Lp0cLy9ir8pxoY/f46wUkk0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ampiQfkSH+49yUWNiz4f+yd9a7fI9/ChTh5yco+0jFE446ZKFJDT9iN7DStdcfXmG
	 MLaOotff9xkNivCIiRBOZMeCEXdkJqvlJNuiVX9mqIZLqQevW5/Um1IsuCv/I2akSV
	 Hm+qRcf46jSE+lhgUXFD61P4n72Uv8gSbu+owcqjwz7iH0hTXM/Qeb6xKpNCTCbKY9
	 yr85LWdrJe8ipHrmsnsYg9AeVLpxjjpniELoe2LSIuj4KLZvwUCrMBS0B52urU4L0+
	 n9cLHzVxAZVZp5mjnVIzqLcDdVLrra778sjDDVBwfox1snRegl4eZCB2wT0e7ntLxJ
	 NYbhYkUzwo0tQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BE24217E054F;
	Fri, 04 Dec 2026 22:58:34 +0100 (CET)
Message-ID: <94a6ec0c-8f5c-487e-b03c-c24ccb45c2c2@collabora.com>
Date: Fri, 4 Dec 2026 23:58:34 +0200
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
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261204163221.20977-1-pavone.lawyer@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135837_095837_D1048899 
X-CRM114-Status: GOOD (  19.48  )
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

On 12/4/26 6:32 PM, Francesco Saverio Pavone wrote:
> Hi Cristian,
> 
> On 2026-12-04 12:08, Cristian Ciocaltea wrote:
>> What's your exact use case, i.e. what does "desktop starts" involve?
> 
> greetd logs in automatically on tty1 and starts sway 1.12 (wlroots
> 0.20.2). The kernel command line has video=HDMI-A-1:2560x1440@120, and
> sway reports 2560x1440 @ 119.998 Hz, adaptive sync unsupported.
> 
>> Please proceed with the following steps:
> 
> Done, on the same build (fa08aea4573a, 7.4.0-rc2), fbdev client on.
> Two runs. Both logs are attached, with the NIC MAC address masked.
> 
> Run 1, your steps. I booted to multi-user.target so that sway would
> not start before the replug. drm.debug was set at step 5, so the boot
> part of this log has no FRL LTS lines. It did not reproduce:
> 
>   109.26   unplug
>   136.06   replug
>   136.21   "Resetting CRTC to restore SCDC status", FRL 10x4, 10 bpc
>   136.38   the same again
>   140.52   "FRL LTS:3 timed out"
>   149.66   greetd started by hand; CRTC reset again, FRL 10x4
>   149.678  LTS:1, LTS:2
>   149.702  drm_mode_addfb2, then TMDS 497750000 8 bpc is configured
>   149.704  "Disabling FRL", "FRL LTS:3 link disabled"
>   149.71   TMDS 497750000, 8 bpc, scrambling
> 
> The desktop is on the screen after that.
> 
> Run 2, normal boot with sway started by greetd, drm.debug=0x4 on the
> command line, cable not touched. It reproduced, the TV says "no
> signal":
> 
>     0.39   fbdev client, FRL 10x4, 10 bpc
>     0.47   "FRL LTS:P training succeeded"
>    10.90   "Resetting CRTC to restore SCDC status", FRL 10x4
>    11.09   "FRL LTS:P training succeeded"
>    15.28   "Resetting CRTC to restore SCDC status", FRL 10x4
>    15.327  LTS:1
>    15.349  drm_mode_addfb2, "Trying RGB output format with 8 bpc",
>            rk_hdptx_phy_configure TMDS rate=497750000 bpc=8
>    15.352  "Disabling FRL"
>    15.374  "invalid hdmi params for phy configure"
>            "Failed to set PHY FRL rate: -22" (twice)
>            "FRL LTS:2 configure failed: -22"
>            "Runtime PM usage count underflow!"
>    15.378  TMDS 497750000, 8 bpc, scrambling
> 
> What I read in this: in run 2 the first commit with a userspace
> framebuffer, at 8 bpc, arrives while the FRL training started at 15.31
> is between LTS:1 and LTS:2. The PHY gets configured for TMDS and LTS:2
> then asks it for an FRL rate. In run 1 the same commit arrives after
> LTS:2 and nothing fails. I have not checked this against the code.

Thanks for the logs and the preliminary analysis.

I think there's a race between the FRL link-training work and Sway's modeset
from FRL to TMDS.  I'm still not able to reproduce it, presumably because it's
timing related, i.e. the time the LG TV takes to report FLT_READY.

Regardless, I made several improvements to the code and it's worth giving a new
test run to the updated branch.

> The audio Oops is in both logs, at about 7.9 s.

I also picked a few audio-related fixes from the ML, though the symptoms they
were meant to address are not quite similar.

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
