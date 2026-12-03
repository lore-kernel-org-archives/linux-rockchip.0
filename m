Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A09E606A32D
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 20:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SEbUnRRj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxXPKCGY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Jt65eU5/eHv3PeHGSTefdpioFqOPey0A6APFmpPyA64=; b=SEbUnRRj9H6l2nCNTqsCca6nCi
	fqfMHU//Oma/b0aCcyFEHLmRxpcGsNjAZZ0qMMdHcUIIW/b7FJ7ORVektS6YrKr1eJOyjrRVb3qj4
	lakTYjlu4hg6s1Z77T6x/Fy4MhYKOGKhM9oATwYZ7jilIA9xizA06drKqMlFpikhZ6qY9BT3gBJ7m
	bCUDMzRh6+6iHPAtGQk0RZcFuwkXvTt6JajGM1DKHHk2jaElzvkneMVPQb9w4imoMRNf0GK7O+HH3
	bHxu4oscd+zMvYJtH60TRxxQLj+Q67IV1j4DzZ+9qBO5bhzWs425qwi8TOKxTEsXYdrTuSeLIEtxM
	wGdrjaBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDqj-0000000FyMd-2Rm7;
	Thu, 03 Dec 2026 20:56:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDqh-0000000FyMH-1b4w;
	Thu, 03 Dec 2026 20:56:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A20660F6B;
	Thu,  3 Dec 2026 20:56:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348FF1F000C2;
	Thu,  3 Dec 2026 20:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331374;
	bh=xfv4J4DM2aQHpaVLsQ38G17ta+mbC69bYJ+d5XW+P7M=;
	h=From:To:Cc:Subject:Date;
	b=hxXPKCGYvFzJ+JJ4EqleZu7VBNTwhFmZotcnbfMVicgV1tqpVI7Gold8J+8cMJYct
	 +gXzZynSoijLWXZG0PtPaDB5YbKfkkF3aZhGLzkGDy1IdltyaUmghlZ9Gq7c/fAKze
	 ob8IWOYo91PWPwHu43fOKgEYRWUBn5p76jj+LdwBKd/2vySsliM2P1EPlhxdtWafHb
	 N5/nv2r2h9INwNJqAS3wpsoQnq9VH/MUJynCrVqcmKIPLZHH9eJuN/Zr2eg06h2sTE
	 0TRnUzH4tF1X6hxyYDepbMFut2Thj/eB6vjplAneWyJiA4AFIhcV7SUG+VsiFf2JIk
	 U818d5pNHDy7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Jan Kotas <jank@cadence.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Jianqun Xu <jay.xu@rock-chips.com>,
	Keerthy <j-keerthy@ti.com>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Mary Strodl <mstrodl@csh.rit.edu>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Michael Walle <mwalle@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH 00/10] gpio: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 20:54:58 +0000
Message-ID: <20261203205606.3905705-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Grygorii Strashko <grygorii.strashko@ti.com>
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Jan Kotas <jank@cadence.com>
Cc: Janusz Krzysztofik <jmkrzyszt@gmail.com>
Cc: Jason Cooper <jason@lakedaemon.net>
Cc: Jianqun Xu <jay.xu@rock-chips.com>
Cc: Keerthy <j-keerthy@ti.com>
Cc: Laurentiu Tudor <Laurentiu.Tudor@nxp.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-acpi@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-gpio@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: Mary Strodl <mstrodl@csh.rit.edu>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: Michael Walle <mwalle@kernel.org>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Song Hui <hui.song_1@nxp.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: William Breathitt Gray <wbg@kernel.org>

Lee Jones (10):
  gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
    davinci_gpio_probe()
  gpiolib: acpi: Hold gpio_device reference in
    acpi_dev_gpio_irq_wake_get_by()
  gpio: mvebu: Clear chained IRQ handlers on unbind
  gpio: rockchip: Unregister gpiochip on pin-range lookup errors
  gpiolib: Avoid undersized array bitmap in set fastpath
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: regmap: Use resolved chip->ngpio for default ngpio_per_reg
  gpio: mpc8xxx: Drop stale remove callback clearing chained handler
  gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
  gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

 drivers/gpio/gpio-davinci.c      |  6 +++++-
 drivers/gpio/gpio-mlxbf2.c       | 14 +++++---------
 drivers/gpio/gpio-mpc8xxx.c      |  9 ---------
 drivers/gpio/gpio-mpsse.c        | 12 +++++++-----
 drivers/gpio/gpio-mvebu.c        | 15 ++++++++++++++-
 drivers/gpio/gpio-pcie-idio-24.c |  2 +-
 drivers/gpio/gpio-regmap.c       |  2 +-
 drivers/gpio/gpio-rockchip.c     | 12 ++++++++----
 drivers/gpio/gpiolib-acpi-core.c |  9 +++++++--
 drivers/gpio/gpiolib.c           |  5 +++--
 drivers/gpio/gpiolib.h           |  2 ++
 11 files changed, 53 insertions(+), 35 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
