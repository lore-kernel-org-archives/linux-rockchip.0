Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA90606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 06:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0DuphelQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wA6YdMFu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5yn34V2tLAqzoHaJQVs6SUizGY63JytUNL5c0gTxcFo=; b=0DuphelQmGUO7EdIAY+aCxLF2e
	98A2HzR43oFr1lLh9KdOOm5Gq53YqIaesDv4QvRJRbAZ2fz7wHe7HFG674fmC0MlhoJ1XNS8InMFw
	ZiF+dHBBqGDXKCht0R9I+rpBWz0X+YywZ1w+zbvrNYlD78Dv6nRXBNUGD3Bm4HZFZOBWtNSGB9DUp
	LFoXElfKxfshxSqwWLjOaXxUTPYAavKSVcbEhqs7StmnRMc/U/QafWoOb4esVqE+GY1knYuhRmdzW
	DtlMoXF1fhhX4kCsfv/FWeoZNfuh4z/3gNc9vLkBaJjKcmpoiibxSTi/Pjc9IUm/1wElLxVNWGrMw
	uomn1c5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAS-00000007IQ9-3kIV;
	Mon, 21 Dec 2026 06:46:44 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAP-00000007INq-1bir
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 06:46:42 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-38753d0732aso1266175eec.1
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835600; x=1798440400; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=wA6YdMFuVo4fS0LCGwfQp8nQvmOURKe5JaoheNuiazO7lgd4c0ZsGb8spQoEbTJtDk
         PCOX1GZ3Yq3xFvjVeXnYfhUjn7O+NRJHEpDHDlKJ8FSxbyJMVPMpJEmYd6wpSA2C4qfM
         W2FMuBmRf4uOAFT5hn0/kiuYH4EqJZVwcR72yw6EMUV4ldDfwshmuvKmBMduj8i0RR2Y
         MO7mLpTmnIsxhh9eupEpMQmzm4psb3Om3Hw8tufnjL+/uhCgbL0pYe+xJT3Cm3ChmcMb
         VbFmATBZgj8m63L9DLJSfBVNKjSxf2Heqe5MnB7U5OBx74ouvmjt46eU9oE+YQP2PME4
         FhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835600; x=1798440400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=c2poJPM2aFI8eapraD7x34Nm4duhCM+BYldqhLHAP5Hm+z8WyTwEI80HdYecAk46cM
         HqmFCtVNFbbGNlpVRIdVcWiLhvcV5q7DdZG+TMLqr7kwjKgidF80y+q4vo+fF6EyUDGK
         mEpXyia9D2R7jFNunw7e9+vuaTMTB4PdaEOPvtpREdl6VnlltgM2/h7ffI3pf9QVyAZs
         i7ltLNj8VADCYnMvAoukweJ422BV5jcIdhq5wBuRudTkGlS15sHFo2KsEgOxrXfmE+AJ
         oeHdyhQmyu2X9deHGnLVECQCeAtFgQ8mpq2A4KF65VPZ5fbhzgF4WWeqqvemz0s/+g//
         gvNg==
X-Forwarded-Encrypted: i=1; AL+hErESa5cArkKlSZq26GIELtBc/uV7to8AcF73pnNlSlanb8BR4fOsbl095aGynnl69J9w+P3X1hkNIuBj7nhJ2w==@lists.infradead.org
X-Gm-Message-State: AB4q+uE9uLRzL1r2GIKmx3uWs+yOyg9IF/lioBEaDzIWCmzuqC0UEBU3
	/YFrtTvZ3bTeqHUdp4gSe0RFMnxPrvgvsseMTntSgiTFlaNxQTrIMam5
X-Gm-Gg: AZFdTZeJH0EcGzrDk35OSJ0BlddtiqiMIjjIdUsyOs09HEQru6S/5PMb/ScmXiRgq9Z
	xMJZ2jEYmJSPdUA6pUW0oDBK0/5djlVTBrg5RNaKSsYjevjvo+MpgUwClLjmIPWfA5v8OmwJ3bE
	Ko1hrmGdDpd6kOnyBUGc3x0HcOZhdDCvag0C1MHiylehUNxqjWSv5XbS8Jc+aGFAsFC5W7TdH3s
	wFNS8ZYWki+goykujyZmO6We0DgUr9+wKjwZV0k38bXu+Ry+3OJZ7JrgSvOsKT5IG1wRX5NoUXc
	7QFQuGNTTFv/TFkBuOy2jPAcEVKBc57MVemGeAxn3K6S5SxJzTJ69zVj82+iNLDNekRVLGVNyBJ
	LwQ7BOio4F+om6OwIRNBNbmzS7pJ53/wAtblCB9TCgqegK7b1d8r5tasQIHbXQEK0+G7EumidEF
	D3J9qEfbbX7WyTLIKTdeupxBjDEdO3IoH0WRGVndv76qBMlulmVp/dXZq8FfYdcOGcmeOOM9faW
	OirvhVggiZaWtLt5Z0w9qn4cqGnjrEu1j25UW/kG+GKKoUG3x0ZT4T/huRqFSgiawShU/t2E4XD
	8Q7X5hm9OtiodageNEBCI+1WSZAphkOH4worA4AGudIA8A==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr9703257eec.27.1797835600259;
        Sun, 20 Dec 2026 22:46:40 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:39 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
Date: Mon, 21 Dec 2026 14:46:16 +0800
Message-ID: <20261221064624.129757-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_224641_558938_A392AFF0 
X-CRM114-Status: GOOD (  14.17  )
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

The Rockchip driver reports the maximum rate of the external core
clock. Without a get_min_clock callback, SDHCI divides that rate by
2046 to derive the minimum. On RK3588 the maximum can be 1.5 GHz,
giving a minimum of 733137 Hz.

The MMC core then raises the initial request to 733137 Hz, bypassing
the driver's special handling for identification at up to 400 kHz.
On a TL3588-EVM this selects the 24 MHz oscillator divided by 33
during CMD0 through CMD3, well above the 400 kHz limit.

Report the 375 kHz identification rate already used by the driver
as the minimum. This lets the core request 400 kHz and the driver
select the 24 MHz oscillator divided by 64.

Fixes: 49502408007b ("mmc: sdhci-of-dwcmshc: properly determine max clock on Rockchip")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588 and eMMC as the root device.
With the same DTB and temporary logging at the point of issuing
CMD0 through CMD3, CRU_CLKSEL_CON77 changed from 0xa090 to 0xbf90.
The mux selected xin24m in both cases. The divisor changed from
33 to 64, and the clock framework reported 727273 Hz and 375000 Hz,
respectively. The card enumerated in HS400 enhanced strobe mode
with CQE enabled in both boots. No scope measurements were taken.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 1ec3256e2db1..66ce9d049ef0 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -439,6 +439,12 @@ static unsigned int rk35xx_get_max_clock(struct sdhci_host *host)
 	return clk_round_rate(pltfm_host->clk, ULONG_MAX);
 }
 
+static unsigned int rk35xx_get_min_clock(struct sdhci_host *host)
+{
+	/* The external clock provider supplies 375 kHz for identification. */
+	return 375000;
+}
+
 static void dwcmshc_check_auto_cmd23(struct mmc_host *mmc,
 				     struct mmc_request *mrq)
 {
@@ -790,9 +796,8 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 		return;
 	}
 
-	/* Rockchip platform only support 375KHz for identify mode */
 	if (clock <= 400000)
-		clock = 375000;
+		clock = rk35xx_get_min_clock(host);
 
 	err = clk_set_rate(pltfm_host->clk, clock);
 	if (err)
@@ -2060,6 +2065,7 @@ static const struct sdhci_ops sdhci_dwcmshc_rk35xx_ops = {
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_uhs_signaling	= dwcmshc_set_uhs_signaling,
 	.get_max_clock		= rk35xx_get_max_clock,
+	.get_min_clock		= rk35xx_get_min_clock,
 	.reset			= rk35xx_sdhci_reset,
 	.adma_write_desc	= dwcmshc_adma_write_desc,
 	.irq			= dwcmshc_cqe_irq_handler,
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
