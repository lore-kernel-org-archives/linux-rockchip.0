Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E27606A327
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 02:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EFRTScL5;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MYJu476l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MsmEwnXa9xwzT3q4w53NrV9prvOTtjWwhs97PXB8wao=; b=EFRTScL5CBRxeQIRvvBvmznd8y
	h4fBvxex/ruIGbmRnKv4owLtc0vC4PKJsndQb8aWGHNbiUQ5sKWAASZH4Wiq9eOeSn56wtcb+wMtY
	aGOK7qsQDEbrojeh39f9Wp6gtb9YxCdwiCAJ+qhFqinIVKob80C0CKDRzAKhH5hkhELCMIWHeNZ5U
	nGd6+AKIIdCzb1Bwzx2xM0ucs6htnAg7FiXdi9K1gsd4NIMsLXqpo1W+EIdLxDxf6YYDxHyrbyMh3
	vmsmhNvFvWAMEQPmusaVDbx7JT3gBM8gPfjbkOpC34b7fm6npgBoym0gh92fVrBTt+IPXHa5bzqre
	HJm9FZKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwHJ-000000064kw-384d;
	Mon, 14 Dec 2026 02:59:05 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwHG-000000064ka-2sFD
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 02:59:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=090/DALa8EQ/ZsQJUYxUsFHKwquO77sgjW8dbNSARlY=;
	b=MYJu476lKsQ/vtjg0/o+I7NYPiMFaiyyjuqRBWIOGgGr//jcLbcJuWJRG2XIL7
	IbEPIhR9DsWil5yHsF8v28eriaIPWxtcdj1cx9pU3WwRy4s3O77kSTLrkB/IAYYr
	QdlGmoj0ofR5ToepWxxwN/F4BIkzMpU2RvJ9F3SWbA5To=
Message-ID: <a7763b1f-af1f-40c4-af8b-be1c55f711b1@163.com>
Date: Mon, 14 Dec 2026 10:58:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
To: Ja Mozart <zhangtao.ma@rock-chips.com>, Jingoo Han
 <jingoohan1@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 Qiang Yu <qiang.yu@oss.qualcomm.com>, linux-rockchip@lists.infradead.org
References: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
X-CM-TRANSID: _____wAnK5BlWx9rHm1sOg--.51496S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WryfXF17AF1DZF48XFW3trb_yoW8Cr18pa
	yYyFWYkFy8Ja1aqanrZ3Z8uF1UXF98AFy3Gas7CF12gFy2kryI9ryIkFy3tFy7tr4I9F13
	Ar48JaykGryrJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR5xhJUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wWSNmsfW2WLBwAA3M
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_185903_118517_206EB422 
X-CRM114-Status: GOOD (  14.38  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 10:52, Ja Mozart wrote:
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
>    Unable to handle kernel paging request at virtual address ffff80009bd10148
>    ...
>    dw_pcie_read
>    dw_pcie_remove_ext_capability
>    rockchip_pcie_ep_init
>    dw_pcie_ep_init_registers
> 
> Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
> by the macro, as already done in dw_pcie_remove_capability() for the
> standard capability path.
> 
> Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")
> Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>

Reviewed-by: Hans Zhang <18255117159@163.com>

> ---
>   drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 44f8125b9251..6099e29cadc0 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
>   
>   void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
>   {
> -	int cap_pos, next_pos, pre_pos;
> +	u16 cap_pos, pre_pos;
> +	int next_pos;
>   	u32 pre_header, header;
>   
>   	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
