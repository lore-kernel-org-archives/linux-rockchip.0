Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F171606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 08:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AleXw6Ku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z/ZFavteHGg6EDUByFVRasrKqc1qNo1B1ewN1Qdg5xk=; b=AleXw6KuPK68XZzYTUMixU2G3z
	hHU8We6GkUf9MbgjN+suImlFhMg+/f+eMjg4UxXxcNmtkmJ3IhyxTgpfZjIIjzRPWbjyXt82SFvlX
	zmERcZmg69mnCFcIeQzp9r01fGrIlikpbkO2XgiBbApLcPMtJw/SIvrQ0jeA7XwSLRrl5HCfF3gFp
	3zIATlA4EomASKwWif3NBwhvyJvjZwyFuQNf7r+ARlU9BjRgsqbTUzw09EtTWhHDmDyubaUY9zIJ/
	+sAVaDi7jXkpJeeYGyrszmdt8ENYfukKGmN1tW5Urr5XjiV2Hiyqk3rtH/HzZhqUUiayfTpkEIotK
	n7nMIvIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYg8h-0000000Aj6e-3orU;
	Wed, 02 Dec 2026 08:56:35 +0000
Received: from mail.8bytes.org ([2a01:238:42d9:3f00:e505:6202:4f0c:f051])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYg8d-0000000Aj5v-2hEx
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 08:56:34 +0000
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3BD622459A3;
	Wed,  2 Dec 2026 09:56:29 +0100 (CET)
Date: Wed, 2 Dec 2026 09:56:28 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: will@kernel.org, robin.murphy@arm.com, heiko@sntech.de, 
	iommu@lists.linux.dev, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/rockchip: Fix device reference leak in
 rk_iommu_of_xlate()
Message-ID: <aw_c9oc_lkawuQQb@8bytes.org>
References: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_005631_878577_9243BDD8 
X-CRM114-Status: UNSURE (   4.98  )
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

Skipping this in favour of

	https://lore.kernel.org/all/ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com/

Also, this patch is not correctly formatted and does not apply using standard
git tooling.


-Joerg

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
