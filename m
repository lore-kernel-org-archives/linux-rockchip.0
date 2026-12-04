Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3B0606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 11:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F2sa4CAN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZkmBvap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JHKiBSWb//9mwZLnO0Dko28izRLJdyqB/bWLi8fKDLg=; b=F2sa4CAN/w2me9tEezK75yB4oM
	DdbRYf8L7HlnyJ3YgvqH+ZXZjNYRIyhyvDgo2tM2B/tcWDkh4qfZKG9ZOpLZm34HKYqdb92rfr1Cz
	7vbbFjSSplRfZOTExgDYF+zVkzt3LdHRMUI1Bm+FN6iPqTwXJc+XNPWpXs6FkMwAbFFiVPpFC/JWk
	0oYYGaqQF9mCEuyftuZuHCOcP5NyltYbfbQF0rw+iUIpu8/TXR+B40duQzwsY9D4ksufXujboxTar
	sUbWXenSSIw8IIy1v2kldjz79cOA7tkbogyxWitVZxxwq2yAg2E1mL97ENNCovqKEWFqLJkxwmxAz
	iI6eFTqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRBz-000000005aL-1Z4r;
	Fri, 04 Dec 2026 11:11:07 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRBu-000000005Yk-3IbU
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 11:11:04 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b59dfe466bso1359421c88.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 03:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382662; x=1796987462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=NZkmBvap8572iXkFJLCb7bihcVWFeHmdathlnJn4ChA7hbe5XNTKxvhtWoM9xQbKCh
         3r32abbxdRvycG6rnpNDZ+sfOUdsyJ2S9SHYqdQlzB9wurD0B06eqyUrkEsFley4j1rs
         juOy7Fg2YL/+8XQp/xvsv4uVM61mcILLesPcuYLGMjW0NEmYNqw/41zdGMrfrHJBVrjp
         CuPlzuVtSvzDBersv7IiJltIKun2JxSOo9SR3b9xg6YOBKlCjv0x2ehQsQwPMY/juyfi
         JIVX/+7XXqQ3E8re/3K8ktgzYH+JQ8uJDpzwZPzvAxE7JfYY/zxKUZzlKKOBCTQ9jMKy
         /CkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382662; x=1796987462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=s1hOMYr/2JO2ZAQD2X992LtwOBkMmEovPOjUVBeazHw2qbgyiQz5KrgSKKyBl7K4EU
         uAS/y9CCCHFO5FU6M0VRXxQKYZ6jvgxp3qeQZIbCrE9d+4MSwo2ty1sDN6+YUeH30CJe
         C8cxRKiDmpF5HO2kGLp4eh9lqAXp1xRod7THEpfpH9i/HSsy+1w7iSZBRKgFn5eEt3Hc
         1+gOR6GC32AgIdXMThGebqpNUxwsM5aIQRhSqoib66q1tHFz75WsZa9uoKfCs/OYYeF5
         NeaFxHrIGtzcnTGFmF8SQ7hwnH/7oFltmwLTkKObg6zlTDYxEWSXZoMxwMSf8nydtrU9
         INwQ==
X-Forwarded-Encrypted: i=1; AL+hErGMZgNKePfkmDM7UvgqKIRd7DThCuxBsAchHqQvvPVW7ic5TXxBZmdD9zZMtwh9Yd9K9wUUCrSOTGJFEMLA/g==@lists.infradead.org
X-Gm-Message-State: APuU4Z+zvsc7PJ8zJw8P5JFhLmDYNmeMKIqHs0TtFyPgILDyWsnrvirh
	2oUbk5LBksEoFmFb/PeNCz2B1j8HtsNFAwDy/4IhWeT2BzE74tmzn4JNhM3XEaq4
X-Gm-Gg: AZFdTZfu1wsQ0qQYJ4dUmERUJvrP5zSW6ESGYTJOO+FBfe8mhRRByv8yBf4s6ngvf3Y
	Cm9NAN3j6R0ZTLZpIwo4AdcbF4IxARHRsregr437MvcqOXZqXwC90jxFrmGEHzKOTVkqY5ilHIi
	vnq3f/M+0pLSUG+MDGALpANYeEY1lE1UcU7SDcwTwVqmRMdwvzI4V6ncP3uc2XHKO5lnRHPa7FE
	t3xd62xWGb79TA2y9P910vflOXNnv3rOplN1Bsg5Wt9svzPFM+/zlttgo1nvklHdtktOewCrhfp
	VPNIh1e88bvPQE3lXORuou6aZnMemllzvPuY7vntPFcVV+AeF+PfHHDUb5+r6KH6sEblNYcX2/i
	eyTRqPiT8uVa1aSv8PqPgzOjR4yDMVU9EgGG87KioPVPlVjeB4U6LxqdP3SSo/3iOt+SDcLANWI
	bryEydciYFLqEu4fvsJ1VxAMV5+Beq+sltEatCx+UUj/HkESwd2jgJE5NJUkxvs2m62HYu8+EnH
	jgwfBGoo4kDZxBG0hdRNy9abs2AhhgDZp81HkgH0BlXQX2UyGa9snaCOOKy1vFYB2erPqxunMqJ
	ktVGxyKk3ZtD2tqcJ1ckWsrSelvMZH5FV1wdHbqsepRd7wA1bu9Mg6qt
X-Received: by 2002:a05:7301:4e45:b0:386:b494:8642 with SMTP id 5a478bee46e88-387520ebe2emr1527915eec.13.1796382661426;
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.56.181.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm7187808eec.23.2026.12.04.03.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Fri,  4 Dec 2026 11:12:37 +0000
Message-ID: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031102_821232_06BADD34 
X-CRM114-Status: GOOD (  10.61  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In rockchip_saradc_resume(), info->vref is enabled before preparing and
enabling info->pclk and info->clk. If enabling either clock fails, the
error paths return without disabling info->vref, leaving its enable
count unbalanced.

Add an error unwind path to disable info->pclk (when enabling info->clk
fails) and info->vref, matching rockchip_saradc_suspend().

Fixes: 44d6f2ef94f9 ("iio: adc: add driver for Rockchip saradc")
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---

Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
CONFIG_PM_SLEEP=y and CONFIG_PM=n; not tested on hardware.

 drivers/iio/adc/rockchip_saradc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
index 5c45fae11890..f2f901017359 100644
--- a/drivers/iio/adc/rockchip_saradc.c
+++ b/drivers/iio/adc/rockchip_saradc.c
@@ -613,12 +613,18 @@ static int rockchip_saradc_resume(struct device *dev)
 
 	ret = clk_prepare_enable(info->pclk);
 	if (ret)
-		return ret;
+		goto err_disable_vref;
 
 	ret = clk_prepare_enable(info->clk);
 	if (ret)
-		clk_disable_unprepare(info->pclk);
+		goto err_disable_pclk;
+
+	return 0;
 
+err_disable_pclk:
+	clk_disable_unprepare(info->pclk);
+err_disable_vref:
+	regulator_disable(info->vref);
 	return ret;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.windows.2


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
