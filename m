Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28FF606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NMs+0/8o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLnDHNQ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EV/eLNHI4BcTBUETUu31bojWXrb2KYnUWt8C/bM0mcI=; b=NMs+0/8oP2tN3DYgSKvXATj1xX
	bNV/5lMKZAcTLQhPN+/ero48iTiQH0XnwTIn7r918TVDSOKyvxnnV26gP6hgf7oz6p9KByUzOteJg
	XSJ1TltXHDKLcL5xpTv8C980j8Ck/kPWvPEbl+7qId1O05mvNNaURp2UIVyPpQdwSglN4LTqZubrL
	nfiKwl+x+8VNapHzyrO7671BCQmCoHcFk2/6WtQSSCOXHI0RzO4swyLtV1ZwXtPugIswRWcVixr1G
	/Kj+pWCvwr7RbsXfQNRXrRdsrAhAUlRC4gzPpqniDRsYCKzaewSMao1bMP0raI9BLCKZyD+7zP0b2
	OdkTJ0cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmk-0000000H8UG-1lsF;
	Sat, 26 Dec 2026 08:05:50 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMm4-0000000H8OD-3f3L
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 08:05:10 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f14c448f17so952469f8f.1
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 00:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272307; x=1798877107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=gLnDHNQ8KrNWc2FOhLpwyL55xKlrq4bhlT8LJ+KMZSbiqh2wIkM2F+FDYcjXGuMttu
         uwqxBhJZJ7ws8nlAuGygqiZFCVNY1KtAiZVDTA/3Xp+ZZkNPgFOZEXnMsg/n7YaOF+YT
         XS6TWhCwbzufYtaexR4VNKmaPZc8vYjIarlxGKBQ+Ufc5WlU+JqsDhm0wwrxpilrv8oE
         radhLYjJr3LrDL3Aw+D2YPZPlSXwqasH1KlG8ZIHulJMkw2bjsGP8zNxwvd+rqz1kEti
         rOHU+ReuujWKkccqLtksfpvD5/EnAn9lwRKfuE1q+Cb5wpy9obwaN9rbHoaeYorzdFib
         cqxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272307; x=1798877107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=YDnjnWPryChEsIAt1tI/0fzzs39Dew8ZTvggz96B4CJEqZx1nndyI3ARqLwieGZ+Ly
         6r5kJn3U9UH06riFKBkNKZp1guL/6TsgCVeUqtxEBlz56gDI3LF5YdWQk9XvH6MYSG3u
         XnoQZndNuUcLxZQl7OR3ccGT5mBkW6kznDfFZcqzgePdYveSGL/48uBcmdu1MuSoQQti
         itM423FB2fcVNcIcSvnGFoh02MauaJxT09n5m42+3Gr+T3ZU7TM98/GH5ZF6HKL09dSk
         VcfwE/hzENDscP5s3wlqcPmmoIFNMlNgxLluBi4XMMAWsnkDU0zM8ql6XkLMyD4vcQzK
         Ys0w==
X-Forwarded-Encrypted: i=1; AL+hErGmSh/8/CWmXeG4jkaljYQLkx6c6t9vy3ZDdUqo5QcYFLMlKfejQav+RC8cMUF2R56iAMvLtoYx04qWko7IgQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGoaiK4hrM4sXr4QNGnJEHK4xuJaNyhhDnjgmcifZE9/RIKDU9x
	zqith/h2BzJBmxDHUtfsYkSE+4uFsfsokddm2H1MCHG6lWGyc/CdzaBGh1cxsPAMaA==
X-Gm-Gg: AZFdTZf625b80hMw2Jq+mUC6bJf8K3iBs7Z3S42qy64GsTqiRVHkubLJU1a75s6Ihoa
	d/8rJ2NQpLeMOhRL6ardzszyZidaus8s4ga9DWBCfrda8asdKVv4qd6C4hfZKPUgBNU2XlFR5Ir
	O0s07ziET5M/TqL5ZgOD06+W3gEXQKWsm/oQ/53WWvDxsQhfpomN4JKQVkHjw+BKLzWf1E96xnE
	pGkQ+5qcjyfu7xEN3z934GpPJ/f5aibaAvklLH5IM+/gGP7ZwutpOAIXczprOuKcaZnfNwBRiHO
	QA3YDLwM6a1vB25pkcVqely09Syj2qffnF4ZMHy/fm/s9z0w4EksCtz0vM1b0cDF+1g0vuS3V3z
	Q2mcRkRpReCq9TsD5P0EJBBtFo3QGvNOixVvSQIgnSmyh0QvHX+d5Vibjp6VMB9Emth2muBGSLc
	SFLy02ctKTddi5Vpb9GfHktngZajCfTdkeEfpxa3txCGfGnIhYulyj5lA+4KILXSk7hgFUUfGjQ
	q0kreyHFC7ySFhESV7XqEjUNOyLmRqCH8byjhUcd3hPzO34n05+inysYl22yx2buq9hE5bKgjwT
	CRZUyw4QRpqAD1pjB3N33p8y33wL0t7MfEiZFl01+yXbSdYsLeD6jZwJ3Qt1vM6ydWtupU2jRIT
	Fxu05I3rFayYsGDU2vrrJWPUesNaHGuNwQvzt9GOSUoCm3sjs5Gc=
X-Received: by 2002:a05:6000:29d2:b0:4f1:4d43:28ee with SMTP id ffacd0b85a97d-4f14d432af5mr9327453f8f.0.1798272307083;
        Sat, 26 Dec 2026 00:05:07 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm20892089f8f.43.2026.12.26.00.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:05 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Venkata Atchuta Bheemeswara Sarma Darbha <vdarbha0473@gmail.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH 3/4] media: rkvdec: Add VP9 support for VDPU381 variant
Date: Sat, 26 Dec 2026 09:04:56 +0100
Message-ID: <20261226080458.59986-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
References: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-0-180fb2d1f10c@gmail.com> <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000508_991706_2E4A94B2 
X-CRM114-Status: GOOD (  16.02  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sarma,

As a co-developer of this patch, I run an older version of the code in a
7.4 tree. While working on that I found four things that also apply here.

On 2026-07-26, Venkata Atchuta Bheemeswara Sarma Darbha wrote:
> +	rkvdec_run_preamble(ctx, &run->base);

This drops the error of v4l2_ctrl_request_setup(). If the bit depth
changes while CAPTURE has buffers, the new header is refused, and the
frame is decoded with the previous one. I'll send a fix that makes
rkvdec_run_preamble() return the error, so VP9 could check it too.

> +	if (aligned_width != ctx->decoded_fmt.fmt.pix_mp.width ||
> +	    aligned_height != ctx->decoded_fmt.fmt.pix_mp.height) {

The bit depth needs a check here as well. As it is, a 10-bit header with
NV12 buffers is decoded with the 8-bit stride.

> +		ctx->image_fmt = RKVDEC_IMG_FMT_420_8BIT;

This runs on every S_FMT(OUTPUT). If userspace then sets the same 10-bit
header again, the control framework sees no change and doesn't call
s_ctrl, so CAPTURE stays on NV12. I set V4L2_CTRL_FLAG_EXECUTE_ON_WRITE
on the VP9 frame control for this. Weihong Guan proposed the same flag
for the HEVC RPS controls [1].

> +#define RKVDEC_VP9_MAX_SEGMAP_SIZE 524288

That is enough for 8192 blocks of 64x64. 7680x4320 needs 8160, but
8192x4320 needs 8704, and the format allows up to 65472x65472. Larger
frames should be refused, or the map sized from the format.

I saw the first on a ROCK 5B+ (RK3588). The other three come from reading
the code. My versions of the first three are in [2].

Are you planning a v2? I can test it.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/20261212013742.1736179-1-weihong.guan@gmail.com/
[2] https://github.com/beryllium-org/linux-beryllium/pull/16

Regards,
Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
