Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9190D606A68B
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHy8/LsX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Dh91ANlw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b48TZHjWRfzTECDzKbCwRHnqwT2VL+lrUaufukMvH3M=; b=mHy8/LsXKGtOfPUrDgJBvQoHxg
	SpaBk5U19uuC/Sk6QhKaF2yTyIeE5FqM91c1t4147+j5Lo+D0DKeniOi7TrA91FFJrI1tZ2WFKgua
	HhjpWUaICVz9CO0XfpxBkIoDkXVojFJm3SxQSR50tkEjvomplS6+QtJJlTmSHEC94W6bI19GcieVE
	BBARV1TerLdcDjRvBnRLFH2QImy3y/N1ENz5umT+QncTviSluZtEm/MS42RIsHfvdJxIku5kw7L/l
	AqcU/Wfb+sFEX+UYUy4uCTEz/bnFTTkbafQjelsup4I21SKHSR5+LUKIjXVHqokYhYdQGv9YP6OEK
	xFwfmDQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDz9-0000000BO1B-3LdJ;
	Wed, 09 Dec 2026 09:29:15 +0000
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyq-0000000BNnR-0vtB
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 09:29:10 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796808529; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VZIGkaTGdKVOXjGyuIsIMYyKG72SIv9maMMaMMdxwUZ56xzJnf76Kqj/CvI31sf/nH8aUdC7oZDUjNcmrG3aLp1AYZOJGhan6C26L8h/3SxUW253RHaIsX2ovAkZzw5h6j2AaAR9/JXSZMey5WVZEl8Y21gx1Z8lyK5pK7XunEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796808529; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z8HEEVtJs9s47fhoJA3puAG1jvZ8YwDKI88DOcoL/0U=; 
	b=MYs7EZ1qeqMRQwm9NuiYb6mNidSGEqj0rQmaoe0jrZhHv/01VVS6Cv21qfd604REor2xNNDTFZNwHRhydVwUGuTRNfph+QFPCSfsm+uhwuaNUvb9dnkWfqBlRi6UBg4NPHWHPId3K2L2Pzf1EWIce/rAYKxTuTnBUQMknTYMuu0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Dh91ANlwzNuSsWAELjGu1LYu22P3OufDmrUB7O2sYe1E4N3PvSoicIL/QcXXWGTisXIDEeg59cIt9yzKOMbCiNSICFs87i869jq10eHW/dgRHeQvL3wUd1pbBsxvDlHJSRFJzXI/YQw11M+ccGIQ3W5FSwOa2YFHAkTdEozV6ts=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=z8HEEVtJs9s47fhoJA3puAG1jvZ8YwDKI88DOcoL/0U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796808525094280.8349804921828;
	Wed, 9 Dec 2026 01:28:45 -0800 (PST)
Message-ID: <840b5ec3-e4f3-48fe-9bd6-12e9d3a00bc7@collabora.com>
Date: Wed, 9 Dec 2026 10:28:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] media: rockchip: rkcif: remove unused subdev state
 lock in rkcif_mipi_stop_streaming()
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
 <20261209075211.77450-2-minimumlaw@rambler.ru>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261209075211.77450-2-minimumlaw@rambler.ru>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012903_300539_CA91A9A6 
X-CRM114-Status: GOOD (  15.71  )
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

Thanks for the patch, but it seems incomplete.

On 12/9/26 08:52, Alex A. Mihaylov wrote:
> rkcif_mipi_stop_streaming() is called directly from the hard IRQ handler rkcif_mipi_isr().
> Calling v4l2_subdev_lock_and_get_active_state() inside it acquires a mutex in interrupt
> context, causing a deadlock on stream stop. Remove the unused state lock.
> 
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
> ---
>  drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 -----
>  1 file changed, 5 deletions(-)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> index bc9518f8db5..7619a0405d3 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> @@ -779,11 +779,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
>  {
>  	struct rkcif_interface *interface = stream->interface;
> -	struct v4l2_subdev_state *state;
>  	u32 int_temp = 0, int_mask = 0;
>  
> -	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
> -
>  	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
>  
>  	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
> @@ -798,8 +795,6 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
>  	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
>  
>  	stream->stopping = false;
> -
> -	v4l2_subdev_unlock_state(state);
>  }
>  
>  static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)

While the state is not used (admittedly strange and maybe caused by some
mindless refactoring during the five year long journey of this driver to
mainline), the (admittedly wrong) idea was to protect the interrupt
registers. So you cannot simply remove this.

Also, please note that there is prior art in that direction [0]. Please
have a look at this patch and kindly report whether this fixes the issue
for you.

Best regards,
Michael

[0]
https://lore.kernel.org/linux-media/744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org/

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
