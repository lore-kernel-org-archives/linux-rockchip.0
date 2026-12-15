Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52458606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 02:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eXaN7Cc2;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=MT/1kIPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V3uRVBeJR+q4KQsdh4uEth5+VsINDHFrtfbWOIgSvkA=; b=eXaN7Cc2pEd3+RAaWeYYz9dlCu
	YFl9n5ztVjNnaUXS15G7jqXRzFG6mG5n7BFXhDfovcABIXyNeppb1CbJJiIswqrE0OAhZsExhIAaQ
	iSH1mL6XVlDCiZkDaXTcrxM8eYylKJNfJFNeR6qBYmZlHFgBTVjrc5QtwwriRbzoF057OGC3vNeb/
	1QSjmPCriVenOo9zSFIt6iWS7sfU5VFVJ/HwmT157OpEeEwa659PSVQLPJEXy/sBcywcQs+aO8ZvR
	t8iCJvca9bW8BoeLIRbemnkURZrTITOEYIxggiicKj+boat+gPwlrYAd13FhWKJaPhWf+rmqmGwjS
	5se1AN9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIkd-00000009Uv1-0r85;
	Tue, 15 Dec 2026 02:58:51 +0000
Received: from cmccmta6.chinamobile.com ([111.22.67.139])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIkY-00000009Usa-2bdd
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 02:58:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=MT/1kIPhLSyvuF9HjTRLzEa4ozyVbYdVDHi3K6mN+vVPiRi5Gd3koIE4HerJVoMp+PgItcW1/Z1Mw
	 4ALIPZntlBpylmpXS1iD/bw6i7ll9dMJfw8NmAcpJP8pmFOsDmlksmrHpRuIRzToZdyjwB/LIq2GyQ
	 xfbx329ZvGDYGB9A=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b20acdbf83-debf5;
	Tue, 15 Dec 2026 10:58:38 +0800 (CST)
X-RM-TRANSID: 2ee16b20acdbf83-debf5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from DESKTOP-3K8GUTQ (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b20acdd499-f85d0;
	Tue, 15 Dec 2026 10:58:38 +0800 (CST)
X-RM-TRANSID: 2ee46b20acdd499-f85d0
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	will@kernel.org,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Tue, 15 Dec 2026 10:58:36 +0800
Message-ID: <20261215072000.1037-2-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <aw_c9oc_lkawuQQb@8bytes.org>
References: <aw_c9oc_lkawuQQb@8bytes.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_185847_332681_9EF17EFB 
X-CRM114-Status: UNSURE (   7.02  )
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Joerg,

On Wed, 2 Dec 2026 09:56:40 +0100, Joerg Roedel wrote:
> Skipping this in favour of
>
> 	https://lore.kernel.org/all/ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com/
>
> Also, this patch is not correctly formatted and does not apply using standard
> git tooling.

Understood, I'm withdrawing my v2.

I've checked Robin's patch: it fixes the same reference in the same
function, and his v2 rebases it for the devm_kzalloc_obj() conversion,
which is what my v1 rebase was about as well.  Dropping the reference
right after the of_find_device_by_node() lookup is also the cleaner
shape, so nothing of mine is left to carry.

  [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261202062923.1037-1-laixiangwu@cmss.chinamobile.com/

Sorry for the formatting trouble with the v2, and thanks for the
guidance.

Best regards,
Xiangwu Lai



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
