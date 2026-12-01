Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCF7606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 05:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m3bS340l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9RZ9KQV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7guqSHBWNTlpwqfb1JJLKNw5obeO8it8+BSIojPPDUE=; b=m3bS340lhaNIjqmK882L/2Ne4S
	m2u/YxagNmEN/6oW1jXPU/x0b7VNoSvrDp27DcI4r/qLQHGmkwP6QfZR5Iq3+mj0Te8xtoQDLufL5
	4LkafrpFZFbq3Ykf+z+YUS+MEWc5hgl5Ca/YwhVN8P2uTLpM2W8ZoL6UNGPopKxe9buuVcgxaX7va
	O+C/HROGLd34KpUE3dVZG2du/2CgDB7f4opwCGkXdZnk30jDzQjtinwpIlxuaGV9hYrHzlr6xYKL8
	TwTCLgyZZtvfcfILSmoqeEun7na05gNyjmKmoQUSVfrzoi/I3evq8aLyo1BZpJgicjIAR/7MVecj6
	PcR1H++Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGku-00000006kx4-3nAm;
	Tue, 01 Dec 2026 05:50:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGkt-00000006kwv-1Ebh
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 05:50:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CDAD62125;
	Tue,  1 Dec 2026 05:50:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD181F00899;
	Tue,  1 Dec 2026 05:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104218;
	bh=KVnN9/cOjp1uxFJoaYyRKV5ColpwRgcqW1T9lvQANII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A9RZ9KQVxI1Pv9wZKdV7a5T4SkbX00dX/dBaUAtqg/NMtG0EhlamXN0awFJkIdxGm
	 IvqCV3Ng4moiccC2WKoBO+7qLmZ1EDzfFG8tHQ2q0sde1WTx5j172bXpNNbNujIWRi
	 IA8VQ+oP8PzWqUD5pL76BPJJlFy98ZUIdURAcRf6EJX9KBAfAnn/eiBssetK1Nu5Rk
	 pIrIKGZQiTeDvwtQlJGK4ELPuOcAkr4spStEOK5Xso7HTBjXz5rTny39EKCt/AfOlp
	 Y2htuhatVXlo1L4vt2xZqEvlNU52AQed4CI9TYmruf3FoGGZYetD5u8pBBBqDr16Xy
	 kckPqW1+PLTTg==
Date: Tue, 1 Dec 2026 06:50:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chris Morgan <macroalpha82@gmail.com>
Cc: linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	shawn.lin@rock-chips.com, linux-pm@vger.kernel.org, heiko@sntech.de, conor+dt@kernel.org, 
	krzk+dt@kernel.org, robh@kernel.org, sre@kernel.org, t.schramm@manjaro.org, 
	xsf@rock-chips.com, Chris Morgan <macromorgan@hotmail.com>
Subject: Re: [PATCH V5 1/3] dt-bindings: power: cw2015: add cw2215, cw2217,
 and cw2218
Message-ID: <20261201-true-loutish-hamster-acd5fe@quoll>
References: <20261127192330.610452-1-macroalpha82@gmail.com>
 <20261127192330.610452-2-macroalpha82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127192330.610452-2-macroalpha82@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:23:28PM -0600, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
> 
> Add bindings for the Cellwise cw2215/cw2217/cw2218 i2C interface
> battery gauge. It is similar in function to the existing cw2015 but
> with a different register layout. Each of the cw2215, cw2217 and cw2218
> only really differ in the minor specs and the hardware ID they display
> when queried. shunt-resistor-micro-ohms is a property in use for
> multiple devices so not appending a vendor prefix to it.
> 
> Update the minItems and maxItems for the battery profile so that the
> cw2015 continues to have a min and max of 64, but the new hardware has
> a max of 80.
> 
> Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
> ---
>  .../bindings/power/supply/cw2015_battery.yaml | 41 ++++++++++++++++---
>  1 file changed, 36 insertions(+), 5 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
