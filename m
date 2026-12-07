Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3C0606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 04:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XqbuBOq0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLpvfqLG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CAkm4Bys6fWohuBMPJu/eNZX+SRHfFaOrPekzMcJfQU=; b=XqbuBOq0w4szeSrDbMP1UbRGsu
	AjoplliZA10kJpvPvVPD4aahr62IScqb2uM3nDQ8F/MIzCk+y7XWXUzBo0Zsa89ULGtgYPe5k7BnY
	si8BSbEMlP3o1Gcmgg7Pxx7mE35HjGTy7PD8CZp+b7Xd7C9HdwBWM9vqVKrY1ydZVHJF5pS6iICre
	dBjVjmhKymcSse0roKgwBFnEXNQlV6Q8dp/GtgrBEfT7F2VZrfVlmAO087hquAm5vHxpKt2vbqbmL
	Z3lgQexUBWddluqK3OWMHLASNPIFnE+8D4shZYAWMPJRVlzFEoBeU1g/qopD5W53qRa5p5sP/0Zfi
	AZJg/QuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQEO-00000004a9N-34p1;
	Mon, 07 Dec 2026 04:21:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQEM-00000004a84-0bDU;
	Mon, 07 Dec 2026 04:21:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 987E940A49;
	Mon,  7 Dec 2026 04:21:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE881F00936;
	Mon,  7 Dec 2026 04:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617297;
	bh=aphSL5qMsyuBBob6p9RhG4I8q/OlaBFMWSmzEgFd4Jo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hLpvfqLGAtUSFARhZVKUjx32skoIoD3rXa2jIoTPPbEzNJFdzMSIi7k0Z6q2nTgRC
	 4V+TJp6llCCx/7QWeI3NxBUC7zoEl3CV+Qpz+F2dfQCLrvKljuhSsawM0OE8R4jv3c
	 CyZWnpCul2iBOMgp6jKzK6ngyTMfFwlZeCrqMWXhCaRsGYBaJ61mnIIYfIMbJlqa7X
	 ud8m/IP9fIns9uSP0rYXjUTVbAs66Pv8w8IIe/0noUDV+3IHMpFnjJV0A8877mOI2o
	 gJVdrVKaY3eG9+pyPTZg8oeyWGKxrnMqcWP8hG3lWSab0ircquW8CocXUXA0W4dNcY
	 ZXNjjekiRiBNQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Mekotronics
 R58X-Pro
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-2-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
 <20261205-rk3588-mekotronics-r58x-pro-v3-2-1cef1cdf1e13@pardini.net>
Date: Mon, 07 Dec 2026 05:21:33 +0100
Message-Id: <179661729368.531324.14457542426320875825.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-05 19:47 +0100, Ricardo Pardini wrote:
> Add the compatible for the Mekotronics R58X-Pro, an industrial mini PC
> based on the Rockchip RK3588 SoC.
> 
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
