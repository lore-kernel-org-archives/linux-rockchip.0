Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32721606A330
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 13:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oAO4XPNu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QxL8g2RH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UyCsmuQuo3osczwhQCxiKA0nAEPwW3s14qx+iCc2yTs=; b=oAO4XPNudzcNKJXuWRNhAuM+fs
	6EJ8MTWHuovvHcZ33Ec7ixw8vq7qp2HrY+Q1Q8dIvFbzAVQdBwXNS37HmvhX5gTOoTL4Ho+HqntmK
	HlPw6QcIrtJcz0H5Aa+6KNdTrBJ2HhgmXksOu7BtQYWom74ogu0SFIoeWObLI71kexRPTBrf1aMr/
	0YuunQVbH/gKgkpNKDV0I1IsGLoPCaawc9NRbjatHTdnz1nrUf2cSJ6hLoaWwh+DgSR4PZ6hZInKH
	aMm4sZTDDonvqv6CUGoPfbmD6fSETvPt32kl6INw76sYpHZi7KQNTxNbEtTMYjhR9JUIxSKdXfpBM
	6ny2sBvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13S-00000000rlI-2L5t;
	Fri, 11 Dec 2026 13:52:58 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13J-00000000rVD-2Bio;
	Fri, 11 Dec 2026 13:52:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997167;
	bh=f4+hT4es9231WtwNnd1pQGV7ugnLsD8bddc91WuFjGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QxL8g2RHysIPOP1keGAIG49X9mRDT2sgyTnrZnMU0szlJBHVAr+8QewAFQ4BLhYsK
	 linyK4tT9iMD0WHR7//I/rgZ/zQaWKYHRfTuXi/CBiMtCdvb7nEqYWY5hXunleznx1
	 zpde7M+I0iTAKKQgpaQ4B6bSIRcq1Uq2VVKxBAJwRj00+BOzrNMIvWrC2i45neYfUY
	 7LqeSSHvctM/k6Jpo1w/7JQo270+RyG8DtX8elC2t+OGuHXzb2llPcajb/YtKAfy//
	 InAsOR4FpF4lqWpKWK/Jvo4IVuibQ+qf0guIVD92ZSjsMeVfZHDeDlJ6fdzelketG1
	 u7aEkvlmw0SXQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7D3F817E0564;
	Fri, 11 Dec 2026 14:52:45 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:27 -0500
Subject: [PATCH v6 7/8] media: Add HW run/done trace events
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-v4l2-add-ftrace-v6-7-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
In-Reply-To: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055249_731779_33EC9D44 
X-CRM114-Status: GOOD (  12.46  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The events can be fired by drivers when the hardware is run and when it
is done.
That can be used by userspace tracers to see HW performance and usage.

The hw_done event allows setting the number of clock cycles the HW needed
to do the work, to help tools evaluate performances.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-trace.c |  3 +++
 include/trace/events/v4l2.h          | 48 ++++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-trace.c b/drivers/media/v4l2-core/v4l2-trace.c
index 6862a36031a8..4d51ba7ff91a 100644
--- a/drivers/media/v4l2-core/v4l2-trace.c
+++ b/drivers/media/v4l2-core/v4l2-trace.c
@@ -15,6 +15,9 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_queue);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_dqbuf);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_qbuf);
 
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_hw_run);
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_hw_done);
+
 /* Export AV1 controls */
 EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_sequence);
 EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_frame);
diff --git a/include/trace/events/v4l2.h b/include/trace/events/v4l2.h
index a4001344ece0..1912a86cf434 100644
--- a/include/trace/events/v4l2.h
+++ b/include/trace/events/v4l2.h
@@ -300,6 +300,54 @@ DEFINE_EVENT(v4l2_stream_class, v4l2_streamoff,
 	TP_ARGS(client_id, type)
 );
 
+/* Events for hardware run/done.
+ *
+ * These events will be fired respectively when the hardware is run (v4l2_hw_run) and done
+ * (v4l2_hw_done).
+ * As for other events, client_id is used to identify the struct v4l2_fh of the video device.
+ *
+ * The v4l2_hw_done event also includes the number of hardware cycles taken by the hardware to
+ * process the command, or 0 if the driver cannot provide it.
+ */
+DECLARE_EVENT_CLASS(v4l2_client_class,
+	TP_PROTO(u64 client_id),
+	TP_ARGS(client_id),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+	),
+
+	TP_printk("client_id = %llu", __entry->client_id)
+);
+
+DEFINE_EVENT(v4l2_client_class, v4l2_hw_run,
+	TP_PROTO(u64 client_id),
+	TP_ARGS(client_id)
+);
+
+DECLARE_EVENT_CLASS(v4l2_hw_done_class,
+	TP_PROTO(u64 client_id, u32 hw_cycles),
+	TP_ARGS(client_id, hw_cycles),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+			 __field(u32, hw_cycles)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+		       __entry->hw_cycles = hw_cycles;
+	),
+
+	TP_printk("client_id = %llu, hw_cycles = %u",
+		  __entry->client_id, __entry->hw_cycles)
+);
+
+DEFINE_EVENT(v4l2_hw_done_class, v4l2_hw_done,
+	TP_PROTO(u64 client_id, u32 hw_cycles),
+	TP_ARGS(client_id, hw_cycles)
+);
+
 #endif /* if !defined(_TRACE_V4L2_H) || defined(TRACE_HEADER_MULTI_READ) */
 
 /* This part must be outside protection */

-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
