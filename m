Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0576606A682
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 18:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+CFX3xC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrY9HPtH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9dY5eDKw1UQtjaN31cJMHdx7JLpMwCYO9EtORjWZi6I=; b=z+CFX3xCRP3u/mhyodCwxqyw/p
	wH7YX3ENjvtmCXxeOkqB9+QOACBr/nZn1iw3nMQ+My4hgEVunSjIDbQL+js/g7aSGo9otV6QJBU83
	akFzPhAhLCSNNxW5fxAEzC9EfmjLfcBKO36/O41VUl1hTsjnE8Wat7m9CnyHe4ZlH+iYRl2/bU/6h
	ctHSEoTNzEILw0d/QX14bo9wtlkWHib37Rarba2JSkCG94OV3EO4ZA1W+qC77usK1ENT6ZmELGqbH
	JfXAsTxVnIQ1lKbx3CaNyhLAnHgJzMbJUBivMuWgwbLW878wSmSS+vCe0wfEA/gte9LFJH5C3STFy
	PK1iGn6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBrC-0000000FdDK-1h8W;
	Thu, 03 Dec 2026 18:48:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBrB-0000000FdCj-1mLZ;
	Thu, 03 Dec 2026 18:48:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C1BA622CB;
	Thu,  3 Dec 2026 18:48:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36101F00893;
	Thu,  3 Dec 2026 18:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323685;
	bh=llgiY2mmgcQ05T4+o0B2dk4K0MVwGEDr6x3+0cxvO40=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UrY9HPtHiFkbzVFLFjxEtMVb1tCSERQI3Sq9e01E0/qT7GtFZqTKcWw2dY5U4MBTr
	 IIPFrVmbjM4+srO6jJOlVTn70+6HTo2UOCaadIFSYfQoU9/9R4rRFI4X0o8NPx0xQz
	 hcZAjyrfXmwNNt4+PqfapSlrW0NlFyQMixv1wudXZXbpUrEKUCHsPcwBjxYL1pUxEr
	 6eusDPN5sse1441ma2pBEHbuaRW992RVgNCbMr6YoZv7dkei+Nd4R5F4JP/OTko2TS
	 bDcCl5em+NO3eXem7kJFgSi6ia46KEXJ216OUbmSrf9jCyva4vdBWhT9wYvvlv2wJ3
	 UvTBwLVpCFRBA==
Date: Thu, 3 Dec 2026 12:47:59 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexey Charkov <alchark@flipper.net>
Cc: =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Ricardo Pardini <ricardo@pardini.net>,
	linux-rockchip@lists.infradead.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Ryan Leung <untilscour@protonmail.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
	Eric Dumazet <edumazet@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a
 unique ID NVMEM cell
Message-ID: <179632367938.160975.16752205287949601330.robh@kernel.org>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 23:36:39 +0400, Alexey Charkov wrote:
> Boards without dedicated storage for a MAC address often still have an
> identifier unique to the device, such as a SoC serial number in OTP
> memory, and bootloaders on several platforms derive a stable MAC address
> from it. The device tree can only reference a stored MAC address, so
> such boards depend on the bootloader patching the derived one in.
> 
> Allow referencing the unique ID as a "unique-id" NVMEM cell instead.
> Leave the derivation to the binding of the referenced cell, as it differs
> between platforms.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>  .../devicetree/bindings/net/ethernet-controller.yaml          | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
