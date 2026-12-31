Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B40A606A689
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 10:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8I0e79u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWYuNZ/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HfBrlTJCUo3ehD/quzP4CgcnDvLuYl+Q41VqCxQsciQ=; b=A8I0e79uevXGZlgIKyAghFYw/s
	hYozHaSMK0QJJACvcLkeEAGWPWEFR9qf7zNktJ11HUhy8KtC2SG+rKsCLNgcVtHdeqPETaQDooaPV
	x0fLXcdMXiFdmm5g9318nUmbWZKg1QFvtNtRk4T5re0DmUUZt9dhFoobi8H9kceYbCABdWTcQ+W4l
	9PVk8LCA8HzeJef1BvDukDXklZYP9gD/9YaXsudc76HSYgQ1mKvUbqqqGxkkkIK8A8/1fVOfFRFmP
	+us4DBo81S+nZR7Cxg+ltFsz68+wtJ0KZmI+3tlEzsPj1Wuly1GlOc7k+7ImPLUNFIbcDN9sUuZm5
	miXnVRkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDUW-00000007EjH-3NDt;
	Thu, 31 Dec 2026 10:34:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDUV-00000007EZd-19N1;
	Thu, 31 Dec 2026 10:34:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA179434D3;
	Thu, 31 Dec 2026 10:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10961F000DB;
	Thu, 31 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713277;
	bh=tjQue3lWg/IftJNeU3JmZfwEXQk9bDJ+ciJj/Hs5sKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WWYuNZ/zq/9LVFG0m/k3id6BUMa/ckYkdSx6b03btRnOQPR0NFPFZzOCo7Dvc2JeI
	 heIlp0bPwJASiYkfE6GNSdkZyot83Ctr62tzy6CDGCE3b01d/srE4skd1S5o2OMqC5
	 OlOBgd8o6kORT6opiaDY4mpYAmeJhTX2GyLuqmBv9MBJ2utdcaye/Sx27DC6Wd3wt/
	 95CbiyEHTcgmUJolVPtm/jchBEpFm4TGOKiq88FGYmn+rmXLdvIUMf1kOD+U/jXu0P
	 c5nIkEEtps6wHqjuo6oOsUEcnSNaRSDRpAuUD7HOce+f8i0hqTFZsOs+nCSa+vFR3X
	 cHNzvdWOXT0iw==
Date: Thu, 31 Dec 2026 11:34:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: devicetree@vger.kernel.org, iommu@lists.linux.dev, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, Will Deacon <will@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, linux-arm-kernel@lists.infradead.org, Igor Velkov <iav@iav.lv>, 
	linux-rockchip@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Detlev Casanova <detlev.casanova@collabora.com>, 
	Robin Murphy <robin.murphy@arm.com>, linux-media@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iommu: rockchip: allow a third clock on
 the RK3576
Message-ID: <20261231-great-steel-kangaroo-bf05b2@quoll>
References: <20261230043030.3150867-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230043030.3150867-1-gahing@gahingwoo.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 30 Dec 2026 17:30:29 +1300, Jiaxing Hu wrote:
> The IOMMU of the RK3576 video decoder needs a second bus clock,
> ACLK_RKVDEC_ROOT_BAK. The other IOMMUs with this compatible have two
> clocks, so make the third one optional.
> 
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> ---
> The binding patch for the RK3576 NPU MMU, reviewed but not applied yet,
> touches the same lines:
> https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/
> I will rebase whichever of the two is applied later.
> 
>  .../bindings/iommu/rockchip,iommu.yaml         | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
