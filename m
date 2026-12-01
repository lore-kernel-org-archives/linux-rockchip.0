Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5CD606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 09:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmYRBVrw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Mw4Rsa/w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pnp2rVvSTMJRwVpzArvIOqyKBtMv8lGD0JY6lco6f94=; b=vmYRBVrwwNlNqA8LdBFRPSXt8K
	DRdQ5hOG5zmddqEWt3/+eCzje4DCgI2gGnt4SsVu+z4M5pucKYUHB+vyu6e4yQTwxZAxWxfPev1G1
	NwEgg9InWaTL4m+gFUBj3RtXulfbi8VkXfT2njH7vOqxGy99005st6uCeUU/sQjAjVIGwc9sriyC2
	1BEsB9FZ/BS2EZS8kF6BcLBEmeigrmbm5yIoeoVA0j34Iee5k4ZvmAhOSu4kidjmV1tA1HOQN42SF
	Bsdcj2fKVeGdLrY/JzM1Jy2K+7tXL2n3tCgJ5HZOTu0iWkoHVtHhRfPw6GiGYu+UtZPuC30//yAIl
	ER8ACXwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKGv-00000007DOE-2QFn;
	Tue, 01 Dec 2026 09:35:37 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKGn-00000007DKO-2FzF;
	Tue, 01 Dec 2026 09:35:35 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6D4B9201B44;
	Tue, 01 Dec 2026 10:35:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117727;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WVFcmYGAAKOUD/GLx5oGIHt1sfn2T9eROV/ocu7eXuk=;
	b=Mw4Rsa/wvzicmdTSyyO2UzKJQCjOPBTyv3cbFn41hVogEEwlg4tpIatqMS4pDDqxcadm0l
	QuovS+HUqLYKScKj7fLZb9QQ2LGKikS+gJ1/IyC/DtMufKcg4Jj4QFj0UCoFw7fP5ugG1X
	WmNcWvZAKgu4k+qBeXE8w6AUgOWFFFw43o1FMVnaWZa5Pg0asZm9FEoFsDg+RBj1TwIkup
	GK17RyOEjiexHQulNOdbDY8hZgLgkHNkFYv+EPqZFiqs6/wD2AFo3WzrLbUvlGupaUaGyH
	fGrgwCHMvhVmyIiUIeJ1qdqXZPhY8H4DnCNib8RBNxlr+EAGjjwYHuBFA73uUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117727;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WVFcmYGAAKOUD/GLx5oGIHt1sfn2T9eROV/ocu7eXuk=;
	b=cI6l3LC43fN9ZQlmh4RHhpB6lOJjruskeIrXcRdHa8JPC6FwvLaa7DDspn8Rn47TMxbRHK
	5PERB2/dEVXh22eocCXiFPQ2FZhpFuJXZtDuP4mMqvSi4CrESdqFr3L6YMCfspdfkTXUB7
	wIff0cr4/ophO6otuntI/xM614w2EOjsYPQC4DUqfI3k+sAUdG2sNvoEnhY/J2IpfZtyAS
	lFlInJRNmCgaJCTTaQem3Rg09dGesefIfVbOfMyGa9kCH9ZAiDGelekB0sajbvEfVIWvg6
	vtTFso58swEsAspq44UfPlLt3AkSdDzcpBSpfKZHYJbspaaT4sQ4Gkks260c/g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796117727; a=rsa-sha256;
	cv=none;
	b=SqeVlprvAe95edQoPu58mpxIRBZj4K5Hm+nEFATZt2lwgSkDIypiXwmlVkH8etLRHgPBsf
	FOhiyNMYIGJx2Od6J8slNRPtHLw8dH9Nn1IP66vRkuQpK4oHaJxTiha7vSLNc1yPchNZBe
	K61dGeCVoZsXlD+Ikv9FTUcRkIK2o0KTWUAstaOip92an/wSaUQKVMemGNETsoFTSE5gfm
	lU/BDSnAe5zYW7IteubN0zv201z9yZRrtrb9Jv8U2lqntrHRnb8IHQQlqa5xUMzIcEvY2N
	RDbrSfsGoSFFQg3yKrfMlYjeG7fC6eR66+3qyb+qYGI7umAp3UfQrljTgBQnmg==
Message-ID: <2207b7c56435ea79eef57fb2b2152cd5cbbabf3e.camel@pengutronix.de>
Subject: Re: [PATCH v8 6/9] phy: rockchip-samsung-dcphy: Name the
 transmitter helpers and ops
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jason Yang <jason98166@gmail.com>, Vinod Koul <vkoul@kernel.org>, Neil
 Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring	 <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley	 <conor+dt@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Guochun Huang	 <hero.huang@rock-chips.com>
Cc: Michael Riesch <michael.riesch@collabora.com>, Sebastian Reichel	
 <sebastian.reichel@collabora.com>, Bryan O'Donoghue
 <bryan.odonoghue@linaro.org>,  Quentin Schulz <quentin.schulz@cherry.de>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:35:27 +0100
In-Reply-To: <20261127-dcphy-rx-v1-v8-6-9ddfef99221d@gmail.com>
References: <20261127-dcphy-rx-v1-v8-0-9ddfef99221d@gmail.com>
	 <20261127-dcphy-rx-v1-v8-6-9ddfef99221d@gmail.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013533_366695_79C0BDF8 
X-CRM114-Status: GOOD (  13.81  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fr, 2026-11-27 at 15:47 +0800, Jason Yang wrote:
> The block is a combo PHY: it exposes a transmitter and a receiver, and a
> later change registers one struct phy for each. Prepare for that. Give
> every helper that programs the master lanes a tx_ prefix, and move the
> phy pointer, the lane count, the master reset and the PLL state, which
> only the transmitter uses, into a struct samsung_mipi_phy that the
> receiver can have one of too.
> 
> Name the phy_ops and its callbacks after the transmitter as well, so
> that the receiver can bring its own rather than share these.
> 
> No functional change intended.
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>
> Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
> Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
> ---
>  drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 193 ++++++++++++----------
>  1 file changed, 103 insertions(+), 90 deletions(-)
> 
> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> index d6acc3e2d448..7a62db810d4b 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
[...]
> @@ -1596,9 +1608,9 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
>  	if (IS_ERR(samsung->pclk))
>  		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
>  
> -	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
> -	if (IS_ERR(samsung->m_phy_rst))
> -		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
> +	samsung->tx.phy_rst = devm_reset_control_get(dev, "m_phy");

Please don't use devm_reset_control_get() anymore. Use
devm_reset_control_get_exclusive() directly.

regards
Philipp

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
