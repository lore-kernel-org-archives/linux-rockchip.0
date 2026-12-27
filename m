Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C271606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 20:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eM4D3lCJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA9L8XrU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O4PL2b50sjiBW9Ek3l0UHrFCCQACityeQxJ99BIhfuY=; b=eM4D3lCJe8DAHKC5eXDJBL4DjW
	XQSdmqDmWxAcKL1X3VVpnGOJXptLlkOAywFQ9/VOSGMlV9Yg2U29Ca2Qr3DK4DxL+k9sNmr3DaZ4V
	saChQ/kxKOi1AZDz5GSH/ITF+Eb2PR3PsdfvLbOb+Q/NZvSSwmnCcPtUfvTUc+3BfTOLMIrvRpmNH
	HxwmX1c3IVpEgY4oadAoI6suhJCnlwFPIH/8Xx6JTOrDengPnsKRRsqukI7eafNhdXPqvHH6q8FNb
	rj9ksxdxHVaPSLmlsFboN5rap1ijhoMDnPM2ncc3jLrU1fjpYkalv1zI4ebwwkOMWz3zDn0FQ7luo
	Nyc3nR+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhv6e-00000001Hxs-3CUO;
	Sun, 27 Dec 2026 20:44:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhv6c-00000001Hxd-1OjF;
	Sun, 27 Dec 2026 20:44:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 512964380C;
	Sun, 27 Dec 2026 20:44:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695E01F000D9;
	Sun, 27 Dec 2026 20:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798404277;
	bh=9XcK5oPo6k7sy8dPBaO/1RcZse+ub1JbkoXGEtk+fa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mA9L8XrUuKNWK7ZGI5nXZgv9sqARtN7dZl/3uCS1Kzhv6On/uD/rRgB8bP8dYLaUv
	 3zHvv/ncHEaN5y4eALX1FeQDnMbpDSCYkGi7IJeD9mr/CIPTfBfvX4Nre4na7LETXM
	 13pPjGw9qp2UZpAq+PUOY9G5ZYTLoWzWT2tzAWj0o78DaFJ5gbrJafP8zRBTWj2Bom
	 w2doRWJ3843tq4XwRl41K+M5S6t99O/n0o3FqNf16E/h2nc+U3ClH8NHQdb5HUpAlN
	 E9T5zDyqLj4mNsvAgGxv8H+IBZjNYekAHeC03X2me+Ml8GGpHhuPZWtBeAgzrssiuS
	 im2BK9RLFR1PQ==
Date: Sun, 27 Dec 2026 21:44:33 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Li Ruijian <li.richking@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Wolfram Sang <wsa@kernel.org>, 
	Max Schwarz <max.schwarz@online.de>, linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] i2c: rk3x: Only combine messages to the same address
Message-ID: <azF4lS362SdVZZm0@zenone.zhora.eu>
References: <20261225102556.1689374-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102556.1689374-1-li.richking@gmail.com>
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Li,

On Fri, Dec 25, 2026 at 06:25:56PM +0800, Li Ruijian wrote:
> rk3x_i2c_setup() combines a write of up to three bytes and a read
> into a register read. This mode uses the address in MRXADDR for
> both messages.
> 
> On RK3588, writing a register number to an RTC at 0x68 and reading
> from the unused address 0x69 returned RTC data without error.
> 
> Only combine messages with matching addresses. Otherwise process
> them one at a time so the read uses its own address.
> 
> Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C adapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
