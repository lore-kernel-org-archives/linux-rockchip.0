Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6C3606A338
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 11:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h4opvGbA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:To:From
	:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tX326nSkCsK1vMoOrI/0MA/2v9LEh5KnTTqJxiyjwuo=; b=h4opvGbAXYFb7gfGMhyRHFnnBs
	8IrO2EKghFP6XUWYJSK8dsOcmrOwWLVynMN3LE0eKay8x55IaFWBVY02EYJ9nhx0W6URpesPE3hQw
	NDzHp19xrM5jk8p/kVnW08uOafKgnl9jPAL7hcASq2P3oUyjBaODnyg8xqYEi6kVrX5Gl9o9yhyuh
	hAovhqpDn4ymUNmW95Pp7CRZMGfF7ZLvebosf+flzsPsNqO6cUje6fUYBdHxm3GlX/2NpyRPUvw/V
	eXqYkF+N+zAUzDGjTTE+lAgyeGc39CABCNR1oftHfnA4he1ydIjFBRKSZtyvQg6HXScq75SccGoRz
	iQ8fuN5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFSw-0000000BjAp-30OJ;
	Wed, 09 Dec 2026 11:04:06 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFSt-0000000Bj9p-2tYK
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 11:04:05 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbDrc-000000000MG-22ok;
	Wed, 09 Dec 2026 11:03:44 +0000
Date: Wed, 9 Dec 2026 11:03:41 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Sandy Huang <hjc@rock-chips.com>,
	Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when off
Message-ID: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_030404_044917_B3D13890 
X-CRM114-Status: GOOD (  12.11  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Closing the HDMI PCM after the bridge has been disabled, which PipeWire
does once the sink idles after DPMS off, reaches
dw_hdmi_qp_bridge_clear_audio_infoframe() through
drm_atomic_helper_connector_hdmi_clear_audio_infoframe(). With the PHY
powered off by atomic_disable, its access to PKTSCHED_PKT_EN takes a
synchronous external abort on RK3588 and the closing task dies with
interrupts disabled.

Return early from the clear callback while tmds_char_rate is zero, the
condition the other audio callbacks already test. The helper still
drops the stored audio infoframe, so the next atomic_enable starts
without it.

Fixes: fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for dw-hdmi-qp")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
The abort was captured over netconsole on a Radxa ROCK 5B running
OpenWrt's 6.18 kernel, where dw_hdmi_qp_audio_disable() and the clear
callback are the same as in drm-misc-fixes.

Tested on the same board with the equivalent change on OpenWrt's
6.18.64: with the display in DPMS off, PipeWire held the HDMI PCM open
while every prepare failed with -ENODEV, and closing it by stopping
PipeWire went through dw_hdmi_qp_audio_disable() without an abort on
the console or netconsole. The display came back on wake.

The analysis of the netconsole capture and this patch were drafted
with an LLM coding assistant. I personally review every line of code
before submission, and test manually on the hardware, then add my SoB.
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index b268c93760877..d6d08c09df03d 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -693,6 +693,9 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
 {
 	struct dw_hdmi_qp *hdmi = bridge->driver_private;
 
+	if (!hdmi->tmds_char_rate)
+		return 0;
+
 	dw_hdmi_qp_mod(hdmi, 0,
 		       PKTSCHED_ACR_TX_EN |
 		       PKTSCHED_AUDS_TX_EN |

base-commit: 502ea48d0d8fa5dd0c31dc449efb3d82deef8efe
-- 
2.56.1

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
