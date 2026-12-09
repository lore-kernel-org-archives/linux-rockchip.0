Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29785606A330
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 20:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBfwJdGh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQeexX6W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s4H8/A12rXxWCIfQX7qcqW6UxIath83iS35qxCsVzO0=; b=RBfwJdGh/3yR/spCQbfdn5shWF
	j0ZXbtVtgHtvxyjSVStbqWiZ4zxauoPf6YwyIsE6cWYOEanKIM0wMgN/t2wSYa4wdh+/HaY4OG6VV
	0dEh56m3z+PZgdQsSrNrImhoO3XmHiAyMN3Jpwl6AoiD1RFn368SZxHsE5/W+xgZTW2G4otnCx+hy
	O81/GTTEQLb9h+7aFZeobtBrv0Z+brR/iIfHTbmskpydDQfygkIetFbWqmE3CHMcf8JBc0cemxZJ2
	3iOCqjxBXEOHrtRJ5MP9dkIHU5hf57OSePp9kyenQuViTNg1hDu6AnU+gAze0dKaFPKOfwWkwKlDY
	EAxgwNvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOko-0000000DJH8-1Gcu;
	Wed, 09 Dec 2026 20:59:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOkm-0000000DJGY-4BFx;
	Wed, 09 Dec 2026 20:59:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF9B160F99;
	Wed,  9 Dec 2026 20:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90E581F0092B;
	Wed,  9 Dec 2026 20:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849947;
	bh=3c5pTjAClfsoeBzEGQW/TR08Yc8vtjg9AYXbCzXH80U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DQeexX6WtVm2cct9rdC3lZouNrbaWYMNSWNVPZyPRjk/jsHVqJxxBZ25/Cw4xklce
	 5Uy3xgeqR+a8Oi5y24SX2nmJmQxgU4Pkxj6UD3j+ORdbmtCrEb9M8LmROeiC1rCt+u
	 +sdKChEFfcAPOZ4z/R1F1qIz9pBPBf1aZY0n1kzp27KrVaqbUh63kqY7SFaadLdWoX
	 p0fvHZrfmKvtNFK1vu/sbaChF9RIsA/RFIGxi87jBCHTAUj5o6Q/toAh2iRzw1VLbG
	 2wf64mobJzy+bPMp6gX580eFeGkWMTf9NMCAbAiS465p9sBiooHqIoQolmIrRFnx31
	 6V1jU5wOrArzA==
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>, 
 Sugar Zhang <sugar.zhang@rock-chips.com>, Takashi Iwai <tiwai@suse.com>, 
 Markus Elfring <Markus.Elfring@web.de>
Cc: sashiko-reviews@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
 kernel-janitors@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>, 
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>, 
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
 Michal Simek <michal.simek@amd.com>
In-Reply-To: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
References: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
Subject: Re: [PATCH v3] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Message-Id: <179683884670.65207.9312921433740578437.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:54:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QJNLP0Ck1qtVw5YX3HSQmCaNNc01L6sHq5LS6COnq1A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD4r5TW8O6xf3/f7z9ckr9yev1uO9l/bwWNG/ri1/b
 V23X5ZR6ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEUpoZ/kd0TutfZ+C6QOK3
 taaEerL5qTyBCb7xxhdYr0nFNL5q2sfIcI1voo7XwVmaMhvf3i//29cx+ff+xI1y8zuVXriXu9r
 c5QAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 12:23:30 +0100, Markus Elfring wrote:
> ASoC: rockchip: pdm: Use devm_clk_get_enabled() in rockchip_pdm_probe()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in rockchip_pdm_probe()
      https://git.kernel.org/broonie/sound/c/9997ab0cb9fa

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
