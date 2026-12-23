Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5119F606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aS/vEFL4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=FiQ8xyr/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=U3Rp+gah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0j30swlOp4jau7vTMtz1ZeNQmtBrXD3pRgk51wt8o8c=; b=aS/vEFL4A1M3WlxuiKkWxRVApW
	u6Q8I0IkbXDQJwHhAaiVl4o4xD75EKByN2P3aZLeIdLbI4BAbUvmnIlQlrRzCHaHKeVTRSsVHWN2k
	EcD2QO4wCuIFWCul5d05L9mby+CddZLjbqc38W1q2bc1h2HiXcGAKibDdiPOLXZL1YHuoJJt5I6gd
	IhlGqJJeSzPCI8gfpjThFSRwwXXE6zIkvvkXa59n071XxYr2kv9xoA4a+Q66z2o6TJphDD3uJOcnV
	Vk5wvM0NP32TkHQaJY1yU/II4Cg88o4HvIANbYJNgtnsAL/dUAcnWg2Z/AqERRUgB1xTfnv8emMYK
	TvQkly1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdh-0000000DKMv-3zxJ;
	Wed, 23 Dec 2026 12:40:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcX-0000000DIXD-4BTa;
	Wed, 23 Dec 2026 12:39:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=HtjvtKwhqhpBLshjOHXnwPRgZJW2KVdmC/ir02ktai0=; b=FiQ8xyr/SAFWRzXL8zWZrQDUcG
	ioRy1O1F+ETFIqdSEmkA3e1kw/Cebj4AftVuHTKXMmoCTl3ToCVswkb1DL9D/n+2TaeGv7b+TqoQr
	BocHbolFFmeax7dgNTqi7dmf88DpwtJGNEHsUyDDjoyqBQc0fRXa3KoLzSFn+vsI5fMvU7pW6xxuU
	E2/SOrrOopKSDAWOp6CdnW5OhzlA/TvtwRJ/ybwFUrU0GpeObKo+AQGejKPBnLedytbn2mLbVW1WR
	4+KEWbEjyO2rHkcEpfJB20vHIRY1o6bB/Qa36MfAR6mNfEle2l2ajKcWUYuoD6T2c9UkSaxRQkbCT
	U4y6nFLg==;
Received: from bali.collaboradmins.com ([148.251.105.195])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcM-0000000CDbF-299u;
	Wed, 23 Dec 2026 12:39:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029527;
	bh=KUJCOXLcxQzwkfGgLhWznkWqvOvk07GV7vjlzMY2EVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=U3Rp+gahuzwD/8JmZlqDnZTe0AFP0NHLYPlXuvETa513fNyUFZbAhTV78jB/Jzqgb
	 foFoTRHHvaATV/QQYysu1siGVmRb3esTXRW30zPItloOg/hGdHyG1Rwm8IIplxv+X2
	 HB4fHo3H0XwzY9ljh/O7Qe5VKUJeJaVZdbmLTNXu/ul2dBhnx27iphMQlF0w0RsPC6
	 DdMr3oLupG3wy7vg+dDDrb2vumNEYwaWAhgAOK4iRNekK+4Nw2cyy/lb12rKS+ldNX
	 2jYtTpJIsgZ76Lia3QmVtVjwpLt0tX8yO+D6Zz5DXexWl7RUWNgTMnaIy9onWJB5my
	 yXIKxn6aDbWPA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3D19117E1540;
	Wed, 23 Dec 2026 13:38:47 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:35 +0200
Subject: [PATCH 07/27] drm/connector: hdmi: Add custom hook to filter FRL
 rates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261223-hdmi21-frl-v1-7-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_123854_926415_0773A5DD 
X-CRM114-Status: GOOD (  21.87  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Similarly to .tmds_char_rate_valid(), add an optional .frl_rate_valid()
hook to struct drm_connector_hdmi_funcs, allowing drivers to apply
additional constraints on top of the FRL rate range jointly supported by
the source and the sink for a given mode, e.g. when a bridge or encoder
only supports a subset of those rates due to hardware limitations.

The hook may also provide a preferred rate, instead of always defaulting
to the maximum one.  The core ignores the preference if it doesn't match
a valid FRL configuration, otherwise it gets clamped to the offered
range.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 35 ++++++++++++++++++-------
 include/drm/drm_connector.h                     | 29 ++++++++++++++++++++
 2 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 19b174fd4b5a..1074e1147ede 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -559,6 +559,7 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	const struct drm_display_info *info = &connector->display_info;
 	const struct drm_connector_hdmi *hdmi = &connector->hdmi;
 	const struct drm_connector_hdmi_funcs *funcs = hdmi->funcs;
+	enum drm_mode_status status;
 	int ret;
 
 	if (clock > HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ ||
@@ -566,7 +567,8 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	    (info->max_tmds_clock && clock > info->max_tmds_clock * 1000)) {
 		unsigned int src_gbps = hdmi->max_frl_rate_per_lane * hdmi->max_frl_lanes;
 		unsigned int sink_gbps = info->hdmi.max_frl_rate_per_lane * info->hdmi.max_lanes;
-		unsigned int min_frl_gbps, max_frl_gbps;
+		unsigned int min_frl_gbps, max_frl_gbps, pref_frl_gbps = 0;
+		u8 rate_per_lane, lanes;
 
 		if (!drm_connector_hdmi_frl_supported(connector) ||
 		    !hdmi_is_valid_frl_config(info->hdmi.max_frl_rate_per_lane,
@@ -578,21 +580,36 @@ hdmi_clock_valid(const struct drm_connector *connector,
 		if (ret)
 			return MODE_CLOCK_HIGH;
 
+		if (funcs && funcs->frl_rate_valid) {
+			status = funcs->frl_rate_valid(connector, mode, min_frl_gbps,
+						       max_frl_gbps, &pref_frl_gbps);
+			if (status != MODE_OK)
+				return status;
+		}
+
+		if (!frl_gbps_out)
+			return MODE_OK;
+
+		if (pref_frl_gbps &&
+		    hdmi_frl_config_from_bandwidth(pref_frl_gbps, &rate_per_lane, &lanes))
+			pref_frl_gbps = 0;
+
 		/*
-		 * Use the highest FRL bandwidth allowed by both source and sink,
-		 * as the minimum one above is only an estimate that doesn't
-		 * account for the FRL link layer overhead beyond the 16b/18b
-		 * encoding.
+		 * Unless the driver has a preference, use the highest FRL
+		 * bandwidth allowed by both source and sink, as the minimum one
+		 * above is only an estimate that doesn't account for the FRL
+		 * link layer overhead beyond the 16b/18b encoding. A preferred
+		 * rate is clamped to the offered range, as anything below
+		 * cannot carry the mode, while anything above exceeds the
+		 * source or sink capabilities.
 		 */
-		if (frl_gbps_out)
-			*frl_gbps_out = max_frl_gbps;
+		*frl_gbps_out = clamp(min_not_zero(pref_frl_gbps, max_frl_gbps),
+				      min_frl_gbps, max_frl_gbps);
 
 		return MODE_OK;
 	}
 
 	if (funcs && funcs->tmds_char_rate_valid) {
-		enum drm_mode_status status;
-
 		status = funcs->tmds_char_rate_valid(connector, mode, clock);
 		if (status != MODE_OK)
 			return status;
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index c9f0dda2fdb2..1b83f3c87989 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -1582,6 +1582,35 @@ struct drm_connector_hdmi_funcs {
 				const struct drm_display_mode *mode,
 				unsigned long long tmds_rate);
 
+	/**
+	 * @frl_rate_valid:
+	 *
+	 * This callback is invoked at mode validation and atomic_check time
+	 * to let the driver apply additional constraints on top of the FRL
+	 * rate range already deemed valid for @mode by the source and the
+	 * sink.
+	 *
+	 * @min_frl_gbps and @max_frl_gbps give the inclusive range of
+	 * supported FRL rates, in Gbps.  The driver may optionally write a
+	 * preferred rate into @pref_frl_gbps, which is 0 on entry; if left
+	 * untouched, the core defaults to @max_frl_gbps.  A preferred rate not
+	 * matching a valid FRL configuration (rate per lane x lane count) is
+	 * ignored, otherwise it gets clamped by the core to the offered range.
+	 *
+	 * The @frl_rate_valid callback is optional.
+	 *
+	 * Returns:
+	 *
+	 * Either &drm_mode_status.MODE_OK or one of the failure reasons
+	 * in &enum drm_mode_status.
+	 */
+	enum drm_mode_status
+	(*frl_rate_valid)(const struct drm_connector *connector,
+			  const struct drm_display_mode *mode,
+			  unsigned int min_frl_gbps,
+			  unsigned int max_frl_gbps,
+			  unsigned int *pref_frl_gbps);
+
 	/**
 	 * @read_edid:
 	 *

-- 
2.56.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
