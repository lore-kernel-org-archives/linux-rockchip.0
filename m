Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D516606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4cmSTVT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwy6M9yU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JUsvGU7qHxYsBwoJjdm0rlcxcW8TyxMcFuzbr4DNkmE=; b=t4cmSTVTVOVHrV1ErM7uwfixy6
	8WXBdBBYyARyrdCm4FF2UvrDUSjfKsBm8gc/ieEdoODgh9xfTlqP1MxnfuYK+didu8+lg+pI0j+s8
	azBhq+ZyTJygAkBD1lsCzt48tbN9Wz50BW+zW6Mh+f7yXPeU7FcLVMWojd2kcI/TMxCN0WXtq+knA
	aOX00bhM3VtWex/YIIrzRld9zK4rsitnTfhUDDipA+zK6jU+IF1B4KtowyMeQ5HRfrax/TmcP21lE
	FN3f3SjI/jvXeKbidjUQUezSc3j4eNbmlR9iFhK0QUFTnRVuAHCZt98jfJRQiQSiMWAmEe74uCYNm
	2/uEEwmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gv-000000025WQ-1PNu;
	Mon, 28 Dec 2026 11:15:01 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gk-000000025PZ-43Iq
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 11:14:52 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2540352b3a.3
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 03:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456490; x=1799061290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
        b=cwy6M9yUJ+EFsAcU6doWd0Gcx1Erti/mhlVZqpIB+6gHQeNiEiUJ5wfC5sNue25dmU
         5A6aMnpW9HYwUJU4DpVa9HN5FnybECFfz0lnmiaplXYdqCcZULqxY6hdqyTpuQfvZ2DW
         JbSRSstZ4armn4hFZul4V6xe22BGxmxSL67bnKpa9mp4r4lBVdOT/yUZWbTQ2y3DmEgJ
         ITP6dmnh75Rj1LtrjsL06YJnA40hM6J4UN9NWf74+Z20HNvgae4xRJnLw+yRwCWxcuN5
         1Ku6Yp9lvY9P0XB+cA3nNT1FV61+TMt7OSRDYGWOeN7sC9NGO8wnvmsEfXDIGrVb/hbr
         //5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456490; x=1799061290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
        b=wcNSqMUBF0hkID/lFQtWHHf5ME94RiBo3Z3ugyfTyTJMUm9PaODU9Yn0C5FDZ+phWB
         961HgxWQrU3VtokKEHN6q39ZbXfN2ZFs0pPLanwinxgaAyHddawRBNVkdDT2T1KnTlsS
         dwu0DLiPJIhb84fNfWuz9wK5meBljtPBs89nqKHMnaweYJPFXeF7YIlXlQOER/U7ENvr
         c/+kAM5o1r3hYaZA9ashRuG/sDxHjSb8kAy8UYY4a3/8nXFmFI+VP/B551j5lK1YUr8L
         7mtllP15plACNya726qKA4Go2u9Yi1gV04NYQUJ3aDIYbCgT98l6ydqWOP0H88sSS2m4
         Pm4Q==
X-Forwarded-Encrypted: i=1; AL+hErFZbFzCdenKNwmw5I4iKX4j7ZwiAtNMIBXcXSw57uFMRAHzNrcAOHVhsR39px7FAETZrgs0kXJEjeMb6lAsWw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFeWzQleP13XqioIMFU1ycHfd84fUutPn2+hrqJ42XqYV4LbZke
	rw+uJk8WIO9IlcikuSYPWT0IgxDRDlXETBwmjPTCnyvvgU1sCXueRPgu
X-Gm-Gg: AZFdTZd2H8k/nj0esifS04wWmc8Wb3848egy2zEnATaoBhmgZDaG9CpKocimVJUbFT1
	IjEUhhLbFf3bx3Bf0h5CO2FHjYUUhwpAVKw2xmLJSuOgWGRNN43lSEMLD2EtLkOu5k2WThM7jN9
	pQlBh6TEamELiLOQk4mGS75MonBUTtMqY7Qw/XSfghI/9F12vL4/tUhcNqtMkUtjwMvgEhQ4My3
	dsc3gjcng3miTLwkXr6LclxOo478hFMwHdGhI8aCnhY7AndKgGi1Kf0DBCf/xoAavkSHCeSZ7BC
	MMfJVGCf/v06CjRVXDBnswlX70I1rodxcAUCObyeZhue6Mg5h6AJQni2F96AQPmJBHKm0FbBh04
	eXdZ8+WET/G0y7U5guXL+1Q0IHg9DezK4wm1e8hOLGNAgiX7cjRrlw8KkKUkGNqUUOiyj4+G31H
	mHuwmD7OSNtEyxEba2kvB+Om233NbplAFFX2Dh19Z+iYEhfu0DUIrsI88c4x5oWwuVADvyP1hCO
	a0C5gJJj3ZemXyE7FtsJ4rTTB+0ngxJF/yT4SVO0fLHc1W4xn802QHtvsjCH9Onqd8gTePzLbkA
	ySeEk5pi2UvuG3Prvjhj5hsYVso2VRxfHz59Nti5ZO7xWiwKvjzQPUWUuORYhgXJ+LgvxELiV3j
	jtegF3r2jn9WoBAyz/T7kv9jHD3KqWMZUzGDEw1CVlq6Xi/z2nc67rRT1Z4WI3U9mbTIlVtI9ZH
	KaXWpFrutyNc0=
X-Received: by 2002:a17:90b:33cc:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3bbbb7d3e31mr15977572a91.42.1798456489883;
        Mon, 28 Dec 2026 03:14:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:49 -0800 (PST)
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
Subject: [PATCH v3 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Mon, 28 Dec 2026 18:14:24 +0700
Message-ID: <20261228111426.153806-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031451_011028_590F0FE1 
X-CRM114-Status: GOOD (  10.51  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

If regcache_sync() fails during runtime resume, the driver disables mclk
and returns an error. However, regmap cache-only mode is not re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while mclk are
disabled.

Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtime_suspend/resume cycle")
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 32f10b1d0d22..d518362905ef 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -111,8 +111,10 @@ static int i2s_runtime_resume(struct device *dev)
 	regcache_mark_dirty(i2s->regmap);
 
 	ret = regcache_sync(i2s->regmap);
-	if (ret)
+	if (ret) {
+		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+	}
 
 	return ret;
 }
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
