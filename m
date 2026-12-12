Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7B3606A32E
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 06:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dzD/vG6+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5xavBq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2kjZjDgaAnZv1c4LWYXFjtNVsvl2xv9N3qUiXgSdI6k=; b=dzD/vG6+9is4qgsuXgQaB3s59c
	cGrKv/evH50wRd6awBSmFANjYmb2OTRgbn9GoHWaJn1INb7FSKI5RoGGOKm8Ds7xQ3S7E2/GN/Mjk
	OJwJzeHYKI92LZsOy59pQTZYjVtsUk/HwvnXZ2GMogK6tD1QNF0HjHFSvlbjAGhrku8IFp+oWA1fu
	2KL6H2v8ry87ot9oOIdeQ1K+3kBA4wXyeyW6Rz+HsrSsJxqiIj+3IffFh8JXBjigT2t5c0RawgaE8
	QW5ZP833fz20marwE438qGqeqg52v/xkBUnQfe3e8HcayfiBm1gG7gURRPSyESlvbOTaEzwhmQU+2
	WdtFDVmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGHU-00000002Ziq-44qb;
	Sat, 12 Dec 2026 06:08:28 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGHR-00000002Zi6-1QiF
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 06:08:27 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38699cf08dfso2315557eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 22:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055704; x=1797660504; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
        b=H5xavBq/CNPtd66ZrpOvbjADcsFh4nSDqTplnPX9DzaThZccB7iiBCsFkK01RHF6ap
         9yi7n2O8BJKCnUhWphSYGjXh5Myc0ZHhIn+0bdEtVVoHpcG7lfG2QUFMVKv+OydO6N6p
         u2toDrU/ku1Oh1ueJgICPGgygeqsuPtoi3BPxs1TYhgOWjQiTW/HwvQHNlFBX3pFe1AZ
         BaasTml3jKFSrOTpLG4voMjvy34g9FWR3VjDpvy+DfhGxsCCcNBpWuWUz1UceeCc4UPN
         RvjlviG+L4nmcXMpgchP8hPdfy8xPDiLQrqhFTDD+WxioupgvmJKoDGOFgHLH9LWhgPZ
         XsgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055704; x=1797660504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
        b=bcol5zqSd7905/Z6h+UzuXElB7zXyEHY7QxSEUDgO67EwsFOCZPql76lsxKfDw60Ja
         dg3SxrTmHW/jof6yzPsZOzkM8oE6fZoKUHbTdfJbnGVrZPIHX08G+0G3jGqFO/5a8tts
         EgzgS7hZpMsABura2LCOQNYkhvBkcRnb+o+8AGG+P3U8t8RrEJJVoJLztfxmEBN7pY+S
         xYEsj7NjdX2zx5OqG6YkGaaDg9Lxx+GsfdHuote2ZtFT4eGperSs0SjhrzCX0NuU224J
         wGZX9+R4HvOuv6wdKSUzfs+t5cwStfdAmnpBZUa3GcmvG1j3XyuMnjEQU8kLcfUyd8Cd
         YYvQ==
X-Forwarded-Encrypted: i=1; AL+hErHd40uj6PD6KCNjpLOT8fifsuPU0nH1h24E2xY9gcg0+xTDTE80sT3HOyxNdZR/MY8K6yYslZpzzoDsB0XFGw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGCu/0AFKqnnma+hYMvDUb+LaNjX+i9UnYdwbhqZ//RGCQMXIps
	bLWO7gi9IwD72iwRZ+1FKWy9Z7i6yCfzxrmUC2n0QfrMf4oTFEiWxJmr
X-Gm-Gg: AZFdTZewz5XPdzOL71jpKtAqMv2vZFYl1fkd3vCcM5gTqEsD2RWt4ZyHzKIRmmCKanI
	KW4vFjQnWYDD/ikVPSKIEAtii9SnwtHCAm+3/6Dwt1VV8743jAV5suFX8wDlJXHCnBilbnw+PTQ
	cB1U+W+BbmNP0JwmSqrTFm5yP6XXq+fPo4Z/AoxZbJmZWdMoMSk59GrGKdmqvM6eWzRjAvxTWJh
	psCr5urbzlPp5QFeNWDNp+BZbeNWc6j4ENeiDZoO0QxhyNgWfGbLrIx77qnFiOkF9lAQy3w+8Ef
	fPyzC7j+X3S1up/JI5AkYFN7rfv+dCPPHnPNSaGQLQMKzhNqUfla1yVWUU7qPrGix4AEarEkMC6
	lM5DGnlKdhqaOTqEsD8p8uTUT6lwPV3IoUu7c9Pg21/LgAET295cd/sk11Y82EqqZ0qBgcuQHvI
	oi/o2d1ee7lBL4OMHsP+rdKyxpf2AIMPRdRwfMjoPahRnTfgJ/YFcrt4hJtP+tRQXMMc9BOwYaQ
	f5sTc4r5h+3fCuDC8wKHQY7osj5OFYuubMVXkJJrUyz+gIBM/f98yzIKuBCcWgvfswoQRtJ4gnW
	920DW5QYS9+y1MC7CkJgPHgd1c/xilK6khoTIzl9NsgRid5293V5/NaqOBcf/5H1IaSGy3QOiqM
	Ph39DBs53ECjSm/x0SFwY
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr38692eec.4.1797055704098;
        Fri, 11 Dec 2026 22:08:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm3057432c88.9.2026.12.11.22.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:08:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	=?utf-8?q?Sven_P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com,
	Lukas Splavec <lukas.splavec@puresig.cz>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] media: rkvdec: Enable multi-core support
Date: Sat, 12 Dec 2026 06:08:15 +0000
Message-ID: <20261212060818.1750336-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_220825_406658_66471A21 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Detlev,

I ran the series on an RK3588 laptop (YourLand CodeBook, VDPU381, both
vdec nodes enabled in the DT), decoding H.264 and HEVC with FFmpeg's
v4l2request hwaccel (Jonas's PR #20847 plus three fixes of mine [1]),
and HEVC with GStreamer 1.28.9.

Base: it doesn't apply on media-committers next (fe39b5f05004): 1/6
fails in rkvdec_device_run(), which there calls
rkvdec_job_finish(rkvdec, ...) since 7b9b0b62d7ca ("media: rkvdec:
Handle interrupts without a current context"). That commit's
rkvdec_job_finish() takes the context from v4l2_m2m_get_curr_priv(),
which Sven's 07/17 documents as incompatible with parallel jobs, so the
rebase looks like more than a context fix (from reading the code, not
tested). The base-commit (8d7fe9885c62) and the 007722b8211f in the
changelog aren't in media-committers as far as I can see, so I tested
on plain v7.4-rc6, with 06/17 and 07/17 of Sven's RGA multi-core v2
(the two v4l2-mem2mem patches) underneath; his RGA patches don't apply
there from 04/17 on and weren't included. Built as modules:
v4l2-mem2mem and all its users.

- Both cores probe ("Registered core 0", "Registered core 1", both bound
  to the rkvdec master); userspace sees one video device.
- Conformance: the same counts and the same failing streams as on
  v7.4-rc6 without the series: JCT-VC-HEVC_V1 142/147 and JVT-AVC_V1
  130/135 with FFmpeg, HEVC 146/147 with GStreamer, one stream at a
  time. FFmpeg's HEVC run with four streams in parallel (fluster -j4)
  also gives 142, with 4607 interrupts on core 0 and 4579 on core 1
  (stock: 9186 on core 0, none on core 1). No timeouts, no kernel
  warnings.
- Throughput: N decodes at once of one of Jellyfin's HEVC 8-bit test
  clips ("4K HEVC 8bit 40M", "1080p HEVC 8bit 10M"; 60 fps, 1797 frames
  each), zero copy (-hwaccel_output_format drm_prime -f null). Total
  fps = N x 1797 frames / wall time, startup included:

                         N=1     2     3     4     6
  4K,    v7.4-rc6        200   199   202   204   206
  4K,    with series     196   360   361   362   361
  1080p, v7.4-rc6        770   775   777   781   780
  1080p, with series     765  1408  1429  1425  1421

  Every decode reached 1797 frames with no FFmpeg errors and no kernel
  messages (output not checksummed). A single stream runs on one core
  within 2% of the old speed, as the cover letter says; from two
  streams on it's about 1.8 times stock.

Not tested: RK3576 (VDPU383), RK3399, VP9.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, H.264 + HEVC

[1] https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/20847#issuecomment-106727

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
