Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2267A606A334
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 16:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ojt9/Gzc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=A8kE0bst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=29ka1l3kSAyGMcQcsRGKvCQH274QLOEN4FQRJJCip8Q=; b=ojt9/GzcH5JyoNsigQNHNlzdkB
	TzHFvId1noF8JJ9Y2bw3ETWh16SkVHYLpFZP4E5UnoNfWpzTXGEpVBd7uGn2/+XBzASQxR0RcMIAn
	2RHMyjKkKGRWiOovdWXh2XoUlnOtvqaxovGqpvTTmruX9RvNEJa3LOGHMHD+oFObNRvzYM5i8IP6I
	JQ0mH83PqVoeAq5Om4LGi6HRip+E6RAw3DDDDvKC1KmEfgrcNbRVB5/Y9XN99A734g1M1TBS9blHh
	yTQlOWd9bsSLnDnbXUjkfADDNQpgb25qylpVgQLFwrMPIpGYNPK/TEXD8eUYU3qLYw3BpKZYAKok+
	zV7VZYIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3A2-00000001GLw-1ZAq;
	Fri, 11 Dec 2026 16:07:54 +0000
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc39z-00000001GKs-2K1s
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 16:07:52 +0000
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-55d03bfd477so12138971cf.1
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797005270; x=1797610070; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=A8kE0bstO2/h8G/HTcg5io+sBvZbewcjiP3reUnZT11i5DXeGmMYOInLMEI04Ly7SO
         MaEL6turLbOkZARVwv7I+j0IdRkzIX86WbbzpCZbQcwi2fnii4nfCnLIDcdyZntcdg05
         koSR1IcsPNksSqQpT8orJSZkyGgg0ye8VieF4tx7n+ZqszD4F3XBiZwiQQ92FD5bIfK5
         Hh3CMRmcL7BlngLZSo1QsR66bwikchVPtixvsUyzezJshQwqzeiCmcOT8NMwPIzcpZ8q
         zUKhhuGQv9UOSnj9Xjdptmyd+HKgeSwytMYR7+gkCGKVTpIcwWqG8H7GtVCyfSRa/a/T
         cc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005270; x=1797610070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=0oGBKIWVEdvZjEkuC3A2mR3KufohkHQMWL1ekWFkqZAgC40L67SIcNtw5695V+KT7o
         7L1bcWIbYphmGBJVJNVSn+oiuD9wcSrm7S56MGrZZMXbL47IiZqyykWS2XuR3JKK6pLh
         Qb4KVKLC+sU7T0t6PA3LnqcnKGXzJ+Dx4JKEMcAm+tFxmh77EGpQJ2p61ev3Yj5CXowo
         OrNeEn7nEQ5R2UhFtwJHDgRFHQAau60bwRbhFtjvxSxjcSs/WRC2vedcnrBAre0HpUXv
         m5aJi9plNtgRnbinTuVIIOm25fMYa83RsfyEncZu+fL5FZNazdAUTfctRtSNFZuG+bKB
         fp1w==
X-Forwarded-Encrypted: i=1; AL+hErGd/cGoLVM+MQuonFS1fY3nhHdvSrgbrWg4dPRFqm2lOtadPk0asOC4GEqCjAblOmpwvyZSh9DS57cElzvawg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/g0WFw7gSAKZZdSXcpPXgaFhb+jBps32NxuSgFKy+04hmL7pay
	npFUoPoC+iwRB3iIIBfXTV//2+96BW8xo9wEZEmClouZxmOj2p9T6UAHswLsI2RK1f8=
X-Gm-Gg: AZFdTZf2Y4FvUGG6qgrksMK6Woe9h1vZDyuHSPr0buYu6Y4dNWiyp4uuFmqvXqOW3By
	a4srAGwHxGNaI8EfmL0+GkNf94OOKZJ0QhRkPR7nctaoxYcJMLIWoMKKPedHg7DBM41i5t/JHDV
	L8RdzGihNwQG3ulQxMKOBlHkaTz4M7t1QI1ZwTS5KSIb9f65ky9JU2/LY/zqql1DISNXcDKK2sT
	QBzH6LiCR/TmJpY0/H7s3TYOdnqlRahNrgKTGajOolM1KmxhrCwOEYLlA9rFYXC6fowpGzWY3Tr
	WQN6p6/CkrnRdeytIbCvsg2uBENBbZktlRLnPS5X379ZUErhCYl8p74PBx1fT0F5VYfDJovGYPZ
	Ov7vsC74SWqrfDsjExhjauiv9TEPfgrn1X/yt7h49t+3e4qoRhmR+j1sHxLSZIkgFHfVQF57Z9z
	6qCrIKOBkUcyv4VayuoHGb7EQ5z6o/mYyCuGbL1vIS0OKWM6gSISLpVBeIi2XR0WwVlc7vJSqI0
	W6Byv0ll6lIOiTGVMuRKo5uSPb70uZB7CRLm5i1Z6Vw+4pgSlmR3d7M6puRkicCW0YuGFCG6QSD
	6efoO0yZMB/S8vg7SwIJ17SN55tN23OG0d4UV6Rv3GC4LuPmnBOhqtJIwaFE5a3W8W2iTPqHBuJ
	MnNTQNf4Pfvx3sfO2nk/OxwlHvimYtlI=
X-Received: by 2002:a05:622a:1391:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e990ffcc8mr55099771cf.67.1797005269955;
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f144c4sm24299506d6.40.2026.12.11.08.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc39w-0000000D48z-2sSb;
	Fri, 11 Dec 2026 12:07:48 -0400
Date: Fri, 11 Dec 2026 12:07:48 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sven =?utf-8?Q?P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/6] media: rkvdec: Use the DMA API to map SRAM RCB
 buffers
Message-ID: <20261211160748.GF2497031@ziepe.ca>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
 <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_080751_600174_5A280D2E 
X-CRM114-Status: GOOD (  12.48  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:26:08AM -0500, Detlev Casanova wrote:
> When an IOMMU is present, the SRAM RCB buffers are mapped with
> iommu_map() directly in the device's default DMA domain, using the CPU
> virtual address returned by the gen_pool as IOVA. That IOVA is not
> reserved in the DMA API IOVA allocator managing the domain, so it can
> clash with other DMA mappings of the device.
> 
> Use dma_map_resource()/dma_unmap_resource() instead, so that the IOVA
> is properly allocated when an IOMMU is used, and the correct bus address
> is used for the device when it is not.

dma_map_resource picks specific IOPTE attributes assuming it is a kind
of MMIO, this driver is OK with it?

Certainly map_resource is a better choice that iommu_map..

Thanks,
Jason

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
