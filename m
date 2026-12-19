Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C1E606A33F
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 19:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzOlulGa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akrx4J+R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QlCDxQJ3FHUfZJT4KFmQprY1WSi2dTcW4QXIBoCJUBA=; b=yzOlulGah/u5zBZBhFcGokVC/H
	B9855lpqDb1ClTBTZN8EeYN8qW44gqnVNMRlLXwRHNm4ZxyWE9PHdddYtT25XOT/++k/IrldvYYA7
	IJ338LjbI1kgI2q09a7SR4UedHUB/HErtezjEiZwZWmpz2ecXxFIupBQecegRDK4CwVdIamY7dZ0U
	K9TeHG3xcxRybDg6UcGKoKEO7LJLQnd9uX3mMFe1coZBzweRZIkjiQHP//u9AvVc8OO86yYVyS0vv
	Fipw4KwK/nmqQBeLGJCBG25SZl4StNLVpcCpMD/SfF666TU7I0092+cpYWHFfwiiv+CffoBZfWfpt
	FMEfvl2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezom-00000005GHM-3psr;
	Sat, 19 Dec 2026 19:10:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezok-00000005GH5-45w1;
	Sat, 19 Dec 2026 19:10:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E5CD416A7;
	Sat, 19 Dec 2026 19:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39971F000DA;
	Sat, 19 Dec 2026 19:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707406;
	bh=TWSi5WgHEUaGkDjwgV62nrudfTZCIG5WHFxT/GM+7kA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=akrx4J+RYVWbHDbTJJkIGAFrdZ+9D21lGmZ7x9ayQIYuonDxyyOeiLCc4lNynCt3M
	 C4KJncwKdjLse6dt5kRYQAIJuOR+FLwmM8E5h5fXaaANrkaX896JhR/HVWLY0A352x
	 cLTHdnrkA7C2Lci/HhKtOfkmIbXsQYTxr1jr+uNWaNwVyxg6Ys6Equm9vKlqJkDbiS
	 M7nMYDfg5Tbje5ogiWEKgy3S3RswtfpwuSl8A4YwaroQLlgW9+bX1YUR0XgiCLoM1P
	 xDNVpGAJ/36PfQH9JKyFpZKc/GjRKUoLfbCo2+aEHit0mn22RAlN7y6gzGY43K6z8Y
	 gwutD/VXtm9XA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D1139D0C3A;
	Sat, 19 Dec 2026 19:10:05 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH net v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179770740476.2441635.1640233862733791018.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:04 +0000
References: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
In-Reply-To: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
To: Alexey Charkov <alchark@flipper.net>
Cc: heiko@sntech.de, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 roger.chen@rock-chips.com, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 16:32:26 +0400 you wrote:
> Stop the DMA on shutdown, so that it no longer writes to memory once
> kexec hands that memory to the next kernel. The Rockchip glue driver has
> no .shutdown callback and nothing else on the platform bus stops the
> controller: received frames otherwise keep landing in buffers the old
> kernel had posted, until the next kernel probes the device and resets
> it. Put the shutdown logic in the stmmac core, behind a platform
> wrapper, so that the other glue drivers can adopt it as they get tested.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
    https://git.kernel.org/netdev/net/c/cad0165f760f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
