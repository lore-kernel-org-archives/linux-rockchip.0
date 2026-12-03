Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1AD0606A684
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 01:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hswkRoMM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBrl/epf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uWQ44iWrBl7C5Ujz7cYCD1GC+9pesPzCyJfyPsPmqVY=; b=hswkRoMM/5I1M6AfEzUAQwk2iN
	ri2407Adndij9IOVF/LuuVFPGbOOrf9pUdFEoLsb1Re4y8JuLhOYUOnbCd83GLYrm53ZECsB9sGP3
	7r83bF97o9QDUsOsIoEZrDPYTHKYWVcuMmHEczlOIk3SReoaOGYCHZfFgTEhvsMnkpiXZGTQ+OskB
	a12LecseAhyk4Q1RFx25+eNcMOUKf82eKKFeBAhVQfnTm2k/0YW8buFOhR7KdmfANQqmfIkkf42Bz
	yEC+ViVy7XPkNH++rqOw9fXiSkZOjMKUw9oxjnZXcUjvu45XfaA4+zRxzGIiCQf+ghgNz17fKMVjJ
	kj1Nralg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvhY-0000000D8EZ-1b5Q;
	Thu, 03 Dec 2026 01:33:36 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvhV-0000000D8Cp-40Io
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 01:33:35 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-48e47347279so8451351f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 02 Dec 2026 17:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261612; x=1796866412; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=KBrl/epfP1ghiV5ze0ZDWWw1FhtkBEk+r+23I3dcVfRsQEhlDo5rx7QR/tfsY7nXNf
         KRpLQMgvI2MPNx1MEmEx0f8I7CY2nctMTyj6OgtUn91WfmhBYPoS7QjLTC6Z1kjl995y
         7LfOjcbdSuRlJ8kfH02mXV02dCSYhl4+UCrqiT3XtEfWvh18G0kiHSZZhB0aIcqnOtOM
         ii3vnYv01UnZaYrjQPWolpwdQNe168Aprmxxc6Du4VP0X4ONkElzE6euWlhDUQh143yA
         nePCoeLkDWehZVpAFay1WscWEgkdhkEVyyxl/NPqGP5GY66MsW1zbsfhtnVcZrP+96TW
         tjHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261612; x=1796866412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=CjupPG8TWvL/QcgWSKRnm4E9Doszc16j8RDuD9leHJHNM/hIG5+v02N7EVILzJjV0I
         B7Mc7qZv+t+XJr+eJk1UY6UjlAuVUWu5htI8+CgBoxFPXTlmb5baVrVvKYusCSAqavnt
         nsoET0sZESsSnn7eiYoImvpHusZzABPxqrd8f6rItsuyCXicQ9llGwWhR/fYNPxpG7mN
         EXIxH2lmgvzqffz30ImU+6TdN9WitpQlnzo94GXvvDhVSAoorI7ZY0HgyV/ijM0UFhS3
         IkhvfXGmk3ANkRT6ICN7CBjLhvmlh5C2kiILXM9DXZSGAftM2z1a6o6kuE5iImZ/2I3S
         ymXA==
X-Forwarded-Encrypted: i=1; AL+hErEomV0GCx0XJDsOIJ6rcaY82d8JckJBFATafctvF7HhXJfkTRqCKEcwC8ity2TYgLg0Dxv1cS0/0tOjofcinw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/X9lpvPHSWRv71L/zmmreORF/1pd1FyYL4XimRn6xIcjhV5DB3
	rasW4zzPaE36Mq67dUJHEE6UICYvBOQqiYGNJELXhcDHCo/QEyH4wjI=
X-Gm-Gg: AZFdTZeVilVyxzbBAa7mu8T8JITLBXgP0Ytp5OEo/ezljuJIY3Qo6mLRMWLW7hc/l//
	vfLxbsYF/nzHXfp9ut3oPJw/az0mY2fwh8fv5t+z+V8FNS3VHZiqPsmVp5cfpCwSUeBfxgGGat4
	qV2zUSQvzBvOD5D+2k5aHfNv8wia2VpwYOSGqnuD+wVY2RgKbcnbMG9/EkLQ4WTV+aMVGR7a+xM
	8ZepI+gJV7E6UH/fFb+yEHFvkebW9Qskg3xq/sVZLas9nvr+TMiztrsTWDWrQ0YJjiN5gWeflHO
	zlahT5PJORaSxU22KEfwhA/h4NjdgL09QZdrRuY8dAPH0bmqvnoQ7qLAStQCwfth/M38k90CLA+
	KPEEd8SMkm+HlQYNpLF9jM7hve3q02BctAAeBawHxxka7DK89oQcYnbLZdNz3usK8kNuTwXB6kG
	j+cUqsikg8wu6dPzldZG7vMEnNN3On9wCKf6v9R8890KptaPvr9J6Ety2M7rPjsra4xvIpVroNY
	S2Y7OaAv2TEurgElbmyvtYYysO+Nw7XNmDLzT2cbTAvMPIHTMK2EFiR/6H13h3V753eYczBVbjq
	Gp1zUX628pRaEkKzwsD8yGoetRxj7AI9S4NmGqdCAlh+2kEnO1UaGJLcMs+bBWJitXD/qwKs4Yu
	LEaNBqqhoOVIgDEVjF4SuaZuYfNcP+g4AgECdSA==
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4abacfea2c9mr85870834f8f.4.1796261611616;
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
Received: from localhost.localdomain ([193.207.118.159])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm78226989f8f.38.2026.12.02.17.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Thu,  3 Dec 2026 02:33:22 +0100
Message-Id: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173334_039875_64B5604E 
X-CRM114-Status: GOOD (  12.19  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1907 +++++++++++++++++
 5 files changed, 2186 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
