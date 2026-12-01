Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96161606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 19:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uzHzTHc/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsJdfQIK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VfXm0naVlE+ZOJ56HW9gHYKuNpMBPRXe0z4FawjqOV8=; b=uzHzTHc/I9syCmkPkeu0W1xUPT
	tSUlfp/IEOhYKasl1o37YnDXjuULqZW4zaMev9jjj3eLVGCX0F8sxFxX5gxZ7XSPYCnw8XdXsjYmc
	TQVHgSCu4RMPNglgoHNycqhfU6pA+O0XmMvWmDq1UH5hy6+rCBagMcpvE597wydeHR4rTytffqKOG
	W/bcQLx0cCysC7VMIvx721l//n5f8xTK3GRGVdn+z7Q9yy4FiPtXJZs/gjpf/aAEoyKQzwmZe95Ss
	lZ/ECUe79VPQRv0z+lC26ScisAXMBQWs90lLtXCacmWPISvB2SLDghCQNVC/NBbaRHIEpoBehsc4v
	cGvnJspg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSD-00000009CiF-0flj;
	Tue, 01 Dec 2026 19:23:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTS9-00000009Ceu-4AHM;
	Tue, 01 Dec 2026 19:23:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BABB54346D;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153029;
	b=PhI2r67mbtksDulcA8euYyGKCDDdRJ3ivVbk6hEhK0214bA9ELhz4Mfy+V59/UwjlNAa
	 q3gj/P1LADCHMWuOmUrHqpcTc7haKYC1Rjl+7mcVIL3yVSxyhA99l9Y7sAV5Fm08RsD/W
	 xjGaRec6NretK48TGENuCmrGvlgyQhRwaBgdXuWcivXHR7Q/KbDghmDuaBfOlaIovPfqa
	 xv0g+ZHqcDGpoV7PvNDyWz7vlxI2cIkN2KsknbNmQU20iv1yic/mbsguwp9r5fv8LtCid
	 rXG5CCp1475qYtPeanjYyoEJbUrhFagg31vbODxakJMScg77g2My/TJyNTZMU4V7DDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153029;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9dT6RBETpnlTsNys/m4VB2MjeeyoG2cP1EKbnKKJOYo=;
	b=HFI1zkXpzHusyt9lUQaS9AIW4+NII9+Q5XctvSTubqNow1Lz2jkHiSrTkkxuj8tnjQAg
	 P3s7hhVFYTRpuekcaxq9nhNN71zlTMv+WtxYCbA5u+IEAcjs5BH1tNYsyrN7SebdpuVwH
	 kR+31HBQo2827L3wta6vTFOEYZzltDfFOt0/AFL6lWuiiFWc4kHT6BROaHBozuRQiAa73
	 qw7/tbMLyPOSDQ2Euwm/csrpY04yL0Ldm86sZadsWuAJQO7WuxqwT364MYHbdnnzhyPIv
	 da80sD+0AmQIcFi2M6Ur4k4cGjLPtUuGh1dllEvSHyKg8/+Ps/AgzsWk/i8SpSj+P2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1E4B1F00926;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153029;
	bh=9dT6RBETpnlTsNys/m4VB2MjeeyoG2cP1EKbnKKJOYo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SsJdfQIKf19riYmrvh+q+FBdr6Fh5dL3yhb8wlpZHXWa4zN9NSFIMViJ2bGQEiCsT
	 9O92CD6WF+9Yu7Vb9sijDvqIWHyvPJSxLx/r46cuab0Os7OqTPoC661QPCjjMy8nXN
	 zKNIn++Aar3Y84Y8SYWT6BSg/XjX63Afm0L2QEeIcFIAxGLrlxcHDu0lMWQ+xgoZOP
	 1bt7oCWOGQznq+gkT4oxpJgDQcLcoZMDYviCPz27q6eIvgJhb4gMWgq2i5ulkujc9u
	 8f/AnYLrf6dl7tw8S9h58D5rEVGywhs91xfQ1i0xZ8UJSSnhMcjPMPRyE49tRyTbY/
	 hjMOWMinJ/28w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 522CA4EFDD;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:32 +0400
Subject: [PATCH 1/6] ASoC: bcm: bcm63xx-pcm-whistler: Fix dma_desc leak and
 double free
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-s2p-asoc-misc-v1-1-eda774714731@mbzuai.ac.ae>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1875;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=45+VV/iSU6nZtAgWVlzVl19ANgi8g8ALBtUp61WVENM=;
 b=WOeb4raj1+NaWTlf6jhhrg4SluYXkmvciYujrJ6I52XTybcD//rsW13jrsZBYrquZlm6lCkgI
 sKVSypqWHxKAYYceYrMbnQpptXJoW3oZMsmhAFAvJ0X8KCyugUJ6LsA
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

bcm63xx_pcm_hw_params() allocates a new i2s_dma_desc on every call and
stores it as the DMA data of the CPU DAI. The PCM core allows
hw_params to be called again in the SETUP and PREPARED states without
a hw_free in between, so the descriptor from the previous call is
overwritten and leaked.

bcm63xx_pcm_hw_free() frees the descriptor but leaves the pointer in
the DAI. hw_free can run again without a new allocation, for example
when snd_pcm_hw_params() fails in snd_pcm_hw_refine() and calls the
hw_free op from its error path. The stale pointer is then passed to
kfree() a second time.

Keep the existing descriptor when hw_params is called again, and clear
the DAI DMA data after the descriptor has been freed.

Fixes: 88eb404ccc3e ("ASoC: brcm: Add DSL/PON SoC audio driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/bcm/bcm63xx-pcm-whistler.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/bcm/bcm63xx-pcm-whistler.c b/sound/soc/bcm/bcm63xx-pcm-whistler.c
index a40f6bed69c6..3449525dfaf7 100644
--- a/sound/soc/bcm/bcm63xx-pcm-whistler.c
+++ b/sound/soc/bcm/bcm63xx-pcm-whistler.c
@@ -48,6 +48,10 @@ static int bcm63xx_pcm_hw_params(struct snd_soc_component *component,
 	struct i2s_dma_desc *dma_desc;
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 
+	dma_desc = snd_soc_dai_get_dma_data(snd_soc_rtd_to_cpu(rtd, 0), substream);
+	if (dma_desc)
+		return 0;
+
 	dma_desc = kzalloc_obj(*dma_desc, GFP_NOWAIT);
 	if (!dma_desc)
 		return -ENOMEM;
@@ -65,6 +69,7 @@ static int bcm63xx_pcm_hw_free(struct snd_soc_component *component,
 
 	dma_desc = snd_soc_dai_get_dma_data(snd_soc_rtd_to_cpu(rtd, 0), substream);
 	kfree(dma_desc);
+	snd_soc_dai_set_dma_data(snd_soc_rtd_to_cpu(rtd, 0), substream, NULL);
 
 	return 0;
 }

-- 
Git-157)



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
