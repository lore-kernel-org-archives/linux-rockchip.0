Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DAD606A685
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ibMHkNTF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEI84fOG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IyVPQjZWUygW0p/S1jGUpClmYM8fIX/NlZ9nyIlRi54=; b=ibMHkNTFQa+Ppp5OetZm+ZLJSd
	yPI9LXzdaOvYJ43TOe+EnWv0Nr105IPzyqd+f7NexHkyHiNWnFGC8+2AO/QCyWFEK5gpAARe/+Ezr
	GYjSfEvVV3U/uVHtpiSMcpVM+U+3hac1sWdaeuAB2tTkfSWA/aAxvdyxAmCb8dk/8enOblf1stA26
	ZJyO6ZQCtWQ5SiY3zl0I9B6qdSSAo1ueONctdj84l8yywCRqMmwRwPLq5RaOUdnw878+Z64LgVSlL
	p/lGVTkMAu0a7z08iVx72kcJCt/P37GD/qumFEC/7U8ffgMDdPUighj7rawqSEts8LlLxcO2iUC8V
	X5y/qBUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgn-0000000EHjD-1LPA;
	Thu, 24 Dec 2026 01:32:17 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg2-0000000EH9Z-2UBE
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:34 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-86672d0af34so1044506a34.3
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075889; x=1798680689; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=NEI84fOGX0OSprmpj7kw/k23OEB1GKIYiw+hPStcHGcDRAJfAH53cOiY62il6dyu8S
         LoUApamODflWzJte4kLnvmsJWyDjC2PvD2p5HL7AEibAphBrbW3y5BVJid0DVOqN9JOX
         7RDXlasdFz42kheppWfn0OGATSaSHH9QMzSdEiETm+0+DniFeNom79KIR/q/0F7ivQs4
         uXOjNTZGUsWrwGE1sHZaGCE6gjkhaHUYun6YhWGodRrUuNziPKMoUXnzUO4cE96BJxp6
         Ct3jCt030VW8QNZPenCga4t7Myz7ia/P1r3GsJLqbfF08TFohckqBah5StZ2dhT6AWgI
         hb0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075889; x=1798680689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=YkNDCi8DBleEOa0m3sNCv2fw+5CR8nPL4De92JTKaGCO7mEqkUv+rBOwsZGQ9hPtAp
         ldrX68aIzeZjgsPLLXIPzFAfyPFQU0KxuCVhMpItnlsQ9PwV4hO24gl8Q7+XoC1yxnwJ
         jZVDewLwAa0yOCENNgWRuMulRQUbJWSpsiWgPPrB6mHFkvz/A+Igstlrfk9xBFoYpzdm
         e0XNAOfPlCafxwJ98svtbcmBYhzL2vJtWbH8fqb4PhWTjdZRv/dKpTXiO0XVF1Xj8fH3
         uO2yU7sQLrxBIKPevWx6tkWuT+VH3Jr+vVsed51mmFHJwLzbsbXnt8YBomGKt5LS2J3y
         seeA==
X-Forwarded-Encrypted: i=1; AL+hErHksPgADPbLxbyKBeUPik913cATN3f7Z7oZ0JBB2SLfqfNkukgaTSZ8rZYfPjjFm5aVo7Xq41qZK2+SAWpICA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHziRRf7J+s+ZAa4fYnSO1pCEv0azY8TtjGSdTcCxXxb+U0P/Oz
	A0+66cHFOnnZAELfixxgh6HwjpN3iP9/bwJiAYEItiAKS6sNQuLUu3Dx
X-Gm-Gg: AZFdTZf7JzxPHpoxF39gJmHcHFGuVpuj1QVp7VqdLuHXg0IicqNZVqfY5OhOntJl91B
	aYmm8SiL2gV+KgyLd37O+4j2AWtsmBbirbmaJ6j0H3zK3bqOmOT8CRmpE92H7sALYhs68Kv7neE
	Y17fPL6TlL7bBv/Cn2vcshHNtdWh/jsm70z9EZeFhv4jtJx/Z+PyhexQSKvCX50hnhH2LO7MEbA
	DryKSZfyYVTj8aoBmU62JmSKTNxO6ARZMCeioKOZOXrRuejuapF4b8yg1GlDooL7UYtEtuq/hr5
	ZQCqph6vm6jFnbSReUsX6CU6bT9d8L0tRvaeGEc+P25AgKGFPuB9+3kCQBCmZaaBN/2wJf8g0zz
	7NwpV2CFqPHEMtKDbPv0+GXcLujuduuY7tQ268JiAgLi6A+70JuWGyx0Fpi9YomLBy1w4VP53Sy
	k8cJ0oW7weS+OxMdiML4l8WNefvlqScG9ZnPZn69buVN3oe6SHOKHHPGKHHPJAjyL+o8SAX1ccg
	Uajh8awuA0SzLHuwFnP/A9j6yMiQX/KineP+3nEsruq36unniwvgOtKj9l0QPWDSVCgs/nbvwPH
	JQOWQn+5gI92ZO9fZrsi3zy1thEwOwvc93Xv1whOesIfyp9L+Pc8xq6zpIMi+m6RHFyYWo1MnYY
	nYOm2QBKPBV8ZGq6PphBY2xv3xn9QjpxTDebpSzcbAyvzdcGX763B8xLz9kb8iK6xFKV/9kWr0g
	ftyX5OI05KdOVXALnn1eC4GbVuoO9mFDsb+w==
X-Received: by 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr6272644a34.23.1798075889435;
        Wed, 23 Dec 2026 17:31:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:28 -0800 (PST)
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
Subject: [PATCH 07/12] clocksource/drivers/qcom: Unmap the event registers on errors as well
Date: Thu, 24 Dec 2026 01:30:23 +0000
Message-ID: <20261224013057.3518964-21-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173130_789968_062F11D1 
X-CRM114-Status: GOOD (  13.03  )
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

msm_dt_timer_init() maps the registers twice, for the event timer and for
the source. Commit ca140a0dc0a1 ("clocksource/drivers/qcom: Add missing
iounmap() on errors in msm_dt_timer_init()") unmaps the second mapping on
errors. The first one is still leaked.

Unmap it on every error before msm_timer_init(), which starts to use it.

Fixes: 6e3321631ac2 ("ARM: msm: Add DT support to msm_timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-qcom.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-qcom.c b/drivers/clocksource/timer-qcom.c
index ddb1debe6a6b..8154f8491310 100644
--- a/drivers/clocksource/timer-qcom.c
+++ b/drivers/clocksource/timer-qcom.c
@@ -212,7 +212,8 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	irq = irq_of_parse_and_map(np, 1);
 	if (irq <= 0) {
 		pr_err("Can't get irq\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	/* We use CPU0's DGT for the clocksource */
@@ -222,19 +223,21 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret) {
 		pr_err("Failed to parse DGT resource\n");
-		return ret;
+		goto err_unmap;
 	}
 
 	cpu0_base = ioremap(res.start + percpu_offset, resource_size(&res));
 	if (!cpu0_base) {
 		pr_err("Failed to map source base\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	if (of_property_read_u32(np, "clock-frequency", &freq)) {
 		iounmap(cpu0_base);
 		pr_err("Unknown frequency\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	event_base = base + 0x4;
@@ -248,6 +251,10 @@ static int __init msm_dt_timer_init(struct device_node *np)
 		iounmap(cpu0_base);
 
 	return ret;
+
+err_unmap:
+	iounmap(base);
+	return ret;
 }
 TIMER_OF_DECLARE(kpss_timer, "qcom,kpss-timer", msm_dt_timer_init);
 TIMER_OF_DECLARE(scss_timer, "qcom,scss-timer", msm_dt_timer_init);
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
