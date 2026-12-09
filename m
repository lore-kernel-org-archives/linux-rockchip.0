Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61655606A32D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZjEY9as+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sWDNFSyG+HGmCqEiJPGjVDnesl9V9l6vUVyX4POyZ+4=; b=ZjEY9as+TWwaRcRFxqMeCrt+sW
	CDUfxu/XKlj0UqjhHED4WvJ71rOdOpN0TRG2GHNl5J2vSfZkL+BpDcJUlTAAnJgh1j9BsW1idDw7a
	+xHvSQTpAzUPqqjxbL7+rkaHTtEFZ+j859a1PNHVqNSeN3BRnAeZktCCNLviUHU/RrEqjelqxefLC
	vVADeM9k9SF5mVqLeKRkT29TZ+jY6DT4R48bRCz5GIYeKA16XEgRpO+ASXlVRpCo3W32s0zPEcmQa
	sfxlxls+1E1w0UdJofD8AlidTJnKUtBvBVsElu9DwNbtn+h5E15+sfmBOFtCsOX+Zz+SSCJExgMMf
	cAmE0DCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEzD-0000000Ba5v-2R6g;
	Wed, 09 Dec 2026 10:33:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEzA-0000000Ba5E-3UD5
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 10:33:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95BE1423CA;
	Wed,  9 Dec 2026 10:33:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E97F1F0092B;
	Wed,  9 Dec 2026 10:33:14 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 2/5] schemas: pci-bus-common: Add 'refclk-mode'
 property
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Damien Le Moal <dlemoal@kernel.org>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Koichiro Den <den@valinux.co.jp>, Shawn Lin <shawn.lin@rock-chips.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org
In-Reply-To: <20261206222606.2922399-9-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-9-cassel@kernel.org>
Date: Wed, 09 Dec 2026 16:03:11 +0530
Message-Id: <179681239120.82809.15432175055695837546.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3734;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=d58Ha89ddumLmFYBaVl85l7sE1hQ0E+WCTVdPMdqVJE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGS5qvgYux/oud16+sE8MP70CCgaM7K6FrWqLM
 9dpGAfGhDiJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkuagAKCRBVnxHm/pHO
 9c5tCACPTI0vizi0v4m1zO9nbdchSQOQjXTSbr7rpna/f7lX1aWNGUob6eXXSA62Ie54YPhctzF
 Th/EIdyjc1UDmOq4N9OxHw6HWOxkozd5UZlXnW6ISCJ872EFntGtZq8g2zirkAZnJwoF7b9zRkZ
 /SrtRIa2XxI/pxLKkF7LJnYeVSDeG0/T4vrPl4OMUpx5+q3TlDkt41a7P9rf9v5E848FW5dM2Ea
 MXFUXqc3W8irbGyUeR5ig8UigOoSrrs3GP4/OSDyuQEct/4+iqN2ZPRgftiORaJvEvqllaZUVts
 pKsF+LN5AHaMO3SLJMpLH8EyX4J8Yz5gCU4cIgCUBKsPQLMd
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-06 23:26 +0100, Niklas Cassel wrote:
> The PCIe Base Specification defines a Common Refclk architecture, where
> both ends of a Link use the same reference clock (REFCLK), and separate
> REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
> The architecture has to be known before Link training, e.g. both ends of
> the Link have to schedule SKP Ordered Sets much more frequently in SRIS
> mode, and some PHYs need a different receiver configuration for separate
> REFCLKs.
> 

You should quote the spec reference here:

"PCIe base spec r7.0, sec 7.5.3.7 Link Control Register"

> The architecture depends on how the REFCLK of each end of the Link is
> provided, which is not discoverable, and which cannot be derived
> reliably from the clocks described in DT:
> - Deriving it would require an absent clock to have a meaning, e.g. "the
>   Root Port does not supply a REFCLK" or "the endpoint uses the REFCLK
>   supplied by the host". In almost all existing DTs, an absent REFCLK
>   only means that it is not described, so such a rule would change how
>   existing DTs are interpreted.
> - A Root Port which supplies a REFCLK to a slot has the same clocks,
>   regardless of whether the device in the slot uses that REFCLK, or a
>   REFCLK of its own, e.g. an FPGA card set to use its local oscillator.
>   Describing the latter would require describing the REFCLK of a plug-in
>   card, or of another board, in the DT of the host.
> - Both ends have to operate in SRIS mode if either REFCLK uses SSC, but
>   the SSC configuration of the REFCLK of the other end is not known.
>   Always using SRIS for separate REFCLKs is not an option either, since
>   SRIS is not free, e.g. DWC based controllers do not support L0s in
>   SRIS mode.
> 
> Add a 'refclk-mode' property, which describes the REFCLK architecture of
> the Link. Who supplies the REFCLK, and its SSC configuration, are still
> described using the clock binding, so the property only describes what
> the clock binding cannot.
> 
> Today, this is either hardcoded in drivers, or configured using vendor
> specific properties, e.g. "nvidia,enable-ext-refclk", "nvidia,enable-srns"
> and "rockchip,rx-common-refclk-mode".
> 
> The same property is added to the PCI endpoint controller binding in
> Linux, so that both ends of a Link are described the same way.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  dtschema/schemas/pci/pci-bus-common.yaml | 30 ++++++++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/dtschema/schemas/pci/pci-bus-common.yaml b/dtschema/schemas/pci/pci-bus-common.yaml
> index bfac42a..5480c1d 100644
> --- a/dtschema/schemas/pci/pci-bus-common.yaml
> +++ b/dtschema/schemas/pci/pci-bus-common.yaml
> @@ -160,6 +160,36 @@ properties:
>        not to advertise ASPM L1 Sub-States support if there is no CLKREQ signal.
>      type: boolean
>  
> +  refclk-mode:
> +    description: |
> +      The reference clock (REFCLK) architecture of the Link, as defined by
> +      the PCIe Base Specification. It depends on how the REFCLK of each end
> +      of the Link is provided, which is not discoverable, but has to be known
> +      before Link training, e.g. to configure SRIS mode, or the receiver of
> +      the PHY.
> +

Since this is a slot specific property, I'd prefer to constrain it to bridge
nodes alone and not extend it to Host bridge nodes. Any platform that wants to
use it must describe Root Ports in DT. This means, Rockchip platform should
switch to Root Port nodes as well and this property definition should be moved
to pci-pci-bridge.yaml together with the 'clocks' property.

- Mani



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
