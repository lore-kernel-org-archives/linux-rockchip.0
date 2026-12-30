Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D470606A690
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 23:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2SKCnkZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H2coGr4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xXlwLEWipj/JtXbPnVJQvwgwIheZRoVZ5jxjMOxHWPQ=; b=W2SKCnkZ0VYplzNt1bbI9hxA0u
	9LiLmVJDXmigYnytBCsUsZIDXUy2Vjp1LGFSrDgqQ+xOnmFm1y183kXWcA1VGDD7hfJqqX2SQJQnz
	BcJHzuqIpaT4WFJfg0+I87nCBx50a+rNWeeDaCQGP1HP5cpsQ6BtFznthdU/ZZ/QLKQpCVpZ6Vhz+
	9cIA3dkO7H55G8DM7+RsixuJQf+WR/ma3PyDTElHJNiP4u8KN0zFAep9MlNpDxOW7jBrum5wCA2Vr
	oEDUT8PaQxDhlfR49aQd9dPOhBDgYgyvbTsLutZHzT+QE5QnEhe831N0wDauOcpTj7zQ0lytsFJIj
	8Ivocj0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj38H-00000006dWp-2YvR;
	Wed, 30 Dec 2026 23:31:01 +0000
Received: from smtpcmd01-g.aruba.it ([62.149.158.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj38D-00000006dUb-1SvA
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 23:31:00 +0000
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id j389xsGhfLOpzj389xLoTJ; Thu, 31 Dec 2026 00:30:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798673453; bh=rQ8tyw9Iq8XOlRYhat3CBQZtTN/dsu3wx0+c8mW1WhI=;
	h=From:To:Subject:Date:MIME-Version;
	b=H2coGr4Wb7vbtqFjJ0nEWOtAwffsizPZFoqHlcPFtcI2VBW1L3HHRZ1cREDMq2wkz
	 I6AJmEcndKqdMaxIr0XFDGh+eHHFrJ7lwO/PyoK5basPUcfbynQTOw7V4cHqSd3z6X
	 RqZHrQP365FLh2QGRy26G+ljr+df95WPj1XowYNNFCFxlTlr3XdUxxSgr0FchduJ6M
	 KvRi5AzVe7wmPBvWz7SgCZttvny2rEdkluP0hK/+zGkEaaiidnsLSvnmuwN9wbwx9u
	 BcMF2XxH2nrMNHRQKxXGowgXDjtTKDw9GRMRIKplqON7PGnJXVa9yJyePxV/FeLot2
	 ptVC1UFquaKiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH 0/2] clk: rockchip: px30: limit the input rate of the fractional dividers
Date: Thu, 31 Dec 2026 00:30:50 +0100
Message-ID: <20261230233053.3819208-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMJGzRZMjxBHEk8Ndin83pJ7FuE0PK0AtSiq4Tqu7W3QzJRbB3URFD9dol4Pmy3XTOMCZUqZidgWF75L2UA0Jmo+REGMzfTGuLhQ70Fv/g4kEAn9QyZR
 mibI7+bSgdJFPruWX33MW+j+8LwbITWX1HNtVX7MeCvzwRT/ZqztD/4Ihu3zeuk+4BIcSvKnqpHMt6vE+Ic0sXU++wbC8Y0vLx4fx0E6RTumtbX0/3Kuv9xj
 2PqTWEBMA5ahg4KFiJfOdCl5GeZh/ucmTigoXKnQNQyd+sJmiU4tOAFppAH0v3At2A+o9GXxV+y3gZPYW+r2uTcZc1SrRQYLq9UPeCCc84pxce6uJznTBrEL
 l1o1MMPMeZ3Zuta2zMgNiVd0DIdZvtzIkBJaVSqd/Vyzdd2MxhL6SAKVXdNu1GObPeyDADhIdBbY8cYIGYgGPfgzUdFlTnVMMRO+DspweuiWqbB3zTMcUges
 RhyAY9lb/AWcDhUO5qigzAzQGNiapvzaZYeeEeTd5uJh46J4V9XRthkWrMnHSmWmRhId3zSsTDer3fmqejtEsbFejOgdGV986MDmek9QFmuh28z38ePHdvJm
 QmlFg7e4jKB4wlxoc4X3uPdq/HUcRjolC09H5vUxE7reeKzZf5d1wuaH9ky+LwVIbvO237ueMavelLgaHtxsq28H
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_153057_900806_707B52D5 
X-CRM114-Status: UNSURE (   8.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PX30 fractional dividers do not work with 1200 MHz at their input, which
breaks some UART rates. This lets the Rockchip clock driver limit that rate
and sets the limit for the PX30.

Rockchip and Jagan Teki sent patches for this in 2019 and 2020, which were
not merged. Patch 1 is a rework of those:
https://lore.kernel.org/r/20201014022812.6733-2-zhangqing@rock-chips.com
https://lore.kernel.org/r/20201028114259.219698-1-jagan@amarulasolutions.com

I did all the tests on a PX30 Mini EVB.

Bluetooth, BCM43430A1 on uart1:
- Problem: at 921600, 1000000, 1500000 and 2000000 baud the controller did
  not answer after the speed change, at 460800 baud the firmware download
  failed. 115200 and 3000000 baud worked.
- Cause: at the failing speeds the uart clock came from the fractional
  divider with 1200 MHz at its input. At 1500000 baud the same 24 MHz worked
  when made from 48 MHz. 3000000 baud does not use the fractional divider.
- Fix: with the input limited to 600 MHz all the speeds work, 20 runs out of
  20 in different orders, 13 of them with 600 MHz at the input.

Audio, RK809 codec on I2S1:
- I2S1 has the same kind of divider, so it gets the same limit. I did not
  see a failure there without the patches. With them, playback runs at 44.1
  and 48 kHz with 600 MHz at the input of the divider.

The board ran Linux 7.3.10 with these patches. On rockchip/for-next they are
only build tested. The other UARTs, I2S0, I2S2 and PDM get the same limit
but are not tested.

Finley Xiao (1):
  clk: rockchip: allow to limit the input rate of fractional dividers

Giulio Benetti (1):
  clk: rockchip: px30: limit the input rate of the fractional dividers

 drivers/clk/rockchip/clk-px30.c | 45 +++++++++++++++++----------------
 drivers/clk/rockchip/clk.c      | 25 +++++++++++++++---
 drivers/clk/rockchip/clk.h      | 21 +++++++++++++++
 3 files changed, 65 insertions(+), 26 deletions(-)

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
