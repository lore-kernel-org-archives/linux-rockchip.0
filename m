Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33800606A33D
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TH70Nyqb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qYFnWUiS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cboLwPvJhuel/ZdMuIX3HwFwb12jawdzj2n0kHhoiRQ=; b=TH70Nyqb9ur6hVorvSpn5a1IP/
	f451iy4Ams88hDVF1PGih1tC42PnNNIF2gFpM4sE2p9gAHCcx2DCQYoBbX1PskbGoVeKwBucOZ+e0
	kFXYo+Bw1VSwtt5Ym8SFuqiv7NkhQ8CVY75CQv4ps6sU2ZPQ8cKPO2LQPNwZGkZeEVKW59xzXnQgq
	c9Kp0Y3C4HUvJ761oPwpUoOuFR2Rq40v+C3HtVJuye5XMSbrHCz+EiXRFQGPOkB2mKsHioiGcNNUw
	8XtkyITtC+u7KpQuznJxm9tY6TMlG5xbqsBECDtBM3neQHcRlczXs/+3K1Lgy7jJDbM9fkeIwzK1Z
	0AJP4Smw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2fh-0000000B3zw-1awD;
	Tue, 22 Dec 2026 16:25:05 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2fc-0000000B3xN-3CVk
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 16:25:03 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so589712f8f.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 08:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797956698; x=1798561498; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YJm8Kcg1CUPeaGaEEClEOyYHbmevs6pTbx0qWwFtMS0=;
        b=qYFnWUiSHZqilAGm4h8Qi3z1eTqYCa9AY72haLpx0Pq6MMUfvFpQqJR9odFdSQeZww
         ywShM4t0I0xWALj+JO3ZV4UFyQ7Io7h9ymbeypW+IGM5nAoCeTwyjssX2nE2oaVJMuzn
         QYcZuVrMwYCNR2iJmSSy3PZ5vV64QBKCxOgHUWjCZkVSPCTjtzTdrqWJlvKLkIZA59Nz
         nzpEPyNqFYS5mEtWtvuS88DS/v+pBKXR9oiv4wbFXpLgYFJG31LZC/AiSoENzn4qqL86
         fhJgXsP6JNDzHdKoeyqiqvYBRhgrMgXT0WTqBc2Ql8Xc5aJfBpJopJP2FDqTH12jy6t5
         UfCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956699; x=1798561499;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YJm8Kcg1CUPeaGaEEClEOyYHbmevs6pTbx0qWwFtMS0=;
        b=jq9clnAVEW3fRvmFfNO7qfb4Y0z/UxtvVAvuSS+r6Mpt0TGb4rzO02ZdaeNpd4Lc/7
         qwwCEpPFqebcK0sifchDDN0caE7tobCt26gHruhkF0uEzBFUCusCr5whQLDYg5VAopQm
         KKJoc+bcsE9K9AA2A0igkalxiF4xrbXsJEoAhLjuLwSQeNyHQIZ3UFsYLYWX45yLrTFl
         T+zmL8nrmpxscH+STM7+qO2Et0YmU9y9AhtsOX9sBVmVEEi3Juj9O2M2n9Gq4KzK73dk
         M5nV5CBHAhUPwK3rri0W0rlWJvSrMnWyszLJUaTw+uUdZ4wnCgkAql30xcP/x4JJb2j1
         7ncA==
X-Forwarded-Encrypted: i=1; AL+hErG6cVEmuh9hIjpSwsEGSZ13J8KUXhnlj6VRnbsX2RD0MKWy8l9Nn+SZbyRNNYsNd97aJmCgicCYAYsGfxnUeQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGYwO4RmcWMPmekPeX5lV9HfdCl63ozfM2+vXuOx4Q7cqm1ZSgL
	ypAHMbCWKyWJR05eKPQJMhOuJwrGb406w0AbTlgl9mJ4TqzmRZOPbkHWIOfv/EYRvEo=
X-Gm-Gg: AZFdTZfRkP53iLSvjAyUCyVFTKXkPZQaux4hkP+iRbUlk1r107hmW3BIA9TEsK7d1VL
	EM09pj8xT8FwZWKPnawyNgrIHrwyKuCNrmxPowIjR2Ws4MiSyKKIu8ScoV/pXWAtUNnHAhvoFlw
	SQhLV1VgAmNtCPpAZMSOvX3v/for2WNr6Fzq2QzJ1k++ltaOpqsZg2t+J+Nn+GLMq/mrw5yxdK6
	SG44E53zMbZ1Go067R0YI+fznOzd615bscDT5E3RLZw0GCfA05FKGe6lmc4EI9xTRdf3uZmf7uA
	oIepZCvU3Nwudja7VOv8noftvcfeL0ZmqF22wjZ9HFyd52A7HLN6A1z6WfBgzAGQzXh7BWmR8tw
	Ah2mVOcmpRyOPV3JI4OqLsUl6T9ZZe0Vf6gLj49V9cRZPieYgSuxgho3D4MQdgc1pU8duXFBdD8
	mWKKt2bTTISSfsEBaq5eMXc/o3tvqD6zTJMPKlv1hMaI7J1CxIKkbXvhwGlgw3Ktx6l0BDszsvu
	CJhIM1kUj9l/lp/ICGRjXCPA/QS27NCWSVDPZY1T6HF6DCM6tOO3kuoNKEpIECNmGFJc9SdypUd
	DMU2OLOAXyfKaE7QNmx8N9nQ+jTk34cyOmhCWJWYfpjtMbhEAZL9px1QDqrUAAH0Bc0e4NR4rWP
	bwY6I0Ojc6fqrW6zNLOGMKnFFAuJ1
X-Received: by 2002:a05:6000:2281:b0:4ef:129f:c10b with SMTP id ffacd0b85a97d-4effe7bd206mr4547759f8f.39.1797956698552;
        Tue, 22 Dec 2026 08:24:58 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae. [83.110.133.2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm25355415f8f.23.2026.12.22.08.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:58 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 22 Dec 2026 20:24:48 +0400
Subject: [PATCH] drm/bridge: dw-hdmi-qp: Restrict register reads to
 readable registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-dw-hdmi-qp-readable-v1-1-4dd8e015201d@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQ6DMAxA0asgr2uJmBIhroK6CIkpRowJQyXE3
 ZvS5Vv8f0JgLxygTE7wvEuQaYxQjwRsa8Y3o7hooJS0IiJ0B7ZuEFxm9GycqXtG9cyVtbpIc51
 BLGfPjXzua/X6O2x1x3b9reC6vgHj7Ip3AAAA
X-Change-ID: 20261222-dw-hdmi-qp-readable-1451cc680563
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Algea Cao <algea.cao@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8129; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ekekYyUX9yXQw0BmiYhf6wrsdqc+5nQ5CBaTPXNpKmI=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrLQlZ8+aBf9wpfbWc2Sppn3c8+rOx4saqv04W1hr/7
 cTv8u3g7pjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqt05k+CvwqzbzseDHj18z7xZvnq9mEubvJmarpyCvUpSs8Fg/ZQcjw8T3y5+
 8uPeY53GdwOlGziOh/+sc1DvDEn5wF85QOR/+lh0A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_082500_902224_BC8E8B61 
X-CRM114-Status: GOOD (  12.99  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dumping the regmap through debugfs faults on the read of offset 0x10,
the first gap in the register map. RK3576 takes an asynchronous SError
and panics. RK3588 takes a synchronous external abort that kills the
reader with the regmap lock held, which wedges the system soon after.
Reads of unimplemented offsets and of write-only registers, such as
GLOBAL_SWRESET_REQUEST or the interrupt clear and force registers, end
in an external abort, and the regmap allows them all.

Describe the readable registers in an rd_table: the register map of the
RK3576 TRM without its write-only registers, plus the CMU and CVTEM
packet registers that TRM leaves out, plus the eARC RX registers of the
RK3588 TRM that answer. RK3588 carries the same controller release and
configuration (identical CONFIG_REG and RTL timestamp), and its TRM
gives the shared registers the same field attributes. Every register in
the table reads back on both SoCs. Apart from TMDS_FIFO_CONFIG0, the
table matches the register list the Rockchip BSP driver dumps. Every
register the driver reads, or updates through regmap_update_bits(), is
in the table.

Of eARC RX, the CMDC registers, DMAC_PHY_CONTROL and the interrupt
vector and group 0 answer. The other DMAC registers and the EARCRX_1
interrupt registers abort on RK3576 even with the eARC clock running,
so the table leaves them out.

Fixes: 5bd0d8e687bf ("drm/bridge: synopsys: Add DW HDMI QP TX Controller support library")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
The table lists every register that reads back on RK3576 (Flipper One,
HDMI output active), probed one offset at a time through /dev/mem:

- all registers of the RK3576 TRM that have a readable field, plus the
  CMU registers 0x00a0-0x00c4 and the CVTEM packet registers
  0x0d20-0x0ddc, which the header defines but the TRM leaves out
- the readable eARC RX registers of the RK3588 TRM: CMDC (0x1800-0x1820,
  0x182c, 0x1840-0x1940, 0x1960-0x1a60, 0x1b00), DMAC_PHY_CONTROL
  (0x1c00), interrupt vector and group 0 (0x4800, 0x4810-0x4814)
- aborting: unimplemented offsets (0x0010, 0x0144), write-only
  registers (0x0040, 0x00ec, 0x0148, 0x3018), eARC RX DMAC registers
  (0x1c08, 0x1d80) and EARCRX_1_INT_STATUS (0x4820)

The header also defines VIDEO_INTERFACE_CONFIG1, PKT_EMP_CONTROL0-2 and
AUDPKT_CHSTATUS_OVR9-14, which are in neither TRM and which the Rockchip
BSP register dump skips too; the table leaves them out. The BSP list
covers exactly the eARC RX registers found readable above.

Tested on RK3576 (Flipper One) and RK3588 (Radxa ROCK 5B), with the HDMI
output active. Without the patch, reading the debugfs registers file
panics RK3576 and oopses RK3588 at offset 0x10. With it, the file reads
all 504 registers on both, and EDID, CEC and 4K modes work as before.
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
index b268c9376087..3bbf26de5c56 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
@@ -1068,11 +1068,89 @@ static irqreturn_t dw_hdmi_qp_main_hardirq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+/*
+ * Reading an unimplemented offset or a write-only register raises an
+ * external abort.
+ */
+static const struct regmap_range dw_hdmi_qp_readable_ranges[] = {
+	regmap_reg_range(CORE_ID, CONFIG_REG),
+	regmap_reg_range(CORE_TIMESTAMP_HHMM, CORE_TIMESTAMP_YYYY),
+	regmap_reg_range(GLOBAL_SWDISABLE, RESET_MANAGER_CONFIG0),
+	regmap_reg_range(RESET_MANAGER_STATUS0, RESET_MANAGER_STATUS2),
+	regmap_reg_range(TIMER_BASE_CONFIG0, TIMER_BASE_STATUS0),
+	regmap_reg_range(CMU_CONFIG0, CMU_EARC_BPCLK_FREQ),
+	regmap_reg_range(I2CM_SM_SCL_CONFIG0, I2CM_CONFIG0),
+	regmap_reg_range(I2CM_STATUS0, I2CM_INTERFACE_RDDATA_12_15),
+	regmap_reg_range(SCDC_CONFIG0, SCDC_CONFIG0),
+	regmap_reg_range(SCDC_STATUS0, SCDC_STATUS0),
+	regmap_reg_range(FLT_CONFIG0, FLT_CONFIG2),
+	regmap_reg_range(MAINUNIT_STATUS0, MAINUNIT_STATUS0),
+	regmap_reg_range(VIDEO_INTERFACE_CONFIG0, VIDEO_INTERFACE_CONFIG0),
+	regmap_reg_range(VIDEO_INTERFACE_CONFIG2, VIDEO_INTERFACE_CONFIG2),
+	regmap_reg_range(VIDEO_INTERFACE_STATUS0, VIDEO_INTERFACE_STATUS0),
+	regmap_reg_range(VIDEO_PACKING_CONFIG0, AUDIO_INTERFACE_CONFIG1),
+	regmap_reg_range(AUDIO_INTERFACE_STATUS0, AUDIO_INTERFACE_STATUS0),
+	regmap_reg_range(FRAME_COMPOSER_CONFIG0, FRAME_COMPOSER_CONFIG9),
+	regmap_reg_range(FRAME_COMPOSER_CONTROL0, FRAME_COMPOSER_CONTROL0),
+	regmap_reg_range(VIDEO_MONITOR_CONFIG0, VIDEO_MONITOR_STATUS6),
+	regmap_reg_range(HDCP2LOGIC_CONFIG0, HDCP2LOGIC_ESM_GPIO_OUT),
+	regmap_reg_range(HDCP14_CONFIG0, HDCP14_CONFIG0),
+	regmap_reg_range(HDCP14_CONFIG2, HDCP14_CONFIG3),
+	regmap_reg_range(HDCP14_KEY_STATUS, HDCP14_STATUS1),
+	regmap_reg_range(SCRAMB_CONFIG0, SCRAMB_CONFIG0),
+	regmap_reg_range(LINK_CONFIG0, LINK_CONFIG0),
+	regmap_reg_range(TMDS_FIFO_CONFIG0, TMDS_FIFO_CONFIG0),
+	regmap_reg_range(FRL_RSFEC_CONFIG0, FRL_RSFEC_CONFIG0),
+	regmap_reg_range(FRL_RSFEC_STATUS0, FRL_RSFEC_STATUS0),
+	regmap_reg_range(FRL_PKTZ_CONFIG0, FRL_PKTZ_CONFIG0),
+	regmap_reg_range(FRL_PKTZ_STATUS1, FRL_PKTZ_STATUS1),
+	regmap_reg_range(PKTSCHED_CONFIG0, PKTSCHED_PKT_CONTROL0),
+	regmap_reg_range(PKTSCHED_PKT_STATUS0, PKTSCHED_PKT_STATUS1),
+	regmap_reg_range(PKT_NULL_CONTENTS0, PKT_GHDMI2_CONTENTS7),
+	regmap_reg_range(PKT_EMP_CONFIG0, PKT_EMP_CONFIG0),
+	regmap_reg_range(PKT_EMP_VTEM_CONTENTS0, PKT5_EMP_CVTEM_CONTENTS7),
+	regmap_reg_range(AUDPKT_CONTROL0, AUDPKT_CONTROL1),
+	regmap_reg_range(AUDPKT_ACR_CONTROL0, AUDPKT_ACR_CONTROL1),
+	regmap_reg_range(AUDPKT_ACR_STATUS0, AUDPKT_ACR_STATUS0),
+	regmap_reg_range(AUDPKT_CHSTATUS_OVR0, AUDPKT_CHSTATUS_OVR8),
+	regmap_reg_range(AUDPKT_USRDATA_OVR_MSG_GENERIC0, AUDPKT_VBIT_OVR0),
+	regmap_reg_range(CEC_STATUS, CEC_ADDR),
+	regmap_reg_range(CEC_TX_COUNT, CEC_TX_DATA15_12),
+	regmap_reg_range(CEC_RX_COUNT_STATUS, CEC_RX_DATA15_12),
+	regmap_reg_range(CEC_RXQUAL_BITTIME_CONFIG, CEC_TX_BITTIME_CONFIG),
+	regmap_reg_range(EARCRX_CMDC_CONFIG0, EARCRX_CMDC_XACT_INFO),
+	regmap_reg_range(EARCRX_CMDC_HEARTBEAT_STATUS, EARCRX_CMDC_HEARTBEAT_STATUS),
+	regmap_reg_range(EARCRX_CMDC_XACT_WR0, EARCRX_CMDC_XACT_WR64),
+	regmap_reg_range(EARCRX_CMDC_XACT_RD0, EARCRX_CMDC_XACT_RD64),
+	regmap_reg_range(EARCRX_CMDC_SYNC_CONFIG, EARCRX_CMDC_SYNC_CONFIG),
+	regmap_reg_range(EARCRX_DMAC_PHY_CONTROL, EARCRX_DMAC_PHY_CONTROL),
+	regmap_reg_range(MAIN_INTVEC_INDEX, MAIN_INTVEC_INDEX),
+	regmap_reg_range(MAINUNIT_0_INT_STATUS, MAINUNIT_0_INT_MASK_N),
+	regmap_reg_range(MAINUNIT_1_INT_STATUS, MAINUNIT_1_INT_MASK_N),
+	regmap_reg_range(AVP_INTVEC_INDEX, AVP_INTVEC_INDEX),
+	regmap_reg_range(AVP_0_INT_STATUS, AVP_0_INT_MASK_N),
+	regmap_reg_range(AVP_1_INT_STATUS, AVP_1_INT_MASK_N),
+	regmap_reg_range(AVP_2_INT_STATUS, AVP_2_INT_MASK_N),
+	regmap_reg_range(AVP_3_INT_STATUS, AVP_3_INT_MASK_N),
+	regmap_reg_range(AVP_4_INT_STATUS, AVP_4_INT_MASK_N),
+	regmap_reg_range(AVP_5_INT_STATUS, AVP_5_INT_MASK_N),
+	regmap_reg_range(AVP_6_INT_STATUS, AVP_6_INT_MASK_N),
+	regmap_reg_range(CEC_INT_STATUS, CEC_INT_MASK_N),
+	regmap_reg_range(EARCRX_INTVEC_INDEX, EARCRX_INTVEC_INDEX),
+	regmap_reg_range(EARCRX_0_INT_STATUS, EARCRX_0_INT_MASK_N),
+};
+
+static const struct regmap_access_table dw_hdmi_qp_readable_table = {
+	.yes_ranges	= dw_hdmi_qp_readable_ranges,
+	.n_yes_ranges	= ARRAY_SIZE(dw_hdmi_qp_readable_ranges),
+};
+
 static const struct regmap_config dw_hdmi_qp_regmap_config = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
 	.max_register	= EARCRX_1_INT_FORCE,
+	.rd_table	= &dw_hdmi_qp_readable_table,
 };
 
 static void dw_hdmi_qp_init_hw(struct dw_hdmi_qp *hdmi)

---
base-commit: 56077dbc85d0f998062d59b2ae44ca01bcfbe7d4
change-id: 20261222-dw-hdmi-qp-readable-1451cc680563

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
