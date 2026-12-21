Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A337606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 12:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bFV0sdnL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=CskIItit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Subject:Cc:To:
	From:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=StI78RFf68BNT3H94CNDzlYva1e1MtveqxRp0VpgC2Q=; b=bFV0sdnLM2ZMwtPdLdX0GVyGvN
	3I1rAs28ha4K8VztEmo4MMw/rtRBFKCm8HBFpSnzGUXe0HAxn0qwkDOln77cVxtM5RYUiA/YteuXy
	oegPab0qTfT/TI48rvoJd/Zu2I9sOdFOOEtU9uRRLLQJV4oQPWJ/x2c9R+oj9Xgkl6y4kAu/uB2/r
	ORlsXfwxLj7etVjkbsSkSLyHze9/wXD7kMAiqO+DlqNEev/2AM5FK235aNjbQD1gFq6c3e93q6wmJ
	PxzGplbO+hSkE8a+0u8EaNMWzAnbgmG0n4sWC009+LP8Fa9OqXjshV/pwiinwYJr/14FCSWP1XikN
	PfqBIWpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfctT-000000081uk-0h0D;
	Mon, 21 Dec 2026 12:53:35 +0000
Received: from out-14.mta0.migadu.com ([2001:41d0:1004:224b::e] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfctP-000000081tU-0jlW
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 12:53:34 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=D1JY8joYQAN2tCYgJeqcByKstlNYCiMa2bfhjEfXWeo=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797857609; v=1; x=1798462409;
 b=CskIItitiPVqImAa+D0M792voixXLcN1ruilqjc6ytYJCX0r6R3vVh7uoMbCTlXOFeyH1GLF
 hntrCdPFhZOqYzARs2QJgGUIEWhm3OijT00robu5PjYQ2GwBVay6+Xu533qfJtkYUcJUM1ZloxH
 UnaTHmJ9Ighs1b0bD8g+bE/1w1iMsVyO2ddnxQjfPRZik5YNaUVB5nk3K8Q95sTMNHNzsANo52m
 Tn+OuE7uTbiGBk1wXtQ86XqpDWLaWw5bbMo5obMjueljj/YIWBFR5wtG5dKckhFmAD7SoO2TkFi
 p8nikIzof+ZE73Uf6wMKaBQv7keUiBT0soRKo5NSQa3qA==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8d1d5c89011f36d4;
	Mon, 21 Dec 2026 12:53:29 +0000
X-Mizu-Trace-ID: 8d1d5c89011f36d4
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 21 Dec 2026 13:53:23 +0100
Message-Id: <DNQFBWVX3GZF.2GZAL4CF43TBD@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Midgy BALON" <midgy971@gmail.com>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>
Cc: "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Jonas
 Karlman" <jonas@kwiboo.se>
Subject: Re: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the
 NPU-specific IOMMU compatible for the NPU MMU
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-6-midgy971@gmail.com>
In-Reply-To: <20261221115714.99826-6-midgy971@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_045331_422608_5433348E 
X-CRM114-Status: GOOD (  14.50  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 12:57 PM CET, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
>
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
> (binding added in the previous patch), so the rockchip IOMMU driver
> maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
> ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
> list it as a fallback compatible and must keep the plain v2 behavior.

If a new version is made, add the following line/link?

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

(or to https://lore.kernel.org/r/fd4e087a-982e-414f-89b0-96505ca2878a@rock-chips.com/)
so that the commit documents where the reason is coming from.

Cheers,
  Diederik

> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> index 7d16dbb27..2117ce4b7 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
>  	};
>  
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible = "rockchip,iommu";
> +		compatible = "rockchip,rk3568-npu-iommu";
>  		reg = <0x0 0xfde4b000 0x0 0x40>;
>  		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
>  		clock-names = "aclk", "iface";



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
