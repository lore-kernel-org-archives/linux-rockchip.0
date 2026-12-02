Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520B7606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 06:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zAed/YG;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NP+76yyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3TEwWlkWEhFsietMdtY86RUAQTdg68qVX2gauAPECIM=; b=4zAed/YGLAp2N4Ujq8hkUPILoP
	elVX43sA+nQVUGWyDXhWnN5WtznSdQU/ANdBxnFlK3NTXLemco6XnMM2m65rOpLEvYyWSz3o3Saqj
	CgH37ZaXKRvgH7enmy1CSfPEHTmhCyiG27ht8YL5GeFUjxy5Ih7+vIx2pOQQqyL77pbap1ZX12P8o
	V9nnoO3T8C9wogdodGUbbhDD3okpc2nlLO9hbWJalU3uEqfrHDRLlmMz0tDYB5EOLX2PbQRMEdIaO
	UZJsfSU91pcFrUCFTZZkJ5m70+GIcBqiY93HQkfyYAwSMhKgOccLZ00F1v4ajkoj6/e2VS+dd8+MT
	hW/+e4cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdxX-0000000AQEW-2vcj;
	Wed, 02 Dec 2026 06:36:55 +0000
Received: from cmccmta4.chinamobile.com ([111.22.67.137])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdxU-0000000AQDA-0wdF
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 06:36:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=NP+76yyQFdJ8sn+4fi+3i34h4w83zJ/akRsFHkZcb8LJacSPSVROJJQ/BdjThjYYaNz9zJy9PEM5R
	 JNwn7eM0CprUpyYKhU9u9Xv793r/wwa9XiYd98hFaVIv92HCctfCd0A8rRlZ8f61ZLMfJGI5BBaXvq
	 VonNBST0Zbe+MApA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b0fbc66627-2d3f5;
	Wed, 02 Dec 2026 14:36:22 +0800 (CST)
X-RM-TRANSID: 2ee86b0fbc66627-2d3f5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0fbc64f51-3ab65;
	Wed, 02 Dec 2026 14:36:22 +0800 (CST)
X-RM-TRANSID: 2ee46b0fbc64f51-3ab65
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	will@kernel.org,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Wed,  2 Dec 2026 14:36:21 +0800
Message-ID: <20261202065500.1867-2-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <aw6ik0vXBxSmpMBO@8bytes.org>
References: <aw6ik0vXBxSmpMBO@8bytes.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_223652_880303_3F192AA2 
X-CRM114-Status: UNSURE (   7.56  )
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

Hello Joerg,

On Tue, 1 Dec 2026 11:34:34 +0100, Joerg Roedel wrote:
> The patch does not even apply to 7.4-rc4. Please fix it up and re-submit.

Thanks for the report. The mismatch comes from the treewide conversion to
the devm_kzalloc_obj() family: it rewrote the devm_kzalloc() call in
rk_iommu_of_xlate() that the v1 hunk used as context. The leak and the
missing NULL check are unchanged on the converted code.

I have just posted a v2 rebased on top of v7.4-rc4, with that hunk
context adapted to devm_kzalloc_obj(). The fix itself is unchanged and
the diffstat is identical.

  [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261202062923.1037-1-laixiangwu@cmss.chinamobile.com/

Thanks,
Xiangwu Lai



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
