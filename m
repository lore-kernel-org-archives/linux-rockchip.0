Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B952606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 12:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o2NB1VEX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMoIuoMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wNxGByduMavoeBx3vahHudFxz5sMKlHrJxR2OxhfCZI=; b=o2NB1VEXft1wzDFPYaZRUKjyJd
	Xq+FuAgZ8I54zMwRLpi/BeCXnCGY0VyOCJaxa6PE21gYFfXSANOt1nWRHKbEdTtkzJtVQE1kJSzN4
	P6syhFX5hFM5QpeV/E7Bo3EOB3KGLzISpKcbqQRPZcG14pUGWy+VSZzryRJZBWjJN/ZJ+F3CG5hN6
	vKHdYzrmFE520gPXJXty9v+WGesrjmX0GD+GnmF4ycZpaoPoVmiOiYas0/N3jVu5WIpKgTBh0J0zT
	1rjxkoMPErA7CjK/DEK8mnoLA3PoWXbDJuaxbguqfDtKP+guNl9aachodaFkiuwrwJPDMbS/TtxM4
	sRB8iAaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjy0K-00000002V2u-2XyJ;
	Sat, 02 Jan 2027 12:14:36 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjy0H-00000002V1y-3lk3
	for linux-rockchip@lists.infradead.org;
	Sat, 02 Jan 2027 12:14:35 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso9212456c88.1
        for <linux-rockchip@lists.infradead.org>; Sat, 02 Jan 2027 04:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892073; x=1799496873; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
        b=zMoIuoMiS2LuNY6ssjV/oMUwZ6SPd5QiAVug2+K5gH78QnpLkbLDYcaK5u3ibH5AIl
         eZdc2mlaUzxQJF8I6ilwN4P3POam4roGVNoHGi4JAeNOSOv8DLtdDcuXKiXcr4B9kld7
         yqm8MSvEWWs27e8eygiZFbzTO4Sa65dE3tLtowF3vqLoqYUYJMcJXF3ZtEl3OnKmX+AS
         DPiKmEsuUYII2Aj+RSP3grS9UW0yLbMg5Jg5VeInetZqUVHbzkrN29lx7Akw2DZEHRZ9
         g+rZl91yMDdd6+AOI9R0z3oA5B/mvDMp2nc3JJ0/pRbUNW4Jkz59956oM1shClFYbPU5
         T8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892073; x=1799496873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
        b=N+aM5/yinfcbpwulNQsGOt+KuB+C18d+/hh/GUIdzaKbu+Kee7kzE8M4QfBNsZeniV
         MjeX1xnrW6YKAR2/ikOg5dthZZa5F5wQClOUTC6L92Ys6wxdVAFukpmt7YbcvUMvsQai
         ANlvUC1cxrbXSmyVmYFe3A0ClksEFdidv647J3ZeupQKH/pdIJEiQukrSpdJxhc8f/3Y
         ghi3VHZ+G/WsoMowBk8ORKX3saXCWToo6n4lh9DLWCSkHpsm1fS0sypdTRiVnEZG0Hr9
         ArJK9d5PILw9T8MgfBZW8tOk/MWulOzeGMbPFNBWQN3VydPlVtWY3ikWKk+oQIOsOc2k
         gNIA==
X-Forwarded-Encrypted: i=1; AL+hErGsqM2rljUBLn1S+AWzF/TSE4W6AYSvVoodMKhEkDIuMWZ1qJLW63m+WsifuA7FnkHI1xeDsL5kmfnC6rHC0g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJQo5oUx83DKxfGgNJKHEzXLom07tqaIFPHuJJwmWuFVSVVYu0
	oFRbaPNcYYcN5bkioE+fFBjRfHFCMMpu4U6sMsJRdORE0hk4I3fIE7Jo
X-Gm-Gg: AZFdTZcDbep5nHd0+b2LqSdROwjfe2RnB4dfdKEo7m3W3gmPhVbazur5noX8jx30dF5
	LJe4iHMJpfvmHh36MhblD/GMm9bNO9+g0CbzXGIA399WDbMoCeDurixelq/yDRpYtbG+x3jhuoN
	fqaZ5OZJ6JI7twzbiuwq0Wk8MMfCfqkG8ZJUdkaFq0BJq6qjpWKL9RQlynXbOlvFb62eUwIcYzt
	u5yA9JB/+EGLHAx4vhGUSlpy0CJRtF6EIh4JitFetS50B+ZmW5EJGBG3aejjlVYcHfmiR/G47yT
	gpKvPKnfNt1kSsoHSFNo/Qiw/63EvtKTW+oOsjOhPvhhjLZrjVdPDHJxjugoTHBBlfj8z2nqJoH
	nBWAZYc4cS97yh9MKxl0Qpd14gyFvoapOCCZTciwL+kk3icjEKTYx5kM1YEM/r1NYQbGcqr0ZDz
	AvQgzgfaNSCJivzX3MV30kDEU/Y5Ft9S6J44rG5waJ/CfiwI95q7Ydhg4kCWlivRTr33bxUYwrj
	Dkd+xVCd/yZlC8hVtEWBe0Jmh3gi6YK0GyreSSdQos8vMjKtE5ls5HHU9y/stb9vKr+O4Hf5AAK
	rIw6LDeHJd22q4mBZJS/y1HrYMtobS1b2RNFreWAs2Lh3/dV3cYE8kJrAeSHo91ts9279z59iMj
	OsU/ZZC6PmlucoHAo
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id a92af1059eb24-1ddcca0faaemr13412860c88.21.1798892072797;
        Sat, 02 Jan 2027 04:14:32 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm120378256c88.12.2027.01.02.04.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:14:32 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Lin Huiyi <xinghui79@qq.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rkvdec: vdpu383: Set the address of the last HEVC reference
Date: Sat,  2 Jan 2027 17:44:26 +0530
Message-ID: <20270102121418.e2a14ea0484cac43@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_041433_940174_EE5CF600 
X-CRM114-Status: GOOD (  17.89  )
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

The decoder has address registers for 16 reference pictures. The driver
sets the first 15 and leaves the last one at 0.

A stream that lost pictures, for example to packet loss, makes the hardware
read from there. On a PamirAI Lapis One (RK3576) with v7.4, GStreamer
played a 1080p clip with 8 of its 240 pictures removed. The IOMMU reported
page faults at address 0, the decoder stopped after 44 interrupts and the
player never finished:

  rk_iommu 27b00800.iommu: Page fault at 0x0000000000000000 of type read

With all 16 addresses set, the clip plays to its end in 2 seconds without a
fault, and an intact clip after it is still decoded correctly.

No picture of the clip has more than 4 references, so the 16th entry is not
one the stream asks for. It seems to be what the hardware falls back to
when it does not find a reference.

Set all 16 addresses. get_ref_buf() returns the destination buffer for an
entry that is not in use, so the fallback now reads valid memory.

Fixes: e3b5b77e3689 ("media: rkvdec: Add HEVC support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
With v7.4 the clip hung the decoder in 6 of 6 runs without this patch and
played to its end in 6 of 6 runs with it. With next-20261229 and KASAN it
was 3 of 3 and 3 of 3. Both kernels had a few more patches that the board
needs, none of them for the decoder.

Lin Huiyi's "Fix off-by-one in DPB POC setup" limits the loop for the POC
fields to 15 entries and names this loop as the model. The two do not
conflict: the parameter set has 15 POC fields, but there are 16 address
registers.
https://lore.kernel.org/all/tencent_686D20895E59693EE0103399340AD321AC09@qq.com/

Based on media-committers next.

 .../media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index 6223b89e2d91..b194781cc11f 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -406,8 +406,11 @@ static void config_registers(struct rkvdec_ctx *ctx,
 
 	regs->common.reg016_error_ctrl_set.error_proc_disable = 1;
 
-	/* Set ref pic address & poc */
-	for (i = 0; i < ARRAY_SIZE(dec_params->dpb) - 1; i++) {
+	/*
+	 * Set ref pic address. No picture uses the last entry, but the hardware
+	 * has been seen to read from it when a reference is missing.
+	 */
+	for (i = 0; i < ARRAY_SIZE(dec_params->dpb); i++) {
 		struct vb2_buffer *vb_buf = get_ref_buf(ctx, run, i);
 		dma_addr_t buf_dma;
 
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
