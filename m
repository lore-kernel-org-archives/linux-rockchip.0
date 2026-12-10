Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD98606A327
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 22:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2kVmx1RB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BnuXP1kE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kXdd0ckqxjFjSPsNf3FxHfsp9U/08Bo9wc+i602Zwmo=; b=2kVmx1RBRBZtD4qKFAP/FtHMPc
	jdKfaMIjhUj6YgtazhIx7H9IKkaTMCu5tOcEUVPy/QjWJlN9SRpM4o6/MKvUIXCQ1AIFKyWbfcAUP
	JRSj8ZqHYHKUjAm/NKrgGu+V6VqswX1idCeTvRaKt4N5gFj1w7G2J/wrQDjIBsnd5OtjkwA9Rbw3L
	cHEsYz8WwSly4uDauhjANSi8Ueq0gCdrmATL9xF1icb0WHQkfKKowqI+hQbMNY5oacwnzre9Gdbky
	zDQocHfmOz2MtShd5evKARuz1ivkuF1ZibvHfprsdk9aNFJSDe/jaPXcN1tro7fJFjNkp/Fb70qUm
	jQNI/WPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmsl-0000000Gnrt-3qBZ;
	Thu, 10 Dec 2026 22:44:59 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmsi-0000000GnrY-3w2z
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 22:44:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796942694;
	bh=pWNkb8pkHtBWzgcCqQ7/377l1muy4tviumHAFylw4AI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BnuXP1kEjX+ms/JG0+Npf3ST0onjHzBeqXEEt28cDU/2Q2E1RG8b1vYZWLjOlA70M
	 zM5fgNZk1qFF7bI7RHPtJBE5cLmFUe4MgcDAj+ZcziBJteUjoJbRPt5Ls9DG9YJXhq
	 QW9ga3QsMiEwZJiM6FixOIa8PS0hnPBCI4PmSoMdwggipcYR7nO2Yi7wh/Iz8uIK0C
	 8avgT4A7zPyclqnNarDDqd80aweHQNLftxdGKU9Q9Yl3gbnySk3ozHHlTl4ESU6bUo
	 tVTQ6UjUXuSHkY0AmB8A5Iqp0ax40BPOvCpB0Kz6h3kGuFWDaOKRb5+gq32EcDyTBc
	 PdfL2uXRNtf0w==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D72AE17E03FF;
	Thu, 10 Dec 2026 23:44:53 +0100 (CET)
Message-ID: <5cd21fa4-fac1-4d36-97c4-19b6f64daeae@collabora.com>
Date: Fri, 11 Dec 2026 00:44:53 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when
 off
To: Daniel Golle <daniel@makrotopia.org>, sashiko-bot@kernel.org
Cc: Frank Zhang <rmxpzlb@gmail.com>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
 <sashiko-outbox-258570@kernel.org>
 <179692929240.1375443.1580997866861419125@makrotopia.org>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <179692929240.1375443.1580997866861419125@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_144457_164293_755B98BA 
X-CRM114-Status: GOOD (  23.70  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:07 PM, Daniel Golle wrote:
> On Wed, Dec 09, 2026 at 11:16:37AM +0000, sashiko-bot@kernel.org wrote:
>> [Severity: High]
>> Can this unlocked check on hdmi->tmds_char_rate race with PHY power-off
>> in dw_hdmi_qp_bridge_atomic_disable() or PHY power-on in
>> dw_hdmi_qp_bridge_atomic_enable()?
> 
> Yes. The test only narrows the window. atomic_disable() clears
> tmds_char_rate and calls phy.ops->disable() without taking any lock the
> ALSA path holds, so a PCM close running at the same time can pass the
> test and still reach PKTSCHED_PKT_EN after the PHY is off. The existing
> tests in dw_hdmi_qp_audio_enable(), dw_hdmi_qp_audio_prepare() and
> dw_hdmi_qp_audio_disable() have the same gap, and atomic_enable()
> publishes tmds_char_rate before phy.ops->init().
> 
>> Publishing hdmi->tmds_char_rate only after a successful
>> hdmi->phy.ops->init() and serializing it with PHY power transitions under
>> a lock ordered consistently with connector->hdmi.infoframes.lock would
>> close both windows.
> 
> Frank Zhang's v8 [1] does that. It writes tmds_char_rate under
> hdmi->mutex after phy.ops->init() and clears it under the same mutex
> before phy.ops->disable(), and every audio and audio infoframe callback
> tests it with hdmi->mutex held around its register accesses. The
> infoframe paths take connector->hdmi.infoframes.lock first and
> hdmi->mutex inside it, and atomic_enable() releases hdmi->mutex before
> drm_atomic_helper_connector_hdmi_update_infoframes(), so the order is
> the same everywhere.
> 
> Its dw_hdmi_qp_bridge_clear_audio_infoframe() contains the early return
> this patch adds, under the lock. v8 was posted two days before this
> patch and I missed it. Please consider this patch withdrawn in favour of
> Frank's.
> 
>> [Severity: Medium]
>> Does returning early here leave stale audio packet enable bits in
>> PKTSCHED_PKT_EN active after the next DPMS wake?
> 
> As far as the code goes, yes, provided PKTSCHED_PKT_EN keeps its value
> while the HDPTX PHY is off. I have not checked that on hardware. After a
> PCM close during DPMS off, the clear callback returns early and
> dw_hdmi_qp_audio_disable_regs() is skipped as well, so on wake the ACR,
> AUDS and AUDI enables are still set while no stream is open. v8 returns
> early in the same place and behaves the same way.
> 
> The next prepare goes through dw_hdmi_qp_bridge_write_audio_infoframe(),
> which clears and rewrites the infoframe and the enables, so the stale
> state lasts until audio is opened again. Which state is intended after a
> close is not clear from the driver either: the comment in
> dw_hdmi_qp_audio_disable_regs() says ACR, AUDI and AUDS stay on after a
> close for sink compatibility, while the clear callback switches them off
> on every close with the display on.
> 
> Frank, Cristian: which of the two do you consider correct? If it is
> "off", clearing the three bits in atomic_disable() before
> phy.ops->disable() would make the DPMS case match, and it could go on
> top of v8.

I think that's an inconsistency that should be handled separately, i.e. decide
based on some extensive testing and/or additional research whether the clear
hook should keep ACR/AUDS/AUDI enabled, as the comment says, or whether the
comment should go.

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
