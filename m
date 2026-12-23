Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826BE606A333
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z2PVXzU7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7b0PWhy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FD08/XtfKnOxnYcpchTM7fIhL0qexZkoORLrUe5A6X4=; b=z2PVXzU7AZjGW8luh7rrBXtlzH
	8RXiTHopmcwdwVN3Zk7L3Qn9LsbH4lWLij3z+8zl4lx6gn1Tu9tIlfLGxHBDFTrxyZukLv64Ly+Lk
	FlY9geIpF2otWx7EoHcHtTZXnVqCZBBLU4eO7//l8dNKTlUmXPU7rI888UDYnP7bUEKLDQjT/rEuX
	HN5vEc5wPMEbdDKp1PYWEGROW9VAoKmDO81j37wuwQkruLxqaoKN2fGMLVF875PvUzfaICyXAZoFD
	WoO/c0G6ABkPBrVmXHQ6fIQ4RBAnTOOyi6oBx6Wn+dKPUY8DNyv+I+9Ge3MHtFhmugf/qe3qWJL4D
	m9J1pofw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLov-0000000DNEX-1eus;
	Wed, 23 Dec 2026 12:51:53 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLoj-0000000DN8r-0Z9M
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:44 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-15ea896ddc8so2268526c88.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030300; x=1798635100; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=z7b0PWhyiHGiTNKJbcEkRUkIBWTK+lfzl2Vj2rekMjKiauXoVizoxxi4ODAGs4Ariv
         F7LCBspY+leL95hlOQO106ITHAiu0fitlu5FraxtNnqaHHb2ANCc+gTiV1SsXFLmHhFS
         FydBMpzWUvL185iSIDZ7ni4R5CKC8NY/6urxavuEUk0zutpPK+OzJ/eN8+RR/og59dIY
         K23jd7LC4aPIe+FRAZ4zurWl1SN7E+7x6D7Fd6aQ8J5kYfYk/1TnKs3mJWsWgHEx2Fpc
         5Co5y0xT1Cua8JxYOi902PXc1yU89eDNT+rHGfm5wBxAaJyxYX7HNPwv7/PFjrBUCvgZ
         0+Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030300; x=1798635100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=1LaS0nLkebVhP7uk8Nv3AePwdXBKxh4Q4Cw5fXLWFrYkkxmhC3G8y1qCo4H1Eu4dFE
         SvtnK3G3WzUbFWkzOQPPP21XdFYG4qQ75IHbNXnp432jyAoQ/16ApZiIBDxO5T6lc6FU
         2fiDa6P9m64jRd+RdxmOjnI5TrPV6/rtqzdsjjh1TQoiKFgy3JmQnGV5wEN2NY0VEcwa
         XFdCrZbELcwH3LlTMX/m1/o/JPCr/S3fzMSI23swpbn9wjmdMQJb8+8e9DoXAUBYSoXF
         T+RQLL5zRkBgWp5abCHwWcmRhYT44YUlitWKbQBt8p23hKKXu930KwqTIRonjh0jrHbi
         tbBA==
X-Forwarded-Encrypted: i=1; AL+hErFPZycTBLoI7xcZ9smBiHHd6M3x/c1yIsC+h/g01V0lE6FGJ80YfY5p3d82TxB1+ADizkh+wXJ2MZCm7mxv3g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEToUd2Jy/IEGh6Y+kVo1JXVEmL3DUy3pGdTTwKR7eR1cewLWdb
	8y9eHdNMJu4UGu+y7c34xE6sWgd4Nd2/UrvBLersUUPWqt7WXNYfhIWY
X-Gm-Gg: AZFdTZd5hSpUUEAybcZV6CJN0lYprDEYU+fGUzH8XYfdimRuI+u6ZY7d67pMclIoWEg
	THG+WIOQGVLVx5cb3zXl5WQG9ArG61+ozxt+PzSUEv+p+l5F2V8A3W/Jhbzacely0EvhXq/Wi/L
	B/sTmuVe4J3+BMJOmvod88SVCV0FwGFrPOzv4oUrGLxWR+uKcoUYaDFG6esxetzjlciKpzz84x7
	TsNsPMbTqq2lGePTO5LMWmYRf9XFHzbKwwESqZg6k9fgXDvppfUcDrpP8SuT8Jb4C8aomDD3AKz
	cIYjwlYKZ+vZBL4dvakMWFfUffQRRMnPwG/lxyo0999uOl1E3ukFtx3IGZ+1xpzYsgqo9UOsblB
	6LSODzAkGbPAJz2Cc53czPkK4oh48WFIcAkI12jgcFXAMDLaQ5lketAZBtpFQA7iQHm5Z+B7qZN
	/c3qNghvuajSS5pbaGXnS3ibxeBlEaCTG4ToEhUTbjFYTgok3FPFFPjmAkEmqzVQiFH8FaS60CQ
	Wu4B2Qhb7XmazS++vlnWS7lVttSFo5ACGMEkueI5AqJAliWy1bpaT2MPWA8Pt2RMmSiqT1BAbTr
	ZFPJi44vMHfRRgaVHDNP81rXuKCm1Y/LunaLgq2Lezt9/2M+PEZpPxzWtkhv4s01gkx1GIW0XL2
	ZI5wO5+/RtGlkOrVxUU3wP/Gpeg0aAgFQSGvKjr/Jc9xeFtPzYbPHJI1sm4S/LSp3pztVgnq/kE
	jTpc+9e+p1EZdMOzghjr7wwHfglQ==
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr6957206eec.6.1798030300252;
        Wed, 23 Dec 2026 04:51:40 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:39 -0800 (PST)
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
Subject: [PATCH v2 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Wed, 23 Dec 2026 19:51:04 +0700
Message-Id: <20261223125105.4862-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045141_175816_1ED11A97 
X-CRM114-Status: GOOD (  11.05  )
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
