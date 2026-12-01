Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025E9606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 10:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lb4Rdypt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3pMtqCHviJyLaDGSUqt5M71XPG1SZ8R9sWI/f+sGgB8=; b=lb4RdyptTqPgmftDdhVU/RqTyF
	LXF0YrfZQVLF1wHNcdVSXFM0KDWS3Lgu2cCZKjTCFyic1ULinnmJB8pWCkvjphD9GPNj2Y6LoFbc1
	wHYJKyK1pVcsN95cE2YBpPusd8HoEANa8N+ydcoLWbjJ6M0OQ9vaUCgTVbvgi6DCCNV+9GMoQhZCW
	XJBs5cyipJZZvtmdoyIyt3pQ0Dbdpt3ZYtfPsXW6D5AiVsLwSLaR4mY/Ytzqu7/53kksh2pX0SZ3S
	qE8XSCk/0kMfy8OVHpmb0MBbyzT1cGNDgpEXvtNyXPFPBFwsMGZCbUS8+oUPG3jyLe/ZSJ3rQa/bi
	+vxkCM4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLC6-00000007Q35-26az;
	Tue, 01 Dec 2026 10:34:42 +0000
Received: from mail.8bytes.org ([85.214.250.239])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLC3-00000007Q29-16J0
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 10:34:40 +0000
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9DFA8240D1F;
	Tue,  1 Dec 2026 11:34:33 +0100 (CET)
Date: Tue, 1 Dec 2026 11:34:32 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: will@kernel.org, robin.murphy@arm.com, heiko@sntech.de, 
	iommu@lists.linux.dev, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in
 rk_iommu_of_xlate()
Message-ID: <aw6ik0vXBxSmpMBO@8bytes.org>
References: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
 <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_023439_444824_D5BE7821 
X-CRM114-Status: UNSURE (   6.99  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:47:47PM +0800, Xiangwu Lai wrote:
> A gentle ping on this patch, sent three weeks ago on Nov 12:

The patch does not even apply to 7.4-rc4. Please fix it up and re-submit.

-Joerg

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
