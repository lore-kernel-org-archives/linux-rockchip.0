Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EA1606A336
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 07:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rjwDIB5D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+hNP++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rKuH3MXZEzg6RTCgUQu3wkwR+yc4KK7vWhE/JPodYdA=; b=rjwDIB5DgwFdMGd/6QdaY9Apu/
	8v8TblhTiWnLEPIdhLF4Lb506YP+ge8fRaxOzmTltfW9MJbKXS2kiZJM/OfMag9pNMBimB7WNsoEM
	LkcdRcMquujkjXYmWAU/OR3t4MM3kdu/oR4wbwa9pWrWz6emQNrgn/kR2DVQF3oxpYYcqndC4l43J
	mo45Ag4YOfq43HDq5PJuwAhtDpE1Ouj8HwFcJ40P9N0gNV70QshTlKqDcMxCQyu28pHIyNi0PBUIC
	XkNqHwa/A+3JTJsgXcuNKc0GVHYIWWyClafDxSWejYVlWJo2Hpj6WvWI0ZYyR8XIBjGA69FWly5Ds
	1/GyP5dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJ7-00000001Sfe-0bVb;
	Fri, 18 Dec 2026 07:23:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJ3-00000001Sf6-0FDi;
	Fri, 18 Dec 2026 07:23:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3AE1D605D5;
	Fri, 18 Dec 2026 07:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12A541F000D9;
	Fri, 18 Dec 2026 07:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578587;
	bh=gz2EuD3+fOzNCau/kUxQZS6Q/+72MKDh7Sux1KruBFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZX+hNP++bZDRmrHC0oyYuQo90HxpN28yOgvc38G/AhXdLMI5uKgAxaxbuxD60bliU
	 xLFfWSObHNkFc0ynuk5AEtwPW4fH67T/K3KGWhzeMV48Gf7VWaEiGfl3hnMizn8QE1
	 +z5Zfw8Yiuf6dNRQ/FDyxNWOo1YYzgpuDhbiVNVk2IVCzTZWQbO6RYjbmCmVRfzVkh
	 kRwD+gcm0FfVCKE1oiomtIbSa+iinnglrkrJWxEHnwiL0bL5v5Pnr09WEOsGb4m28w
	 Aqpefgu40EjDVcPttqMMN/yhU6exIZ9noCGE26vBshnVE4gLqX90IpFOu9iW1PYm3w
	 jt92iMWcOM0Wg==
Date: Fri, 18 Dec 2026 08:23:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Heiko Stuebner <heiko@sntech.de>, 
	Niklas Cassel <cassel@kernel.org>, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 1/3] dt-bindings: phy: rockchip: pcie3: add per-port
 internal refclk
Message-ID: <20261218-foamy-mole-of-champagne-adbef8@quoll>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <20261211080311.4020096-2-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211080311.4020096-2-shawn.lin@rock-chips.com>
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:03:09PM +0800, Shawn Lin wrote:
> Add rockchip,port0-use-internal-refclk and
> rockchip,port1-use-internal-refclk to select the PHY internal reference
> clock (ref_alt_clk from the SoC PLL) for a port.  They are only
> meaningful in separate-reference-clock (SRNS) mode.

Does that mean that external reference clocks are not connected for such
devices?

Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
