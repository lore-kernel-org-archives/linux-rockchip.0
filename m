Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A8E606A6A2
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 07:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJdkDaa8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=WXnIfRiV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JjFybusEX0Ya+I7dDCHEM+SO4acjWz1PFyvnD2WDyR0=; b=BJdkDaa8imZAKQt0TZ4c+mMbcL
	v7Ezx/Eq5g5kvDOvpRy7rxNcd9Vzj8C2d2FYxkfVww+myeJvOavl4gHmQPVQEviWRogsaX9mIuVqz
	ow1P6rrlVzobCXdaNhpd+UFfVfsFLFk3AFvfjD1vTOHUAKw3peJNQzJ+5LAzP7+cC8qAc3EwTGngL
	oDxSmu5tSGFWF3tFhW5PO+GeXaFoJmE7hMAbnaPs3aCo/lvPdwCARATKzAlu5iAWEVC0wZikreHUL
	jDSXg2bb34Vzc6zrHMQzL/vW8SXo1IZt1jTw4r5UtQg8HZoD+DuI1VODWSzp6MdrAfg8qnYXLU0Rf
	upP9novQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Mj-00000001mYg-3keN;
	Mon, 28 Dec 2026 07:41:57 +0000
Received: from mail-m16023653141.xmail.ntesmail.com ([160.236.53.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Me-00000001mUm-34Lg;
	Mon, 28 Dec 2026 07:41:54 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7271929a7;
	Mon, 28 Dec 2026 15:41:42 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 0/2] Fix Naneng Combphy L1SS configuration for RK3562 and RK3588
Date: Mon, 28 Dec 2026 15:41:30 +0800
Message-Id: <20261228074132.2629015-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2bb9916ce03a4kunmbfde17f235fe62
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGkpIVkoeSRofTkoYGE5IT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=WXnIfRiVYdAK9rZKLpN9OfpWW0slSSByc0w/9NAWO3+TT82p0eLCLbHWXrfnoTncxy1kuRXXOxSpi2FnhxC9XTmZFt7jq/qBzZhWVWa+5M5aSmZxhBkmjnMB/XjhDKuRx/qtXSbF4lepwjxca4WB0Bt1F2W1VlcKcFyVgxHGnJ4=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=QPOIqAwTnu21SO4UogMbf7Lbl2GV1U/x2WCJq7gboeg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_234153_031101_3B9DF8DA 
X-CRM114-Status: UNSURE (   5.20  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Fix the PCIe L1SS configuration of the Rockchip Naneng combo PHY on
RK3562 and RK3588 by setting BIT(7) gate_tx_pck_sel and clearing BIT(5)
Bypass idle detection in PHY register 0x74, while preserving reserved
BIT(6) and bits [4:0], so the PHY can detect link idle and enter
L1.1/L1.2.

RK3562 previously only set BIT(7), leaving BIT(5) set and preventing
L1.1/L1.2 entry. RK3588 did not configure the register at all.



Shawn Lin (2):
  phy: rockchip: naneng-combphy: Configure RK3588 gate_tx_pck_sel for
    L1SS
  phy: rockchip: naneng-combphy: Fix rk3562 L1SS gate_tx_pck_sel setting

 .../phy/rockchip/phy-rockchip-naneng-combphy.c    | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
