Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BA4606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 19:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dd0A6bLq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1hNrs3b+r1jwfvz28BFE5vnvetkkHdoJqz0VvUreGfQ=; b=dd0A6bLq/goeYwUDgUG/nHpzoL
	+pAU3kS3vQ/Qicnjem8uxjr2RYKjsYRioNXf3OZaRsBiuPmY6rDZmHKSP48eTxjU3STRU2GzpEBrc
	AuUl+Rn3Ch3Ul+aNggEi/47WwEl8o4cGiNOSTemxo061gsJxiTbH5gjVaF2R9cry839riqhZ4hCsV
	waY1jISqJWDtsjNvVWA6r2TyVRbFRIa+8N6srJNrMY5xmEtl97Ni4xkr3CYpsSqkQJKiEVEZkWo0+
	654ZdiPWkDe/7gp5kQ2HB3sagjpglAWcDSquTAc5rzev3T3bzPDZDa8pBgQMNJvJAYFjgsQ6zBxzK
	1GvaKL7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjVB-0000000GMpW-15r8;
	Thu, 10 Dec 2026 19:08:25 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjV8-0000000GMoE-3cql
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 19:08:24 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbhtm-000000006Ac-2lSF;
	Thu, 10 Dec 2026 19:07:58 +0000
Date: Thu, 10 Dec 2026 19:07:55 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when
 off
Message-ID: <179692929240.1375443.1580997866861419125@makrotopia.org>
References: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
 <sashiko-outbox-258570@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-258570@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_110822_899811_B057C748 
X-CRM114-Status: GOOD (  16.58  )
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
Cc: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Detlev Casanova <detlev.casanova@collabora.com>, Robert Foss <rfoss@kernel.org>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, Sugar Zhang <sugar.zhang@rock-chips.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, Frank Zhang <rmxpzlb@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Damon Ding <damon.ding@rock-chips.com>, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:16:37AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this unlocked check on hdmi->tmds_char_rate race with PHY power-off
> in dw_hdmi_qp_bridge_atomic_disable() or PHY power-on in
> dw_hdmi_qp_bridge_atomic_enable()?

Yes. The test only narrows the window. atomic_disable() clears
tmds_char_rate and calls phy.ops->disable() without taking any lock the
ALSA path holds, so a PCM close running at the same time can pass the
test and still reach PKTSCHED_PKT_EN after the PHY is off. The existing
tests in dw_hdmi_qp_audio_enable(), dw_hdmi_qp_audio_prepare() and
dw_hdmi_qp_audio_disable() have the same gap, and atomic_enable()
publishes tmds_char_rate before phy.ops->init().

> Publishing hdmi->tmds_char_rate only after a successful
> hdmi->phy.ops->init() and serializing it with PHY power transitions under
> a lock ordered consistently with connector->hdmi.infoframes.lock would
> close both windows.

Frank Zhang's v8 [1] does that. It writes tmds_char_rate under
hdmi->mutex after phy.ops->init() and clears it under the same mutex
before phy.ops->disable(), and every audio and audio infoframe callback
tests it with hdmi->mutex held around its register accesses. The
infoframe paths take connector->hdmi.infoframes.lock first and
hdmi->mutex inside it, and atomic_enable() releases hdmi->mutex before
drm_atomic_helper_connector_hdmi_update_infoframes(), so the order is
the same everywhere.

Its dw_hdmi_qp_bridge_clear_audio_infoframe() contains the early return
this patch adds, under the lock. v8 was posted two days before this
patch and I missed it. Please consider this patch withdrawn in favour of
Frank's.

> [Severity: Medium]
> Does returning early here leave stale audio packet enable bits in
> PKTSCHED_PKT_EN active after the next DPMS wake?

As far as the code goes, yes, provided PKTSCHED_PKT_EN keeps its value
while the HDPTX PHY is off. I have not checked that on hardware. After a
PCM close during DPMS off, the clear callback returns early and
dw_hdmi_qp_audio_disable_regs() is skipped as well, so on wake the ACR,
AUDS and AUDI enables are still set while no stream is open. v8 returns
early in the same place and behaves the same way.

The next prepare goes through dw_hdmi_qp_bridge_write_audio_infoframe(),
which clears and rewrites the infoframe and the enables, so the stale
state lasts until audio is opened again. Which state is intended after a
close is not clear from the driver either: the comment in
dw_hdmi_qp_audio_disable_regs() says ACR, AUDI and AUDS stay on after a
close for sink compatibility, while the clear callback switches them off
on every close with the display on.

Frank, Cristian: which of the two do you consider correct? If it is
"off", clearing the three bits in atomic_disable() before
phy.ops->disable() would make the DPMS case match, and it could go on
top of v8.

[1] https://lore.kernel.org/all/20261207102634.179537-1-rmxpzlb@gmail.com/

Daniel

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
