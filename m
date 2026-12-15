Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DF7606A32E
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 12:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eMQCoHWk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsZVKPjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IIbUAviPhy+fTX2imQxwvLmo+DsXF/TBafoh/Jy4E6I=; b=eMQCoHWkeFRwzg6VJjF/3VkCpE
	4WT/c/7WnUMngWnym5lfoSey3q1RBNxgu/IAJNtwe2eg5oUqkBkQlkSUPqf5Ve/0ft3EevaUGr48N
	hYiOPLj7osDtF9lWrkDAoN/3WThRCom2CVtJpU08SrHmSoWR04AfIBCySWJcuiGn2dxYj9hqUlYEN
	04HvIwfjA8u1vsQbdD95jb09HUVe/7utCP74hHWkx3vBv0wvn/CDxMfTvmZG1HqNE4d4AoNeMx48U
	XVkTDunZxEZzkLXnnu860j9XmZnaQUcVXb8uwscAE762H2fCd36+K+3cUhiHVXTBu/lo0c4QB9APu
	cZuy+y7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRVP-0000000ASe8-2JqP;
	Tue, 15 Dec 2026 12:19:43 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRVM-0000000ASdK-2tp9
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 12:19:41 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0621eec70so6383255ad.2
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 04:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797337179; x=1797941979; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=;
        b=zsZVKPjH3Qcomy0/wYD7iRmd9So5wQw0+SUuouArGqzy8KT+HE9JxpKzCOrgSmyYwK
         Xm22MS5OSuuv+sqYzVXAqP+IO7P+rj/2y1WPjEZXHvbep9dg2Y2x5P3XxaOV9zz5PWfD
         +XaWa1PrdqUaUnZDhYFpX7McnVOhJcbyQ1gfZxRd/+hrc8FfqdU2Lk7pwmwens2zG1O/
         nHFhpt1A3TTlsJzYJCn/3NUh2SQkH4d0ahzgCl4tC28AZIpSmifHxEZqcMUIo6j3wQZY
         TLz76ug96bs4te1jRpCn6jTDVdxyYqU2HAJRY1h6OnX/Af03STDu8NTOgdL4ntXSUqpz
         NaBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337179; x=1797941979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=;
        b=lywFEmDqNYNzCeGGVJ2r2ZsWbXL0TeeGlsUKnlSbkaXpA69iTI/h6++5dpcQ95PID+
         x/Rip/SgKZhfgJ4tAzELnkXefInWF8pXN/4Vj/zqUqNckiCI/+8C3Q2D/XT/TyRrqW1S
         Iw+4sfxHVavfrd+bQ5htKxOjz7arbCgTPv7GakLvs3SA65QeoBuqFQexFGp0KeyNprhV
         wbEE+lIVv7KBjERQ5TlVVr1RO+rRu9Hf4XFT/YARrELnWxQJcCkw6aeQrZJm++4nOubB
         I/7zMFUhaLGlmdcphhXQlUejR8HgToMr6RnkY7BPTu9nrKPf3viYLlGbmup7IIib2G6s
         eLGQ==
X-Forwarded-Encrypted: i=1; AL+hErG31J1zI0PDTTf5vqso9Yk1kEMJAlUbPTq3UGYKJinVaQRUjVinGt5Tj+ad2WEKvnybYZGdoWz6a3udPi1JLg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHIYdbv/8qBeBuOhin/KIPgqBC9BFK5XoLcbmRzRWW2ycnhkfg8
	0YGJE2eXa+NFSnJJgTSj7FzahmXV5+ZJguq3LCiFPuS/EBkQGLAzY5Kk
X-Gm-Gg: AZFdTZcmQfGxpRrQ9uEat0nY/U9goW2jH0HPoAw7fOdjMnLnP2lufu3RQGwX/oUjSRJ
	XVrBRY4EzonozsAJYXreMMU02fXCbr141EoFnQiPnjrTBa+GJhWARhaV31U1fo+vXRyZSu5ODqB
	QFDU0Yjk7jiLuzmeWTL42naqpHEcnc9OmRgep1HizzM/mZZw0/z4CyJcHbOLPHZ79aDfXh38aJ2
	QXlnJlAm1Boy4GSrO+EBXr7JzC0lvbzHu/9+Py0VkwNhqzqsVChV1ORWAnKUrwj9tihq6dCfQFN
	DtsAC6jQya9L4MF7J+1xXjmRCZeY4YtmRtXwdK9hj6tjsfNGG7Io+foVl6bMlVoADQ9Z3HpNu3A
	V7RSWNnTAYrKs0xp5zZAInyr8bJb/Zh+9r8+Dr5O61xSHjK7eQkVi5djMIm/1w7F8FGEYZ7HlNh
	6ebQpl7jmSzYr3KFaQy6cb3zmiYV6dxnGM3whWQ4VxmSgO/j4zp4ozVhFnud/DbZJpWe60ksRRG
	4N9WBwFJwHHtpHZKeUliLQe5GNcIZqNGH44PECJOgzTJOtAEPwWg1XJXsXf1hVA3vHgr4mgeXUe
	ouiSiAuUcU1354BFU3pGUJ/ak4XALY7KLs3kR+ng/UP6Dg==
X-Received: by 2002:a17:902:cf09:b0:2ef:e13d:8f33 with SMTP id d9443c01a7336-2f504802e2cmr18746245ad.30.1797337179119;
        Tue, 15 Dec 2026 04:19:39 -0800 (PST)
Received: from nixos ([103.176.18.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm17884935ad.39.2026.12.15.04.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:19:38 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com,
	heiko@sntech.de,
	andyshrk@163.com,
	dri-devel@lists.freedesktop.org
Cc: chaoyi.chen@rock-chips.com,
	damon.ding@rock-chips.com,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	mripard@kernel.org,
	Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH] drm/rockchip: rgb: switch to devm_drm_panel_bridge_add_typed()
Date: Tue, 15 Dec 2026 18:19:17 +0600
Message-ID: <20261215121917.1097704-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_041940_752777_83ACC406 
X-CRM114-Status: UNSURE (   8.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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

drm_panel_bridge_add_typed() and drm_panel_bridge_remove() are
being phased out in favor of the bridge embedded in drm_panel
(according to Documentation/gpu/todo.rst). Use the devm-managed variant,
which also lets us drop the manual removal in
rockchip_rgb_fini().

Compile-tested only.

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_rgb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 319a24f46a..2c6ae70253 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -143,8 +143,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
 
 	if (panel) {
-		bridge = drm_panel_bridge_add_typed(panel,
-						    DRM_MODE_CONNECTOR_LVDS);
+		bridge = devm_drm_panel_bridge_add_typed(dev, panel,
+							 DRM_MODE_CONNECTOR_LVDS);
 		drm_panel_put(panel);
 		if (IS_ERR(bridge))
 			return ERR_CAST(bridge);
@@ -179,7 +179,6 @@ EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
 }
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
