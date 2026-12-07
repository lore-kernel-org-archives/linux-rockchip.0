Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E431606A32D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teRGZ0VB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfCenj7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NOzoHrml+kPsUUtDCYyyxk+6DIw5nqWLzr9yEEG5D/4=; b=teRGZ0VBs6Z7KibR9Oh+rgVwMI
	kiow+Hz6UGlCFzqwNJvk8DlmepGcGToBjbIxuEeNpR6Vc8nIT3C/BLuOe6cJCw+6cDJSro0+IdHSa
	6+F5E2YThThZdHNz4587WFroBHAnNu/b6jRa2wo2azSIFR17OuFq3Qwsi4MAAdAoKMJGEweWmN4a4
	xdsFxr8usKCG1MlpVwQuP5kjaWNoNk1NIsDk6p3sqOCAgzcjmU4M0PzfAmkIEwR+8zah73FXN9gvq
	hwW4lx4twX7AByC5bHSLCkgWNGfFSYjWvi+deKYOzZU3aF3FZzdUI7ZsmxPoBFqP99pQ1ZZVRbK7q
	45udG05w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaanW-00000006Fad-0ukm;
	Mon, 07 Dec 2026 15:38:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaanU-00000006FZT-1mGx;
	Mon, 07 Dec 2026 15:38:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 134BA41A17;
	Mon,  7 Dec 2026 15:38:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D1A1F0093B;
	Mon,  7 Dec 2026 15:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657916;
	bh=6JoJIBEDj7aFpDi4cgOtLD5gm2nkdJaVXsG0oGd7/t4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AKfCenj7cuHu3wQsEQESRUJ2as2b8HltL2C+f+ojcK4ouX9eUrPsmaWedRy1z9yAk
	 v/A8ieu81gDu8Ua+fJfeb0B6nIjWixJ9YuPISomvfoEhoh1HEeeBdRqrmUi86Lu5St
	 bqHqX82hYNdQCJYyoozzx6aGOYUo7S5bNQxATRpzDSdOVJe4UTYrscjplrP84bzNK6
	 /Kmbm0x6Wybbzu8FL2YWRImY3RknPoB4N8PBvf7zwtxAww6rVpniqHOtUt3l6+WXjG
	 PAGBYhs71soW/GFOpU9XJEbOTgQ5nopysFYrqG9OJ9+MkjS/5QB9BENv009y8Nd4Mm
	 mBwLfkNTQmm0A==
Date: Mon, 7 Dec 2026 09:38:34 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Saeed Nourian <saeednourian82@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add Firefly AIO-3588Q
Message-ID: <179665791359.496926.17917058263677790157.robh@kernel.org>
References: <20261125114757.654051-1-saeednourian82@gmail.com>
 <20261125114757.654051-2-saeednourian82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125114757.654051-2-saeednourian82@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 15:17:56 +0330, Saeed Nourian wrote:
> The AIO-3588Q is an RK3588 board from Firefly built from an iCore-3588Q
> SoM on a carrier board. Add its compatible next to the other boards
> based on the iCore-3588Q module.
> 
> Signed-off-by: Saeed Nourian <saeednourian82@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
