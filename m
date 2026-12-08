Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24137606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 21:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pFMDOLTL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kUg9nW7V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hR/jP5pMY7LdXPAfltWOtlUT6S6XsB5tOjEiE8EwuKI=; b=pFMDOLTLeoI01S6vw7QwD7Yjbd
	z0HXTS8/VX+3dYk2dD5XFthxFLB7+C/qllOGQuUDjACnUaXlCFKL01uBCu+vgVvJKy5N/p+EQNcBv
	D+vFLn/5e5JvzGjd86iByjDCPH25fWCTdQPwodBRFcy3OApi+X1gzSbh5DZUVTkCcW29NxMX1bpqp
	5P/t+Wreu75xdb+Ea1JOKCrHKQiccYcv2zuqGmnCwj+IO/DpNW0WBzhUQv2YkZtcFJ72weURlJhXL
	OPOq8RHl5Gsivtc3w9Xe7qSD27rZ5369QuK005mwNaTdLeB8/hwp+q4uQRd79RHbFrB47hOQ38Iy/
	G/c0ew5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2SP-0000000AMTh-1jp4;
	Tue, 08 Dec 2026 21:10:41 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2R0-0000000AM17-0g2G;
	Tue, 08 Dec 2026 21:09:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764152;
	bh=m0aP+KRLsXuf5dYih2toIbj0ZwS5OO5pKHT9/u4q1BY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=kUg9nW7VHmqPfY5byaZI/tKucwoZ6zuKbRaZdR+BGZnx0QcyUxE0sgXnHignFxQ0O
	 Dngr3MmfO/+UcNzWPHw8q8O9W6YTHSZLkvZPkrm9lgMdww7KMVlgSPaRLEQOVXTrMQ
	 f2hgDzHSTevMnbD6keommzJSEvQCCTkwjTzyUkD1YRsf1aQmxmtPIf5pSxRRTLBYz9
	 JBKNYm1BIOKuVhnKYZAtTD/0PvnbEBFmaKrZs8JfXXejvMy6gj7srQKBQOjkZiuPHN
	 7S4CeBqS7vsXkUaoRFdh9vwMnS7qLl3AimHgsn0c1NoIfZ1uUfghw1NR9jTiyujvQf
	 G4G432Qw+kNpQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4E00A17E03C7;
	Tue, 08 Dec 2026 22:09:10 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:40 -0500
Subject: [PATCH v5 8/8] media: hantro: Add v4l2_hw run/done traces
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v4l2-add-ftrace-v5-8-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
In-Reply-To: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_130914_552780_CD8E5F0D 
X-CRM114-Status: GOOD (  11.82  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the trace calls using the retrieved cycle count in the IRQ.

In case of watchdog timeout, skip the cycle count.

If the VP9 decoder fails to prepare a run, hw_run has already been
traced by hantro_end_prepare_run(), so also trace hw_done, without a
cycle count, to keep the events paired.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c        | 8 ++++++++
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 03b3e41add5d..392b946d1f74 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -26,6 +26,8 @@
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro_v4l2.h"
 #include "hantro.h"
 #include "hantro_hw.h"
@@ -118,6 +120,7 @@ void hantro_irq_done_cycles(struct hantro_dev *vpu,
 		if (cycles)
 			v4l2_metrics_update_hw_cycles(&ctx->fh.metrics,
 						      cycles, 0);
+		trace_v4l2_hw_done(ctx->fh.client_id, cycles);
 		if (result == VB2_BUF_STATE_DONE && ctx->codec_ops->done)
 			ctx->codec_ops->done(ctx);
 		hantro_job_finish(ctx, result);
@@ -141,6 +144,9 @@ void hantro_watchdog(struct work_struct *work)
 	if (ctx) {
 		hantro_update_hw_time(ctx);
 		vpu_err("frame processing timed out!\n");
+
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
+
 		if (ctx->codec_ops->reset)
 			ctx->codec_ops->reset(ctx);
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -178,6 +184,8 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
 	v4l2_ctrl_request_complete(src_buf->vb2_buf.req_obj.req,
 				   &ctx->ctrl_handler);
 
+	trace_v4l2_hw_run(ctx->fh.client_id);
+
 	/* Kick the watchdog. */
 	schedule_delayed_work(&ctx->dev->watchdog_work,
 			      msecs_to_jiffies(2000));
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 56c79e339030..c2cf7670f506 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -12,6 +12,8 @@
 #include <media/v4l2-mem2mem.h>
 #include <media/v4l2-vp9.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro.h"
 #include "hantro_vp9.h"
 #include "hantro_g2_regs.h"
@@ -896,6 +898,8 @@ int hantro_g2_vp9_dec_run(struct hantro_ctx *ctx)
 	ret = start_prepare_run(ctx, &decode_params);
 	if (ret) {
 		hantro_end_prepare_run(ctx);
+		/* Nothing was run, but keep the hw_run/hw_done events paired. */
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
 		return ret;
 	}
 

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
