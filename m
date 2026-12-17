Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A05A606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 11:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hVZzLQTE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqOb2oJN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KufGG5nYhxOICJMUA33kDIVgvzhP7gfTkI5f/yji6pk=; b=hVZzLQTEPR9sIozJaNRWm3D2B3
	gIdBSRVCxe3zHxdCBJfGY5kr/CJ9mDdOv56vyDZkBRBKA2nJM035sywf4+tmiZXCa9rDP3zn+dAYf
	lpMHDGosdbVgqfPHtt8fe6AS1sjf596ekc4zWXcPJHZcb4pjgg/cfzrKWDLz6zTup+uG9keFeOJkt
	XNwfwekIM0pPgJgYOScQc2w67hZqqPESrixwq1ysL0yueyST/5NWedlvisBc+jqTIxUZM1efR0mWJ
	Zn+cy5o07gHIv0I1e8lGY+QIpKF3WHv+AaccaA2bYjAi/RKSN23YHQ6cg864+poomN6RW6BWi3NHH
	ORSt6+Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVkV-000000026gP-3JFQ;
	Fri, 18 Dec 2026 11:03:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVjX-000000026cA-3H9N;
	Fri, 18 Dec 2026 11:02:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B79741847;
	Fri, 18 Dec 2026 11:02:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95AE71F000DA;
	Fri, 18 Dec 2026 11:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591762;
	bh=BMK5YcoNRif0CqBBKI9Eu2ROHpa/LzDpPCC5aB4BYV4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XqOb2oJNW92URosLY0BOwh7t553mWVZ4JAYfLQtr/m48rzfPNbPBLDY/OrQLAz6BR
	 +S2a+mrgimtk/LQPKIsBv1Ljz2H+QaTdyPOaFE+uAb4NowtlZqGRssThQJz7hHhK5b
	 xYbJqpz0/UqR/hDGUIH6fCwCT+ya8BANKdL0sJEpTpjHCJv5+Kx6IBoMTKZDW93eyZ
	 v/tB3umPCxhasLTS3fO+RmV+TS/hz27vl6yQINNVyUKARjrNu8Jmso5rXE/Y53owaK
	 9yzRS/uzUFS8etakUXNU4CM5855qrFyDUXlwEzPL3doPr1Sqx4SmhvX4nxDTmGXagk
	 zYboTa29aD4EQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id BB24738FFC82;
	Fri, 18 Dec 2026 11:02:35 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Ian Rogers <irogers@google.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Romain Perier <romain.perier@collabora.com>, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215224051.2181247-1-irogers@google.com>
References: <20261215224051.2181247-1-irogers@google.com>
Subject: Re: [PATCH] ASoC: rockchip: rk3288-hdmi-analog: Set .owner =
 THIS_MODULE in snd_soc_card
Message-Id: <179752753962.285774.12736892903736184188.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:12:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1168; i=broonie@kernel.org;
 h=from:subject:message-id; bh=onu6ZIFJtk+CGPxj4Qsn68YYb3zOBNh/pQUxAH+e2kk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJVhU4f5Hu9/P7Do5NTl7Gxyv1r+yepft7D/GVa9sS52
 THFX9v7O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRvIcM/7MvmN7P2L0v4+u0
 eQsvx0nbnvviJqD5NqDyvmuVdOPO+GcM/71ezqn/F5ey9vGkpXfvRCaKFjZu/2fbdf652XkH4TO
 f5rMCAA==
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 14:40:51 -0800, Ian Rogers wrote:
> ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE in snd_soc_card

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE in snd_soc_card
      https://git.kernel.org/broonie/sound/c/2350cf6a1ebe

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
