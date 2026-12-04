Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC2F606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1eaHiCKR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBvIJiZK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nk+MiFXBVyRaSDbWJufmG0bnwkOg76boxMYzA5HLktA=; b=1eaHiCKRtDLk4LKEfUit+aG/lR
	WthP5vxf2hKL/LhMFH4dhpZ11eWdCvjecCM6gOjGrNDGFGXcCnnzdtsF4F+nfJvJaNA9BveQTFcNX
	2WxkH0WaO77yZPs65QPbPRc7APgLoQHmBOmHCxSwkDg0xCACiFDmodh4MtM95q9STJjZvmbeezTMy
	AfjT1NHHfh8GDqTzWINkroBz6T70PjxJ0W0JwXtGE9h2RkRoiNnRWdOdnA3OeH2tkCqwDG0CDFIAG
	+tJfL6p59FgZEkV19/CQ3nHkWJm2nnJsXyUkr4w5saH3yTrD2w/AGgrJeGVht32Ej+u2ZRA4VPWUm
	q3v8gaiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOiK-0000000H8bj-0IQL;
	Fri, 04 Dec 2026 08:32:20 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOhi-0000000H8Ri-2SGx
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 08:31:46 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso7046845e9.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373101; x=1796977901; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
        b=mBvIJiZKZrvsCXoSLGUx8KeHQnPPuQXGO20wx08e2GPQBpFpcmSmUZ47mCNeD9G9Xg
         TdmKpVbxQDIyG7YZ4NwjCTBowwJ/TFz9+/x+/wiYdpGZxiLD5EQ7mpR+WhhGTBlGmu+2
         i44LLDLPRV+JvAh1tBZGhzQxT7jITl/tIRYHGdn/6kId4T6Mkw7yWQ+O4pDZqup8HXvI
         XxV3QFG0Ib3Wo4vLhsaejpJasJXTVlSlPifARqQd3TmbNyC199CaTB8OCz7wctYMRkki
         vjR/7bvb3tzsKOguw1GfTz0MPhj3kUbbn3HxfvE5t3zqN3tT51OuWUOtIvCXrgod3CzX
         B0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373101; x=1796977901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGnsUdPlXCovpvvRAbUSKoMzaQrcy7ro8TwKTeumKD4=;
        b=wkFU5ecHq2GxASrVhBMKU6hQIytJmVGaWbM3gOgEKoHgUfWRVsLXYTaDEIv4A6F/UG
         aTJds/0dK3eHwBkwooieaBRab3U/S7E2hzALrfwNEoks3L96+niroK5hSiMr75KoTSWe
         tbYgrbKxIaWCTH/LV+l5KXq1JJD0NLkPWI4uBugiqi5AJredld/FjwaWf/y9/B+VVRre
         lzzLOMUjthd70BBU7f/3x/I6B6xZs7ioN/pyJziwTo4nVPBxQDgXCTgK9i60Hz+cRfTM
         3gPyTruGgp7WfZBFJz8kBK4554iGxM7NLuuE3fn1f0JS+To4RphpPbY1PDTgmKfaq6Ge
         tjdw==
X-Forwarded-Encrypted: i=1; AL+hErHhr0n8NnUPZAmQvDz4ThFDJje7zioZxusoEEnYAF1UtSfNz75TmedPp6yP/WH/c7wkpWYQVYDD4HGlviseGg==@lists.infradead.org
X-Gm-Message-State: APuU4Z865z5Kr48d2xTJZ2MWE6AuJDiQ5bmuP/nKADKbvyhaSH5Q1+dq
	92BrYgcUCwsZ17ox0Zn78u07bHXFbOwFpyaRd2dsD2ZhG1j1IuJjvCs=
X-Gm-Gg: AZFdTZcQ2xDsR2Wv2wh2GOQLKnaK9fOt/IQTBBN8G36wVyrGgGwsgtCsX4A9aTgTh2O
	uw7MJYeSX1um29X6yC7LG43BURbHoQExhFvoE77FAjwr7hK96sea604uDe3wDI9VOY00vPSJTPl
	pLg+/V6sTAi8fGX8EQNYZDftrsEWHWjsWHHYgpixkkHza97mRHsSZh9MHp2TXXqhB8xDITePM2E
	r0DdNgKHlWAbvWD3EEVWr6Uq7JS+NCa/3RL715OMea52k2lgHLBYjgZyTaCO53LBxbKsFdw4c/2
	Oh2i+nx7GHcBzc48Mfzx/CyPpLV0ruQ49zDkJs/CIaNf9jsJpQdGMzBfILv9gZtrsyO4BuxHCso
	q1Pb4XPaudc7rLsHclLzeFn8WlBegtgp9vBujXdnFsnjK5sMjKSTw51IzscnLj/MOhorwS8YRHE
	Rnrwjr/3zgQF4P8Ug8dLqzGO+nmaZBLKQ8LCOdLnurcfm8HTRGFR6xXIldfScaqF+AVJ6Efphdm
	V45oiiCnRHkMhOyjmrXI/nJy1B7VJ2qjP2RjyL5UtnQghxcJ+JEKlbUi2oZKUp/sHO/tgOY1Z+z
	1JtI15k0LvRYycCn1radgV8Ayu7XXVUdUWgTgdZtEmeFop0u+msBW3ZR09/Osx0grJ88fCxi8Zi
	5D5Bz+VDbe6J6P3Q/
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr22392825e9.32.1796373100770;
        Fri, 04 Dec 2026 00:31:40 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:40 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Fri,  4 Dec 2026 09:31:21 +0100
Message-ID: <20261204083123.30740-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003142_682747_2275F9F3 
X-CRM114-Status: GOOD (  16.65  )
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up when the device is unbound while the 100ms autosuspend
window is still open, which is what an rmmod right after a decode does.
device_release_driver() calls pm_runtime_put_sync() before .remove(),
and rpm_idle() adds RPM_AUTO on its own, so that put only arms the
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
whenever the device is still active at unbind.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: moved pm_runtime_disable() below iommu_domain_free() to fit the
 teardown split, wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 262ff6a407986..8a0967f6f6895 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1903,12 +1903,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 
 	rkvdec_v4l2_unregister(rkvdec);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
