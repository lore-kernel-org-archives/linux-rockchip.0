Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40210606A33F
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 16:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8S58xKT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0veJsD+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HO0kA+uQ9oAc4ghLXRsXHzjBSVi4i5F+m6NSCMPvUqI=; b=A8S58xKT5c4kSYszejCDdxLlw7
	A4OqEWJV8IFgpXSSCYn/vvSoB18SnZ8vkids3e1mAQaP3n18O60wVrZIobtu2Xf5u23R84/sm9gak
	naKBQi23G00/cOkCUIaYl0lTkpX8NYgEpoQk52WeHG3FjYO569TIWO/K/zD6x8XjCxdRcHqoQZztz
	I8oWHHWqofh20vLTrAcEatk1qYWnFe0EBbhn77+3blwJ6Wsm7Aunc/5NBStSN+1mq0Ulln/RMzXZ9
	WDjelME0V3S0NdYFIviI5FCIngUH+/JKrvHvJvjtlzOgOt7j7maucx2AjaNVeAOHh43Z8ZgC5EpkS
	ovdolfdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9EW-00000008Ggz-0CK7;
	Mon, 14 Dec 2026 16:49:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9EU-00000008Ggr-08YX
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 16:49:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8398E440BF;
	Mon, 14 Dec 2026 16:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353D61F00936;
	Mon, 14 Dec 2026 16:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266941;
	bh=DNppjrHMAx+fOXQn1nh65vVQjMpn2xg9fTvGQH/Bryk=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Y0veJsD+4ar9/SIult9+wyXaUyEUD13Mj1ACQE5esrj5dJvz7tfdQlGLEw/uIdm2M
	 7RTTDyhCrhExwabUH1xAFj7bkPVPtxbwgSwv537wt3rAFBgLxml1QPFgKb+KK9hGVv
	 Rlthi7czhTIHUDN8WCiL2PowFEK/bBF3xt0BnI3cmKe+eG4ce6Hz+IO/DKyPFK4MRb
	 ejLGI3PbMMlodAqSYO1Jmd2FHz8PmpVK/OpTlFyg9dtZzm1+1aMX13qKGk+4HAxcMC
	 xCjyzkYTrWWA7GMb2msD/FWNr0P7x1o9YzTE5d8iLvkZ/51RSoYRmEcKLKZe7pXXcE
	 x1sU26ls94B8w==
Date: Mon, 14 Dec 2026 10:49:00 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ja Mozart <zhangtao.ma@rock-chips.com>
Cc: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
Message-ID: <20261214164900.GA2461217@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:52:12AM +0800, Ja Mozart wrote:
> PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
> u16 pointer:
> 
> 	*(u16 *)prev_ptr = __prev_pos;
> 
> but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
> 16 bits get initialized, the upper 16 bits keep whatever was on the stack,
> and that garbage is later used as a DBI register offset:
> 
> 	pre_header = dw_pcie_readl_dbi(pci, pre_pos);
> 
> which can read from an unmapped address and crash:
> 
>   Unable to handle kernel paging request at virtual address ffff80009bd10148
>   ...
>   dw_pcie_read
>   dw_pcie_remove_ext_capability
>   rockchip_pcie_ep_init
>   dw_pcie_ep_init_registers
> 
> Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
> by the macro, as already done in dw_pcie_remove_capability() for the
> standard capability path.
> 
> Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")
> Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>

Applied to pci/for-linus for v7.4, thank you!

> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 44f8125b9251..6099e29cadc0 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
>  
>  void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
>  {
> -	int cap_pos, next_pos, pre_pos;
> +	u16 cap_pos, pre_pos;
> +	int next_pos;
>  	u32 pre_header, header;
>  
>  	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
> -- 
> 2.34.1
> 

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
