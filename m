Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A179B606A336
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fPQe4m03;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zL/hoJga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oWiF2YT2TeWCd9FRVrzw7I7xzCcd2s77jcMPZsOAiM8=; b=fPQe4m03+BBOiEmbq9pBAsjAIN
	82iNY3XRh2liDZRb8ZgkVvTXXPFx4XtRBA9duIzv9OvczYC186ciNIPnrXLpXowGe+twjXDc9aph/
	w8tfDavn+RNgQy/+xfbEyg5Nb1POIep/Y3tfaaHqO46Q1ypx5Zp/jU8/TJbzq3EIxeMO6//8pttdT
	i/943Ps3DfJabUGXhdpBGHI3qPMsFb5ZFNqnpaaM6eHBqXbW9nn0vLOTp4DEOFRx49025oPk/QmCM
	GCftJd5Y6lppuqzFLR+DIelhvlmhSDl1OIt2Ff4lKAW5LeQxVHkiQoPHz4Wbv5jY0eDBZlXoKXkzU
	i8n24UdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgt-0000000EHuF-3vvV;
	Thu, 24 Dec 2026 01:32:23 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg8-0000000EHFO-30hT
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:39 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-73d0b393271so1091932eaf.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=zL/hoJgagPadsFbYapUqP05RLyANoeh/S7RtEDMWJDEXlbtpILxXQO1GGKpkW/vsNq
         2+XDNvKz0BPDndflcT6sCs2x4famGptEVF6GNSUvWNlIj5yVNWKG+piS4Mad3VLnNl7w
         eWZY0os2ENFlsKiX5hOXVzBEwoRTLxfLBW4LqViV8ZrlAe/fsAwBMsHoL3GiLmwTVani
         y6OSatX2toTaHavQwmmbvubr0pRczcNZwJgtYNMFHK3aI5Ejsh2sOQt4oLUzUg/8hvl7
         +FCpxyQaNTbiwp+I2i7rubCF2MUbq2sUQuKZIh4MIFPsdYLVUKgHzUzt95ogREmB+Xhn
         jC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=f7swCRU7O4CwIvtkPIahKojDMC0vuIrtGyx6nhuQvs4lNyuUoNM43sv6jiyZhpRVYc
         pESWUUUHXW7TeBRuh7fhIN4yDDtLmwnAQkEyCkzpSwS+UisG6+Pwfk0ggVK209v0Xl5t
         71MlgJ3H1mxJ4LfAl07jxqakMRB4x9Dbky81ynIyd6CVoPFemqlXiogc0Z83JW5azp3b
         9YI/DZ0Fjw4lYS6M1qLtP6YZs6QkWEsaT3dq5Cdo+4IJzllGouSZqcqGhoL/4d6tfaX+
         fNbDi/IvwBOmsWEqARapAS6egeSQyWhpkong6KyMoJf/jAatCLKPUr8kHlY4UF6gKrA2
         GvvQ==
X-Forwarded-Encrypted: i=1; AL+hErEJxBiKARZF/MPVkxk7/HE5I5iEfP9t3H2NeABQCtbP00mwSx6d3qY5qqilScqtEOQu/Wa5tmV6YsrCBrHdXA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE0d90kCq9P2JQs37n98fyccfoo6ZKeJuV+5nzLAd3dZO+P8Nmh
	eEsXgDzoIPG6PouklxR3iJdHR/DpnhD5LkxfmnOsfjM+uiyNdDEOa7r0
X-Gm-Gg: AZFdTZebxte5d25j7qWdxLgdyO45ZcIzIVB2A+9I7as7A77DcmP6421gwGcS6dgzHi+
	Q4moCIaoaEvClgZZowaRcluSIiLHorbcAKqMwVFullM4krjBkcbGRuugOMqUbeqgJR4JJS1IRus
	jHOv6HwRCZR9pXS5G84+fQ4+96dWh2Cal0FiFM8oRLPN3lXx5nCMIO7SRiyCZgAjjQ++1mqN6hR
	HkU0DppH7B4J9lyWXhY/iA/LlYbfeOgY4p016C14XSRFzH0NTsYBATLqSlwf1g16QT20gr5cisR
	KzyTh+BBh50M3PnBNv8bmANhyfBkifl4gi8bZ+imllMhOyNQNxP0mvM1pGDkSWWfpp7dHKzkWwB
	Td+bZWaoIaYZCxYp4eivlQi0OAR+lPHjeDfRnrYa3pF4GC7ykmyX+rd/aS8DnqMQLVwz30j0dNh
	YCjCIL4FMIfZ7NWV9UiR99Pem8TTmSgg8FQ97+MHozENTvSGtEmP8g2zZshAXK+Q2+iaoHYjF1A
	8NjqqjzRjdJnhEAONkqXRP1GdhIkVx6J/03sAzWNd2rhVKLtQ80TVH+lr07rS+AQr8YRcj+PCTn
	bp5A14rnBdPRkkH9XfmQ0gVD5tXOGmwFo7xOxMH+DnJcH/aHXlrovpl0cSlKiF7YW29YTuX7vpG
	8ViJ7SgNVsXlDvUHoPWTnbiX+1jVMYl2GCs9qS/o+ZUK5RBSRNQmN3EejvfdP83Q33h9wepgJoK
	ku1xBkJor/NXQZ
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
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
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173136_781573_455E81D4 
X-CRM114-Status: GOOD (  13.02  )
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

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
