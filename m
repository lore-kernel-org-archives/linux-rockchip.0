Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2673E606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHmFcF/c;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErS+fLEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=riSc+cVoNmpC6g2Rz9c5lP8wh9TgmUPTGqH9D3TcrL8=; b=mHmFcF/cyRupTKmk5IlMgBbxhD
	3E9clBxon8nDrRtcKc/wf68Md/ToVYxTP/UaNPkiUnU/v5ANXFq+8viXLgdB/s6WSTZhnL5lr2Ze3
	YE86ent2CnlxCswn+FiWZ40zk3RGx8Adma9nC+gsmJyH4R1toNYU1LPgttEnEgCB827bZWbGWxJeQ
	03e1UM9Kl8kP6OqR4DlvrBy/PSmnr3X5cW8sRF69JNwzEh8/e6S2gFm0eq4kOwBfMjln+nWygpn87
	xJID+1PGcVA4mlvy2gnEBt+wkqKPwxEdT98NonK/KS/DJfTd3S+PAwb7Xn5Mq5UinmRWbJ7J4Z000
	CfGJTTXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirD0-00000005TDc-0EXt;
	Wed, 30 Dec 2026 10:47:06 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCd-00000005SmT-06jt
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:44 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38a2a394335so9343303eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627602; x=1799232402; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=ErS+fLEYspnf/jg3R6y7NnwThlvumBP1hdnWTOwRl9278N+KengloXzuNEVUgZYN2y
         FC/yioLgHyvA9uNGuK+DXX6lgYinW3dzOnNQNa1fOPVfUB1JaNYFC1NWy21E+bx/ZMgn
         tg3rje2Ae8DuIWwcyvDu5ekC3wYIzGzV3WpOD0S9tSH4x3lIpLh/cPgnKSszpWwmjFfm
         +yEzLDfeT0MHQyhegW37af5UvE47iVnVIqYpDpN16EZXW9PHYfi4CHJozh5P8r15s0Wf
         22pV02LRlC3ap5LG7uAMmaGSNsroh3yCukA3POtRKxMLkjC5mSbLPNEXNsXnY2Eci2et
         zpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627602; x=1799232402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=nmw9tacIyxrCXsR2jTvyajvehI8VoCsAq71PAKTBLv27AeV4FDp/Ee/CnJZD0XbLAK
         bRV0bLRYcHf4v8lUrisxiBGVcIlvI+FPsSdZDpUIS6ivrqh/xXwWWA/WP+kvyEQ+7Sal
         26Bq1yD84TPwwyGK/XRr6vUF2cYz+5SS9SaSJIGDoTsRBKgLtqqKPC9EA6ICV7LAjzGW
         7+1tf8PokP5au+jL8FYuWzaD8TJVfWh3EzjixJ7dpUGTbtZuoiqk8FE46YBU0N5wUazI
         umuvCaMRS2kj5LTLiEWHh3HC6galpwz28mmAc2RYNpTK23n1j9JJZyr7GXuz7/d1plTd
         T5Lw==
X-Forwarded-Encrypted: i=1; AL+hErGfhml4u15Aozkn4GM5IqyrNiKoA7eI9kyZXet/sPQb3IDIlA7IcV2J7oSwae81wNbWa3gYcRgJsSDTVvdQUQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGK/fXS3qDrDhcLcB5+jDEedy/WifQHEwDpE2QAx1cirtm4uTNo
	rReisP3TpgnbJCVB8ogzmlHjoaJEr92ZTYaoGhNzMfS/WqxKrJI1RhwA
X-Gm-Gg: AZFdTZdpywTuS5OUTG4IAeNjQAy1A2os5vlUkyHdaIHLu8/XwNGXN5AY90bfB/JbWc+
	5Lyo3YCiPEBBBDoxUpb4VVK6YvM3rJ6LCRWyUoxetZpMH63tTOJNV8JYIKV4A3K8uMvGHaVfiNS
	9ALJtrbjnm5SWH9YJ773d1ca715AxgrU2QVoVA2B43ttXUedf6Koqw4i4qyXS1HZNBQgcxhDqLc
	6Vb8HTPdbpeFcDEBmwpi/uhq/JfVrZfiigpB/nMpU4365+s4255WwYZAOhQUJQy8txJ4VDP8/pV
	59hSeLybi2NM/0f67mC0X5mwnL2XQK5+fPHjVSmN3p9eG7X/KnstCsQk8VV3m1xkVvlYIoIPrMD
	vhbg27zrZ/qUqX1hx+JRR2ppPGhHTEKfTnyQG5IKzkGQb1tf4CTrA2AWAWQR8RtndrNvbJB/YaD
	OjQjyltIzJAbu48PQGvsk6wPHvp9EsSHoxp2G5OdsXbc+FyN/pgSqV7EwYltodROVYzptPaoaFm
	hsFy390/iOGf5HITSLanQxMSS7FgvL8Cx1B0ACsncJbVH0uxVxlkU08Zr5R2Lo0lpXmmrdkGRPC
	IdTHBY/rNUWNaSmkQgrlXXN228ClxJQPJuhLH0h6AL9QcEs8zQ9eMapHGXQMHmuXOkdDhQBmcqe
	O4RlkhmDrZQcJLlgG
X-Received: by 2002:a05:693c:65c4:b0:38d:3eaf:b7e5 with SMTP id 5a478bee46e88-38d3eafbd80mr14863937eec.18.1798627601734;
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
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
Subject: [PATCH 1/2] media: rkvdec: vdpu383: Write the H.264 parameters where they are read
Date: Wed, 30 Dec 2026 16:16:30 +0530
Message-ID: <20261230104625.4f4c7c1c3bea-utsavbalar1231@gmail.com>
In-Reply-To: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
References: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024643_142762_E21AB3AE 
X-CRM114-Status: GOOD (  16.50  )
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

The driver writes the SPS and PPS values into an array, at the index of the
PPS id, but gives the hardware the address of the first entry and the size
of one. So a picture that uses a PPS with an id above 0 is decoded with
what the first entry holds: nothing, or the parameters of another picture.

On an RK3576, a clip with PPS id 0 is decoded right. With the id changed to
1, in the PPS and in all slices of the same clip, every picture is marked
as faulty. If another clip was decoded before, the decoder also reads
outside its buffers: that gave up to 11 million IOMMU page faults in 15 of
20 tries, until the watchdog of the driver ended the jobs. With this change
the clip is decoded right, and there was no page fault in 30 tries.

MPS_MW_A of the JVT-AVC_V1 suite uses several ids. It gives wrong pictures
that are not marked, and is decoded right with this change.

Rockchip's driver has one record. Do the same.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c    | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index 5ec755733916..b2aa9a9bbaa9 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -79,7 +79,7 @@ struct rkvdec_sps_pps {
 struct rkvdec_h264_priv_tbl {
 	s8 cabac_table[4][464][2];
 	struct rkvdec_h264_scaling_list scaling_list;
-	struct rkvdec_sps_pps param_set[256];
+	struct rkvdec_sps_pps param_set;
 	struct rkvdec_rps rps;
 } __packed;
 
@@ -102,13 +102,8 @@ static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 	u32 pic_width, pic_height;
 	int i;
 
-	/*
-	 * HW read the SPS/PPS information from PPS packet index by PPS id.
-	 * offset from the base can be calculated by PPS_id * 32 (size per PPS
-	 * packet unit). so the driver copy SPS/PPS information to the exact PPS
-	 * packet unit for HW accessing.
-	 */
-	hw_ps = &priv_tbl->param_set[pps->pic_parameter_set_id];
+	/* The hardware reads the one record at the base address, for any PPS id. */
+	hw_ps = &priv_tbl->param_set;
 	memset(hw_ps, 0, sizeof(*hw_ps));
 
 	/* write sps */
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
