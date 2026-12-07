Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1A8606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 19:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q8FhIjba;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch2fvoSf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ArrJ3tnuTPgg6nReXprlAHIGuPBrn7HX5QNKniMsqxM=; b=q8FhIjbai3OzKlAaLN1CsmgE9H
	iskFZ8hdeWiMLlKofu3ma5olxayZNHVLYnZJQsd0AoC6LawbClXaJgGuW7/vlMi8dd6OjGZyjFvSH
	4L7orjcFyv/XjczgN94ukF3TZX9LhLcWMOZQ6wB1I5pXK7ZgXSvxMW7AKf+2GNmkqqUBevIJxZD9r
	vS52EXGk9dG1cXEY1K/i6xGyqzowSVFgYoDqDXNQS4BzuNvDudYWUc4VbjQocTtW4kFnvlgBIa6pV
	yQg9tUaVg8BpTOiiAEDbVNoWU2m0xB2J6kg3u5wSlL5vGNJdS4HXHHem4oynlnIJSpVX66A6rOWrc
	ifU7jgPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadyI-00000006yzi-2WhH;
	Mon, 07 Dec 2026 19:01:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadyH-00000006yzH-1xwp;
	Mon, 07 Dec 2026 19:01:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39E6840A37;
	Mon,  7 Dec 2026 19:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6A81F00936;
	Mon,  7 Dec 2026 19:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670117;
	bh=Kp8u2EHi7uFp4N+7Kwt528Jh8YOytfgV0Iqp6lS0e/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ch2fvoSfeHqQ1m6nDtMVE8wmJpxqRw2xq5Hnel0uwZWTN3sczGvbKwbI5xGHBJy6G
	 /YAk9npq/yuUtCZTGjgtq5hNIpmzQt1AwZhdIR9y8sjcH+trUrxO5OIY2yboEV1q16
	 bEAVGbAIWU4skttiAAQdzH2NlxmV8xIWVBdIkKX1s19dyHB3ANGwnsezDu8byIMke2
	 EeDbszMM/RAEjFO2toOI9qkgU6PNeliKKvYOQvykdHkZTDA3OHoirCg02UYulPBAFX
	 pUZ9WBUHiT9RLBEUI43SM2T+LWCS8KFnFhRVLBoqPEZ9n5iDhhXHLtazH4S0GbpXkL
	 0jaMKdJaQD6ZA==
Date: Mon, 7 Dec 2026 13:01:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: rockchip: Add ArmSoM Forge1
Message-ID: <179667011465.2468424.11478378790216323991.robh@kernel.org>
References: <20261126192746.1595707-1-jonas@kwiboo.se>
 <20261126192746.1595707-2-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126192746.1595707-2-jonas@kwiboo.se>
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


On Thu, 26 Nov 2026 19:27:44 +0000, Jonas Karlman wrote:
> ArmSoM Forge1 is an industrial-grade product powered by the RK3506J
> triple-core Cortex-A7 application processor. It is specifically designed
> for industrial gateways, HMIs, PLCs, handheld POS devices, and home
> appliance display/control applications.
> 
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> ---
> Changes in v2:
> - Remove unintended use of zero-width space in commit message
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
