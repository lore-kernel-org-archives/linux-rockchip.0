Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9429A606A68C
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 05:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yIPAX0CB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g51es/kO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=31P0bmH6ofk7TFkHJT48baNTMqFMjvh+GCnykvjubfU=; b=yIPAX0CBk2yGA8zB35ERFDo8rs
	TpLdcIQtfddKDCjTauHbwFAigvCtyrKkY/wEkO8K3umjZTDBzKBMfdS3WEl20w9kLn6NunD5e2pMe
	b5FYZhDrV8E+qzaKgwa3JA6fVTViGok0H00pMf6ZRxJEpkDihScvmo1f0kr+P9z5scz9NkKfZHXHR
	TPyRfyUME5gO405z09ie/dVOl7K4os6GoOolEn3mu32SfgqLJAD3tG0wTiqsXWqJgbzQyBIxTodMn
	K2ewlzQo40YlwYZaeiz2ObNyz0yWDNAXe961bIOjtIos+dGwmnM6DnN4dHh/jgWvOQmdotdztWFAa
	KkMQG90g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA6S-0000000AsQ1-0ogq;
	Wed, 09 Dec 2026 05:20:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA6Q-0000000AsP7-2NGC;
	Wed, 09 Dec 2026 05:20:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08DD044FA7;
	Wed,  9 Dec 2026 05:20:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE02E1F00A06;
	Wed,  9 Dec 2026 05:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793629;
	bh=JqX/yl6RG0vtmAHvu9Gd7N0DHyDGLBix6OKpSdyL9RU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g51es/kOUM1uXUXQu2tJZ1Ga7UDrJNfASk2zT1CH4KUBiswtY7nTx/59rhTTFxfH4
	 vb39Vg3oH/zRY92PKydSaXlLjmL8d2WqTSSY6pq348Wzn3zH1wpSc5yPhcIEYNbeiY
	 3kb+wGnh0aiTV7hemRNhRdZFjFiacxHg6AsnpfzAhxMNDKLnUVnl+w9ZC7AqYRs+bg
	 KlfTUaVyCg5q6yPeNSlkZMElHYZWeWFt7nhja2LJ1EZsnn8ukVG0rK/CrqIrUYtcVg
	 ap1qG2Sj3F5q9Cejq/ht+6Ehsw1NMnqSUf3V9zKXXDS03zb5feHyfPUcXd/O4JsWJ0
	 z6ZcP6aJAGD3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CB43808236;
	Wed,  9 Dec 2026 05:20:29 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak on
 probe failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179679362839.1636849.9004176900229087385.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:28 +0000
References: <20261203024525.586218-1-fuwh1120@163.com>
In-Reply-To: <20261203024525.586218-1-fuwh1120@163.com>
To: fuwh1120 <fuwh1120@163.com>
Cc: heiko@sntech.de, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 david.wu@rock-chips.com, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 10:45:25 +0800 you wrote:
> rk_gmac_clk_init() acquires a clock reference using of_clk_get().
> If the subsequent platform init callback fails, stmmac_dvr_probe()
> returns without calling rk_gmac_exit(), leaking the clock reference.
> 
> Fix this by using devm_get_clk_from_child() and removing the
> explicit clk_put() from rk_gmac_exit().
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: rk: Fix clock reference leak on probe failure
    https://git.kernel.org/netdev/net-next/c/ad34f9a4feae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
