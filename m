Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD4B606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 02:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=segKpo2U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9fhlH00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RHzd/I31okINbdZmwsodlIQTOkyWrDur9la0UhWKdqc=; b=segKpo2UI/vp8h8CT/Os4WCVZh
	SGlxyn8Zdl9AiQmFugJlh7YgAsGKPmh7UHGPorl2PZ+HqALJDd+UIUE3ORIVPAOSLB1X15hbxVifc
	obewDRYzZOlgzEjZS2pUfpLBlOtbyeHV1nXxOHlv0ZYjVXLDb2rl20lTcFcya/Pm+W0kSqr2TjVzI
	Eg0GU0Pd/2RbbMw7RcNL95K2hT8+TFRZYAlDfVisyZFiV+YimtxOSkPYnIqkJLzjpQJifJro9DNUF
	LgExSH/jDoqp6wRijV3FFV+zYbmUVM3q269znWKWqqBddkSVqh5lSwrVMvFJtfdMeVUTYrnRyGmXa
	eBLh4GLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1X6-0000000Faq9-2q4e;
	Thu, 17 Dec 2026 02:47:52 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1X3-0000000FapJ-2fUd
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 02:47:51 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b546061d58so655207c88.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 18:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475669; x=1798080469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=l9fhlH00J9euQ3pd4HU0ye/WGq2ndRXKLrXT/8FDn8ntTF3XQMqsOcOgovKww+2duq
         l2/71ayKF6tUqs4wt0xTXBAzw+A+Cy/1atIBaEI3u1MjwY3c98oeRjkLGnIVScwDivjh
         N8kM8LBwBlrNGS06gEgD+85Z8Z6yt2LhP/3b1T3XCHOe61XKHUcYucq6nsSsjBevYLGY
         l+fGuPyOiC6RfYDcBQ2Q0H9j1emuzqM3MX/2adCiJ2PvBfoQ98f1nKGZV8iyyYLRYovy
         NKqT2XYPsYIAcvdarDWJKEdZcFdkMmFb6cX+NpgTFW2+0L9kjMbANbA7rlB7ayerTIvD
         sf7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475669; x=1798080469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=JzSBzoZRYh2FR3Dsr8G1iSwIeaP7dKLdQ3V1+Zt/AYm18KVgn7ehxxqjSkWbAl4WpR
         L5f7B98oFZnvXMB4YccMX2wz7nQRSA0gnk0kiu2A89vwklyG2pciM7O3X8hk+DnBSk/E
         Q4VpgCfZUdP3O0YoW2KqU5cm5sd/2Cb08cz1rqXry+rzVCSE8NrKFaGgQfSSOgycV5dD
         AsMSHbervunn3TNA8ISA0blmMg2UGE6ylVpqIPBHGP0zmimAfkwqurznOlpL0Hzfzd35
         PToxKDrr/G//npuXuzV9aSEDTrJwHaQEGw1P16TQi2lT7boeMM+XInRhetw/JBc/vdEJ
         rWWg==
X-Forwarded-Encrypted: i=1; AL+hErEg4U5fYpKfNMe3e5D5T6RzuAr/zP4rOxMQiW2U/V2t/Sx2FAmtL+0Xf0pkK8UXGJ8Oo8A2QgmnNPMj80P9UA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHfYd8SUEX9DnqKTvn5XIdetH0gnBgjgEHsyYJqFxsuIuK8GKwc
	fD9NfCHf5vjWZGFMmulMgsn9fJr6VmbVD4A9vmw2oW/D9zF6OOdnHRJo
X-Gm-Gg: AZFdTZeOSg02Qg6+TfSWi3EFNdpqldO0pQrBEBdTWWTvTtWrq72pswQU9J+vQM208Gq
	YZVZqY9H3RUwbHzAGIBZ6mMy8/8ZYFYOVs0KnDiGiXUfng1nDTjlP5Xo2+r+IcOPVpQv4JOvlhr
	6ABwE26kvCQknndmVz6yueQcrfkBpo5HoArdbWQZ4Zj2fKR1t2OeFUAXgTdOZe73k8yA1EfBUfN
	TwSowcAyCgYJYRo655+Fo8z5KpcsNIhxgyUvJaWXgc1lwAsGNM1MPXpoUUDXHi3C/IcdR3KlZbF
	WdHo4Grp2jqM8XTfYCselh4OTFL8RpGOfhZxRRrZVByg0IW5pk3dnBy/VfacYVqrIalNiNNJPgl
	xfnjNMLvaRcJFj6+b57SPqudmAGIQw3wscb8VMuP1hr2yD4mw7ScZ57xpWBd9HQ8DDajnwjKa/g
	c00F6eU0xkWh2lMqVxsqeHuvZc0T5NEe9kVoQ46Rc/W1w8i8iGwxx86c+IgIkObZ6NZS7XTwDPw
	kJje38M5UWWFaM7dX85jODqkPUi5QQJ2LfJBq6eW9DBKAh9cf7wBuyDStjHo5YfvfGEPszr9Bqa
	mfXmKMjtJdwxdhzyvb96+k0baS9l4Ztn562NeL9uZrrpcQPtwydIc/yLq3wJ7vlHrA93SW5Zg6y
	RjaS1WW+Eapx0eKNPy7IJeBgrtz0toj14STB+lCuTpA==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1bc0acc38a1mr361487c88.13.1797475668649;
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm14812212c88.2.2026.12.16.18.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Thu, 17 Dec 2026 02:47:35 +0000
Message-ID: <20261217024736.2227605-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217001735.3242899-10-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com> <20261217001735.3242899-1-midgy971@gmail.com> <20261217001735.3242899-10-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_184749_723543_A293488F 
X-CRM114-Status: GOOD (  11.95  )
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

On Thu, Dec 17, 2026 at 01:17:31AM +0100, Midgy BALON wrote:
> Re-attaching the IOMMU domain on every job toggles the rk_iommu
> stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
> attach the job's domain only when it differs from the one already
> attached, and keep it attached across jobs.

I tried the driver part (05-12) on RK3588, a YourLand CodeBook:
rocket.ko built from v7.4-rc6's drivers/accel/rocket, with and without
05-12 (they apply cleanly there), as modules for my CodeBook kernel
(rc6 plus board patches; drivers/iommu as in rc6), swapped between
runs. No DVFS, so the NPU at its default clock. Teflon, per-round
medians of two alternating rounds:

                                    rc6            rc6 + 05-12
  MobileNet v1, Mesa 26.3.2         13.53/13.56    12.79/12.69 ms
    (29 jobs, 200 runs)
  MobileNet v1, Mesa MR !47275       9.79/9.80      9.78/9.76 ms
    (1 job, 200 runs)
  SSDLite MobileDet, Mesa 26.3.2    40.8/40.3      37.1/37.6 ms
    (30 runs)

Same results with both (top-1 and detection count). 20 open/close
cycles clean, no new kernel messages, and my out-of-tree
rknpu2_matmul_open tests pass.

An ftrace of MobileNet with Mesa 26.3.2: the submit-to-done time not
spent on the NPU, IRQ threads or job hand-offs goes from 0.82 ms per
inference to 0.09 ms, about 25 us per job, which fits the attach this
patch skips. With MR !47275 (one job per inference) there's nothing
left to save.

Tag on 09 only, the patch I measured; 05-08 and 12 ran with it as
prerequisites, on their normal paths. Not covered: the timeout/reset
path of 08 (no job timed out), the error return of 12 (no job failed),
and the RK3568 parts. I haven't checked sashiko's points on this patch,
including the Critical one about the continue in scoped_guard; nothing
in these runs showed a fault, but I can't say whether they reached that
path.

This mail was drafted with Claude Code from my logs and checked by me;
the numbers are from my board.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
