Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3430A606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zaEsW3t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2rvsg/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RkB06Y+dSsssizqZoLGP6mqnjDtgsdLl1U+t/2+x2Vc=; b=2zaEsW3tVlB+PgNcT54AsU5Zfo
	Qt910kT1xWAf5KM6xEswH3QOya5KpfC6t5YwuH0PYGQdBsb5NuinA4rbCHJgMw9YrcmItNWJRDX3s
	/RVv6L6AClTKE1hKkfifx3bTw52/kztwHJxxFGeFsYlCAgZESUQboQW8CBYz3d9KjmBN1yDZB4Poe
	NtIqvsGMVmdA0QM0c+QQvyW5fJRImGdcvIJKsh6BcRdBKNUZwy9VO9uZmnC6H8D7V5cy13ZMvfpVR
	6xprNN8vkwN5RHHZQjCMyZCqhnJyYOGG12LB5C4f3OqMtabzTKf/VttLFE0rxpPI3J3bunxez9hku
	mZSUpTYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhwy-00000002GBq-0CkE;
	Sun, 29 Nov 2026 16:40:28 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhwu-00000002GAs-1yJ6
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 16:40:27 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48e47347279so5851533f8f.1
        for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 08:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970422; x=1796575222; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
        b=o2rvsg/RQzqH2ClgETBV+A8qc2KpOLdqbsWWr8D9RBE320hz+pHnqvtcQerf6msXok
         zaYUX2zRRsCB4ir06vL8UFbm9kWeDdGiuo6JU3i8xiMLz70uBYOrBQS9Q2VWOWuNBCss
         0IErqsVTisbI7PQEC8+wvCqeFiSAKrmWo2Wegqk7d6cnU0Y55gJyS7GXBJNg//iMcaTM
         yjVs7hAdeMiS9lkDBenEmDu6vL9ZUXh8A4n3EALnw9Un6/zFeKB2DiP5K0ECPHVpzCrL
         rfKm3u4ALvbQZS0saEhMNcWG5IctRswcgPwxNqtG4t7nUnSLPVNqH0+CrMXwCkP0+c0e
         2brg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970422; x=1796575222;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
        b=hzP9v4YypiB04XeGE/XHXMEapXBV8R6ABJ92zS4hSHaIqqU3UInTa+Pxd3Be5XZ26o
         IXLqmdOL5MSY+YRoOwpRr0eW/PfkiQIrNsg+uWW2uj5JM5ATROxBIYuZQqJ8iItdOprQ
         qofXz4/jHNRmW/YsU2PH1dJL7RiF0ADb2uN+tnwYlkgdhznGKu9NksQEY3f7zzw9ZHJo
         sc7TpUXg6LpcM4v5PK7VDCPn0NKH1MslxT6GcEHU57Nd61m/j+eXRVMV52mY4plrNu4f
         qnP9aIrIsRptxnTMxw/OJd53BsfTOotqGy5D4RIdh5OXqn3gAoN3mG6gYoGRWoe18xiq
         Ts2Q==
X-Forwarded-Encrypted: i=1; AL+hErFp3Q0/LBAdg/MlGSxY6ObQGga1xuabon8t9qQG4esx4R+ZsEttONHCmeE2zKkfPBGnsIDu9UvgscrYgAkqrw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9UGJbQqhnc/2NS4RCks+hkm1KvQ97kqCHfkMOFGaEkwdAUAD68
	hFIQ6/nssZLtBD1WDWlBpfGS/ombt2BoKeO1W8b+cIb5cuYLwbzazwUIGE1lSZ7zXQ==
X-Gm-Gg: AZFdTZdbWz6Zi488E+Fx87xVPEskC3jvvx3UmcNkBj7pKDtPm9e47ze5+14310gksHU
	Eh1XhO6uyBrkooUcjr8UdP/pWWEouOndzVGUpZsGHwPKZv9XeQmPnOZ9G1mnmuWx1C/26MzYDWv
	SH+2y+pa1rjgYz0FMNF2hTsE/9urjbDCbg4Gw1nQUlIrClgszmDBhDX3pdDl5pM3bFCQZ6u2L1q
	oPqRJRJH/OOZdVMaS7/CZ5VmlfZVSOvdyT+6FCzyb8lbFCXtaIWQVEsMofUV+VcbCGma3YCLYLI
	oh/la0qXedXBIKkjsXWsWguWZKPeOQO9fYMWWGakmxSqfTUrE/pe9Pq1pZFoH1XknNKnxf1MneV
	BMyHP8jHF2H3S6xh/aPYq4JUU0qfk4r6Ph2JcyCfNCpG1Ti9J3GpnYrETDI5oCDPnWynStOcT0T
	s2MM+5ZXnI9Dt5t161Z5qF+rzkNITd/J7Piqckg7T6xEpB1NjGyN6wZ1X72OqcOELl0wCRirKtI
	HD4Ne4+obGC+iVrgJNSa0kcNZHxn4/Yau5aSEyGT4Xw7a3fZJFGTzEDQlU787h8UD4NRijUrNDd
	GbJa6oBmp5Ad6h25cqSl5VMpjdWw1/8xoXe8t0K9PoatQfWc1CoLD51qbBmISoum6vi2WuXhHC+
	+1M/mJtBs3g==
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bb8892da25mr610681205e9.22.1795970422394;
        Sun, 29 Nov 2026 08:40:22 -0800 (PST)
Received: from smtpclient.apple ([151.47.227.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm883526845e9.7.2026.11.29.08.40.20
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 08:40:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261129100436.290926-1-gahing@gahingwoo.com>
Date: Sun, 29 Nov 2026 17:40:09 +0100
Message-Id: <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_084025_673573_DFA7F167 
X-CRM114-Status: GOOD (  14.75  )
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
Cc: dri-devel@lists.freedesktop.org, Heiko Stuebner <heiko@sntech.de>, iommu@lists.linux.dev, Will Deacon <will@kernel.org>, Joerg Roedel <joro@8bytes.org>, Andy Yan <andyshrk@163.com>, Lucas Tanure <tanure@linux.com>, Sandy Huang <hjc@rock-chips.com>, linux-rockchip@lists.infradead.org, Damon Ding <damon.ding@rock-chips.com>, Jagan Teki <jagan@amarulasolutions.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, Robin Murphy <robin.murphy@arm.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiaxing,

Thanks, that fills in a lot.

> A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
> none of these faults across 16 boots in September (7.3.0-rc3-next). I
> suspect clk_disable_unused gates the VOP clocks before the module gets
> a chance to load, though I haven't verified that yet.

With rockchipdrm built in, the VOP here binds at 0.23 s, with the two
stall timeouts, long before the late initcalls that switch off unused
clocks and power domains (around 2.8 s). So I built plain v7.4-rc4 with
DRM_ROCKCHIP=m and booted it three times on the ROCK 5B+, changing only
the command line:

 (nothing added)     no rk_iommu errors
 clk_ignore_unused   no rk_iommu errors
 pd_ignore_unused    two stall timeouts and a page fault at 13 s

In all three the module binds the VOP about 0.5 s after the late
initcalls, and the bind itself is clean. So with a module it looks like
the power domain being switched off, not the clocks, is what stops the
firmware window. One boot each, and all three had
drm_client_lib.active= set; a built-in kernel with that option still
shows the timeouts at bind.

I have not seen POST_BUF_EMPTY or a bus error here, only the timeouts,
plus the page fault line on plain mainline. On mainline the same pair
comes back once about 13 s into the boot, which may be your "on every
DRM enable".

Quiescing at ExitBootServices sounds like the practical fix for now,
and it is probably worth raising with the firmware project for this
board too. The identity mapping would be nicer, since it keeps the
picture, but that is the get_resv_regions work in rockchip-iommu, and I
would rather hear from Robin or Joerg whether they want it done that
way.

Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
