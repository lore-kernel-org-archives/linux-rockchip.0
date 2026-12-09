Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6A7606A32D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 08:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kEI9Rx4K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Hftdsv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P0wlanJHWs0glvcGDK93iqg/nJzyJHwhq7EI6jNnPw0=; b=kEI9Rx4Ki3/mhJq/Wh+kMZkQGN
	dHACTetNOwFOiqr3svJL3MkR9ggXjxlXA+na8XOc7vWz/wFkERwpYCrQBP3HAXdNLq18VcOo98ik6
	TK5OGmjb5iezWy5wj6RVbkXIRxMs7KjKn2hSpw+cuy6GW5T4HnHguGZhIg8jpkkvue1xyYIcpYXq7
	hqTKKQBlhZDAzFIlTd5Lm1IZ1lgfM4fZ9PFbP5aHGr3LzEfPilMRf6gJip0u+wTN63lez0zJT6M7k
	T56EKIj//n2hHTymXSqyi+rLt38cBqs7YCQRwzWEse2JJ2A1L0xLpB7DccbjuNLRYh4f5egOeZFBq
	0Zo5IBeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCe1-0000000BA9F-2s2L;
	Wed, 09 Dec 2026 08:03:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCdU-0000000BA4q-3hhu;
	Wed, 09 Dec 2026 08:03:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A203B44479;
	Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE321F0092B;
	Wed,  9 Dec 2026 08:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803368;
	bh=RwpoAN20e23WaPLRXY8OLb3NBoPU5nVKmD2Jr1zUfhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i2Hftdsv93nqEfwTlm7EoFityfM8CQnGxcJ7O1Pa59VhBQ8bfSqmsBHpY+SpKe14S
	 uhhs0kuPfaJtCq7JfGU+uIxkGholUPOJt96XDCrLNwY80JQDkbfQuoiHhPsxyQUtRD
	 dzCbB/x6AAUL0jBAAaLId2mDMt/uSygS1zmiBoNF3x/uOzMoyPDySNRXxlmp27k71E
	 GZRio8V+wv4ovG2zvagXWg44OODN9H/EYjjmsiDR+e8p9ykH5wh8o/dq+5gssRdFRm
	 fF8lbpUmIcybkSRkExVpdF73IT4RKGh5MXxbGqB4rUZRtu1eaONUdwgjFyc+3LoJWH
	 2/j1Cv8JQNmkw==
Date: Wed, 9 Dec 2026 09:02:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Hans Verkuil <hverkuil@kernel.org>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-media@vger.kernel.org, iommu@lists.linux.dev, 
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sergei Khomenkov <shomenkow@gmail.com>, Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: Re: [PATCH v4 16/18] dt-bindings: media: rockchip-vpu: Add
 reset-names
Message-ID: <20261209-bulky-woodpecker-of-blizzard-e3bd66@quoll>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
 <20261206-hantro-robust-v4-16-b99d33a5ec6d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206-hantro-robust-v4-16-b99d33a5ec6d@gmail.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 05:57:51AM +0000, Arun Iyengar wrote:
> The AV1 decoder driver resets only the AXI and APB lines of the core,

Does it? Then how can it pick the resets onw, without this patchset?

Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
