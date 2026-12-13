Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BA5606A327
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 16:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPQAl35O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hflk9G6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QEJkXd5qnhYApvCEphE3ByHAhM024H5C+u6mZMJAy8s=; b=yPQAl35OT0YBxdTAGq35+1x7Qb
	k3DTn5AGqOiHU4pziV3dvKEedDLNNAhmoMmkcf4kZdrlgM5hCgXuZ4ILb3e9K16F/4LtSd80gN11a
	6Jie1RNu+znw+F3oK+oq3q5SGFzjVZiApAGVEcpqIj2ZpoLq/BYbWyOr0xJTtsjZWBiCROa4/7Vy+
	bRqDYyFv/3IxF5Ir7WihJ9v7L0l3JvZ5flI3ykzNy9lTplvgNFP7sWK0Ejv82q2KFVsZLe+Zlm2Kg
	kNhO8lc6Q2GH/eMthpdInK8Ctr72sScS2FoqWkJIqNM8gdaJNRHb4CRgmx/1hOYp3Q0SgaQQwb4oC
	7SJT3Igg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmds-00000005KMb-1aje;
	Sun, 13 Dec 2026 16:41:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmdq-00000005KMK-3N6u;
	Sun, 13 Dec 2026 16:41:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45D9740F16;
	Sun, 13 Dec 2026 16:41:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A47A1F00936;
	Sun, 13 Dec 2026 16:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180102;
	bh=mTmNb33MZXzYGskwlPWTr2V//g+uHosgcNKmCLEXz7w=;
	h=From:To:Cc:Subject:Date;
	b=hflk9G6K2zFfaY2T0/kFN2AHL2uba4g8ygx0z/NDw6J8uacWw5pD9lHsrhvlN9KUc
	 uPJzXJugVgzaztONYAY0bPALvkG57aUgrJ2xLapghuiZN5AXdaOGYebLagXp0Kovg4
	 nR4hXQSGG8S3z46/XHC9Bfba0zwCP2ioS5VLHP1JJAuWUTuSPA/gH/UQRtwbRTwisf
	 tViF8yQC4c57Za5lvdRunn68YQ9GD7BEbN4qCwbkLh/ySdybYtgOCsnUT9nFCUSqgt
	 RhsHjuxkU7s97lVIIy4TQN8u3tMpXxgylTlwjuJSWsD47rB7A3lFEwUCiRn3uRRPyA
	 rKM/YsX4lUzNQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	"Software, Inc" <source@mvista.com>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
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
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Sun, 13 Dec 2026 16:40:27 +0000
Message-ID: <20261213164134.3360665-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
bank-count validation in davinci, gpio_device refcounting in
gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.

v2 => v3:
 - Rebase onto latest linux-next
 - Fold Reviewed-by tags from Linus Walleij on rockchip (patch 4),
   mlxbf2 (patch 6), and mpsse (patch 8)
 - gpiolib (patch 5): extract the five fastpath checks into a shared
   gpio_array_fastpath_valid() helper used by both get and set array
   paths, as suggested by Bartosz Golaszewski

v1 => v2:
 - Rebase onto latest linux-next
 - Address v1 review feedback across mvebu, gpiolib-acpi, and mpc8xxx

Cc: "Software, Inc" <source@mvista.com>
Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Breathitt Gray <vilhelm.gray@gmail.com>
Cc: Grygorii Strashko <grygorii.strashko@ti.com>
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
Cc: Michael Walle <michael@walle.cc>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Song Hui <hui.song_1@nxp.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: William Breathitt Gray <wbg@kernel.org>

Lee Jones (9):
  gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
    davinci_gpio_probe()
  gpiolib: acpi: Hold gpio_device reference in
    acpi_dev_gpio_irq_wake_get_by()
  gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind
  gpio: rockchip: Unregister gpiochip on pin-range lookup errors
  gpiolib: Avoid undersized array bitmap in set fastpath
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: mpc8xxx: Drop stale remove callback and mask IRQs before
    free_irq()
  gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
  gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

 drivers/gpio/gpio-davinci.c      |   6 +-
 drivers/gpio/gpio-mlxbf2.c       |  14 ++--
 drivers/gpio/gpio-mpc8xxx.c      |  54 ++++++++++------
 drivers/gpio/gpio-mpsse.c        |  12 ++--
 drivers/gpio/gpio-mvebu.c        | 108 ++++++++++++++++++++-----------
 drivers/gpio/gpio-pcie-idio-24.c |   2 +-
 drivers/gpio/gpio-rockchip.c     |  12 ++--
 drivers/gpio/gpiolib-acpi-core.c |  15 +++--
 drivers/gpio/gpiolib.c           |  48 ++++++++------
 drivers/gpio/gpiolib.h           |   2 +
 10 files changed, 174 insertions(+), 99 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
