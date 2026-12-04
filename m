Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08525606A332
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x+XSl84x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=FI2sSLcl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YB98Wv74IqVtSVMt1L5+oTuABkpR6/mNcwtjLK1fWdE=; b=x+XSl84xcLke2IDSF9Qb0kBDfE
	RMxQ3tQY8Z+T3IOx9nHFmNLeqVNUHt4vNrq9Usnc+S+2rB8KjqODqrcKph+O6LegQLyksieOccmPl
	4PgZBB3qDUK3n/mUd36KfSo/X1Ccz5AxxYp4IUHbsf/yr+wzO9GDu35Uv4ffxKx9595Bw85ah4bbz
	/5IqTAAMgkabYnUwtVofvHM3OpahWQIAJG7jHCL0xYq7JjxASeo54wjsqOTag1VuUd6fj+1pmHDw8
	ttOC32XD5nVkdyLZSyCtd78FZ30RWsjU9BgWtUwrgEBYULnV1K5OHehCZ9ZxS2YkkKPpFRdNPAYGY
	LG8LvALQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOXQ-0000000H5we-34dV;
	Fri, 04 Dec 2026 08:21:04 +0000
Received: from sender5-pp-f112.zoho.com ([165.173.182.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOX8-0000000H5oN-21a8;
	Fri, 04 Dec 2026 08:20:55 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796372438; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Tw3IppATTvDcqo99yuURKNMaONcrH4yK2zuGPe+qs50Ka4pxhRWso4VfwV1gkK0wpuWzl04IryzM6+iVtPPIk/2mAyoVUfJ4Gm5UWbYLkC0AVoRKvyUdPpAbLnZAaB0A76hHB7NDxpoQoUD3GicBOO+FKOeOXPufSSC3lT6cjnI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796372438; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=88L2oxKBybm+VVreT/LqteV2EeLfS9P3T6rnbz1S9SA=; 
	b=Pd0rmZBlvTKNiaceOq70osaB/ox2kVZVUGKJMoezeAB7LtDPHHQW/Ey4HHVh3FUnhj8XswSurlaeD4oq0W2MmUFRboj9rpQzPS/u5cFRcHYwBcKM0FF+ODplEUWtlj9HyQOyueSw/Ufk57X/1wuV8JRlTPLC6cswcoSqGy3c3CU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=FI2sSLclPmxlfrzyK8YQBM89vpT7bx7O0YrdQOT1cj9OWQzixkWh+OIlpCg1O/FcFwVPHwctwmCIpllnPBNNSLS2E4rnUEUYm68Cqlx1GKUqJtXEVvIwjuxmrqY8CTblWMHT4Ohy7ujle0Zaoh4oalNa8I0A8es/SwGaJvcaPgw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=88L2oxKBybm+VVreT/LqteV2EeLfS9P3T6rnbz1S9SA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796372436184690.3020930560095;
	Fri, 4 Dec 2026 00:20:36 -0800 (PST)
Message-ID: <0ff0951f-291f-4a82-a5e8-a085c74f84ff@collabora.com>
Date: Fri, 4 Dec 2026 09:20:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] media: rockchip: rkcif: Set .owner = THIS_MODULE in
 v4l2_file_operations
To: Ian Rogers <irogers@google.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mehdi Djait <mehdi.djait@linux.intel.com>, Heiko Stuebner <heiko@sntech.de>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Gerald Loacker <gerald.loacker@wolfvision.net>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
References: <20261203171549.438355-1-irogers@google.com>
 <20261203171549.438355-3-irogers@google.com>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261203171549.438355-3-irogers@google.com>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002046_645121_2E8D21B0 
X-CRM114-Status: GOOD (  15.18  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ian,

Thanks for your patch!

On 12/3/26 18:15, Ian Rogers wrote:
> video_register_device() passes vdev->fops->owner to
> __video_register_device(), which sets vdev->cdev->owner = owner so
> chrdev_open() pins the V4L2 driver module while the device node is open.
> When .owner is omitted in a const struct v4l2_file_operations,
> vdev->cdev->owner is NULL and the driver module is not reference counted
> on open().
> 
> Set .owner = THIS_MODULE in rkcif_stream_file_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Michael Riesch <michael.riesch@collabora.com>

Best regards,
Michael

> ---
>  drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
> index 3130d420ad55..329c38d284f1 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
> @@ -506,6 +506,7 @@ static const struct v4l2_file_operations rkcif_stream_file_ops = {
>  	.unlocked_ioctl = video_ioctl2,
>  	.poll = vb2_fop_poll,
>  	.mmap = vb2_fop_mmap,
> +	.owner = THIS_MODULE,
>  };
>  
>  static int rkcif_stream_init_vb2_queue(struct vb2_queue *q,


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
