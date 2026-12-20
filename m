Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E64606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 03:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBdfddGu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrssw22q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PQgEYzQSvyoRlVvTIP3R2XcHnELoaej7lgftbyxt3r0=; b=iBdfddGuT0cyWjc8lm8qZXmypw
	FDDgEHb3gsuZI356ziAdGWT3ThLe8tXTuJVvh+K2wa+jy3FjKE6pMl8jg7PisfjQ1y52gVBrwwVZM
	L3H23tK2ncsFO+qKW6ZnhSY5V6mHA0USzmQIbKLGSlcUpi2L1+/AXB1gbgc+2XD7QzlQSuSTWhh4i
	wm3Or8vnuEpKymlkPqle7NoyI+AZevL2yxEHAhkVB6WSMjPbdkyPCbJVeh5bSw2GNydsJFoco90iy
	bdUcpVKA8aIVeNsvTUH583d1D1/GlbFWhBbzLDzayRMFYZn2hTq8imoJ157wB7maFB7EgZciPrhbT
	E4AP/FnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7sq-00000005fbm-3l8X;
	Sun, 20 Dec 2026 03:46:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7so-00000005fb7-1E83;
	Sun, 20 Dec 2026 03:46:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EEB344128;
	Sun, 20 Dec 2026 03:46:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738409;
	b=OqjLD1c6ilkSvhGQLpZcvPA5uUC3ocnOQDYxEQp3k3iA5w+2N3T1mZ4TU1oOmu1Ow8Om
	 Bj4YrnACCdOMKPO/mMk+h9cD85GMuuU2OaRAcdgw9s87oKloGdpP3tQurMxihn/rDTNHR
	 xczX145Ye8mb0kBD/gQghy/UbTjlqBat9bJm7jtGqDICmk338DCkJmdE6CAggEQrQzoIx
	 +D7+dUTJZ+EbO8H9nquS7jYUIBCfoETK8h2Hwsj17XKAIFluiTu4A2GUXUJ8NYREz8dc6
	 AHYKZxZqaeqQLTmVpcxjMa77MhK3/+k8jAE1Dkkv+HGT2Rqgk/JWecNnKsCUYD6ltyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ktwahvcGdbatRMh2fGkog6nDjA+QJBwwVLUNMedfJrc=;
	b=pJdnHwmYcqDloRGiM+5fS2wi7YsqQOJYVPDe4zIHQep8+G0NFV9tUyRo/EG6ifzxsGUJ
	 p2QGlOhXtBMd4DQM7CO9rvhya6N3sns/kabde9nvwezzbBE7aPb0JdBNIoSL6XyUYkpAG
	 q4/2yCK+SjeM9sv47TVybKXw2u8OqoUDXABd/fHLKMHyEinMMXVp6PM/eAOjJqtRhif7j
	 KkE5VaOP/tg0QzSoOmpA0CFaW747mytLvYffVEIqe9I+h8Dxl61UT6KilJLnEX/1vul4h
	 i9k1jLwxzX3VXOYpG9xHuUhuPg3tZDPwTGrcTEPpjRxwOWwlYjuTw2UjUiNYBhF2HEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA0031F000DA;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738409;
	bh=ktwahvcGdbatRMh2fGkog6nDjA+QJBwwVLUNMedfJrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nrssw22qO3S6gnTMb+pHyTPZ+3kN7eSoHlc2XtNxLgDSav80xxvCZA/Q3R3vtFKS4
	 JptCPaXwT5VlhNhpRe3iTR5HLQApO769XkFCTqoIGjJZf69xaDSPoemMD1buuG44sp
	 CyhFNTinixiAN5drlY7X6CC+QbWqf6KV8I0VOXxMI6vRrQxOQHllkNQJSL7qlf8ATr
	 BqTE59SOCrHE8pWU7KsazXHctbeI5QcrvRNG8PhXmMRWHXIlunXiurC8KrqfBgij08
	 QvhAUgW816PzNru2yLpLLTdZGWZzCdx73s7JUJO0ntKwwaaoNoJoZ40NWbDfgr8fCf
	 UELdU/OHlA1hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4293F55AF2;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 03:45:10 +0000
Subject: [PATCH v2 1/2] pinctrl: rockchip: Add GPIO version ID to bank data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261220-add-board-ok3572-c-gpio-2-v2-1-7a10394f32d8@qq.com>
References: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
In-Reply-To: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797738406; l=1120;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=V+Y3cPdgiR995LxNYutm9x9v5Muu7OEbnFmoPzv2Yms=;
 b=oGKbONECRod2pnLnGmxr3133TueuK1mWguRQVKuom9SxNbpnvOnyylZ06gtb3M74bMaAsfQW/
 pP+A/AVOvsBD48Ptq6dEU3YnGVtlv7vpgzzV3JMDRnVfcHzDdRKv5vO
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: 1579567540@qq.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

GPIO revisions that share a register layout can use different
debounce clock rates. Keep the version ID separate from gpio_type.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pinctrl/pinctrl-rockchip.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.h b/drivers/pinctrl/pinctrl-rockchip.h
index 950097699643..13abfd338c7b 100644
--- a/drivers/pinctrl/pinctrl-rockchip.h
+++ b/drivers/pinctrl/pinctrl-rockchip.h
@@ -317,6 +317,7 @@ struct rockchip_drv {
  * @gpio_chip: gpiolib chip
  * @grange: gpio range
  * @slock: spinlock for the gpio bank
+ * @version_id: raw GPIO hardware version ID
  * @toggle_edge_mode: bit mask to toggle (falling/rising) edge mode
  * @recalced_mask: bit mask to indicate a need to recalulate the mask
  * @route_mask: bits describing the routing pins of per bank
@@ -348,6 +349,7 @@ struct rockchip_pin_bank {
 	raw_spinlock_t			slock;
 	const struct rockchip_gpio_regs	*gpio_regs;
 	u32				gpio_type;
+	u32				version_id;
 	u32				toggle_edge_mode;
 	u32				recalced_mask;
 	u32				route_mask;

-- 
2.53.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
