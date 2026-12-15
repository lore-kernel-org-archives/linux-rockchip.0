Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A56606A327
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 15:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vG2gmoMq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNTBY6pL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O9rzY1OAo8EhT5QAnytnoA4araFgvPNsNFKaB1X0f0c=; b=vG2gmoMqSHC+v+sl9OvFpkXcD0
	8Lvq6QeYDKZgRZdYcmPQiQMhy46kq1OVVKAlvfwTCV2pkk9ra7RvzSe8MmFlRynaz+nCeSR6UMrbL
	VA2P6/wsXPcGfBv3CX5QtM4SaO0/TdukPRC2RylT8C/7+vn0b03CkAtjaflj0jmkkvfvmDV6vQ/YI
	rbyhuLfrx6oMjxfDwAusKKQ39NiZsVKHBr7FyAbZSXwrbmyP52sTjd9RxXVhs7zpZbln0GvMn0+Ap
	hmvryya2wkUdK7EszY7mlYRBYRgLdtCDnBzO7tU8HVVf9C4Q4YwAmCgPyec/MF+I8NjgdRIeMndEM
	Bv2y544g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdURs-0000000B19K-05di;
	Tue, 15 Dec 2026 15:28:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdURr-0000000B190-1BFt;
	Tue, 15 Dec 2026 15:28:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3B504494D;
	Tue, 15 Dec 2026 15:28:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA471F01566;
	Tue, 15 Dec 2026 15:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348494;
	bh=EKo5xd4PGVzo4MYlGWbp4XgZ83FJJ/7BJPg4y2Gi3Vo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hNTBY6pLtRbXMeFH8gs2FyrtJZZNnZZn7OTZcxO/m8mgmdWzbVPAqOh0HfVb34sMb
	 iiRmfJ1ixpnJgqNiMB06s+Q+lHj8BWsw3MoajPUzDHGLCpdCoFER+cmpLjjTrqDI9/
	 Hy50ClCdrBDzCH/KEJ2VteZrxBGfhlZAXFfuDDe8MCeSbP/rh31UahSKxsNbBieP8w
	 SaqCspLzuTcr/fcsP86Bv2bsP+KbC1+Ate+3wSUmQhG0CmZDdKnxhXI+H+y0tbxJNJ
	 jqDvsBQ98IpcWQmf9MczSrcTNbi9S9odWmkROgrmKEm+4jedws1436F26MSwDBvJVG
	 E8PKs4VCPItOg==
Date: Tue, 15 Dec 2026 15:28:06 +0000
From: Lee Jones <lee@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	"Software, Inc" <source@mvista.com>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Jan Kotas <jank@cadence.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer,
 and IRQ teardown bugs
Message-ID: <20261215152806.GA83243@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
 <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Bartosz Golaszewski wrote:

> 
> On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series addresses nine Critical and High severity reports across
> > gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> > bank-count validation in davinci, gpio_device refcounting in
> > gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> > rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> > in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> > mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> > 
> > [...]
> 
> I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
> address remaining clanker comments in a follow-up or just respond to sashiko
> emails if they're bogus.
> 
> [1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
>       https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
> [2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
>       https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
> [4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
>       https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
> [5/9] gpiolib: Avoid undersized array bitmap in set fastpath
>       https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
> [8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
>       https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
> [9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
>       https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

*fist-bump*

Thanks bud.  Wilco.

-- 
Lee Jones

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
