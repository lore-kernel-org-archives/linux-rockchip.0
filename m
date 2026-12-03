Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C51606A322
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4cHwLPzM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UEZGi+5i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=c6g23NMfXkvUKpou1318kVXOn7+yH7m5T36jWzPIJAA=; b=4cHwLPzMbzlLVT/TbZqzXTFRSx
	Ls2YiF6qUKEBsfJplr3d8ihV/tk2kBj18/EqawyF7Hf8wNBOeqW9ELv2LK3FpwbKOQTEStfRX9jY8
	AhtFhDY4DRPstTcCQk4sjdCtzCwvyQvcBOVtkmsPEwsVmQrqYxLJaf0JQzYpW/P/PkiqywvvHOSLG
	dYv1YLpNaHyVGMAHWER0AHuDuLt3oxm4/5cFJnPzW/xAyG0OF+IGcN/1RpCJtk5beHn0lpgjYWl7y
	UHhqJngJpA+z9N8blmomQiTeawW37bPocnlDzaT2j4XzOcOKVzhIw3+WNrrEao8rljs88GBsDEGZ+
	ELjicXxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQD-0000000FPgq-2XRo;
	Thu, 03 Dec 2026 17:16:41 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQ9-0000000FPf5-2R6u
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 17:16:40 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-341eff9e381so21789009eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 09:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318195; x=1796922995; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2hHHPneY8iXmPjjs4xZU09h2Xm4dVl2EcBJQptlGgQ=;
        b=UEZGi+5ifMGWOefSg4gjtwXYmcqdioFkx/IQBvsQv7JeWqMhz3extTcy15pRKjhyqu
         yfKQ6IgMOKttsW8fZvSZgWltRI23QgMB+gNWSUrQ97AjDhj91xDE2BJR1e0KN3HhNeIH
         8th11pgQ6MJb3TmwE5RkOGBypbvyO1kXp5zitWrh2JKLnSNLGxGwRG9V7g5TDnwaaY5B
         2xGB5LDxSqfoQarDtH3S7/+Q6FjmkDT7b7M37uBZsCSRFrypOtzCVXjU7q6wnmueImcr
         KVXR5kkIvTyQztznFfaG6dZejnJy7zIbqY9+1V3d68J07J5Wx5VqXN5eN2YWGC0Jic5w
         947A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318195; x=1796922995;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2hHHPneY8iXmPjjs4xZU09h2Xm4dVl2EcBJQptlGgQ=;
        b=oAQv+zoqZJ245stOnKSWelXvhXizOvYG2rfHMBN6RnjLvnxqFtcJGrCxPc6DKZ09TM
         MN+qF5u7aWDFb/Ak/9Zckb3tCsd2gPpPyJAFepwfXHjVx86eI5Tr/8hX+WXH4X2LIv1F
         lLYzY1fMoTubOzf8prH3MtLSJt/Ny3trctAlHJ/ukabR+4FmpawhxuYnz+EK3XgVzyQs
         YEK7ykUiKoAP00lYTNx1NTT0p9iL5alas/GgUacKsuoHoov6zRlk22lcz2lmR+btQflh
         hmRDpCNvF3AuA93UlFu1XYOfxsIdvMhJp09hEd22ResYxY/vjpJyRvnDlQFLddA56EEB
         w8MA==
X-Forwarded-Encrypted: i=1; AL+hErHjilwKiXVlTD9OLkEUtePBdOstfo22Zr1NqmtaXBrKMddUw1+pUvN99HeJQqp0YZwhrcEgyypp98UJcDmJXg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/reKx0Ac/vAc395pcY8X8HpWJFuxFv2xdXhdH1bo8zqd/PwDT2
	QHd6YOSXJOE1r4Epj2dmtEavy1V2ztBMtivRIOGLFpK2wtND/5VLq0XEr5BaEaLhug4wT7eWOQB
	SHqiiHXC78w==
X-Received: from dykf2.prod.google.com ([2002:a05:7300:6902:b0:387:4d44:7a5b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d086:b0:387:4455:b38b
 with SMTP id 5a478bee46e88-3874455b988mr2307365eec.24.1796318194500; Thu, 03
 Dec 2026 09:16:34 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:44 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-3-irogers@google.com>
Subject: [PATCH 2/5] media: rockchip: rkcif: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Mehdi Djait <mehdi.djait@linux.intel.com>, Michael Riesch <michael.riesch@collabora.com>, 
	Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Gerald Loacker <gerald.loacker@wolfvision.net>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091637_626186_370838FD 
X-CRM114-Status: GOOD (  10.87  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in rkcif_stream_file_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index 3130d420ad55..329c38d284f1 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -506,6 +506,7 @@ static const struct v4l2_file_operations rkcif_stream_file_ops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static int rkcif_stream_init_vb2_queue(struct vb2_queue *q,
-- 
2.56.1.839.g22a8290db9-goog


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
