Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D09606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 14:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oTjvW/Hu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Gp+rGrXL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iR4NyEvVuGE3kP8IjTBLNOnMWM8xCjxoVdshYtcLRmY=; b=oTjvW/Hu0ul6WWIyDOnZaxeyip
	QDzM5+yfkryFN0V0iJ2rgzU82YfUaAn/vsE8YQ42AYa9dJzidlb/CNToJLfz/vIhSaOZ/XbOZN/lI
	gkPbBoFDXCf33b6Pxo5DjNtxm6jnDRPT0Z5dEDmxOIB7l9mNuHIYI7g+3ZSrlqu2OBPVy6pmreSur
	ejPnIWc9Cg6g30XsNPLN6DmVIpzZh/ldngXQb+gD+gWUOD+CwTGhONNLLQJ07c20kT6GSLulNvJ8a
	Fevveec08CVCjEomLGmKF9H/4FdAK85/sqqD9A59tYWlltl3ykIbtbe7ixpe+QDcL7VAw+tHUdydP
	4DjRbFKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZNq-00000005uIu-18gY;
	Mon, 07 Dec 2026 14:08:02 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZNg-00000005uAD-2ZlR;
	Mon, 07 Dec 2026 14:07:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796652470;
	bh=5quE2lMyCma8KRxbgOuwsmwh+xOp7WGV1493B/MbM+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Gp+rGrXLCoxPJ38Q+GwrVjPdjozVPALZ6aZ1GYpFLznt438qrPSjO9G3NpmNNkPnB
	 YchqhQtH/yfqVacl1qIqecIW0E30VxYSt6m+ZxdiXkdZK0WAQlRV3paS+vX5W/THgo
	 86WJBd1fP3p5cbpDGYfPbcGOUQTLhEMne//XInzc+vOQWsklz1K2WotlqWUW+s7eSf
	 QFgDtzXW6WAVgkZOLPH4Rx1BTFiR4vjneMwm/UZ1WMw0YKIw1ZELtjQnrracmRqW7e
	 Fu5fPisqganrC9geHojLrvltus0EnbbZLOc4EMHQqA4Ez2kkm9GM9UC/EozI2WAZfZ
	 T7Po9MxryLDnw==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 74E9D17E0E6C;
	Mon, 07 Dec 2026 15:07:50 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v4 2/4] media: verisilicon: hevc: Be more accurate about motion vectors storage size
Date: Mon,  7 Dec 2026 15:07:41 +0100
Message-ID: <20261207140744.63544-3-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
References: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_060752_810929_7947701A 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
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

Make sure to get enough space to store motion vectors in all cases.

Fixes: 4c1aaf097b83cf ("media: hantro: Fix G2/HEVC negotiated pixelformat")
Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_hw.h | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 823b42cfd7dc7..0caf46aeec4ff 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -502,11 +502,10 @@ hantro_h264_mv_size(unsigned int width, unsigned int height)
 static inline size_t
 hantro_hevc_mv_size(unsigned int width, unsigned int height)
 {
-	/*
-	 * A CTB can be 64x64, 32x32 or 16x16.
-	 * Allocated memory for the "worse" case: 16x16
-	 */
-	return width * height / 16;
+	unsigned int width64 = DIV_ROUND_UP(width, 64);
+	unsigned int height64 = DIV_ROUND_UP(height, 64);
+
+	return ALIGN(width64 * height64 * 256, 16);
 }
 
 static inline size_t
-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
