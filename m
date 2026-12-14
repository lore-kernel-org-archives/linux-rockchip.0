Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FF2606A6A2
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 21:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GDocmao/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E29lbRJA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qDeLfQyQxo3NhyX5YxMPJVSfkY6GzWvd76XP7tQlS+o=; b=GDocmao/bOLwzL5pFZzJ0XkGF4
	a8C00bNnLkZCdFxju66r2Igq2cydk1t7DjnizhkPqIRJCP1uFK6gbwRV+8CLTYURbRXNYivPY4E5d
	fG7JN1N095d2610xAUtel6Z+6S2R/HbhhHE+KCwcnA3mmuDdf8IltAKbY+SS58lsnjwMSvammURRC
	4+q1iUtz6QhGyw+3JucuUsRVlVNKixmWaRFR1skC2mnMPOscRCKVopq235pr69tKh4/+v0xP5JlOY
	Ce/iQmX/WIyIJcu1i6aOLCmWlpdmd/IqLl7K1fyxOlfbnqGxo0sRGaiqp/lWC1MqauJk7ICyAqnxd
	lVAJWZhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDGB-00000008wM7-0dUc;
	Mon, 14 Dec 2026 21:07:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDG4-00000008wHo-176j;
	Mon, 14 Dec 2026 21:06:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6BFD404E3;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797282415;
	b=0tlqUz/RHeNuqEhy/oe0sIshE72UQsqo7+yxJC0X45ouCBEptckznwbs2mqvyz6sCH8t
	 Sw0Pu/TcjHJfYX/s+6UXWIusTVi1aM374gZQOz6dbHvtXTgWs+PQ5fE2DR+Eiio7BD4WE
	 O878ge3tKeB9S6vzAbEmsCTs29QPL6RnvN6pTfHc+zZ/GwCDqFVlJ3+mK7MzW4z0jHkcK
	 EZmAZIikrlD4jBrZljm+E4l0hO9dtFhm1Nb/Gx6oXNsX20hEeJhJ/jXymwqdduwbTOKOn
	 UxQ1yZoO+c53f37fUtNpysvypRsQiWBh+1UQDiR77Jr7daEuz1ZyqUv63gnYsFml73w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797282415;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DWYs8CIulDToWwafBCe5NOQCjLRGhKN1iGrr96NVHrM=;
	b=cL9LHOu9Bg3RYb8TBsM3higKaWVdNBjKEOVQ4dVFraWq5D06AuWDpt5LFJRB+SwhOCun
	 NPBG7Ezg0+kB+RlfvKIDTvy+kaD8Lr4uIHAjNfDu3YhoaQmGcTkGZeYIgqJaSCIKo3/Qz
	 x31xUYqDb4Hicwci9v/C5+HHduU6+GeOU08q+h8rxmklCNO1SLoBF17mzo0O2p8TyGEiB
	 99WZnlxv45DrQ02TzXyBFHA0sXBl9LQsTVBypWhdBKg2VkZe0PAAHKXeallHKig28jMti
	 PWsoxQKVs9Tosz2R2Q55IvAb+YPqAGSSORU/axZppWQsNjlPavdQuodPXOULryOQzlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0747B1F00936;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282415;
	bh=DWYs8CIulDToWwafBCe5NOQCjLRGhKN1iGrr96NVHrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E29lbRJAlUqNO2TXWkiM932HsLW3+GzoBlp6osUdJZPWuyZtwBPAhln+WxghlNFrn
	 ikxfpgBGtibSw+BQzihWZ9OyYsfwkOaVUga/gRqNdTp8HJ6FEI9Y1k5s4tChHWu8Az
	 7N9Idk1UOD1/X05W5mRWVdtJjW2Lu3oEg8Zf8lOIQSHqgVBOUYoTGfJPGFUlOJPSJJ
	 hF84g8VlaDK3qO4ScTrGeldk6W5RECXOW6V7c/Q2EAlCsU5aDZ8kgC9xB0AI+uWPR8
	 cGGnLNuYRT2XxygHqYr87iSsm/MyZT85+XaQnk77ES6CGtkqtiXVHGbSuAjRdTi8t9
	 gVQEUcxJu4CHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A56753D2C;
	Mon, 14 Dec 2026 21:06:54 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 14 Dec 2026 21:06:47 +0000
Subject: [PATCH net-next v12 1/5] net: phy: move irq_suspended and
 irq_rerun out of the bitfield
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-b4-phylib-mac-pm-irq-v3-v12-1-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2848; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=uUzcnxjBRWY/tKjNwqnnIyTnVrKLMp14pueNkB6++U8=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkKUdl+0eH/HM/ZC1R4mfJyvr9bnVLifrZ2hd6kmpv+v
 N5SPk87SlkYxLgYZMUUWSYc0riVseTqX38P8wcwc1iZQIYwcHEKwEQyzzH80wuxklv0PPu93bNb
 Dyabc9j6G7rVSGhJmgeUrj5sqc4zi+GvaPXa7K5DVvwXZjZddJp5Wm9V/akKr4oJKeIzFvv0btn
 JBQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

irq_suspended and irq_rerun share a word with link, autoneg_complete
and interrupts. phy_interrupt() sets irq_rerun without phydev->lock,
while other paths write the word under the lock or without it, so one
read-modify-write can undo another. A lost irq_rerun leaves the PHY
interrupt disabled after resume.

Locking every writer of the word, MAC drivers included, is a wide
audit. Make both flags bools.

Found by code inspection, not reproduced. Tested with the series on
Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Tested-by: Haoning Cheng <Haoning.CHENG@cn.bosch.com>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        | 2 +-
 drivers/net/phy/phy_device.c | 6 +++---
 include/linux/phy.h          | 7 +++++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 079c53516f42..4c415766f7ba 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1437,7 +1437,7 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 				pm_wakeup_dev_event(parent, 0, true);
 		}
 
-		phydev->irq_rerun = 1;
+		phydev->irq_rerun = true;
 		disable_irq_nosync(irq);
 		return IRQ_HANDLED;
 	}
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 4730105b15f1..df9ec9a2dc31 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -344,7 +344,7 @@ static int mdio_bus_phy_suspend(struct device *dev)
 	 * has resumed. Wait for concurrent interrupt handler to complete.
 	 */
 	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = 1;
+		phydev->irq_suspended = true;
 		synchronize_irq(phydev->irq);
 	}
 
@@ -394,14 +394,14 @@ static int mdio_bus_phy_resume(struct device *dev)
 		return ret;
 no_resume:
 	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = 0;
+		phydev->irq_suspended = false;
 		synchronize_irq(phydev->irq);
 
 		/* Rerun interrupts which were postponed by phy_interrupt()
 		 * because they occurred during the system sleep transition.
 		 */
 		if (phydev->irq_rerun) {
-			phydev->irq_rerun = 0;
+			phydev->irq_rerun = false;
 			enable_irq(phydev->irq);
 			irq_wake_thread(phydev->irq, phydev);
 		}
diff --git a/include/linux/phy.h b/include/linux/phy.h
index f1b1ad1dd82f..37196eba7173 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -727,8 +727,11 @@ struct phy_device {
 
 	/* Interrupts are enabled */
 	unsigned interrupts:1;
-	unsigned irq_suspended:1;
-	unsigned irq_rerun:1;
+	/* Not bitfields: a bitfield store rewrites the whole word and can undo
+	 * a concurrent store to another of its bits
+	 */
+	bool irq_suspended;
+	bool irq_rerun;
 
 	unsigned default_timestamp:1;
 

-- 
2.53.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
