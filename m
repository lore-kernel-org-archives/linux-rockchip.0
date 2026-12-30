Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11064606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=clDJby0A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHw8rldn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4DfjtZBI2PLAoVBZFekX/HhVJk5DwkiRD5RUHvGoCtI=; b=clDJby0AABx5Qc4iYJTSVNARYV
	M10Fcn/J06ndTaHGaSzqbShl7mtacbMjUdnPyyaavciLhiKA1cELFiElKef6vqE+Bh0OcHlVxW8O1
	z5nkEtn61ppOmvKRaTEQ+X63SiOx7E5R1ZeQmE8yWH0wZffkvev9iGfY6+PYY0Oaoba3BO0/9MFTK
	gvVr7/P+pJXbV5CKaao3Zg5vRYb/6OWQ6rI/jBC061SjcX8ygmByCMwHCyNBxD0ojguRkCUIiBXF6
	lhdHPHHh+dQf4YIQdYZW3QMeJZN0jNRugIbWzzjW/6cug+qg0ps9CIYvUmz89Li07LHjklwGxI6KF
	V/s6M/qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDL-00000005TMb-1KrL;
	Wed, 30 Dec 2026 10:47:27 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCg-00000005StG-1jwT
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:53 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38431138772so8400177eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627606; x=1799232406; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
        b=kHw8rldnfs1hG1guaaPumD4UN5WuU17ohyoolSc8yqLjHFgTexhJny1okcrXV0jpcY
         ttaH72ZSTUCsXn/zx9sxSh28t/k4BvldsHVc6rd1ShPB/cPRgJC/D5tKvt4H8Y0lLSH5
         KcPC5qfkLnR4cSiNBPCXULF+W4DDhr2ObrjOSH08aeWP4XFyy19feO+WvrztKv7sCHk1
         Sb1nw0PlSWvLxoKLIjBR/L0W/1eTqyiaD3/AAoVR2xnMWVPScoH9mi2cFgKO9p7WXK/q
         FJailx3XYeGf0CCkFrdH7cMtyjy1jnyY0iDCb+dVXU43HsMn1GKSXPETtOhx6KaJS45V
         mu+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627606; x=1799232406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
        b=OLTBqRR5rqb9BgG9JA08tt69KzdHIJO4exqVB3nhIs6zilx3ePY4cC8M+lkaKv3Ae7
         iFmFj6ewy2lsc6CdLNMsfb4ioCv4sErCxhWDkUS+oCzTey816JYLLFDU1kdecxQMSaxH
         BIxwyi5zetJLt24njYQ/hdadZDmyDchMxAgX4PYCP4NQJrvcdJPV6wQCXEq2U0PFWliL
         Q77uNVwUsh31gqa3nnBW0ypx/cP4E2DMa4Mc+OBT7khmgsdYjwGxj3lvgYmbGgmGmFJu
         x0cMbi7O5ayOrSnHoZAEEKIKnP3hMzFeKSDLBSlDj1xiAgWeeXetkZ8Lr4fRQkn/d2QG
         GvIg==
X-Forwarded-Encrypted: i=1; AL+hErEipEZ56GfbfKVoJKDpeyhgWqFQEW3XYZ53fMbiOEF+gWd9v5ixV2UJirJaRbBV/7aEEez8X1kjgRcWKn0L4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uG86Gs+caG6SHwfKExL+G9XcoYkSatmCYPoG4ASZUFOoR6qQ7qd
	+pH7zwLTet+WUedHkleHFCSBGw0aG7JMStk9UY03VXEqA1G0j/UIjDuo
X-Gm-Gg: AZFdTZeG0s+h8TH4YYqOQx7oiTDXUtPXy/y9lXbPkejmEYEa69Fw6hMhCnf5nzbgZ4S
	vi/VUr4gTQUTx/iSL+N5/pX4AwAAd+1mDvoG0hHPQaxvB+KfWO4PB55onJzC5ZttiOLFmKBNyzv
	ALjDKEDk8JTE1+ysizRB+cQ8DQbnUJghmSgwiiQtSZ4RBG/FF2P2GDultIFnezEnGtOxBgcSKjp
	PTLp+D5Rx1fPGQNUOErbCF/L/NYOjFf5/ub60H9dearovlPaL0HwCXQ87WhClG+0+p5edriSZTc
	/XuZQ1cjghDTupTSFaDfKGG5AELF7guG1cx+zQ1poz/pmoPC9x/XXAFUpO8Io7Y77V4Ad072d0p
	PM3NsuCvlOkB/G2Y3uNKZ1NG4qq6ax+nYD7nmXHjLCcKM6Lo4gAaoBUvzI3kHhwArvaMp8KOI5N
	cMqV1+6hX/t3XRmX7HrV90o4XyHXuDJQxUnd1+aG/s3RdUKeyNGi55TZY47PnPZRBxce62tuNoS
	QttRW0U2U/3i84eFCztep0/dH4JCGtHxXkQC6kSflxmWdxCtBToK4EvHhutsGITUYcNZxuYtRm4
	AuB0PgXTKNMH6zI8+D9KixcyMA+ysftlkujT30lDASeZZ5Chdf8rOnP+g5sc4hBjMKnTIIX+r62
	WfqKVU8LhB+7aDCKZ
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr30277645eec.19.1798627605719;
        Wed, 30 Dec 2026 02:46:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:45 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264
Date: Wed, 30 Dec 2026 16:16:31 +0530
Message-ID: <20261230104625.d25734c2a2a5-utsavbalar1231@gmail.com>
In-Reply-To: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
References: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024646_526600_2E66FD76 
X-CRM114-Status: GOOD (  14.36  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VDPU383 takes an 8x8 scaling list as four blocks of 4x4 values, as
Rockchip's driver writes it. This driver writes the lists line by line,
which is right for the older decoders. Streams with 8x8 scaling lists get
wrong coefficients.

On an RK3576, a clip with an 8x8 list of its own in the PPS gave wrong
pictures that were not marked as faulty. With this change it is decoded
right, and the same source without the list stays right.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index b2aa9a9bbaa9..e5e763cd647d 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -89,6 +89,27 @@ struct rkvdec_h264_ctx {
 	struct vdpu383_regs_h26x regs;
 };
 
+/* Unlike the older decoders, this one takes an 8x8 list as four 4x4 blocks. */
+static void assemble_hw_scaling_list_8x8(struct rkvdec_h264_run *run,
+					 struct rkvdec_h264_scaling_list *hw)
+{
+	const struct v4l2_ctrl_h264_scaling_matrix *scaling = run->scaling_matrix;
+	unsigned int i, j;
+
+	if (!(run->pps->flags & V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(scaling->scaling_list_8x8); i++) {
+		for (j = 0; j < ARRAY_SIZE(scaling->scaling_list_8x8[i]); j++) {
+			unsigned int x = (j & 0x10) >> 2 | (j & 0x3);
+			unsigned int y = (j & 0x20) >> 3 | (j & 0xc) >> 2;
+
+			hw->scaling_list_8x8[i][j] =
+				scaling->scaling_list_8x8[i][y * 8 + x];
+		}
+	}
+}
+
 static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 			    struct rkvdec_h264_run *run)
 {
@@ -425,6 +446,7 @@ static int rkvdec_h264_run(struct rkvdec_ctx *ctx)
 				    h264_ctx->reflists.b1);
 
 	assemble_hw_scaling_list(&run, &tbl->scaling_list);
+	assemble_hw_scaling_list_8x8(&run, &tbl->scaling_list);
 	assemble_hw_pps(ctx, &run);
 	lookup_ref_buf_idx(ctx, &run);
 	assemble_hw_rps(&reflist_builder, &run, &h264_ctx->reflists, &tbl->rps);
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
