Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FC1606A683
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tBVGf1Xn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dygPObSv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SpMgD7a6I3DyeLrmqhcNHFUdI49mmfaDZVOCFqTn1WE=; b=tBVGf1Xnr1P0rZxx7JxSbUDluT
	FrleBTZ3TZoo16VUNbNh+rf0dqGbsrCQjhTUV4DHgtm5SwyfPhgDngTzNnORdrq4smaeVu6SaRGiy
	MMOvrBTDxXR5Z5YkgeEMBU4taAvgipkkbpWhGl7nJY19DOLwKviiPbf5LnGnC2IzTgSoE1bihrF11
	cCf/1Vqjs9bAWtxN4OTd48zoNeMFfc5eaUfnP6K2IV9mlMcNi5vmXlEGHSXIS3Vfnp8bfCTZoiBnO
	Bd5MHTxykPHmH0QGLHr4/LsbTlBFBK54dRBPaFg88+fECfDlDXcdrgUM63YPJp+v3Zduicntj52Yj
	yCKRhhhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Dd-00000006WhH-281m;
	Wed, 30 Dec 2026 22:32:29 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CQ-00000006V5Q-441P
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:17 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so49508025e9.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 14:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669873; x=1799274673; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=dygPObSvlS+mdb0y5N1bbujYEr0wOozBZg2v4b4pFbSVPdEGdalHl1QVraTD/mQzrO
         Jk/YgevkLYKpldbR66YU+LK97VXN8hgk7cgCjRRLGeNIIYDHy88xPjnU5OWnd/Jz+Xh4
         WkUu3CRcajy7bcxmNh5AH38nbi0W0Cy+aJ4l/prun2kzwRtW6I187awQ1Dal8kraLEO1
         PeuzrwyumIDaiFEnKPlP0Z8F8atQk2fzJrWf9CAKHE99JvVgWmn1gSo9VZSNYNA3q+z7
         vSul8VXslgOZgTkK82WVeQRaMNaLoO3TnuMhmSMLZFCiqZkUshA/QIwpmQaHVU2lEHNf
         +EGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669873; x=1799274673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=TTn1VUtGV3an+umxZzNDTOpX8BSCiVG++3Cp/ANVbYCbI2SQ0/5TPms80z/uVKW++h
         C6s0Zd8+g/B845FUBlsM8a6qj/jfZUTAU+1tzZebuCjhnztCwa5lsK9oLV3xwRGwnON6
         NyIbQ0+EuxOvHMvwXuMn6afeO5elp8n6Hlo3nuic8RGlgVRTcdP8XPwyQGV3Auaah05z
         qIQ1c9ERWCotpNcypBDfMaEIumo+39sf4+zv2r4eIxhjFznBtOvTlv0TLHHdyQfjuvv2
         VsMVu4rfH1x50Ax2J2kJvvgviSbZnrkvqSGWSoN2QXqbyZl0gEg9dTn1OYck4RDZmxJk
         FVMg==
X-Forwarded-Encrypted: i=1; AL+hErGngD7J79S42/Ti9JzP5lOAQay0Svy0w4aFMJO/M79FLex5bFyZ/kh6//1OyQJBUmm+Lz51bz0ljY619GTJwA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhP2v1x5sRlYYn/UX3rUpg9i1Rr5BjNlK4MOF5ek3KsTOB5LmR
	VagH2Z+++JRjvJjK/by8vo5SWK5Fbw5ZSzfmnM39dtpHpior2WKyvFVTg/PZdOrq+PU=
X-Gm-Gg: AZFdTZc5FSPAfm+zvkoSjTBBwAMRa9Bs0K0duZ8ZD+7NfjZZHVm1910ogI+jzAi4XbD
	S+9LVTzCvLwHH9Wty0IhQFZdqJV8viEuAEeH9r03DoaraAFSZ0bwLIQdaN6OALg2n4LGDkCQ0o2
	459jOfjU9dK6izB1D98lFOWGOmrKboi/vx9Wvu5RLHa3DgyZTCdGoSceAGD8qK/CDIoD2zR0iis
	SM2FIKxCY9wmaKimHE0Of1OyHj+Or6kBmc/n/iGR3bV3SOMDLjeDr+nVjmdUYg+EjFkfMU0rdT8
	IH7NXjmtRfo2rY5Xhv9E/3LswkHenFjPJJ9DwUgSairaL9bL0VFAp0MGsW4aVgXdX4UTNFNGVmn
	UTzENPaBMXXQXMe+aWbIpu9BCc4bFHjvU1bgIzPzZ7Q+bMT/AHiVdYE6U9dr3KaNA+ydskqHkhv
	vY8PsEviqsN3Y8qPeuMEcnukewOBhvq1weKFmdEe8GSmMIN09DPw6wY8O58YZl9WsnmtH9mRZfO
	+ZBMNctDB9RT0XMsAF0XO6zxNIjzH9kVBj6VnGy0RzR9NA/lb9LnZ4fPv0zCvEjv2HJMQYukTia
	EDSJ9K5nsBUHUqESEPjSCmyMF8gr2zIGz+48yrCGOsBlfug81R7jsFTwmEuR9ZYoghmBCQ==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr454100885e9.29.1798669873540;
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm868592945e9.3.2026.12.30.14.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:46 +0100
Subject: [PATCH v2 11/15] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-11-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rGKmy1yr9O1rd6FbCbO7ABbNyoO93hwAj+cPcu/tuRU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVIVhguEvr9gU1CJjfNaof5+0bbTKfty1DbdyWBhv
 lX48bBuRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACai8Z6Rof0DK9fMlmn297Xe
 72968qtnl+JFl/CWK97Gb5csf1B96TYjw84HUtqLPqZItx7ZL/V3pphMwcZVHB7eKU9vSN1U636
 eyAkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143115_061416_30F0FE41 
X-CRM114-Status: GOOD (  11.81  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The peripheral clocks are pass-through clocks, but they have a useless
recalc_rate() callback which only returns the parent rate. The framework
already does so without the callback. Drop it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
