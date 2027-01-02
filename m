Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACAA606A687
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 11:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tdOrW3N4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDnP3lmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wWN6AHDNXieTg6vp8jCjA6u/lPLQkBNm0ZQzwNP1gDU=; b=tdOrW3N4mQBfLeVpYgMXpmds2B
	B64O+QZtsgqPg8ZSYInmzXC/I+qbC+/c5KwxJx52besrU8/bb1l0sJbvLON1JKXh0p3RqQWWg6L/f
	w0Ao3MWqPkusjEnLaAneK0D1/f3hDfK+nfTuoChQczgWCiOvwMCepFV/8i/1TK3A+fGRzrbW4EBCH
	sKons27OW8wWCdVuuTrj/rK+p/pYWr1cpvKHx0wEPKSc0JslzVJc9tudhtZL4PQPZriVFg6Gxv3nk
	FqwaUD39ginDyP2tqSVnmKYkxzNGM93VYZuE//y39VR+2YoTxKdKuDwzPSH0CFnWNq0kV0P3AIj/t
	2OXWEWvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjx6V-00000002RgJ-33Ow;
	Sat, 02 Jan 2027 11:16:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjx6U-00000002Rfy-2806;
	Sat, 02 Jan 2027 11:16:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50F8F40A06;
	Sat,  2 Jan 2027 11:16:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066151F000C4;
	Sat,  2 Jan 2027 11:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798888613;
	bh=gxRe3ghImYdzqMOWyJ40ixDuFttu8shnTww9Hx1kYY8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mDnP3lmynf975HxcZ1K9hM/50BdM8JjoQFDkgn7rgKSwKwkvt4APG0IWRj/+79bfX
	 NkPodlvZpy5G5bHN4DFdBejMaZ6kfTSfq5bBPrk8VX14afbx61ommRZovIxG2JO9IG
	 Q6b4sIbBN3WdvVKZfE/E3pI4G375vVX8Qmbeqnv1M3HAwceR3y0KlxCQmUbY65FJoT
	 3PLFoJ/D4SLyx3+VaN7xW1He9HMNjr3ZCOE4WS9RnuauLDn7K0qn0Y6A6ydBsVbQGr
	 3N1MVzxREEjKdJ/ps8GhDVaG1aqmfUuEpV/LhBNZdX2ykYmBuO2gYpXMPImo1551z+
	 tIkZFwgpiMHGA==
Date: Sat, 2 Jan 2027 12:16:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: HaiFeng Zhang <3168522529@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: rockchip: add support for the Firefly
 AIO-3399C
Message-ID: <20270102-inscrutable-juicy-serpent-7acf8a@quoll>
References: <20270102042755.113414-1-3168522529@qq.com>
 <tencent_8BC5DF082AA729787B337CB6E0014304FF05@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <tencent_8BC5DF082AA729787B337CB6E0014304FF05@qq.com>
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

On Sat, Jan 02, 2027 at 12:27:55PM +0800, HaiFeng Zhang wrote:
> Add a device tree for the Firefly AIO-3399C board, an RK3399 based
> board from Firefly.
> 
> The board is largely compatible with the Firefly-RK3399 and reuses
> rk3399-firefly.dtsi. Compared to that, the AIO-3399C needs:
> 
>   - a fixed regulator for the USB hub enable (GPIO1_A0) and the USB
>     host supply on GPIO4_D5, with the hub power pins driven high;
>   - the suspend voltage selector of vdd_cpu_b set;
>   - i2c7 enabled at 400 kHz for the external connector;
>   - GPIO1_C6 (hp-con) hogged high, which is required for the analog
>     audio path on this board.
> 
> Tested: UART, eMMC (HS400), USB host, GMAC, audio (RT5640).

There is no such tag, please do not add custom tags.


Best regards,
Krzysztof


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
