Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED24606A684
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWWHLb3i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXb8j8sF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RwY1C8EIeNFKFJkE1N8iXJcZr+LWxfHUMxcgoxOHW5w=; b=WWWHLb3ibfCbuWK9G41fM198cA
	SkxjLIiDQdMuD/mPmezNKfzrZ/r5etwvg0O24KANXAkgVWPyY9zwnBlTk7uST1tmrK2BTYNBRVhTG
	z81WGB4qTeIrODBImD8xUuuHx3n4eP5un/bb5gXxZ2a947l3UivSBHeWMal0z24jZc70eSsUgUIpd
	ZwzRbfhdtuQPNgpiUmCFmW7wV6//kQYYGFGSBHluIQWG+l+fVqKxseArHBCnVNMxwlFVHdGig5RSc
	XCV5P/OHiud+u4D1WvHvgldG+KeBTYeSYyiOBTnHG8oLgDS36zg15TDJdZNHJX19EMCUJ+7wrLn99
	MNb6WqEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCR5-0000000Fnd5-3qI5;
	Thu, 03 Dec 2026 19:25:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCR1-0000000Fnc3-3Lak
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 19:25:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0857E42DE8;
	Thu,  3 Dec 2026 19:25:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EB31F00931;
	Thu,  3 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325938;
	bh=FDbT64lgTjOiYr8wQav/L3G4wAMNAxfFb8tIsyVpY5g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PXb8j8sFVkKSa8OVZMyb77r7+BYPsSCeE2D949/z9OjNcyeNDSVeS8zdMAMI+BcoZ
	 DV/pVvO9jTLM7WA3Jznuk1Jfm613vXPguTWnOygD3o8tfm3nvNYcNSthEXWCGL2CgP
	 1mCGcC4QGTmS1CpjM/Sb4nEv7dk9E1DLN1byrXXzVn+9Jr5NYj5FyMrjzS3v+iExJG
	 A8yVJz3JCA7+HuqoZm3hYZLbLNvIbdzvpFPptEF/0pFsURwCDPjqVOC6nnGNjVRuWv
	 pUeqxeJ5j+Hzh2YHIzQ7fz+PuQkDqqxZ9mZ/WIW2+cAvAVQY397FKCjPWj/j8xIDlZ
	 FU2BfXC1NdtFw==
From: Mark Brown <broonie@kernel.org>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev, kernel@collabora.com
In-Reply-To: <20261127-regmap-atomic-shutdown-v1-1-1a0122144df6@collabora.com>
References: <20261127-regmap-atomic-shutdown-v1-1-1a0122144df6@collabora.com>
Subject: Re: [PATCH] regmap: Support mutex-locked maps during atomic
 shutdown
Message-Id: <179631951632.72655.353715807920083966.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:38:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fV6TWHEYxfAuUF+5ON+wMKHpi98XixNg31+95cGFCVA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFD+m/26+wQ6XNSXH9kjdxxvKGs1unsB1TLEs+m147p
 /3vxaTgjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEvJrhnwm/Tsa3vXM/Xc6r
 PN3noi7i9mXuskPMiT82FjatcZTorGVk2HlzUUXylZ0rr8vs/bn7Qv/V9/3zPRfyBqre1TLbwpn
 EzgIA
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 13:26:06 +0100, Sebastian Reichel wrote:
> regmap: Support mutex-locked maps during atomic shutdown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git for-7.5

Thanks!

[1/1] regmap: Support mutex-locked maps during atomic shutdown
      https://git.kernel.org/broonie/regmap/c/e882421357bd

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
