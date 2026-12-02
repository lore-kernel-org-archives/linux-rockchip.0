Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C477606A336
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 19:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oiCLzasL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoqvAYMk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P1NH3w2sEqbVDh+Bb2c2WcJiJAleAE+mqrKi2rdTYME=; b=oiCLzasLEewkr8YSqXN8jlS74L
	pOY1at9vgxRGwSIEvhq497KCePTsoQ1hwmtljxoUazoPyD5zve4hCBL6uKGorNzz471IcIRHLJI88
	a1r0dM4Hs3k9vsljLqEnVKjKZSGlUB462qP5foooBt3pvfCucmVfl/PC1I1Vx2TIIoxDnwzvb1SQ4
	7glqzVOWXjVl3eca7kROTGk0CvjDC+CBZc+iEaPHbqUjN/sHCFwS2xubur5C572EbhIP4/q1kOJuJ
	YU+spbnoBph9I5wVLhtAzNX+8IrlLsWsg69RKfEM626J031xHkPQ2+m9JvobAa8vPmxHltTabOJjp
	LdbpPB7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqNe-0000000Cf8G-1meT;
	Wed, 02 Dec 2026 19:52:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqNd-0000000Cf83-1Yj7;
	Wed, 02 Dec 2026 19:52:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE70744396;
	Wed,  2 Dec 2026 19:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7F31F00893;
	Wed,  2 Dec 2026 19:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241160;
	bh=ztO33beOvV1JxOyTpM+Km6Ax/refsDW6qjJTmlj95d4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RoqvAYMkt1M4zlnNd5C0vAdQFPIthO6KtULL6qld1KCJg53oFgW4hRtM55LZxHztD
	 8oLbS+XW9NIQINBF79cIb506NWvzH1+ye+YfF7Y2f+nhcLX07SPvRuATrUty118S+b
	 eDiTUdjpDjhvT0Bmiyet6g15zJtbSpiqhdWZhl8MbjbgBNLKU/868tH0nUY4hrTbkQ
	 BNpOeB+pVdR8R7uJVLELK7QRyAsPH9ZBXfc2tkGddaHBYEfd4MYMDnMYfK93F8AIZf
	 jWU4x1xw1yBme3oRFVcpaoLj5q4DF027NYaKgpvPoESPwNF0U4c1PJmvk5+LyYs9JA
	 65Cgs5kYCNcAg==
Date: Wed, 2 Dec 2026 19:52:35 +0000
From: Lee Jones <lee@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Abraham <thomas.ab@samsung.com>,
	Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
Message-ID: <20261202195235.GD98551@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026, Jerome Brunet wrote:

> On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> > On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> > =

> > > Am Freitag, 27. November 2026, 20:25:29 Mitteleurop=E4ische Normalzei=
t schrieb Lee Jones:
> > > =

> > > nothing against this patch, but it's interesting that sashiko did not
> > > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > > pattern?
> =

> Those and the other pre-existing issues can addressed with followups.
> The rockchip changes are the only one that would normally go through a su=
btree.
> =

> Heiko do you prefer to handle these 2 changes yourself ? it might be best=
 if you
> have other changes for us in this cycle. Otherwise I can pick this up dir=
ectly.
> =

> > =

> > I have 59 clk fixes to work my way through.  Perhaps it's one of those?
> =

> Awesome. Could you please group those by SoC family for submission ?
> It would help with such questions. Thanks

Right now they are grouped by severity.  Let me see what I can do.

-- =

Lee Jones

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
