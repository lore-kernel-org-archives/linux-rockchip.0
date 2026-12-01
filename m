Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C322606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TW/x30dm;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tFmTeIkH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/K/EViCIb5qtK4kvi0qnbf6BCa/xAOt/QLNo85XyZ84=; b=TW/x30dmB8FQV8fiErSYIabsXG
	lQHfpicXJbyF57Vd6f8ya6Pl53WdB8/fjPp1Wn1HEeIW5bEQpOAFahnW6MUekDbsyPhdt0zVcN08S
	Ybi+tSUxVyYuC/8BeTEQwvAPpCsuir73R995NxZOW+akMIri37VaXR4QT9AU2X+VFvvDhxyA99zdL
	MxJFYiT3NwEJ0PyccLzE6AwEm6YBOYkMbBpdV80k/XbM1mwDhAgsEMUGAgCtfByfQRlfsM0yW1FUt
	ErFn0DKspZ9Lzs0gLmdfJsxC9I4BcEnuf1EKoYfGS4yPEHSfULiuonhQ06gEEys17kzhzxhpq//7D
	581ZvEMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIax-00000006w6x-1x2W;
	Tue, 01 Dec 2026 07:48:11 +0000
Received: from cmccmta2.chinamobile.com ([111.22.67.135])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIae-00000006w2S-05Yt
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 07:47:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tFmTeIkHon8nQkLf+hCXeqBG0URrPGXlWmDarzkHc5VBDs3dj5Qdwv6PBpvm1Iqc3CVH2cV7nMEpN
	 3eMJPC2XzCS/kTk0YmlDxB88yXVqw5Wq8ttkeqxST6LgeMqPDxsFiLQOfUrfH404kY3m2852qcPjeW
	 p5AmL76f0DVFTb4o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b0e7ba582f-84e2f;
	Tue, 01 Dec 2026 15:47:50 +0800 (CST)
X-RM-TRANSID: 2ee76b0e7ba582f-84e2f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0e7ba43b9-15c37;
	Tue, 01 Dec 2026 15:47:49 +0800 (CST)
X-RM-TRANSID: 2ee66b0e7ba43b9-15c37
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Tue,  1 Dec 2026 15:47:47 +0800
Message-ID: <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
References: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_234753_507118_21783E93 
X-CRM114-Status: UNSURE (   6.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Joerg, Will,

A gentle ping on this patch, sent three weeks ago on Nov 12:

  iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261112021845.1867-1-laixiangwu@cmss.chinamobile.com/

rk_iommu_of_xlate() takes a reference on the IOMMU platform device with
of_find_device_by_node(), but when the per-device data allocation fails
the error path returns without dropping it, so every client device whose
DT translation hits the allocation failure leaks the reference.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
