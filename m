Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996FE606A32C
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 22:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ALh1OI/G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cB1EMXMT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YYfwzyj0hHxs6Erfd1/x6qGziLL1gQvFttzPLtr1iIk=; b=ALh1OI/GOwiVhCtduLQf9MnjrB
	fw14ZEUSagMY+f4NeL7t+UCcPs6qZAb03jJU+/JABe3lP0Hg8Ms/p1XufHxwx6PFR/yg60152c7Db
	5cX4oDLOS0sHWCn75F38LWkdJofPUizAseX6DxD7Oq/KI5/bp9TfNtGpmhwhsrBg25I0dN6GX3yMl
	qXkzU7KhFYRb37HmVjnJqMtAehRBwgej8TUcBRzRsNeIGQvrJIliigzxxBnnhYvguLn46kwVAgp/y
	Gyrqz3ROJR4OpyYwGemcD3hZgr3nrmhpxwIvE+KIRci3NCQzqZFFemfT0YmInnf/IyioWOoU+GRwS
	Uwbb4S/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsic-0000000CvNW-1Ck8;
	Wed, 02 Dec 2026 22:22:30 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsiY-0000000CvMZ-20W5;
	Wed, 02 Dec 2026 22:22:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796250143;
	bh=FWzIy7Cm/yIoqfX8OFaMuKNHl9X5wLMiXD1jLpWbn3o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cB1EMXMTk7C0xT205IveJ6DwaRXk9tJMkaw8amGMs1IE3yOahXVIJ3gqCO6fvrSHw
	 n789ZHanvp0J9NnNBUAuwF+Ru5H1KClw0Rc32/TJu83+bUcx37D00iYKFcNGQ9BCrB
	 53Vxcz07pqpubeDB6QBhQyG2X1MxYA7IEAwbGM6rEapeeXzwBT3CXrgl3RhONaWJgN
	 SQ56Fq7hnmE/daZciStutm+XprbpwuHmErjuLa73iqzExjGd2LgwPYYzRIcA9m/2Bh
	 yP3Loz9j+11VDGHoXoScwVsqjAOwryLeKXRPzi+FtpMCtDndFn7tseGEnSIMxGHG2v
	 yGjYE0GvNOm6w==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3153D17E03F1;
	Wed, 02 Dec 2026 23:22:23 +0100 (CET)
Message-ID: <0dd82ce5-5b0a-45a9-aff5-cee64b31429d@collabora.com>
Date: Thu, 3 Dec 2026 00:22:22 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Tim Surber <me@timsurber.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>, Sandy Huang
 <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Andy Yan <andy.yan@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Daniel Stone <daniel@fooishbar.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261202200037.309413-1-me@timsurber.de>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261202200037.309413-1-me@timsurber.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_142226_681581_0F29BDE3 
X-CRM114-Status: GOOD (  13.81  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:00 PM, Tim Surber wrote:
> Asserting the AXI reset in vop2_disable(), while the IOMMU is still
> attached, can hang RK3588 hard when buffers are mapped into or unmapped
> from the VOP's IOMMU domain at the same time, e.g. when a KMS client
> exits and fbcon takes the display back.
> 
> Assert the reset after the IOMMU is detached instead. Mapping and
> unmapping buffers then no longer goes through the VOP's IOMMU, so it
> cannot race with the reset.
> 
> Fixes: 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness")

We should also add:

Suggested-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

> Signed-off-by: Tim Surber <me@timsurber.de>
> ---
> Changes in v2:
> - Keep the reset in vop2_disable(), after the IOMMU is detached, instead
>   of moving it to vop2_enable() (Chaoyi Chen)
> - Link to v1: https://lore.kernel.org/linux-rockchip/20261125204511.2867433-1-me@timsurber.de/
> 

[...]

As previously discussed, I confirm that this solves the problem, and I also
didn't notice any regressions during manual testing.  In the meantime, I
verified again on my ROCK 5B board with over 1K cycles of the reproducer script.

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
