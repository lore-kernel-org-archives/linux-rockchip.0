Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FD5606A32D
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zSutiLlZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp1WXJID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YVDR4ryYMBZkUSVIW+kIlzUsccjaHayGNft8xA4kXMo=; b=zSutiLlZxXpHWuIA0y5Ge+hmVq
	//jDVyZ/Gb6V0xWS+iRbayv5SiW3qWHHuXhMslevBUm82q85rr7UuLt/lqAuZKzi0NMJ3e3s0nsf5
	AkbIengL6eLfMKRUJOfmUjMRO1qXStOgngu/pSDM8ZW9KdWkigW2mSWotnaKQ6i4C8XvZCsBUdBA+
	E7kRJWD6n6+3OTBBBHSN18FXph/Nwe3dpJBIpjhJ0o2jkNDFvWi2dlBkXAGJorRsqevziwITqOeDQ
	JNMk1aoWDHrKDGBooKdlTV6B1WTSRsHczZOlm45xxauSDeuwAdPJ5rP+iKz197cnS+6H4vMX6xThL
	lPSJS0HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Dn-00000007Tzx-0IRl;
	Mon, 14 Dec 2026 12:32:03 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Dk-00000007TzE-3zJG
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:02 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b546061d58so331339c88.1
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251520; x=1797856320; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=wp1WXJIDtleTmH57HygjNnHtMy6YFw53aLvnrFIW1lV3VaxcwdosYQDCeI6/ofY6Ag
         G40G9mhxcd+sisqrYKqIuUWjgArS/YhKmIVOsJ76LvvlP3EiJpdtWQz60JfpNNqOWHJF
         tvRpctAdLs26TcY3E8uyOyuTYkJ7Dv45TeoYgT5uqktAgPTaibsKrITSazRGjLfdGs1b
         3/Pw14u7XjJVeqa33PGrNYuUE7V2fiIjdSJG/dC4AhQtt/Rf8gWiLB9ENBO47ccN+iMr
         68Bim75E5GLn95VpwqyvRLGn+qBNdgaoOydC2S6x3hWEY2kLFQQb/Wy0U9PVD0EzXN5E
         Kbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251520; x=1797856320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=E8Wl3XLUpvjZoX6zoVls42SC0jd1CQg3BHTjy3swygSkfdWJLF6MpWACZ0DToNfVUC
         DW4CIwdCFbT1awjuILvshxbvO/Zhb3f3PJTtBtq/YUuoMiCYh4RopXBOYF8Hun0cHsJU
         ujE5FmF9lBo2WpNG3Hf7wKBAuPDfpA06SkucR8Q9vpyJK7PRD8UOqGRmS8UMfP+OKDLD
         qBhe5PEWqGfRomL/2LF0zhNGy8lfDyKha1vkmVVWPWRBjYYGXIQ3SI7IkJ2Ntv6L1vZW
         gWzBh2DFfHwqXfH7dqxuiWC+cmEt7j1QUXECNl60esf7VLttw9wLvdPk71pjgxRKUzko
         3peg==
X-Forwarded-Encrypted: i=1; AL+hErE8DK7uzthiEsBEaSAJNO61hLX28fmQZIwcNG9XNvm7QulNAI2GGgmqMCWDPJl2RzNCNgIq61TTwLo1Zc8IBA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+yoRDVKWg9iigv0p1DJOhN2hIH2A/aIQ45ZRw6LlIpGeVGvWwL
	B1P6pMqicl/T+wZ/meDw9Ceu6qh1ItsuYyQoTqpMAnd52s91E5CzeMF5
X-Gm-Gg: AZFdTZfDWwzMWGZgMTvL6djKGmvl+/ZOtvLs9otej60jxlxkK+ghcUtCgBv+SxlJjY6
	XGHLR75rGw6GZH0JQJJtmZDXtFI+nXE4JHxzMHy03SOj/+jROQBl3q4d6IufsamKL5BNMUfD46p
	o1BJpvDhOHffENi9AfBaHzzht50tR6E9dQpbHpAP/Zzrt+DEBV0fuT4M5W65MCiZdjobKstQcJE
	Uz5RDlDlK3Xb05NqgLa56gjdz5F88DN5nX74J2S60p91m0P0gZGzUBUskO8f2CkRphFVmSdShDR
	Qn8Vw6p7QPoj72PZaauOH9Jp/reuKblpv1b4xynmgtmNVSmQmfaznegl60vw5Gz2I/i24+oTQsu
	q1HELR2Kn7y/2AHxaFDUlhtvbwupljYAwXxu83ILuuxuqYjOkeGNnK+JJTBp1b/LKIahBeIyL5F
	NTLudCO1r+iLYpEltt8GQDO1K3Zjq+bAjXLkZTbKyv1vUoqHDriJeol72M2qrVB6fp+JeZh6xvS
	ZsxBtKx8FPhmYMISKa3R/95WBKiPezS4sLrfGfCydtuqeMxMg1lNJgCgZqJBoStyfSRuZ/gqCcu
	uGDjOjUUTsDuGnapngqVZoqcOzrXkRbELDWVMUSQrFhFjZd2sWw7otWM1i4EssLKbZ1DEYcxB8x
	j
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id a92af1059eb24-1b6252bbab5mr5124691c88.22.1797251519923;
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Mon, 14 Dec 2026 12:31:23 +0000
Message-ID: <20261214123125.1896111-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043201_001740_B11CC934 
X-CRM114-Status: UNSURE (   4.60  )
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
