Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480A9606A32F
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 09:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKsR4zqs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=OQmhPKtF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B85bOsSNOZDZRRf8IXbEMTrpY4f7VGnbDf0/IzXB7nE=; b=kKsR4zqs8D1mxY0p4YSU7x7nuz
	xJ6dHQpVSxK25WAzt3YpFImuAeA8Y1Ph5k/mtuzOvInRniPBo38L1AHPCk9kaCngSbRp/ylTN8RcO
	IlBnwF8VBRyC6Q/rG/OZjYoy5Ucjszp3+8SeJlhmfpuhSU0b14QaKOQlS+YlYVttnjV7UCEjzg1zw
	WDOcIzGRdio2W3+6uns/QYINJwUKPlOUanivK48SE7ksyTz1VZlLdMCiGi1K+VVTe9SjgauCbmtJZ
	g4PVhNHBUXrMaU9GPmeEs9esozVdDym/HTJf5yAnn9Cb+zlEw/Z2HIWM5nIrOl7omyTgK4KH43ID1
	CT0KPeJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE3p-0000000BPAm-3GWi;
	Wed, 09 Dec 2026 09:34:05 +0000
Received: from sender5-op-o14.zoho.com ([165.173.182.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE3H-0000000BOxM-1E70
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 09:33:35 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796808806; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mE7mex6pLj2h9/y3qSfofMoOzxsS9OuE0+j8PgEKkNViLgCNsPvcywjILXJ8ZkiL5lPxBaNpkSivf80HQBbP0Wm3HMq5xPV26j4BC/bkvqVlwKbQrVEdx9frK1gS9t/NyK+0/ml/tvi1cMlN9KaknmCXluKh//wc/KfwZPh4W04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796808806; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yEq7Pi2FAPvCYnhrUNb+T2NziEL1luiZFmuYm0H1wNM=; 
	b=ilR5av6KVX3l4f3iw84h88DMo5rr8ol1HrW1BD48KsZDZ3r8T5FROsLGnpBdGpNvhpHUUjnwrxpk2zl2yCiLJRul13mxSHrdDHzvKm3eVWnE+A0b+x5B3OFGIUvVOCoUIAFPTws0eX6UfOGQTmRdymgl6wnarO28pdwClxFvruU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=OQmhPKtFDcEeiQwo1I1lbfpg3qbEWF9lnb3TyiYXWB/c95TmDAQP0hA5+Umgq4ltGk8xX+4PdwDqbJQ2HoFys+a3h4PMm82xIeeryKjh7IwC8W3q8JGBSkGAIBPBun6K3e4YyuaUe2L24N5i/HoD64nC+Yy4tEB0pmafozu86ac=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=yEq7Pi2FAPvCYnhrUNb+T2NziEL1luiZFmuYm0H1wNM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796808803253520.9337724659307;
	Wed, 9 Dec 2026 01:33:23 -0800 (PST)
Message-ID: <fa6615cc-fd73-4918-8b3a-70759459e636@collabora.com>
Date: Wed, 9 Dec 2026 10:33:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] media: rockchip: rkcif: fix capture width for 16-bit
 RAW8 MIPI formats
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
 <20261209075211.77450-3-minimumlaw@rambler.ru>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261209075211.77450-3-minimumlaw@rambler.ru>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013331_559303_82423EC7 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Thanks for your patch, but this does not seem the right thing to do at
all. You are right to point it out, though. There is a bug in there
somewhere.

On 12/9/26 08:52, Alex A. Mihaylov wrote:
> Packed YUV422 formats on MIPI CSI-2 use RKCIF_MIPI_TYPE_RAW8 (WRDDR 0x0),
> where the VICAP hardware counts crop width in bytes rather than pixels.
> Scale the width by (depth / 8) for RAW8 formats so the full line is
> captured instead of being truncated in half.
> 
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
> ---
>  drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> index 7619a0405d3..137d70689d2 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> @@ -741,7 +741,10 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  	if (match_data->mipi_ctrl0)
>  		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
>  
> -	ctrl1 = RKCIF_XY_COORD(width, height);
> +	if (active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RAW8)
> +		ctrl1 = RKCIF_XY_COORD(width * (active_out_fmt->depth / 8), height);
> +	else
> +		ctrl1 = RKCIF_XY_COORD(width, height);
>  
>  	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
>  	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);

Let me dig out a patch that is supposed to fix YUV422 formats. I'll Cc:
you, kindly report back whether this fixes the issue for you.

Best regards,
Michael


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
