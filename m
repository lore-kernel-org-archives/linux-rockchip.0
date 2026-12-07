Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DEA606A338
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 20:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=48D4+GTe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/yG0DoV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2sJ+sD7oCUYBpsc8338N+rdMy576ycXN95qf/F8fUew=; b=48D4+GTepxN+S3CNBovNY5HUDN
	ZViAE0BO/0/ctv5O67KHnhQq8G5Ic124+yXRkyG20iTzomUSDWmdDZBjC66atazNoWryZ1bIHsQPV
	tcTP9dRYSW6zr38CqKZJ1gcnmaXiCgieDswpBFh2cawLo/OON2ljh1inB1LV7O7EAOdNDDFQ40g2E
	oH/3oVhQeyHFThsx02iTPPdYVZY3xLi7B7KwmLKtNM5mp9s9xDyyVHcaatHk8pBKBKHlG1pzSu6Ts
	6P6v+Zq4+K2T+zcrQqyogGebg6sRIU4lF9o1o/aXWJSw7Eryr5hu7DKrIo8pI++LckP+MRWVof36j
	b36cUxuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf3Z-00000007AnA-1DZu;
	Mon, 07 Dec 2026 20:11:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf3V-00000007Am2-3C3d;
	Mon, 07 Dec 2026 20:11:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 832F9430AC;
	Mon,  7 Dec 2026 20:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3531F00936;
	Mon,  7 Dec 2026 20:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674285;
	bh=gZyZD1RjtdhWc3/zDNX2l4dNyFsNlpzkeoQV7KTQpBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F/yG0DoVqaz6yjROPSx8QFRSOLsgF9r75FEb2iFZ7Caq2KPc2gueroZB6YLTU088W
	 +MURZI0z8I+imTngxB5zw0sHaAFowLi2y4MZY5sFm0UhTfqi9+7Zvs0/Pp7O6bRMd9
	 Y9clQMKMhN59Fn5mjkAlsppvK5NzsKetwqGh3zHdfAkj7K2HEXqGwuCrnAfSE3it8y
	 PN9IEtZcQYrzjZeL85xLgDYOlczZnVDOU041qnVlfKt6oPq7YHruYxBVqjs9AM3bjK
	 HbrJZvc0Mnop8TMfw26FxmEU4YLsmkXlnUCvJl+LARV2eWe6X82zqmeeNN0UGAe567
	 TYvQH760XlLMQ==
Date: Mon, 7 Dec 2026 14:11:23 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>
Subject: Re: [PATCH 1/3] dt-bindings: nvmem: rockchip,otp: Add compatible for
 RK3506
Message-ID: <179667428314.3008502.7863843044391038877.robh@kernel.org>
References: <20261128221713.47445-1-jonas@kwiboo.se>
 <20261128221713.47445-2-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261128221713.47445-2-jonas@kwiboo.se>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 22:17:10 +0000, Jonas Karlman wrote:
> Add compatible string for the OTP controller in RK3506. Similar to the
> RK3528 the OTP in RK3506 does not have a phy clock or reset.
> 
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> ---
>  Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
