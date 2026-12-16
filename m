Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23B4606A68D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fo+YSUOs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/rPwsCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=om4lzFk41jABaZ0jU0njg6sMtbNaXgXBPi6w737AFCg=; b=Fo+YSUOsuwkQCgK+vM0FNV9RmM
	K85GJW4AC8KF97OW/Vf8jpvb/2MHfvh195w9PRbkx6FIwaE0KssEJxbghdJbg9PF1Mo0FGYG2svJS
	Jiae7nEFL99Areich7CcFG3j/LKyxgcNyIWNFFaNNyPWuwxE18WeyJ1xdxtyFqZMCAbGW3issY9wX
	M08gh/BLDeHgbz4RmMvOV08F9EtZI63ta/Id5aqegx6i1AJABliPRxYtkQUlpAxgcm0lPvN1loOq+
	gTvs++AmFhDlKQ3Yl4GzjgOpXg8qfgzp6RY7E2qspNUDVk/19VcaEuv4uOkCjg/tI1ah77QtMF6C8
	ctYFJy/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvKe-0000000F3Na-3bb0;
	Wed, 16 Dec 2026 20:10:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvKe-0000000F3NA-0XeM;
	Wed, 16 Dec 2026 20:10:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9026D4049A;
	Wed, 16 Dec 2026 20:10:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6210A1F0156A;
	Wed, 16 Dec 2026 20:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451835;
	bh=bq5bGs7XkAFA1uITLM44PbQ58U+Figj0mGNfB6Xgq/0=;
	h=From:To:Cc:Subject:Date;
	b=d/rPwsCjDbOxpLF+GMmUZvKUvYWD5iGpyxP0kDPv+HbMF2CnQtacPTK5btHhdiel6
	 zLpeGUXJhHwWH46GAz/pq0P3rhXFFQUdxAh9IQyafRuVzcjTNpYDzbqoER+RF1MP3P
	 MDRJt8cr9YhyCoA6x6kKEaNdYLgzvlvwnH5dmQ0JW0LiUN7op5jjKlB0kMU6ST4DjH
	 zbk16Ks4Su73GcTRG1R5QAgYTqu+np2SN5G6fC/OM3g+NfvcnGLJrZ98aiiWSWXtaS
	 zoCUU9QHmh16T78Nnfcga1jhjPf6TSQyUlW9V8tO4YHb+2ZIL/Yp3MOLsHoDSAfsGD
	 JGD0fScHSUasg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Song Hui <hui.song_1@nxp.com>
Subject: [PATCH v4 0/2] gpio: Fix remaining mlxbf2 and mpc8xxx bugs
Date: Wed, 16 Dec 2026 20:10:18 +0000
Message-ID: <20261216201030.3124056-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This two-patch v4 follow-up covers the remaining two patches from the
earlier nine-patch GPIO series (v3 patches 6 and 7) after six were
queued by Bartosz Golaszewski.  The mvebu patch (v3 patch 3) has been
dropped because neither driver-local chained-IRQ detachment (genirq
chained_irq_exit() race) nor suppress_bind_attrs (bypassed when a
fw_devlink supplier such as mvebu-icu-subset is unbound) can fix it
cleanly inside gpio-mvebu alone.

v3 => v4:
 - Rebase onto latest linux-next, drop the six already-queued patches,
   and drop mvebu (v3 patch 3)
 - mlxbf2 (patch 1): unchanged; fold Asmaa Mnebhi's Reviewed-by
   alongside Linus Walleij's (Sashiko's YU_ARM_GPIO_LOCK note is a
   pre-existing issue from bc0ae0e737f5 outside this NULL-deref fix)
 - mpc8xxx (patch 2): add a GPIO_IER readback before unlocking in
   mpc8xxx_irq_mask_all() to flush posted MMIO writes

v2 => v3:
 - Rebase onto latest linux-next
 - Fold Reviewed-by tags from Linus Walleij on rockchip, mlxbf2, and mpsse
 - gpiolib: extract the five fastpath checks into a shared
   gpio_array_fastpath_valid() helper per Bartosz Golaszewski

v1 => v2:
 - Rebase onto next-20261207
 - Drop gpio-regmap patch (duplicate of Michael Walle's earlier submission)
 - Rework gpiolib-acpi, mvebu, and mpc8xxx (add devm teardown action to
   set irq_teardown, mask GPIO_IMR, and guard mpc8xxx_irq_unmask()
   before free_irq())
 - Collect Acked-by tag from William Breathitt Gray

Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Laurentiu Tudor <Laurentiu.Tudor@nxp.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Song Hui <hui.song_1@nxp.com>

Lee Jones (2):
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: mpc8xxx: Drop stale remove callback and mask IRQs before
    free_irq()

 drivers/gpio/gpio-mlxbf2.c  | 14 ++++------
 drivers/gpio/gpio-mpc8xxx.c | 56 ++++++++++++++++++++++++-------------
 2 files changed, 41 insertions(+), 29 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
