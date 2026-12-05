Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70DF606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 22:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CWGqiIJp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAACQvgp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oXRudxk8nS4D9MbgUvOSb+pbkQ8ItOdqMu4JmtpiFdo=; b=CWGqiIJp0oEEmBviGPJvJkeH3D
	AeVBi7gVOsZesnvePBdW0ly6HxPySl47YEEfzw1j+vawKO/mK9xLAshTP1wQXxfP8ojWznJN0L+WR
	wRU8+v4sPTrpjiEr0qdJCoOmJ142mo5uoYlWG3aPIZX7h4tlrDQOTqt5HEsKSIPF6NiGzxBw6WIJ5
	KNMW0hS3OmoaNWhSEQzNuf5XbSJQSGGPvvVLPZIxT3EW4HgMOhcRmU8BDECsSBhGtbQaubtDiH1hU
	3tCNL53noNgLPzYj6FSUw6jvPqT8bNI/Ma2s9+J6tAJHdJnwf56ejp+8MUbt9t3jHo2vM6SLRbPM3
	hpDi22kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZyYX-00000002xrb-2UYX;
	Sat, 05 Dec 2026 22:48:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZyYV-00000002xrV-3xU1
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 22:48:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E21944440;
	Sat,  5 Dec 2026 22:48:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796510915;
	b=toiolQV1QlewaQt4XRbDFJiPHL79N6QqKclqaJgYq/4BIclWINgZoI/ArNGepot6v0fh
	 QYNCzESygiXc2wJ78axEXpkmfqyAt4HHKGsz5eR2G9LFCxTAySBv+dYNP87MmsqGm5oRI
	 cEzScXjbfePWttfFsy3lFZxdoMWLqpaWEur4+BpBV7PZb7q5RYVLLFxpaUavnkXmgbjzo
	 iS7bVjDJD0OwlVrMKD7hV2WmeGlNXgZwPif2X72nMFsjYZPD8a8gyN04906RqmQN0lYXm
	 9WqNIOqXRsSqerbhLOtDtMatecv0zHVxcBhWTt6hXAYkRQJQrFBRu03v2f1En73pd0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796510915;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GERoLhztK756zojdQDdQysNQ1K8odjojGs81vKPW0/A=;
	b=1iLmTT0dumQxDLvk1fNhtMAreyf06qw/KukFTdEWI7Pg2lW3oQ/h8KXAbVTv1q3Cn72A
	 dHVo82kklxUzPs2DQ+O9lsPdrzrroFhZZmyzuFAvqoRUtcu42w/I5mseWVm2xhyWnxWXt
	 leN4YUN9vOwoGkHX844k/gZQj3selo8S06f20TCN4ZatNGrzzweIKSvV9KglCp/5UNb4I
	 2CI1liqHqARVMTvwVDqbc+p0XPh3tVW8Fl1mCQPgALTRj1zchriMawaDxGvl0jKASqXbL
	 RhOmKZiJRlCXElWQ54hAUZatZaYW395K1ee/akcnG6F/dUE0bCG9S8ix1AEnUKv2HQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 969181F0092B;
	Sat,  5 Dec 2026 22:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796510915;
	bh=GERoLhztK756zojdQDdQysNQ1K8odjojGs81vKPW0/A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FAACQvgpexhIzCa6+qf6rXsaPH+FZaVPHfOhkT7ozeyp4i2nJuwi8OH5bS8zKP3vm
	 0SLORcwH3reo8dm0RG/N5YgrKTLtlcCckji48xZd74HJPBBTE8VqeIpDdXkiiBMOxw
	 w40RN1FsUKmPXCtAyGafkdX28y/F6dLzqAcP9gMndub2S1Jh+TSS1bxxBBiQnsrUXg
	 fL9c73if9WFGq+R76D/qXo5XYremgMwMmGARJ7EoLJnkOwS/ggRZqBkihWA4H7Ouu4
	 zerf7U9qQ3vArzLOYQ4pxjpuZH9OuiU0lYE+CIG+Oh70EUGXbnOrWJJRCBNHvtU7cN
	 FMpWh1U5cIxhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EACEA504E4;
	Sat,  5 Dec 2026 22:48:33 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:48:34 +0000
Subject: [PATCH] media: verisilicon: Refuse MPEG-2 sequences below the
 minimum size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261205-hantro-mpeg2-min-size-v1-1-dfeb36b9f397@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0Q5EMBCF4VeRuTZJddMGryIuisFIlHTsRla8u
 +LyO8n5DxAKTAJlckCgHwsvPiJLE2hH5wdC7qJBK20zrQzGcQsLzisNGmf2KPwndM4WxuYmLz4
 K4ncN1PP+dKv6tXybidrtjsF5XiFF9g95AAAA
X-Change-ID: 20261205-hantro-mpeg2-min-size-aa6956858930
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796510913; l=2595;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=UgwLUWAKo0jOg2bjsgb/UunUPnDHquGZL5ysSF9iwRE=;
 b=PEhx4KJVx7ZGaILV80C8ZPuzRLIH/lra+ngtu1OkuM/1jfJdqiUx8IgolbRHU2XcSr377gVgt
 /7u9lJQE6BKCoGbOZD9SyTcAjajklkzKlj5rqSLh0NZkWW/EZbZEpLt
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The MPEG-2 decoder programs its size in macroblocks from the CAPTURE
format, which is clamped to the 48x48 hardware minimum. A 16x16 or
32x32 sequence thus decodes as 3x3 macroblocks into a garbage picture.
Without the clamp, the VDPU2 times out on such frames.

Refuse sequences that are smaller than the coded format minimum.

Fixes: 879dee56a40c ("media: rockchip/vpu: Add MPEG2 decoding support to RK3399")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S, VDPU121): 16x16 and 32x32 MPEG-2
streams are refused, other MPEG-1/2 conformance streams decode as before.

Developed with Claude (Anthropic), which wrote the code and the commit messages. I reviewed every change.
---
 drivers/media/platform/verisilicon/hantro_drv.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5..890af2ca27ce 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -276,6 +276,9 @@ queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_vq)
 
 static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 {
+	struct hantro_ctx *ctx = container_of(ctrl->handler,
+					      struct hantro_ctx, ctrl_handler);
+
 	if (ctrl->id == V4L2_CID_STATELESS_H264_SPS) {
 		const struct v4l2_ctrl_h264_sps *sps = ctrl->p_new.p_h264_sps;
 
@@ -305,6 +308,15 @@ static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 
 		if (sequence->bit_depth != 8 && sequence->bit_depth != 10)
 			return -EINVAL;
+	} else if (ctrl->id == V4L2_CID_STATELESS_MPEG2_SEQUENCE) {
+		const struct v4l2_ctrl_mpeg2_sequence *seq = ctrl->p_new.p_mpeg2_sequence;
+		const struct v4l2_frmsize_stepwise *frmsize = &ctx->vpu_src_fmt->frmsize;
+
+		/* Refuse sizes below the minimum; 0x0 is the control default */
+		if ((seq->horizontal_size || seq->vertical_size) &&
+		    (ALIGN(seq->horizontal_size, MB_DIM) < frmsize->min_width ||
+		     ALIGN(seq->vertical_size, MB_DIM) < frmsize->min_height))
+			return -EINVAL;
 	}
 
 	return 0;
@@ -465,6 +477,7 @@ static const struct hantro_ctrl controls[] = {
 		.codec = HANTRO_MPEG2_DECODER,
 		.cfg = {
 			.id = V4L2_CID_STATELESS_MPEG2_SEQUENCE,
+			.ops = &hantro_ctrl_ops,
 		},
 	}, {
 		.codec = HANTRO_MPEG2_DECODER,

---
base-commit: 52fec895d81d2b587f1b2c43e661509c1276096d
change-id: 20261205-hantro-mpeg2-min-size-aa6956858930

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
