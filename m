Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09DE606A338
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y3LOmaqp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSjCGw+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WiuE5CQWVq+PJlTR2UrwD+2m7J2aL2nhlZFkHab8MO8=; b=Y3LOmaqpB/gBkBVY4RngIRsysu
	3oHhSZTCVyyllvt9I0+Bq67muOzoIfAz/moWDCTnhrd8B7t0P2XDFuL7Q8fpOuOGsnipYBeNTMDBe
	OZ9IBMbTSPfv5KzWjfTUvb+Drx3xSGvljJdd2Kdfgfb5WcCxL1LhcHL7AEMbT8mO9D8tIziMNr9+3
	hgGUsqAOdsk9g6UzvUaBUUeEA1EeR84Gkg/qm4JYNT6O6WyHK4QHLPsUBMIHkdCh1tUKTAqr+Q3om
	ls+wP7PTvouhPldMDZo03Hk4/hNbzRk1/5nAZjavliGv550NbP3ZR3RZFM6vcwEHQwm3ZBiKqvDvI
	N5KsKOUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFT-0000000D7PR-2UPN;
	Wed, 23 Dec 2026 12:15:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFJ-0000000D7LD-1gOE;
	Wed, 23 Dec 2026 12:15:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1A9861F1D;
	Wed, 23 Dec 2026 12:15:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CDD1F000E4;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=+HumwplEC4doaW6MbdxMO9A3RX/wbQsdflperNf3Jk8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HSjCGw+U2OAKn+C/EJ4c2PiY2JPTHaLBmMKWSntSq6epWBdUFkSd6FUXa0kgk2VL2
	 TaYrlEMZx7UFYuUuSdgMfR7f1qg+Ojd8KSZQKeVb/dx7FWN/aoEH2zAAkyhDAW39Dx
	 JPSDYeqUT7nFYpalGZgTkTlEbJmvUQr4+umj7714IUtNK+fVPzvQflzD64CFBizA+z
	 lZkOoeaAE9KgK3lQ+HHxwNgkSugthqooFc0h28UyWBbdV7BKq6xv2KBFnhJO/OmKd6
	 J/NuFxu+1nXFVfMbma+u+wLaKl+f9fAlt7ALfzzyGwvK11XOjmLhjQR17PzVSDix4/
	 8OeZrMSIj0gUA==
Date: Wed, 23 Dec 2026 13:14:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Tronlong
Message-ID: <20261223-blazing-fascinating-cockatrice-b0d563@quoll>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
 <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 23:54:27 +0800, Liu Changjie wrote:
> Add a prefix for Guangzhou Tronlong Electronic Technology Co., Ltd.,
> a manufacturer of embedded modules and evaluation boards.
> 
> Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
