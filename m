Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9945D606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 07:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nUf3xBAC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=FkJ19YC5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T0XrWZ4Ap3r+VlfFABSnpPouTfeUoaJIPwi3Rjonj08=; b=nUf3xBAC8yTppMbYxfYkR36ket
	y0d2cW/hsuIqkG0DE6ibd1UvGsDtrTBymeVYUcceSICAfRrD5RebaA1yosxfoMJcQNtKWXf/lYTm+
	NcQcoaYiljUnJDbJ6jnGq/D4Ev/IWCs3ZYtBhQhH0E6IcAkrOb0aeAGq5KVczPbWjpw8OLH/DitcY
	n6B3Czy2LsVciQO/zufjuAknYOgN41EeY877D5a/OivC7O2KNIh0hWQS7d4BiC3gVNcdRpZKjG9HE
	JPU5x3rCtuoWqQexqL0+l4IaXSx425ig+qCHpNpOG9jOKLYAX8QUHKCIe3/hjlCIo2wRVcds1OQiG
	PGvU1HBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCTY-0000000B9HM-1zRx;
	Wed, 09 Dec 2026 07:52:32 +0000
Received: from carlos8.mail.rambler.ru ([81.19.78.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCTT-0000000B9F9-3LCj
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 07:52:31 +0000
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos8.mail.rambler.ru (Postfix) with ESMTPA id A90C331C9966;
	Wed,  9 Dec 2026 10:52:20 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796802740; bh=+cP6oT0+RfTYX1i0cn9yeKqReZmNEoJxk4gsMJSJSQk=;
	h=From:To:Cc:Subject:Date;
	b=FkJ19YC5wpVEky3WqRPz1nS/8hpOAgbYhp4yZzjErZlA41ePEJ5ltWyU5ExODvBHs
	 KTDNcJB3Bp7CUT7FYVRoLdYrZswMQneMeKLc5ie7MsIty951pZUKR8YtYJtqS3KCxz
	 OHj3k3L/1gLJ2NTMpaFAElM47eI1VQv0RQzQVM3Q=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 0/2] media: rockchip: rkcif: fix MIPI stream stop deadlock and RAW8 16-bit width
Date: Wed,  9 Dec 2026 10:52:08 +0300
Message-ID: <20261209075211.77450-1-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam: yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_235229_440934_FF294A16 
X-CRM114-Status: UNSURE (   6.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This short series fixes two issues found when capturing packed YUV422
(UYVY) video over MIPI CSI-2 on RK3568 (using dw-mipi-csi2rx and an
ADV7280-M decoder):

1. Remove an unused v4l2_subdev_lock_and_get_active_state() call in
   rkcif_mipi_stop_streaming(). Since rkcif_mipi_stop_streaming() is
   invoked directly from the hard IRQ handler rkcif_mipi_isr(), taking
   a mutex there causes a deadlock on stream stop.

2. Scale the capture crop width in RKCIF_MIPI_CTRL1 by (depth / 8) for
   RKCIF_MIPI_TYPE_RAW8 formats. Packed YUV422 formats use RAW8 mode
   where VICAP counts line width in bytes rather than pixels, which
   previously truncated the right half of every captured line.

Tested on an RK3568 board at 720x576p50 (UYVY).

Alex A. Mihaylov (2):
  media: rockchip: rkcif: remove unused subdev state lock in
    rkcif_mipi_stop_streaming()
  media: rockchip: rkcif: fix capture width for 16-bit RAW8 MIPI formats

 .../media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

--
2.56.1

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
