Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4602A606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nhW3PEo9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Um8YKznF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/HpcyXOiwvDBULQIY79aFKmAXABMlfMyNcH+seDhck4=; b=nhW3PEo9c6aDoKaghpd86p60jm
	wAvw5nqEA24SpCOYAUORS8tEk2SuxYMP1/iotjp9wf3xKnYj8c/v+MEpik0mVjW3rCdZdu3NhQ/wb
	tn8Rdf6hW14bUn8ghtEZGrvu9Tj2S7QE3DkjcPGKarw7AydFTcJrxYifTjmfTDtcxKIujinLKRrfw
	isPuSWw1NfZNkM5WVN9+GpRWmJuIN6eoEdJ19q/MTYHn009qsFBrU8AnyKaKx6tP+swPLli0fCa8X
	BmZ0isw71wwAi9Feam4aML7PC01n9+7mRHEZDGdFV1QDmjuCXZ3SFRsqJ0eV12I7+3JyQOvgU9DoV
	AhM14uPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmh-0000000H8Sx-2TtL;
	Sat, 26 Dec 2026 08:05:49 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlu-0000000H8K0-1MMR
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 08:05:00 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so36549065e9.2
        for <linux-rockchip@lists.infradead.org>; Sat, 26 Dec 2026 00:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272296; x=1798877096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=Um8YKznF8hmjvmO2A+ztz6rSf8gz5lXrljvY7bGj57/v8fG+fhLURRZFfmG4QTTSr8
         elqGwMAnIgOQh0ojbuQwOf1xyAFPAesDFqdQA7aX9ZCjnA65Mvc924vdfts4RszqCKtw
         isWsYjbXRa1lxZYnwRVO/TUNHB5heRj+n8aU/tY1QNGAiUCzSBbNEy8BH5IwRBi2ZmP5
         FDILJS1FyJ2/nnwDfTdCCOfp8jVzgBHGOd80Ub8r2vxX/J/EbaQZVGNChIKaJgmxhtTs
         o2J4ZF1CvmE7YdJ46qjzTVNwrLFoA7sfaO6saVygagwmkoNpCyliQQfzhMrg9Wh8wu1Y
         6YPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272296; x=1798877096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=KKTmZiCo1bziLDHIA3LAqZK8vtHZ8DDPhCi3IBv9bKRLKf9aCKMPiHq25lsxvMV3g2
         5r6Wr8lQbGIutVTz3eCuDI6IaF+VY6qvAQ8YcLamWPGfyVf+wamOM0gnRaiPWQtk0v5l
         EsGlLw0Npxqi0bab/e4KNmjnxc+JaYnsV2FdAOnSc5DGMBo9JdVWsH3t/+jmeRc7CNCn
         OmpJNkJ3Lc6HTG7ueIuDeF2o3B5yQqIYLC0vaaGc4+mYldO/raAYRvoMwonBsdi3ZLZu
         KlGYClEgeNCpQdIgyHmzKP0CR4RIRoak0wErLC94V97P+bdrql1L0UyyP8ERSOmEaNzM
         Lx3w==
X-Forwarded-Encrypted: i=1; AL+hErHdlYVXG3A9MIQYDKR9BlAqXTShdIbTNJx6c/3/l9V6W1oqM5mqN0mhdLLSV9KbNdVlX38iGne1X3ugSWjWzw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH+pTHtJnktTdFHAa/KyHWOTv/u+Olv9l9IwfZlOMC07VJcRWII
	UZXSjWNwkUXKFy/7VgQuGnB15bikeChIlCSAUFrDn6y0M/wL4X6aErg=
X-Gm-Gg: AZFdTZeKkADeJLpXx1XykUYNaVrFE4acJX1LhOSKcXoDf1DfDPCJq2VV+DG1zIwM3dv
	GfAz9WqVUVQHPjKswsH91KT9kN6h9L1i1OVRns1QekIIbgYj2jedDoWEL5H2dcKzLDbZx3aIZHG
	RDZKMrx7ENZpkqHLhKkFDdZHej/79gecavorBKY3xrOYjDfBENT3O9eHSqGwf1hskrdvg9Z97vT
	UzA54aZlVCLhyz8BGxuUIqhgBF11ksFVK/JxzZPa4lVj5XmOdJXfJDf53FZy7bj5T87S++skNzz
	PiIiDYi+SEaVUx70wjvh/WFhCyfd2IhiiDYU3rereGBmYlwb3VjX4j/NBYG893ZRrvcQJ+IiiKR
	Us+cJKaesGNg5TPpnw3vdsJF4JN0eQIsBMZSFaHMdyNwh+6RSPGjNKC+m3PtEbElVrzuUwx6fN2
	aDkHedvdn+E5feyP2xOufC5pSkz+sBwM/f3Ho2KPXO0JcIP6GRLDm1C156+QPi+2CPkcOzCX9Qd
	ZVAm91gMMQz2XjKERAvJ/UTTUH/jFmYJ6HL1FL+1NdTnMXTz7ycOJNmzaBSoxzfdaRLCauDI8+r
	Dwz2vZvF4dVFnd9EfA1ky6lg4taWcLL1dg9TamQMAvjFteRPFCokcB3mgwpTraIkfbVAmtuXk5q
	n5tBpFm6oxMGIeKcGIYhvIA8IK6OBVg==
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr230080135e9.1.1798272296392;
        Sat, 26 Dec 2026 00:04:56 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm537674155e9.3.2026.12.26.00.04.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:55 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1 FRL mode validation
Date: Sat, 26 Dec 2026 09:04:43 +0100
Message-ID: <20261226080445.59967-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000458_396865_44273185 
X-CRM114-Status: UNSURE (   9.69  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
> +					      &conn_state->hdmi.frl_rate_per_lane,
> +					      &conn_state->hdmi.frl_lanes);

These two can change while the mode, the bpc and the format stay the
same, for example when a new EDID moves a mode from TMDS to FRL.
drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
is no modeset and the link keeps its old setup. sashiko reported this as
well [1][2].

I carry this on top of your branch. Feel free to fold it in:

@@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
 	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
 	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
-	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
+	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
+	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
+	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {

This comes from reading the code. I run with the change, but I haven't
tested that EDID switch by itself.

I worked on this with the help of an LLM (Claude).

[1] https://lore.kernel.org/all/sashiko-outbox-286157@kernel.org/
[2] https://lore.kernel.org/all/sashiko-outbox-286165@kernel.org/

Regards,
Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
