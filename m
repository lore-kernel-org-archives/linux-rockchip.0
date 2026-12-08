Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5786F606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JBnJWtkb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vYzYIWSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tNzKx7+HBeX8d7jgkdx1UlvMt8LotbelcHPUqd+pZM8=; b=JBnJWtkblbm+g4niBSnwzZN8+v
	6p3NGmQ8L7CY7aVN8fU5lgd43uvm+N6c1g1P+c9PCiR2x29rBZ+ZMfSU3S4R1kZgGd6zorrBMAn6q
	vnlO9mTcuZwsdUPykEd1zKC8S36RqVD1NpcfSDXDA4gJfGwUIujthMgGfjJbDPeeh2V6juXa8YSWF
	rQhiNHLiMHeDay5xgIZo3ZeaQWRCPxLlmP3i4QWng1ZK1FeoTv5iq0aM+ZH83UO4CSFf8ywkvyz1v
	slKms0Sa3+kwf9+zdrlD0wxhmnh1kPxT33iAgRScmB8Y/TLGcndpiSr1mYZCsWLqRVKJvX4xMGh9l
	1wfQiC6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayjh-00000009mkZ-1YFz;
	Tue, 08 Dec 2026 17:12:17 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayjf-00000009mjn-15ZY
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 17:12:16 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3FE97C08C98;
	Tue,  8 Dec 2026 17:12:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55BC060259;
	Tue,  8 Dec 2026 17:12:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0837E11ED0034;
	Tue, 08 Dec 2026 18:12:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796749931; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=HH425Jpiv/hR4h28Dm2+URKxJCqNNE1z7FPG5w5o2MI=;
	b=vYzYIWSCABc5CyAaPOpfyEugkXOyvj5bIcjzY+1G6+tuwzlWcsgbtetDPgV8A2Xoj3iqLS
	zdusDVFGPn8xQ/1mgRvZSL5ruDbeMxp7ixKDJ0eiiG+7QOQjq73Rpb2sALoP31qBZi4PCz
	AYbQiKIKtzIdxcupPG44TbjkBOta6neoCBNiAy+uGF5Llaq6P/9POPnLpoZ7nXxH5jf924
	yfoMgfbAE1Rv7wksAMai5hJ6Ijk0GFMmNPmGiFvY7IBUUwMvrSD6x/dONAylFn/MG8PVKS
	IGChgMQffBkgUbrLM13iWOldySjpXoDWsiVvxbhEzLe5MNCEYf91BhsPENXlRQ==
Message-ID: <93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com>
Date: Tue, 8 Dec 2026 18:12:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak on
 probe failure
To: Wanhui Fu <fuwh1120@163.com>, heiko@sntech.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 david.wu@rock-chips.com
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261203024525.586218-1-fuwh1120@163.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261203024525.586218-1-fuwh1120@163.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_091215_476189_F53761EF 
X-CRM114-Status: GOOD (  16.25  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/3/26 03:45, Wanhui Fu wrote:
> rk_gmac_clk_init() acquires a clock reference using of_clk_get().
> If the subsequent platform init callback fails, stmmac_dvr_probe()
> returns without calling rk_gmac_exit(), leaking the clock reference.
> 
> Fix this by using devm_get_clk_from_child() and removing the
> explicit clk_put() from rk_gmac_exit().
> 
> Found it by self-developed static analysis tool and compile-test
> passed.
> 
> Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Sashiko noted there are other leaks like that, let's deal with those separately.

Thanks,

Maxime

> ---
> Changes in v2:
>  - Change to net-next. Thanks, Maxime!
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index a37df5767d84..67561252224a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> @@ -1168,7 +1168,8 @@ static int rk_gmac_clk_init(struct plat_stmmacenet_data *plat)
>  	}
>  
>  	if (plat->phy_node && bsp_priv->integrated_phy) {
> -		bsp_priv->clk_phy = of_clk_get(plat->phy_node, 0);
> +		bsp_priv->clk_phy = devm_get_clk_from_child(dev,
> +							    plat->phy_node, NULL);
>  		ret = PTR_ERR_OR_ZERO(bsp_priv->clk_phy);
>  		if (ret)
>  			return dev_err_probe(dev, ret, "Cannot get PHY clock\n");
> @@ -1637,14 +1638,10 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
>  
>  static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
>  {
> -	struct stmmac_priv *priv = netdev_priv(dev_get_drvdata(dev));
>  	struct rk_priv_data *bsp_priv = bsp_priv_;
>  
>  	rk_gmac_powerdown(bsp_priv);
>  
> -	if (priv->plat->phy_node && bsp_priv->integrated_phy)
> -		clk_put(bsp_priv->clk_phy);
> -
>  	reset_control_put(bsp_priv->phy_reset);
>  }
>  


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
