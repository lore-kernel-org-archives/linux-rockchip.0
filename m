Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B2B606A68D
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 16:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ek42CMv6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNMESWTD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yYhMJ+SPXbGYRTq2HBRXh6LLoAo0VfSALcMMwS8Pe3A=; b=Ek42CMv683FVDrww7whDaLmpS6
	sVlUWWWzY0Q3HYALhdxROhCX1Q+Xvnuo7zBilc63xBbAewjzK6gii+BfwsbvsJ9dlHvUsJQgX20na
	Hf+fkkeKV5Gj3ooznvEnIUHuHSfzGkIbWjueZ8hkQ9MfY9z4Ze+2py3VL2ETLLAmLQUKODb3rAWLu
	qQhJU/M7BSutgZCfrBKeJlnMeUje2go5uskHRNE2AZRi03DDmXrXcHYycXI3meoQSUJk65/n5Rbcm
	aiDuvHkfom7ECjOrn6kun1UkFvNsOA4LHe0b58jbuazIGmgsRNALG78zcTBIXXttl5Oaw69O7LMVM
	j/XX78AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexUA-000000058p6-3by1;
	Sat, 19 Dec 2026 16:40:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexU9-000000058oR-25rv;
	Sat, 19 Dec 2026 16:40:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D669244910;
	Sat, 19 Dec 2026 16:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76EC1F000DA;
	Sat, 19 Dec 2026 16:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698440;
	bh=lBCbFyCU0ITdQrYG5KjWVT/R/FK5i55aVqDph99l6D8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XNMESWTDVvHp4TwpVY6i55YlT98h5EVxiKN/mLwy2HnzeSIFORb5Bz048Lfclh871
	 O6QZbhuaGCan4/eWIABjqHXG1OnHwnUobz/DAgHGmixCFsG2ulWTRQh83S8/WEPty4
	 bozovKIrasWmtchfppmKf1gUfP7qC5LXWPMF6fyYRQuPJNOqrSPwGo+/WvF2yTGMpS
	 ywwRuVWD/K431+QtpBJP7uhyqooYvW/IRRoJZgSBK2iojaHE6OKAcLbovmZM3Rf+83
	 aO5BRKZN8bMfvfWQcxOnEMtktsze3yLyljf9wAGGUR2HraPlUL7fsoG+SRyDhtp4mw
	 EcAWEFX/TuM9A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC7F39D0C2D;
	Sat, 19 Dec 2026 16:40:40 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH net-next] net: stmmac: rk: Fix PHY reset control leak on
 probe
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179769843916.2390732.9571158835522432486.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:39 +0000
References: <20261213033229.799892-1-fuwh1120@163.com>
In-Reply-To: <20261213033229.799892-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: maxime.chevallier@bootlin.com, heiko@sntech.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 p.zabel@pengutronix.de, linux-arm-kernel@lists.infradead.org,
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 11:32:29 +0800 you wrote:
> rk_gmac_setup() acquires a reset control from the PHY node. If
> rk_gmac_clk_init() or rk_gmac_init() fails, probe returns without
> calling rk_gmac_exit(), causing a leak.
> 
> Fix this by using devm_add_action_or_reset() to release the reset
> control and removing the explicit reset_control_put() calls.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: rk: Fix PHY reset control leak on probe failure
    https://git.kernel.org/netdev/net-next/c/f11559f43206

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
