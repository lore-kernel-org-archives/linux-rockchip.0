Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4BA606A338
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 11:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cX3OUjnF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEsapQ/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k27W7Bq0W3xb+nIqapLj82LT6+hhnbtDykonx0SjBP0=; b=cX3OUjnF67a2dmdO4NrnT4HEur
	AEQAMAQJT5W544KN8jAxAnTQlhswVYIgtVtjSaaNM7RLhLWlRnwo/2UUXxJaDpLm6X9ascwBkN2bC
	GPV7Y94bg79/NL2j/4teuAvzaXDRCnnSJ2HzxSDOreYJlej+EH3+snIemNEwhsQhWYkFUnqHqtAvq
	Wmwca3ZLLoWEgtVI41lmhct3iHqavF63n156ntbyOYbnmdQxShKxniatyZZ+bYYccFRDv+DNVX/fw
	bo0eTT3BgeFLgObmbRDDUhI6D6EvudidA+nsWykyX4F5XZ52KGrfrrrIGMyA7uPcOhgJ4TKyNmElE
	3cqA8nVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQph-0000000AKvg-11uN;
	Tue, 15 Dec 2026 11:36:37 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQpe-0000000AKv2-2jwL
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 11:36:36 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38699cf08dfso912974eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 03:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334594; x=1797939394; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
        b=EEsapQ/yMJVKmY6FFLbqj1V7w6uyNtR2fvVZGJfFEBHWjpiwIukSKLL9hC+wDgpZeB
         gyIpRSzS1mKazAmHP6SYIfr260fnaNw9pmeVMbZdoR4z2YNcgfjl/5Xt40xUvrB+8ga2
         p6k0DktemzDEBIccMZK+3/YZKc29yhl5tUzhO8vPkZbjrmwyuc4ARA0oWA6R7lieplew
         CWl2/jLp7B2GcNyHhWjrxMdFaKB+VGW4qlk1shmJIrqjR6EaIYreehh60l7Ev111Yx67
         N42fRqA+MJTM40Y0MCtZp8dnaJ2iXAq447C2MI5dk90n/XRT3bi1zMDOw16tm4ZZ/NAP
         bD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334594; x=1797939394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0f58EggS1IbfOt4BPFhnoAWMdoE5PA+CfAv2HMqs/Cc=;
        b=f8lnWzo469hEOfa2Fqu45eQoEVPK6PsPao8FO0gXBvmaWeE6t25PSoCzhZOuclRW8j
         ra9pOyYRhlckXZsahUUljpueJssNsgeIvYwzUdt7KGmNrkfR1Yk3YYhKXfE9KgT7Qvvy
         yPPEGjmJcGZb29qqo1kvMvqijeeD6MBK3sKZIl3bZkcTsaeXjaXt+lI4ha1tKlilljxz
         66iyxpxZ4beN+9z0PLDhs8EbuDrND6c1K8uw2kr1m5FWvicz+zZZ+ekeJbh/2mehZIvr
         pfhcTVJOn0NqlgHvsoxL40HDbSHVliSrBkrzjkR7k+XF2Q7fZxtCrKe8CA3wwRCJE7RT
         zpoQ==
X-Forwarded-Encrypted: i=1; AL+hErEJRrdUIy1R/EIw7ijbUB1NSnIBrr5v9268k0iVD+slOTqBeCBm0LQnEXvUIpJhnCCdpXZX7ymYXIL0vBKYYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEsuw/47egjWMXPNYdyoSViv9ntRiTDi0C3C1MCRV/FdpVmXu4j
	D+0gc/EJnq6tSpGO9uASfIZVnbiGSXgxB3ZlfAUDYnoGVbqCdZp3M4Sc
X-Gm-Gg: AZFdTZcVPxoJRFD9Mtg9R79OkwypTe5X4Hvcc7VjoTFkVHonH6k29MQwwMP/593JvOK
	qI/kZT+2k7HfdCICzJblQd5ne2IawUquEELuJ7WV8lJV8VjzA74K8BeENhixQ8HRY6Z3F9PO+4Y
	FyNUtENAkTAGEre9jW38pgdziCG4vOGkGMeGFyk9GoQSlqDTwKboUZx4qvWOhkzGyrLI6KCmOJX
	zttpMpABwMugXkyhxffaZlW7sIthvhGPOGNDHod7ZTHqc7RcahWDn3CMHzNiQ+9WbPjBbVWx5Ih
	3sts6xyNpEQFvtfleut6sRE3OQ14DYHBYyP+ZIaEnvnoPmV8obxKGLvMdRfhs1aF1CT/XmiP/ZW
	qCOMCr+0jEKlAwflOLalDIm7C7bn4doEC14Xj6JiUSkWEDQLcdjcaBE74q3+5B/hi+CxQzUK+/H
	1FTmo64y796igMftQgMGEvQ5wTdTZGmcJMD5/1O7Z52+xUfSvB3YHlp/tp7wItEjVZkhZ3qUaN5
	TNwmii0GvBIX53qMdcggOzPWqcsUVtQejd6CUzD+kEP9cX9ptvkk+mujAbla6P1X1pGw0FjMRD6
	YZnv5ICGD8Un3GXfqD8GGcmdLxxUiDCbQLL7P/HTUGX1IiqwIrLt/6yvkkYYMXit3GqiI7qsTN4
	=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr11384222eec.9.1797334593455;
        Tue, 15 Dec 2026 03:36:33 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm376429eec.24.2026.12.15.03.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:36:32 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Tue, 15 Dec 2026 11:36:12 +0000
Message-ID: <20261215113615.2018174-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_033634_693333_001DFD49 
X-CRM114-Status: UNSURE (   7.96  )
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

Hi Sidong,

Tested on an RK3588 laptop on v7.4-rc6, where the series applies as is,
stock rocket.ko and this series swapped with rmmod/insmod in one boot,
Mesa 26.3.1 Teflon.

1/3: 4 MiB, 2560 MiB and 4 MiB BOs in one file. Stock:

  failed to map buffer: size=-1610612736 request_size=2684354560
  iova: 0x0000000000400000 already mapped to 0x0000000101fc6000 cannot remap to phys: 0x000000027d489000 prot: 0x3
  failed to map buffer: size=-98 request_size=4194304

The 2560 MiB BO fails with ENOMEM and leaves its IOMMU mapping, so the
next 4 MiB BO fails too. With the series all three are created.

3/3: an LD_PRELOAD wrapper calls PREP_BO with timeout 0 right after each
SUBMIT, on the job's input BOs that it does not also write. MobileNet v1,
21 submits: stock returns 0 for 21 of 609 calls and -EBUSY for the
other 588. With the series all 609 are -EBUSY. SSDLite MobileDet: 21 of
2268 return 0 on stock, none with the series.

2/3: only the path it changes ran (PREP_BO -EBUSY, about 2900 times, no
fault); the skipped sync itself isn't observable.

Results are the same with and without the series (MobileNet top-1,
MobileDet's 12 detections). MobileNet, three processes at once, median
of 50: 13.54/13.66/13.68 ms stock, 13.59/13.52/13.72 ms with the series.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
