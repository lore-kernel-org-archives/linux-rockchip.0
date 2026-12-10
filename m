Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD796606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 09:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zDGLA9u6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkBoVV8r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1nSkd1PJtyJeNm2pzS9yz64DTPlZ4tJMCWgRKsulmKU=; b=zDGLA9u6VpzGnQ6KC7EamZ/CUO
	X33FzCc7YhUBhQCmoWDhZ+hGfWnuZDq2kEucFvJ7F9SqZjBA7stVGvYzGlMI3GBTtoxsxIkTfX2tA
	2jap7AOpq8V0Q8VHbumbUVpBNnuobeg4oahfGsiye+gPHeDkAzhlxg9fFzTDM/ulHrxYDGaOYrFIS
	7WpIVbSeWWXnTzSf3SfRHvTWlioAxA4HpOqZ/CsvTH8I77qftkefMUt1bzBS/e8j67cqIsYtlmVX2
	a1H8UrK+RCrKqYXxJIRmfqpgEtBpGAovm867iJdESuy5WeOs89si9ddnwkwmKoCZZ9Lu8+pPSQv+e
	ivIfUCUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaUu-0000000ENK9-3tVi;
	Thu, 10 Dec 2026 09:31:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaUt-0000000ENIN-146n;
	Thu, 10 Dec 2026 09:31:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0740F40882;
	Thu, 10 Dec 2026 09:31:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE7B1F0092B;
	Thu, 10 Dec 2026 09:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895090;
	bh=rpmvdWTkTfxCf0NLroymGyGN4HajAt920jiLNwNWixQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EkBoVV8rs6JPoQ+/rRmclfX/VzqAOJm4JR6qz+g7g5uYxDMN/lKIoKtEahn9l/ZaR
	 8+HWpiPrUxIRciMXzFpM+d69yRm1Xmr3telqmza7FoQBH+ye/sidBhqUahIj4A98fH
	 xDdfXV17DNexwJQzhcu9563slrB7Oe02FOXpSs25L1s02ofvHmfMmfH/gJtaYwpp2g
	 YMCxEzgjWEogpj+xRDQzZHV6zyTxOAnBM3rN75r6Vdcdxic/L4RoLPchYvi6cpJ/8t
	 Bgqn7M+0ewMxk03v6P8VOyUwWy5EIDgRbZJ2paL7uacULdKQ9IInP6m3EMsIKQnAvF
	 3D1m2Rh0cXGOA==
Date: Thu, 10 Dec 2026 10:31:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Ondrej Jirman <megi@xff.cz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 2/2] nvmem: rockchip-otp: Add support for RV1106
Message-ID: <20261210-pigeon-of-luxurious-performance-e58aac@quoll>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
 <20261203122416.682071-3-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203122416.682071-3-weihong.guan@gmail.com>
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

On Thu, Dec 03, 2026 at 12:24:12PM +0000, Weihong Guan wrote:
> The RV1106's OTP is read as the RK3568's: 16-bit words through the same
> user-mode sequence, 0x80 bytes, as in Rockchip's own driver for it. It
> only needs two more clocks, so add its data with its six clocks and the
> compatible. The RV1103 uses the same block and compatible.
> 
> Tested on a Luckfox Pico Plus (RV1103), the node as in the binding: the
> OTP reads "RV" 0x1103 at offset 0 and again at 0x68.
> 
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  drivers/nvmem/rockchip-otp.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
> index 7eb834516..43712b6f0 100644
> --- a/drivers/nvmem/rockchip-otp.c
> +++ b/drivers/nvmem/rockchip-otp.c
> @@ -387,6 +387,18 @@ static const struct rockchip_data rk3588_data = {
>  	.reg_read = rk3588_otp_read,
>  };
>  
> +static const char * const rv1106_otp_clocks[] = {
> +	"otp", "apb_pclk", "phy", "sbpi", "arb", "pmc",
> +};
> +
> +static const struct rockchip_data rv1106_data = {
> +	.size = 0x80,
> +	.word_size = sizeof(u16),
> +	.clks = rv1106_otp_clocks,
> +	.num_clks = ARRAY_SIZE(rv1106_otp_clocks),
> +	.reg_read = rk3568_otp_read,
> +};
> +
>  static const struct of_device_id rockchip_otp_match[] = {
>  	{
>  		.compatible = "rockchip,px30-otp",
> @@ -416,6 +428,10 @@ static const struct of_device_id rockchip_otp_match[] = {
>  		.compatible = "rockchip,rk3588-otp",
>  		.data = &rk3588_data,
>  	},
> +	{
> +		.compatible = "rockchip,rv1106-otp",

Undocumented compatible.

Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
