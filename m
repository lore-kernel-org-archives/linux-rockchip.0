Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377D0606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 07:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VNfAk/SG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O09NcG6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FIMfYSGRdL1jkiE1b/uXS3sM8NCc/anh8k0OexS19do=; b=VNfAk/SGU/MVpGkDVVxXtS6Zwd
	L/aUw0nSSq9On6DJNJff5Wq1e6OA49P94E5DTWtXrIoOXVcgz0rVsdmbaI+lICHnYnRLHEh40k8IB
	BMi/1FI6Mus9GL+wC8nE2Q7KZaQyasmnjIcyqEwJU0LhHIjirbyAXhhB8UdetYbroH4Nkyxfs8LGP
	BbJBJ1fdI7uGO6bs2wJoYPQ8qL7j86c8d+gwF5wpckQFfohoGqH9xoMaP3tYxazc+nQhLAEuILCL3
	cCbZ8k7sPVOenL6abj7WKXU7xouueTElekmA1pZrxKDtGvLjnqcF0PXQ2UQw2ZB4/vf5zmOAJtyiI
	CcCQq2Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJm-00000001Spv-3WBS;
	Fri, 18 Dec 2026 07:23:54 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSJb-00000001SnK-1PBy
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 07:23:47 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1109250b3a.0
        for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 23:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578622; x=1798183422; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=O09NcG6GeVUshOAYx24JqVVCgKCuCsxHlW3+seYXgDKYkJbVxt6Mxd1MwgG6OGQmnC
         kmoa88FcDUmCj39XZgfRr9bZytGlbF5n+bMFizu/qmbJB+Rp5O0CFAtrGOPnzl4k2Iw1
         qh+Wk+ucw4IZ68wJYm7Vo7kDnAepQ02zFNb+i4d1cEJGgz/GQV7fM8kSXyfE/BaycnUz
         duDg91x175UcrgqV8/8JpSHEr2M7msszjL9POKiJkGHYIU1ij9EL51R3BwLkN4zU8jcC
         B3+DngmZKvoVcJVLtpz4vmQDYPHZcZ+hPAxO7S5RtTp3mJdJn2MR8XNO0rWzII8ox0Bq
         ceUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578622; x=1798183422;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNk1UvWK86XbBtHj998vD2HbENTvlpQ/tf3Z86wzFYs=;
        b=bfW8yNYwONrA0TJywM1ldhv4PUtD88Se+p+GtM2UZ6TxH/EDTkY7r/K/GDmjy3a2bY
         NXP+P+X1zpHOp8dWLLXxd2tCvslsWZTW6S3bASUhUJO2bDgUQ38PVN1QWTaQY2q+dgds
         BKX5LnbBcjtrxBW4V7JY3X/H8t4ROW57gmzHfLWVL4yOzrOXJ73EY9hNl9Au6P+vQS0c
         V64PMJuBKJzV41Bqocimf+CCGeDDD36r3oUyAMhAZaU8/X5UlWzaYKSrEcrKWDrSRv1c
         Iptz7MIAqBs3X0MTO9yC5TxTYelVDrpoFc8NzYwPqXoVAFQvdrvyplfEk7c4wE+IoyFT
         3hkg==
X-Forwarded-Encrypted: i=1; AL+hErELBENi2jnXsHgDAOZgqbk0obDrPcvzhhNykOyLkHCOvp8Oix79TD3pVCfOOcixLzO/p4s2fy31jviz7FEu4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHPMDzwbJTwgme+GA9VZLFYTpcL2WBcFrKUmvnsEARc4xunzGQ0
	2l32dN3IM0cuXlsc6mwsaJUYkWgwTTDBzNizptFTsYVVIzwZAGTpxN4k
X-Gm-Gg: AZFdTZcqjMDCpvOq4ikTbE+57LtcikIPeCZsWtKYklszqA7bh7/595gApnbVK81ehrD
	lbRvL65PuHTouNLykFODxBRHuhcxJ5TWxx7KrCyNUtr5WVs9H5Q40vsmwfyeBkuLs8PHFj452LT
	f8RUOVKqB5HcWky9/8sbwlUxjT1ybY43gJyqnEb8zQaAs06A//D5vJuCVvI0mL0kJD2K8RUF5wd
	bKA8D6F6fEcLr6xpnPjDPSGaC0ruMC8l43AJgSqW/DBb6LV3xrXh49zjXETk8TvwNQKhe58ypV9
	Qm5iI6JIkWmjrAcjQMLdzKkQ06QLtKEO3VmNg5joNS5hFKZutYZWwOAl7EIemaTAuKPgn7OVYPw
	yFiR0sDsxVFdITK834EFgCt0CkMLijTmFCvOMPzsEKpPX1vkwRwulYQ9siVx97rIVMRBqV8KbBK
	BraGx2qE/VUlu/rOTVjfoXxeMwnisSBhW2Nuq+VnzXJ/50oRiAa0L6JIOHxSVZGCq7XaI3Yr0D7
	CBYb/KR58+PptY2zimdn6RqsiC7lK8tCgvkuZZ036hBCwQzi/qcjQzlQmikNRach7T9hawSNa3Z
	LP0l7Yz+9FiBGvDLlPPrCshBRiRmdsRw0QSdS+0h00e0d79yuAdl5DhQKWIfYkngJ0P2a0xlGrE
	Wam8VgRaRKoAgkDxwhfqs1/1T7En0E6lmBjySMtWstLAsXw==
X-Received: by 2002:a05:6a00:3496:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f22c5da38emr1112583b3a.47.1797578622406;
        Thu, 17 Dec 2026 23:23:42 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f227b332fcsm1379591b3a.20.2026.12.17.23.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:41 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Heiko Stuebner <heiko@sntech.de>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
 Sven Pueschel <s.pueschel@pengutronix.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Weihong Guan <weihong.guan@gmail.com>,
 Lukas Splavec <lukas.splavec@puresig.cz>,
 Arun Iyengar <aiyengar1990@gmail.com>, kernel@collabora.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/6] media: rkvdec: Add multicore support
In-Reply-To: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-6-4046795546a1@collabora.com>
Date: Fri, 18 Dec 2026 15:23:35 +0800
Message-ID: <179757861528.3168229.10750741338475253340@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_232346_097627_29F82732 
X-CRM114-Status: GOOD (  13.14  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Detlev,

On Fri, Dec 11, 2026 at 09:26:11AM -0500, Detlev Casanova wrote:
>  static void rkvdec_unbind(struct device *dev)
>  {
>  	struct rkvdec_dev *rkvdec = dev_get_drvdata(dev);
> +	int i;
>  
> -	cancel_delayed_work_sync(&rkvdec->main_core->watchdog_work);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		cancel_delayed_work_sync(&rkvdec->cores[i]->watchdog_work);
>  
>  	rkvdec_v4l2_cleanup(rkvdec);
>  
> -	rkvdec_free_rcb(rkvdec, rkvdec->main_core);
> +	for (i = 0; i < rkvdec->core_count; i++)
> +		rkvdec_free_rcb(rkvdec, rkvdec->cores[i]);
>  
>  	component_unbind_all(dev, NULL);
>  }

One teardown ordering question on rkvdec_unbind() (also present in
patch 4/6 for main_core): cancel_delayed_work_sync() runs before
rkvdec_v4l2_cleanup(rkvdec).

Is anything preventing an already queued or newly scheduled m2m job
from running rkvdec_device_run() -> rkvdec_schedule_watchdog() and
re-arming core->watchdog_work after cancel_delayed_work_sync() returns,
before rkvdec_v4l2_cleanup() stops the V4L2/media side?

Francesco Saverio Pavone recently looked at this ordering on the
single-core driver in v6 [1], splitting rkvdec_v4l2_cleanup() so that
new requests and m2m jobs are stopped/suspended (taking
mdev.req_queue_mutex as well, since video_unregister_device() alone may
not stop already-open media requests from being queued) before
cancelling watchdog_work and disabling the IRQ.

For the IRQ side in multicore: as Weihong Guan noted on Hao Jiang's
single-core IRQ patch [2], the multicore rkvdec_irq_handler() reads
core->curr_ctx rather than v4l2_m2m_get_curr_priv(rkvdec->m2m_dev), so
the single-core reproducer does not directly apply here.  Also,
media-next now passes rkvdec rather than ctx into
variant->ops->irq_handler() so hardware IRQ status is handled even when
there is no active context.  When rebasing v4 onto media-next, it may
be worth checking the synchronization between core IRQs, core->curr_ctx
teardown, and rkvdec_v4l2_cleanup() -> v4l2_m2m_release(), since an
in-flight job completion still reaches rkvdec->m2m_dev via
rkvdec_job_finish().

If this needs tightening in v4, a teardown sequence along the lines of:
  1. stop new V4L2/media requests and wait for / suspend active m2m jobs
  2. cancel watchdog_work across all cores
  3. disable/sync core IRQs (aligned with the media-next IRQ handler
     status-ack behavior)
  4. call v4l2_m2m_release(), free RCBs, and component_unbind_all()
would align the multicore unbind path with the single-core discussion.

[1] https://lore.kernel.org/r/20261208095342.67877-2-pavone.lawyer@gmail.com
[2] https://lore.kernel.org/r/20261212092614.2751849-1-haojiang@stu.pku.edu.cn

(Note: based on code reading only; not tested on Rockchip hardware.)

Regards,
Yaohan Li

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
