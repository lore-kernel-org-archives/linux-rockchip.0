Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16348606A333
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CL/a6vWI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=U2hk4Sq6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZpBMNxa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VnV3ESioW3UpKS6aGwPyjB4UBNXhRIUTEpAx4rDyvao=; b=CL/a6vWImqbgfKyGx8Zw3szVnr
	EI7AhAoP2m+CmsnyZSxsebm13srWjGjn0Yp09+lOdor+nNKgSo6i5gP5lSBFPnhqBPAoI5EMCGKHL
	75rMl2ceN+0VjqH5CFypdujELmryM70vRZus8T9eJEsU4Bgnaz0Ca7YKg367Tx0H/hxFmo30CWonF
	83uFiaTrJxUAEuebtSe+pxg/IimV3cPBq7MVO55m1gIlGjo5JqZwCrSlusu1HFOiRLYn04uziOKRJ
	jo+eNQSqIqGk04XvrlbnO638Cy+5B2qldVIJbANbdX6+x24wGLnyO9O4oAEvWgRwmz6neVcZgdUhw
	GrG8gGlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbr-0000000C1HA-19fu;
	Wed, 23 Dec 2026 03:01:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbp-0000000C1B9-31Fs
	for linux-rockchip@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:01:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=OKyxny6ECN1x5wzZxSd5C1AiAfycvL0vdF1UJiQ4qrs=; b=U2hk4Sq6uPtIxyLFJrMkXRaL17
	6rZmt7e1+s4tohI6G3caSis0Kr6+WIn1Y5OzmD6D2Hgibamb08XlmMU4S543xY2Eb3ZWFcKvgGzzO
	RzNoSBmz4xz4MkSGrG2AQEFhjZVxE8mfA3ZJLf9cXbLtj8486PoqY2HjFE2KcgDLmmQ294p7f0a50
	nwxrvCFCgKQ8w3QLULW6Vpar75HmppdMn5+Z2+fM2np18yo8qbQpvsX40JANV0rNw7FdmBy0zWets
	o/nhVwuekVVu99TmzlKJekjSR4bY6QMAdXqi/ZVw6EWLQRTGjlMLqGaBZ7RY+jEFuoQnAkTlRkhnc
	ZuggD8Lw==;
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbM-0000000Bq5L-0ux8
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:34 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-865e37abe77so939777a34.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 19:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994873; x=1798599673; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKyxny6ECN1x5wzZxSd5C1AiAfycvL0vdF1UJiQ4qrs=;
        b=HZpBMNxaV1MHkJITqZiWNtRekIAFNYGwH7omeZUHn7H1z+bTYfpCYCjdZ9DB0zwV5U
         cxvB7ozAqmo0PgV1pSI9EQv44qOO0OPxC1+//ZDFcV8VoGJUrUyL5AfXMOXJt17cpSf1
         fjhrfkc1dF56+6O6bo+OR2+26vQQfEmOZLDgw9NFG+RxdxEUXuZo0Y/PYU9+6ZOLN0wZ
         JAMSjqFLujd0AVrNVcc4GbRZoEID/NIjn2Zp+G8AOyMsqqIoMirQ0PJiFGNW/oG8GaaM
         m8l+vpgqY/znzMt/6EPgoyQ53I5Bj9iGNpc70mkwSPT+XQUnYxXxG3QCzFo2xeBatu6x
         E+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994873; x=1798599673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKyxny6ECN1x5wzZxSd5C1AiAfycvL0vdF1UJiQ4qrs=;
        b=m/zUqViQ61jClmeh7jyy0N9ztwB5ZmbSbZ74sKjBivEoY9pcE4QkmDsUInVkESlAXY
         s+IYdTmjMSoKwzB5AohwXPDhQgg5kd0OXh5MJbjD/xdB16edQVJJYx0exGZjId9qCWnu
         U/hiZXBUDAklhvgAmXp13n+HfeYiMxVT+MpnUuRThtQwW/R63nKsHT7knS9pmY7ybmaN
         S+kv5WBlHoaoS2nRjd0RsTib246G3UthyCMGtQj65nUjbE7W3FQzGRcW/bOMHDbhcTsH
         Xgrzacwln4qQEZCed21UCE9biXmjcVwWBtyqQapi58wWCatsnwQYrO4NRH8Fb1/AEoRi
         C7Jg==
X-Forwarded-Encrypted: i=1; AL+hErH/gJmx2E1cFHh3dn76i0RgkWGvlFIKWF2DLBpYEL7bHDbelmeetFGsjHtG3+MfB5E6VEy1lZoEvXYnLwZyhw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEFL/rRHkmZC0mHTUIi0e8SxnF8ylvvwU8trJx5naqrpzjLg9OC
	91cKyQEjx3cHXkm9x4GP0Rqus1ISWsrfco6gy8aUE/d/dZbyTnDOGNsD
X-Gm-Gg: AZFdTZdMyOfaeI9p/33nIXkZjI/PONOCspLJP9oGYlp8WXUjIoNgUVqmq3vag8NumkN
	Xf8sXbsMgx98jboMgUTDxVV8rs6mk5w5vsH9r6Saj0R/EmKnW4TY85K5ZQ4aZtiX33nh5MIgT9w
	2eIty8hL0U4EePVNRYGfMPSqcNt164LG+3DPwP0o+EAxtfS7IZkRYiPAvAhnnXsGD4D8Zi8rR18
	RaZZ2PkIwS9lj1AU/+Nf7BoB3iKpScKC103G/b4nZkz/+xooKO9OFQyeK9kgknk0/eB2SocgfLe
	jHBNEpZ9MNE5EPatf9/Xc52SgLyLoz9o2OEv2Rsn53S7LCnK8HUaDnOgEmhDcyATwl+G7WOuH5Q
	sdM5ObcAOJY0XcRZe1GKxFPz/4qPqjABAuPpPyCOlmdlLd4G66SXmBiosOHetuwbXVM6tKpTf7w
	hT7N8maQmm8YLnW/4yHWUCDZaoJnPX4dM5N3/6rFb7QNfB6nV61TcC6TwSSzM0SSzrAH7FmGIbw
	S5TY04K1iUvDwAohMvGdVHdsltnpZz348wT5uLOZYknL+tpwxPuzXF9qjVtJ9wP/E1UbGerwEiH
	pfKLjsOjXPN7tudzPjRjMQ7whM1gbaASXTs2Xq6Y9aAcfo+4PPFyFANwv9cHI3+Y6Qbrfvep
X-Received: by 2002:a05:6830:4c0d:b0:866:13c6:1fb4 with SMTP id 46e09a7af769-86683d6fd93mr3576674a34.0.1797994872663;
        Tue, 22 Dec 2026 19:01:12 -0800 (PST)
Received: from blossom (97-117-2-174.slkc.qwest.net. [97.117.2.174])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm11020201a34.14.2026.12.22.19.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:12 -0800 (PST)
From: Michael Peterson <madmathmike@gmail.com>
X-Google-Original-From: Michael Peterson <MadMathMike@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Michael Peterson <MadMathMike@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] phy: rockchip: inno-hdmi: add 82.58 and 93.24 MHz pre-pll configs
Date: Tue, 22 Dec 2026 20:00:53 -0700
Message-ID: <20261223030054.604314-1-MadMathMike@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030119_807005_58983FDB 
X-CRM114-Status: GOOD (  14.99  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some 12.3" 1920x720 bar displays advertise these preferred timings in
their EDID:

  1920x720@60: 93.24 MHz, htotal 2100, vtotal 740
  1680x720@60: 82.58 MHz, htotal 1860, vtotal 740

The RK3328 pre-pll only accepts pixel clocks listed in
pre_pll_cfg_table, so dw_hdmi_rockchip_mode_valid() rejects both modes
with MODE_NOCLOCK, and these displays fall back to a scaled 1920x1080.

Add 8-bit and 10-bit entries for both clocks. They reuse the divider
settings of the existing 94.5 MHz (8-bit) and 88.75 MHz (10-bit)
entries and use the fractional divider to reach the exact rate. That
puts the VCO at 1321.28, 1491.84, 2477.40 and 2797.20 MHz, inside the
range the existing entries already use. The resulting pixel and TMDS
clocks are within 0.1 Hz of the requested rates.

The RK3228 skips fractional entries, so it is not affected.

The table entries were derived with the help of an AI coding assistant:
it inferred the divider formula from
inno_hdmi_phy_rk3328_clk_recalc_rate(), verified it against the
existing table rows, and calculated the new fbdiv/fracdiv values. The
rows and resulting clocks were reviewed and tested by me.

Tested on a Libre Computer ROC-RK3328-CC with a 12.3" 1920x720 HDMI
display: 1920x720@60Hz and 1680x720@59.997Hz work at 8 bpc (TMDS clock
equal to the pixel clock). The 10-bit entries were calculated with the
same method but not tested on hardware.

Signed-off-by: Michael Peterson <MadMathMike@gmail.com>
---

Notes:
    Changes in v2:
    - Drop the Assisted-by line in the commit message (per review comment)
    - Move request for stable out of the commit message (per review comment)
    
    Please consider this patch for stable (6.18.y, 7.3.y). I was able to
    test both 6.18 and 7.3 using patched versions of Armbian on my v1 Renegade.
    I was only able to test the 8-bit rows though, so I'm happy to drop the
    entries for 10-bit if that is more appropriate for stable.
    
    Thanks for looking at this!
    
    v1: https://lore.kernel.org/linux-phy/20261223010925.312258-1-MadMathMike@gmail.com/

 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index c3d257a0f..9d51694a7 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -338,6 +338,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 78750000,  98437500,  1,  164, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{ 79500000,  79500000,  1,   53, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 79500000,  99375000,  1,  199, 2, 2, 2, 15, 0, 2,  2, 0,      0x0},
+	{ 82580000,  82580000,  1,   55, 0, 2, 2,  1, 0, 3,  4, 0,  0xda741},
+	{ 82580000, 103225000,  1,  103, 2, 1, 1, 15, 0, 1,  1, 0, 0x39999a},
 	{ 83500000,  83500000,  2,  167, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
 	{ 83500000, 104375000,  1,  104, 2, 1, 1, 15, 0, 1,  1, 0, 0x600000},
 	{ 85500000,  85500000,  1,   57, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
@@ -346,6 +348,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 85750000, 107187500,  1,  143, 0, 3, 3,  1, 3, 3,  4, 0,      0x0},
 	{ 88750000,  88750000,  3,  355, 0, 3, 3,  1, 2, 3,  4, 0,      0x0},
 	{ 88750000, 110937500,  1,  110, 2, 1, 1, 15, 0, 1,  1, 0, 0xf00000},
+	{ 93240000,  93240000,  1,   62, 0, 2, 2,  1, 0, 3,  4, 0, 0x28f5c3},
+	{ 93240000, 116550000,  1,  116, 2, 1, 1, 15, 0, 1,  1, 0, 0x8ccccd},
 	{ 94500000,  94500000,  1,   63, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 94500000, 118125000,  1,  197, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{101000000, 101000000,  1,  101, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
