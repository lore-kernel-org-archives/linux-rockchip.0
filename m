Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F569606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 19:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aCKFt9yD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTjOQG3F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xORdFsUMRl05YrDXHgLIe9e0xStcGEwDiFxVKmZlm8A=; b=aCKFt9yDDGMfAY239yAIVacuGr
	mughXgaLVNTPFzRz14CBNGpHO1X0q3AJforkpWQskMb51nWYjtHO/VbMrffqjT+jQjKhnMlZPfkWW
	tE+G/RjYINAZzNKldUkVowxtOxjWMIF2ep+bOCcrA/pARbvx+ftGDopnCz1axZ9j+c7+fqKTLuQnq
	e2y3+nNb8OQ5b6mNSB12k8S0tPd9gYHPYFllC9BGz0dtTbQbxNlNi7VzA5h7Ga9bXaTEZI/egi71g
	RCkkhXaAVflOUrv1450a9EqzHJ3n+q8slOCpGmQo0VP7mXjF2uwAt84Vg6LZnxoDgP0x6fMoQJqkE
	vS2ZTTTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv8N-0000000Ezyy-0bAE;
	Wed, 16 Dec 2026 19:57:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv8I-0000000Ezyn-2pLS
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 19:57:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D643601C6;
	Wed, 16 Dec 2026 19:57:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AC71F00936;
	Wed, 16 Dec 2026 19:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451069;
	bh=Em27iQkFGOsF7kQ0VHKz0T7t7tfQe0TD13Y8uew6jxM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FTjOQG3FI8ROn4tqYwGaeMa4s69dKwfWltYW/FW/jND2NZLaNVSNvTGGMPxXDYG22
	 vbR/hzLRS23+8t0fe7nRWHcB6eqhBWt2hgAtBYR96l1Ul2RAntgEfXDRjHl0aefeNl
	 xqIdTTxkl2DrwzGOvIahQ7n6KHuZFS1Y4WPntaZ28/G2bq5FzG65v8GYA5WXN7ropo
	 gUvhJRKRW8oGvsCTfeaoD+DW7moFJe4+YopsFxLc8ov47X7ASRLqYhQmdcPfWtd3Ek
	 dCImke/3C3V6FITliE8pRW8HRcrjER9xXfvSp1MTUwmFckv/jJsrdNXqxNKuWT77yB
	 trg7rwhnikYyQ==
Date: Wed, 16 Dec 2026 13:57:47 -0600
From: Rob Herring <robh@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 3/5] dt-bindings: PCI: pci-ep: Add refclk-mode property
Message-ID: <20261216195747.GA3809237-robh@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-10-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206222606.2922399-10-cassel@kernel.org>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 11:26:10PM +0100, Niklas Cassel wrote:
> The PCIe Base Specification defines a Common Refclk architecture, where
> both ends of a Link use the same reference clock (REFCLK), and separate
> REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
> The architecture has to be known before Link training, e.g. to configure
> SRIS mode.
> 
> For an endpoint, the architecture depends on the board design: whether
> the board can use the REFCLK that the host supplies through the
> connector, or uses a REFCLK of its own, and whether spread spectrum
> clocking (SSC) is used. This is not discoverable, and cannot be derived
> reliably from the clocks of the endpoint:
> - In existing DTs, an absent local REFCLK only means that it is not
>   described, so it cannot be taken to mean that the endpoint uses the
>   REFCLK supplied by the host.
> - An endpoint with a separate REFCLK without SSC still has to operate in
>   SRIS mode if the REFCLK of the host uses SSC.
> 
> Add a 'refclk-mode' property, with the same name and values as the
> property for the Downstream Port side in the dt-schema pci-bus-common
> schema, so that both ends of a Link are described the same way. A REFCLK
> local to the endpoint, and its SSC configuration, are described using
> the clock binding.
> 
> Some endpoint controller bindings already have vendor specific
> properties for this, e.g. "nvidia,enable-ext-refclk" (Common Refclk) and
> "nvidia,enable-srns" (SRNS).
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  .../devicetree/bindings/pci/pci-ep.yaml       | 33 +++++++++++++++++++
>  1 file changed, 33 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/pci-ep.yaml b/Documentation/devicetree/bindings/pci/pci-ep.yaml
> index baeb583e0bcd..f51b39b5f053 100644
> --- a/Documentation/devicetree/bindings/pci/pci-ep.yaml
> +++ b/Documentation/devicetree/bindings/pci/pci-ep.yaml
> @@ -110,6 +110,39 @@ properties:
>      default: 1
>      maximum: 16
>  
> +  refclk-mode:
> +    description: |
> +      The reference clock (REFCLK) architecture of the Link, as defined by
> +      the PCIe Base Specification. It depends on how the REFCLK of each end
> +      of the Link is provided, which is not discoverable, but has to be known
> +      before Link training, e.g. to configure SRIS mode, or the receiver of
> +      the PHY.
> +
> +        common: Common Refclk. Both ends of the Link use the same REFCLK,
> +          typically the REFCLK that the host supplies through the connector.
> +        srns: Separate Refclk with No SSC. Each end of the Link uses its own
> +          REFCLK, and neither of them uses spread spectrum clocking (SSC).
> +        sris: Separate Refclk with Independent SSC. Each end of the Link uses
> +          its own REFCLK, and at least one of them uses SSC.
> +
> +      Both ends of the Link use the same value:
> +
> +        REFCLKs   SSC                          refclk-mode
> +        -------   ---------------------------  -----------
> +        common    with or without SSC          common
> +        separate  neither REFCLK uses SSC      srns
> +        separate  one or both REFCLKs use SSC  sris
> +
> +      A REFCLK local to the endpoint (e.g. a PLL internal to the SoC, or a
> +      clock generator on the board) is described using the clock binding, as
> +      defined by the device specific binding. SSC is optional. If that REFCLK
> +      uses SSC, and the SSC is configurable, the SSC configuration can be
> +      described by the assigned-clock-sscs property. Note that both ends of
> +      the Link have to operate in SRIS mode if either REFCLK uses SSC, so the
> +      architecture cannot be derived from the local SSC configuration alone.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [ common, srns, sris ]

You have the same description (or close) in 2 places. Please structure 
things so there's only one definition. That probably means a new file in 
dtschema.

Rob

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
