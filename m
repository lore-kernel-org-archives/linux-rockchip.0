Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8035E606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 08:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jvLKsuxW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozpaOCAU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eCl1sQRqbqz+EzMYJydSqlW30v/qy3X6YHXlt7Gu458=; b=jvLKsuxWIuspscBHcDVVaW9RKT
	lpHX+Pg2hzUcR3jWhSNcHUYTL9At3oPS3DG7uWC6JUpC/iFMScMs7f2WPWKPLBRR6EtvfcF06E06R
	QDmTDcRsf1A2o1uwwwXiXlkd5zhTKDGdMP0BKbhLXY0bck+48T9oGoAmTOmdoTGVbeKwVZFiQmRe0
	VhUX7Q6aPm2HD6lM/Nhfu6Hfspj0tXIKonKoQgB1bESpk3QzYqwEQF3pGgCZ2262oZUqH8b2iVVdO
	1RWESu9BZH10Jbvgr02QNlct5rMNNJlcEO1UAAvKjpeG1OP03fiLPTZacACur6GXfrs8yue+h2HS/
	4C96W4xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI6O-0000000CqZe-0OjC;
	Wed, 23 Dec 2026 08:53:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI6M-0000000CqZ0-279o;
	Wed, 23 Dec 2026 08:53:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1760C42D64;
	Wed, 23 Dec 2026 08:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BE11F000D9;
	Wed, 23 Dec 2026 08:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016018;
	bh=p665FpcRmWKwKIEFk0PV2wlcv8A2Eyvd2GmGcHYl7p4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ozpaOCAU3iItknEFnOKYkarTksRxt3JRGD/+ecYnPNh4ah1NX7xjeYjJv2DQLZOc7
	 AccYlTWcUHO7+1iSqQAxQGbhS4hwVXKS+NIC0ww/7d5r7wxeDno9pQPDvVoPWCPTPW
	 pbXI6onMjFQOmYPA6FeDbAOUdD15kuggBXkGu/lIzg+h8HiqE9D7tr7W9xYR0vousz
	 sxIJm/U06Uz9nBYhZCMKHxCK7ZFr22j4H8k1TnwSVaeCbS3EzgFnpYji7p7FPKdn7g
	 4QgCXQYUTtOfUXxbG6rZovwCqSc8K/Msh6qwHKyNfJM+jcdyTsMgXn44wGYmN0R0cF
	 q1wJBhuh3By7w==
Date: Wed, 23 Dec 2026 09:53:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Message-ID: <20261223-vulture-of-theoretical-symmetry-df350a@quoll>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-5-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222134443.120120-5-midgy971@gmail.com>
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:44:42PM +0100, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and

The bus esriction does not necessarily look like different programming
model. Maybe you just miss dma-ranges?


> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
> 
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
> add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
> untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
> must keep the plain v2 behavior.  (The ISP MMU has the same limitation
> and can use the new compatible when its DT node is added.)

I don't understand this explanation at all. You try to explain what you
did, which is already discouraged, but you don't even do that, because
nothing explains why you have TWO same compatibles in different setup.

Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
