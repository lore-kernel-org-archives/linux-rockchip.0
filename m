Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FF2606D8B7
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7FNP26a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BFBwAFpv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q+o6SXGuYUmCBjwtdIIVDA0hUIKun7FNkhPn5O+letQ=; b=d7FNP26aqJblKqTTwn9s3MfxHN
	mFGd+8NtNVzP1KvQ1ikbvzBtg2/wFBT+GMpavv6VDQ2uq9cKVOiaik1bqHg+U3i2mHi0QIoFGM6Ph
	wEa1VvpB+d8rCkTvc7YUjeGWEb1z2xrFglDM2t7EOaEJOJ+/vQqw+hN6aTl2hJL03IwSE+y8X1dC5
	TwgGIf3elqa6YwPcyU5m6fWIpK/0WzFnPkiCbqkUJLtcYRX243UiyTiLbEW7Ijvpsbg5vPd3n6MTm
	En86L6FT14rWMxvxEFZqbmsvExKa91wlKYLKJ+W/WSGX1GbS1T9AX+wptbOBQKxskkyE06Nv0PQ7m
	wcFl0l/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcU-0000000DITd-3tOf;
	Wed, 23 Dec 2026 12:39:02 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcF-0000000DIHT-13uF;
	Wed, 23 Dec 2026 12:38:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029525;
	bh=n4QLFKRLXBSlAPdgZyNZvHbEBSC8bJSgTkHaue7LiJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BFBwAFpv9IZ+2ZTxf4brv1k3tGHChcr68/G7+70bSOkUszj23DEhiSFtRAdu68RoP
	 GvlO1wCpwPHVWhp2QoI35/Q+b7+1YCrxVDTOzD353+yrzFTZiVJVqXk4znxA84LxDv
	 vBkClaQTdR9WUOWHBm0ytKHTRl1hoKnK1zxHfBNUKX6E6xqUmDmtFz2q7plG81kIvC
	 xRuybwEe6fyaPlsE8VcotMj9TzFi1Mv6IxHdMu5E0hu7uzQxudmyJkPsRxgPbLLBDw
	 1Le7u7jWGIux+dJHDkvdU/ic8Oe+vQ5EyuWz9ExnAfRA+T3Q/9rUEy+1wDQj2U0I8W
	 lQKPasanFFc8A==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0C42217E10BC;
	Wed, 23 Dec 2026 13:38:45 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:32 +0200
Subject: [PATCH 04/27] drm/display: scdc: Add missing HDMI 2.1 FRL register
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261223-hdmi21-frl-v1-4-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_043847_468397_B5BCFCBE 
X-CRM114-Status: UNSURE (   7.94  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SCDC register and bit-field definitions required to implement
the FRL link training (FLT) handshake between source and sink.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/display/drm_scdc.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/drm/display/drm_scdc.h b/include/drm/display/drm_scdc.h
index 3532f2ee771d..175715daafcc 100644
--- a/include/drm/display/drm_scdc.h
+++ b/include/drm/display/drm_scdc.h
@@ -33,6 +33,8 @@
 #define SCDC_UPDATE_0				0x10
 #define  SCDC_RSED_UPDATE			BIT(6)
 #define  SCDC_FLT_UPDATE			BIT(5)
+#define  SCDC_FRL_START				BIT(4)
+#define  SCDC_SOURCE_TEST_UPDATE		BIT(3)
 #define  SCDC_READ_REQUEST_TEST			BIT(2)
 #define  SCDC_CED_UPDATE			BIT(1)
 #define  SCDC_STATUS_UPDATE			BIT(0)
@@ -53,6 +55,9 @@
 #define  SCDC_FRL_RATE				GENMASK(3, 0)
 #define  SCDC_FFE_LEVELS			GENMASK(7, 4)
 
+#define SCDC_SOURCE_TEST_CONFIG			0x35
+#define  SCDC_FLT_NO_TIMEOUT			BIT(5)
+
 #define SCDC_STATUS_FLAGS_0			0x40
 #define  SCDC_DSC_FAIL				BIT(7)
 #define  SCDC_FLT_READY				BIT(6)

-- 
2.56.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
