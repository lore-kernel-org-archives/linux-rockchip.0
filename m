Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D43606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 05:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E+I2Td/X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhtdf+Sg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FD08/XtfKnOxnYcpchTM7fIhL0qexZkoORLrUe5A6X4=; b=E+I2Td/XW38/qPTat8QK7UbmfJ
	N8/iudFSt36sf5+eAkKbT/ERw3/HmVEkqNHuBuPu2jQapHaUrTI3K44sV2uKXLF3Hq0LOtRgmZPI5
	P/18bHc7+ypUia5RnOZu0ZgpRM/H+pREPYvRSrrQjWErC1HQUxl943jwpUztKtSYE9EQVh+nZ5D1H
	oDccHq3GeOMyqxoOqEAcVk124jsJzDt91E7evxVbxmgVDxShu9tIfHufKejBWEOoAc7nmXMp0tPen
	kiGvRQDzwfJ/ylaJA59c9yoGHtn5xBXk/rrfuGs2dPosiPGg388HmPr0sbhzhmMchtVTWXy3Nopvu
	zIjZAxVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4p-0000000CTVC-1rQg;
	Wed, 23 Dec 2026 05:39:51 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4b-0000000CTNX-2x4f
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:40 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so804563a12.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 21:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004377; x=1798609177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=Dhtdf+SgV5LqXiGRgtHqS7p0lgZtZkR8OQZKHXU8e1pnSd+wEOwrVuR+2gC2pCmNUb
         nGYzPNXZ6F2G2mOQGJv/r0bXm7sTo1g/3YPzCvEI7faiiLJANh4SG2kPYGdiYuU4gEF9
         BtK+ONULPqV9UYt7B2yvFmdVeyEL0OONJ/w6zhvCo6l947Wsre8BF5BEZn1x9NDE70g2
         9dwFGgvo53b108zZtFd9wgItwPBPIeSMsQ6eesJhVP8LmCJ+M2F/P/f1iEui7p9fNsr8
         ifFz6LdksWzxOt/irX+30A8+xwAohlR4cH+s+rq6Dz7tWeHY6jIpe6fWmXLcC2AoJs46
         oqlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004377; x=1798609177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=QPvNq+vawIjyS1PuoVew0hicmIDqEnNP3iU7rrALA7D3ioEDAWlcOUYKyZYVhk7l0g
         rd4MA/a+gb61TuMhmcTXj13kHimBrLqJ2Rciu4xKtujS8nLqC0gpx0uC700vOVa1KkW8
         1k/uj2Y4gR2U2qIKv//ff6u26WFdwK8UOXwXDb0X+mJddy5cF829RAVi/fBZ/jahalPA
         UX13lv1jx9Ox9IubcsI0Njks3VcwI6/0noOhUpS8XREcNjEKfwle2be4GlkTFp0r4Vvz
         TxKa7zGeWp5pYavYVKSX6noNnYiprUQbrzTnq08XS2xt3Xpwaqjx20e5G4gIHjBMiMJT
         R3tA==
X-Forwarded-Encrypted: i=1; AL+hErH6GE2XjcrY7pYXAqxhQ6gY50nnCb1eZyWTL9AqjuPX7/gVMBeteR9dLAeFPoEBq8dQ/01WPfTdPW19ZvYSVw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFE2f4RSOfqCrpo8XbD7/xQfFTZdtWeeINJjma/dhOF7pEFLuPz
	6SJ1D/ZD327sovHnfYUkXjnDA5gvg6CPVooVolK9B3hFzCxSV2s4K+qv
X-Gm-Gg: AZFdTZefAIFeROX/63k9j83QwSG+Z0sjnYJbyAh4fvNVbgyzpVfjC8k9w1KjKo/vo3j
	EdVhiR1yyUNTvVwN6mqlI8PH+hnz2IoXJLVfoEwNZagrGugfyzkIogum2J6ngpiKCzx+IdLlq17
	GKwlmxNRjuMYx/2jfHRrTFqfaVd0HRs2vZY7jgJ/ogMjZe0qPyYw57AtPaxPxu9HoXCutEHsDh6
	MUfWMl00jEKW94IDRJWyCn6qny6lZzfmZJl8rs8hUhLQ4sr+AGX6ys1A28ZoMzZ+NT8HbkSCtmN
	XMmn8GAm3B3l/iZpNZBaWOPY/pQr0lOywfVEdco8S1F93soJOrKNILE+1MSfQanfSExffK6yHkL
	SAxF36mheaxyqh3YkZN+Si6fM8NSzbXuLWn3NhHK69VvGfMxSFyGgWZfYEFI6ZpA+ylVnxBwVYB
	kIk81NXkuNrXJc788Pqvu/1H+vYzqg3qUa4DBLfX3H4aOYX8sP3/vamu1yvvDBbBl2t5kObtVeE
	coGtmp9FaX8BbaNuPSkJcanWp+6JeB9ltO0gJkyd2DhGhbW57K/Axl18XO8CbthGs1w1CW3Scs5
	5PJ1fxCtdtrt+K21PWdbJRyUoM/t8Y2NtC6C6warANpKEszASZ93A0m2lArL+z63No6xexgcziJ
	ohLEbBOfpo3ZDxE0x7irw2YjETYu4zynF4JJMvjasgtJERM9eMK+VzVKwnRwrRSQikg==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr3176898a91.42.1798004376593;
        Tue, 22 Dec 2026 21:39:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:36 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Wed, 23 Dec 2026 12:39:04 +0700
Message-ID: <20261223053905.184995-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213937_775410_35862E9E 
X-CRM114-Status: GOOD (  11.18  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index d518362905ef..0791045bb790 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -836,8 +836,12 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = i2s_runtime_resume(&pdev->dev);
-		if (ret)
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_i2s_suspend,
+					   &pdev->dev);
 			return ret;
+		}
 	}
 
 	ret = rockchip_i2s_init_dai(i2s, res, &dai);
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
