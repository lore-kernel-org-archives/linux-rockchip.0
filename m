Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D61606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 23:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkUy1Sd5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xHUKtil0q5fdKSlDFIn1iLiIK09FJh2G7rPeFopTX/c=; b=RkUy1Sd5TgGZvdTL+ya+89o51H
	gc/WusL0bwkX749V93TiLRhfUibatl9bQZB1EfpTR8iBp4yC0YPsQ+WZzFYB5Y18G71J6bPKlev3D
	BOKNJFOxZlZiQFINehuvuHMAn+HBd2i6UVX6/Z3/4VyyqSUUcFkDKpZerVndUsqvyp8l2zJedi228
	Qee915Qzqas8/iL3bwDIXU6bl5gIgovLPTL3GUksuLZWgbxmhNfcmn/I0Z4XMoatzUSsMJanxJpb/
	wqiFzQcQ9cYPdC4IAEOPef17+IDBGmW50An5RDwV/s3gS6FaHZ1dCEqRLG+OlYyxTPKmrCECb8lCy
	lQcJBT5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahtR-00000007ib8-143C;
	Mon, 07 Dec 2026 23:13:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahtQ-00000007ib1-0Sg2
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 23:13:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83920402AE;
	Mon,  7 Dec 2026 23:13:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B31F1F0093B;
	Mon,  7 Dec 2026 23:13:11 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 36603182201; Tue, 08 Dec 2026 00:13:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: linux-rockchip@lists.infradead.org, 
 Chris Morgan <macroalpha82@gmail.com>
Cc: devicetree@vger.kernel.org, shawn.lin@rock-chips.com, 
 linux-pm@vger.kernel.org, heiko@sntech.de, conor+dt@kernel.org, 
 krzk+dt@kernel.org, robh@kernel.org, sre@kernel.org, t.schramm@manjaro.org, 
 xsf@rock-chips.com, Chris Morgan <macromorgan@hotmail.com>
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
Subject: Re: (subset) [PATCH V6 0/3] Add Cellwise CW2217
Message-Id: <179668518919.12445.5000556108592317706.b4-ty@b4>
Date: Tue, 08 Dec 2026 00:13:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 07 Dec 2026 11:51:59 -0600, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
> 
> Add the Cellwise CW2217 battery gauge driver. This driver is based on
> the sources used for Rockchip's Board Support package [1] but has
> been updated to use the regmap API and devm helpers.
> 
> [1] https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/power/supply/cw221x_battery.c
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
      commit: c30ebaae5d05cbe7ff9ed7d0f3159220363fc2a8
[2/3] power: supply: cw2217: Add support for Cellwise cw2217
      commit: 0573359ca7a313cfe272982d817e128af914aac5

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
