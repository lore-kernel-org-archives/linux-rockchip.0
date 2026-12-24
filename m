Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C94A606A33F
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uolc4yHw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkhL89nh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sxI/NP3zpqV3+ePau/uoTKlMLJ2iGTOmdJHpUqy9OE0=; b=uolc4yHw0mZziKpKkRDDXfew71
	6KS5r/v5Wl2X79GM+oFJumg/cBD6e8V09ueVmCA1BIOR2DuiOkBNW1VXOkAQo6gnX687WrBJQcs0d
	7UMhjip6flY31FL+kgbELnr+6SGo8Tl06vswgWMU/6zLMgrpUXlUL7nB3ztcJekmXZfB7nIuT9TKb
	JRBw2kehevpvRhoh3mPig+fcG9DUWxsU6/VHxUdl3Exmu5mCkF673UAmZ8GI/LIwFlMb4/1HE6ndU
	cgr4QUSnPX77c/x60ZuMzcfIgs+QU+7kttBNL6E1RR9QdlCXa3a1M+8N6s6qjBV3VPg/lwmeQuooB
	7eD78CgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgm-0000000EHi4-3Nfk;
	Thu, 24 Dec 2026 01:32:16 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfz-0000000EH6Y-3f57
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:31 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1360697eaf.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075887; x=1798680687; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=QkhL89nhE42v2aaj2AcsuccbpQiCS3rssSiB+DQ2QlhiJy6Ezb5Me9FtRvWXoonIZC
         zArmTCdHP2q79Md7dB16UXCz4n2jGKKN6wisZBLOm+Ykm3L4kpqis/fVHT9TzagDiTM0
         Hy+dfgANXFGDszsZGJERU7czxO/g29jrtAqOAXfB/hxFB+MLXZUnZQECA3HWxDCAhZT/
         VRSTJ2WIiJwk+TVTjXvPt0JIjJZeGmXPzBqQA0VIiuQoePP/z+MWjXqm8bWAGP6AuM0O
         VeioYU2zNL645sDDCKbT9rvbpvKNzyR7tC+JeEhxyLsaWYrCNaOYsWEra/b0X/k3I0qG
         JQZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075887; x=1798680687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=oSTmyBafG/xNXGiBj0LEtz6SLQxLR7OcQsGG21j5B4yb6+OA2D17ncwTMLLMJtMVjn
         X80Il+paVmElfeg7DADRUJNullEtWYofbmr+zNf5OT4dSVnovE30p9dOGLkYnFguCJyN
         8Vv/4GltY3+vJGzub04CwnEHcCxLNh3LZRGNpxODUbZZbQVua/nGSugVBD+M8lrU+0hl
         1DIQBRFLxTvg53HHyyBLGLgrEerPK1LZefmXLBq9IKgXAjd2iVXhK/t14BOeKDjAoGl9
         YlkX9no8zu4illgUokA007Cu/ewsxqtP+g20R/5y9RI9xTrAU1Oj5Fyqd2/ZidSdTYMH
         0JPw==
X-Forwarded-Encrypted: i=1; AL+hErETjliIJOXT2pQDwLLcwqzlNrBZZNqrA4P45T8qxnoBD/Owf50eTrBV7xfuToCWd1UC1EeNlqkHIyXvzmEFBg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHH6415lm3Wt7N29ytcqDvPxC8wJYCNc4AQF+4dO0UWDdb3jce1
	WTkyKshW5rCSMkupNDNXjUozDr+yBqTaN4Fbdl8aZZyXpkld+aaX4hxZ
X-Gm-Gg: AZFdTZcMO33l3e55WAAXVTPxfCwsuepfawYzagaWewi10jU8ts3B+IxuMbUMH6KnxjT
	xz7YO0Kxgg/OTw0hYHZ8QL8DzGEBLn9JI/bnajkXeUu8fbQZ0jD7ODf/uRgiOXGz4IkQEw0BTHR
	YqioV8q+lQmHCxPJeDj+moNT4U7t3VLCgLAJbnGsIuhciGytCRbx0iqWZx81DDzOkMMHpZ2jh5z
	5XcN7EvWrNx64AYeguHrdq4Dh2G3u1evgfjIao5eCzudEEs8jqxC6scszOpV/vzpUMccxS7xPX1
	AkeeFDB7knx/1rG6ns22m+5f32vd4jw0D0NtXHn96a/6e/fYcdXlwMjcT1bYjian/9MtfVizt3v
	Vr39J+MRewkg4GfSrgRisuO/SeeFrV7p8z9ysmobK3U1fDmZ9QifAmrqaPze0IkT0FcZjmnCeJD
	uYTo0QPJrVhgyLz5eFFxbsPZS0/FadLQt2BzI57qsJLtKetfjWaCVsF7z7IMXYcypyACkDcb3Qw
	36uorx7uOyY2Bqky5y5zEwtK2RzaCP4cLLL/TS2ZMxccLKLmrtT0ZrwKVKmpbzWKsJNC0dya5+f
	666FNerGcvNC7gCxYIdlpZmMjxSOYYBybqZwObuTETkD2cCQCNkzackpPybKB5LlD+xx6jwo++i
	42vQ9wv3N2Eq0EXraHXmSG9B66yrj9BUAIdZ1H2QIi6o2K/Ni9N+yKqlHdcGQLHdqTT4HUj5Qye
	qsTE+a7Gj1zfq8
X-Received: by 2002:a05:6820:6ae4:b0:731:3ae8:93a3 with SMTP id 006d021491bc7-73ac3c21c57mr5498113eaf.18.1798075886772;
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 06/12] clocksource/drivers/pistachio: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:22 +0000
Message-ID: <20261224013057.3518964-20-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173127_934730_0EC44489 
X-CRM114-Status: GOOD (  10.34  )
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

pistachio_clksrc_of_init() gets the "sys" and the "fast" clock. When a
later step fails, it returns without putting them.

Add the missing error path.

Fixes: 84583983c319 ("CLOCKSOURCE: Add Pistachio clocksource-only driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-pistachio.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-pistachio.c b/drivers/clocksource/timer-pistachio.c
index 57b2197a0b67..8203a1618d81 100644
--- a/drivers/clocksource/timer-pistachio.c
+++ b/drivers/clocksource/timer-pistachio.c
@@ -181,20 +181,20 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	fast_clk = of_clk_get_by_name(node, "fast");
 	if (IS_ERR(fast_clk)) {
 		pr_err("clock get failed (%lu)\n", PTR_ERR(fast_clk));
-		return PTR_ERR(fast_clk);
+		ret = PTR_ERR(fast_clk);
+		goto err_put_sys;
 	}
 
 	ret = clk_prepare_enable(sys_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		return ret;
+		goto err_put_fast;
 	}
 
 	ret = clk_prepare_enable(fast_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		clk_disable_unprepare(sys_clk);
-		return ret;
+		goto err_disable_sys;
 	}
 
 	rate = clk_get_rate(fast_clk);
@@ -211,6 +211,14 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	raw_spin_lock_init(&pcs_gpt.lock);
 	sched_clock_register(pistachio_read_sched_clock, 32, rate);
 	return clocksource_register_hz(&pcs_gpt.cs, rate);
+
+err_disable_sys:
+	clk_disable_unprepare(sys_clk);
+err_put_fast:
+	clk_put(fast_clk);
+err_put_sys:
+	clk_put(sys_clk);
+	return ret;
 }
 TIMER_OF_DECLARE(pistachio_gptimer, "img,pistachio-gptimer",
 		       pistachio_clksrc_of_init);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
