Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A93606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 12:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aWgmPYds;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JPLkG/pj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t0/eQ4a0W4DRCVKs2rUNSNoKt4zWdKwEdFrl/Wrk17s=; b=aWgmPYdsEthVTX7vBoDAisj29M
	uGJAOGdDnRQm0Pn1131j0IM4E+NTmpE4ft5PUaXY9c/uXfbbDjYdvPTNQC6lCUeXu/DwCpHRMwBoS
	yxOKKYas7rIsQIrSZ7Gb93LVaxuz6v2KDWe0Ijdy6aR5rq2YsQhBg3coabuY6ZcFZLUq++baIoA4n
	freIKmbHj667W1RzdsZ1VC6XbTarbAULPZ8+VhTedgKbfZxCqNH7l1XqNJR3dcQdtHglsgrs/R6za
	1emn9Z7uL3YuFeNK7R1GxGoYVM0K1LZ4LQYxvKlcNBd2PdtWLl4KCVHiAwlMqyRdzdyhwxQafvdV7
	CJfJXTXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS6Q-00000000EaA-0Prb;
	Fri, 04 Dec 2026 12:09:26 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZS6N-00000000EYp-0zDA
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 12:09:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796386155;
	bh=SmENm6Cnp4oItvaFaBDEIfRx217G7g4ecGzkTEgvhBw=;
	h=From:To:Cc:Subject:Date:From;
	b=JPLkG/pj6f4D35UxbgJLRKCPG4IvQjM8tuCEEtkMnaGqg+0Y6qCgpc3uq1+2lEYAT
	 SysWlwM3lFiqFWh/N14go7FVegpCk2gzAIk74kA2nH2B+0Mk+E92UNAeWboAxcsPWn
	 Nrkjr320DfpBjhSUd3b8bA1xUZg3RF3JVr47vXH1vThpoN6P4zHShdWHFZgnVST6Xg
	 /ajc8Uo0P/l0qKmDbfi7K3iU8UKNuWtjbizSdhdMP0jhYqR8ecyvQWH60J85mbvN3L
	 0Gi8QVz7L8Bc4FjRoPcD+ntqsqEzvyOOC7v1S1MkI0gvU3t+cgHd6hntn60K9XBpSM
	 T7Q5ZnBq2Z98A==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0185717E0192;
	Fri, 04 Dec 2026 13:09:14 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v2] media: verisilicon: AV1: Discard none supported profiles
Date: Fri,  4 Dec 2026 13:09:09 +0100
Message-ID: <20261204120909.118989-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_040924_381024_1F1E0B40 
X-CRM114-Status: GOOD (  10.60  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AV1 hardware can only decode YUV420 pixel format. That means
that only profile 0 is supported.
Discard all other profiles when receiving AV1 sequence control and
inform userspace about hardware capabilities.

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
changes in v2:
- Add control to inform userspace of the hardware capabilities.

 drivers/media/platform/verisilicon/hantro_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 56cb67846526c..bf6eba62ed70e 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -305,7 +305,7 @@ static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 
 		if (sequence->bit_depth != 8 && sequence->bit_depth != 10)
 			return -EINVAL;
-		if (sequence->seq_profile != 0)
+		if (sequence->seq_profile != V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN)
 			return -EINVAL;
 	}
 
@@ -615,6 +615,14 @@ static const struct hantro_ctrl controls[] = {
 		.cfg = {
 			.id = V4L2_CID_STATELESS_AV1_FILM_GRAIN,
 		},
+	}, {
+		.codec = HANTRO_AV1_DECODER,
+		.cfg = {
+			.id = V4L2_CID_MPEG_VIDEO_AV1_PROFILE,
+			.min = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+			.def = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+			.max = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+		},
 	},
 };
 
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
