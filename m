Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72598606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 05:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A0gvi2sp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ5zzlw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4SdBYsFGkuZzOY25fa0/XMkr7c23l0lt3LYLbKa1/J0=; b=A0gvi2sp/7LWboEF5pkv09H9OC
	E01y4Lu6reqahyoeks0xxYeKMp05i5W1mZ7W4qXJPnZwvflClkyHvMqiVBtj3toDqEj0HCElpYQw2
	Dn0UimYnyWXszQy03vH3gqU735Yur7jRv9GjT2Z4A11o/e1UywU83JAbAKwIVJdzfsjIgJkh8dQXb
	dE6reAxx+VJdSp3KjR7G9Jl4wEmTHixWOANVgnuzEcnNrpl1j8s89ocCOccOV+35vd90CsXDqJeZF
	Un3gZuNppMjB7i31oebLtXcQ6FbArGf8Uy1X/LD2vhGPhs9P1loRlFYYNorSB+ZUBF72RTIsRHgsu
	HNwIejYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs6h-00000009jAR-1IYO;
	Tue, 22 Dec 2026 05:08:15 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs6f-00000009j9l-0Btz
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 05:08:14 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f7763c26e0so696925ad.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 21:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916092; x=1798520892; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
        b=jZ5zzlw/BXxlzR4hJZJ3TPr/yOiN+4JQkjZwotYXifnVOlaUL6KLbKJPHBQsg2Cym1
         +yY0Zq3kn8CPgZoX+tQD0K+e+sXQL1CoQ0d6IFzoeAQBLrVBbShlDRmpIHgCJRBNLncB
         0QZ1CYQYyqahqsOMDVTfG9R88jtFd8bwO4Zlw5hPPbDCOEj1Fm/3mM6O7eBeK0qosBSp
         TTs8b6nEzHJAVtO/npWBxorDJj+8qGiklu75OgxYp6L2GPyjif7Jn3MFeon+WCV4WjdF
         ed3XOYlX0cC7qe2OhvH1RXzx2kOV/DyoUtk3yLtO2iTJ5UIJJoC+ZRqcVlDfQ93iDsYU
         Vs2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916092; x=1798520892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnxGha+qENb6uHrSpLeI+Tm+bq7LzjwxhSX6lReHLUQ=;
        b=tltcqD+Ygp0wfaOY/5f9yJsemlM0y5PW1wFPcrzetahXAKeBQ0HKXPz7Fko0OEir1D
         swIYYamdXDru4qAeo/lL3/hd+CTuT5hAOaRCRYOKU4+QEItzdp+Vez9qSgmMLSJsmD/E
         7auMnk3jqtXG9vshBpizVqPbjJXszycUrHYOpzCHdv4m3MYsFqjYWJK0eKpfO2dbo4ci
         qubqsWe1C/ixWN4ue33WM/Jp19gFkay7U4Oh10opQIR+ygPvTf7Q1Afw1v7JV0N+ccgO
         2enslFxDWw4cbkcr3EToh1b7QWy1ZNCG+jj91a/IaUVEbiRUSzrxXu0YWxez09Tn6Dlp
         /ZtQ==
X-Forwarded-Encrypted: i=1; AL+hErFxCd6ApSbZdu6se/S6dYE3gpUXwdajXz4nM2ocKvIiKAtSmcKurTvywR50kI8r79HduwT9Yhs3gcKUOr5Yow==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdvspbvYqV8FL3PXFFVdafv83g4hZPI+7u3ICccjkZpwAyH9q0
	DvSTfuguunAlU40VJDhDYuKaAcYFywVhe4xizB8882u9CP/2jJpg4fUx
X-Gm-Gg: AZFdTZdkWhjgwgWJLqYyciffET9kiSRhsF5fyfTBxkD9JFWh3ApuTQycYG8ElA8fo+e
	Liu32iDWwaoia95NfsAN/dahz7xs6oXK2Ooi+W7rvHNbqFVHG52CWVB4BXf+MFNb9HFWe6sYN+Y
	NSc1iMIjE6GO/e3A5emLhvgC/6EpKkgYv7/QbUwV16QDExsleHmPU6wXxwVYRETK+3XohxF82lM
	B780EmgLosrajTKZwnUz+ri1ZACfmkl8HfPHowLQGKSAe4p8raeHlEwaOeWVgYAH391ivjhgcok
	UalOYAYBJ2XWx9KPEunvdHFzGsQUXp8TMa9+5tHwkJXKWXwUkxZFS9GZKvnH8jvHk/OhMBKovBx
	oUrme79LS7f+NQl8i4jiPzIRpwW9XfYsKV7lFz/T0sdvhvIx+anwBpiOIrDcX/Q1vogAOwIhRNJ
	NZ7beSirSDZllrgBVznNT3QnJrITtU7V4GPlRPJBde2VT0oCtMo4zxLcAnZNHFKPsKRnuJC0Vhy
	yZw4dVNfTcLYPvgejiT+Ex8QPsiZvIaxPI4rCrn00m+sbo9hT5XL7q6rI346KRrw2xz2HkZKSyU
	ShnPxSoHKEABM7gBOXuZIARQ00q139MHQae8kNt/oyjzfM25XHvKhU18AszGrfQE7eLtvPYSYDW
	fu0Z66c+Vfeg5uwEgQbZHO8kj9JJZ3K7KHA67G8A/FPpKKjCiPRUkK5wf71Btz43r1zGMmzmFRn
	xDpMWVrDp8g8w=
X-Received: by 2002:a17:902:fda3:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f772334770mr7575115ad.37.1797916091665;
        Mon, 21 Dec 2026 21:08:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm27892765ad.35.2026.12.21.21.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:08:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH] ASoC: rockchip: rockchip_pdm: Gate hclk while runtime suspended
Date: Tue, 22 Dec 2026 12:07:55 +0700
Message-ID: <20261222050755.42282-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_210813_076407_DFD98ECF 
X-CRM114-Status: GOOD (  10.35  )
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

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Use devm_regmap_init_mmio_clk() to enable hclk only during register
accesses, allowing runtime PM to disable it while the device is idle.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Compile-tested only.

I also considered managing hclk entirely through runtime PM, with the
regmap in cache-only mode while suspended. That is a larger change which
I can't validate without a board, so I went with the smaller one here.

 sound/soc/rockchip/rockchip_pdm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index e60cd99a7905..ad9fd2fa5ac6 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -601,8 +601,8 @@ static int rockchip_pdm_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
-	pdm->regmap = devm_regmap_init_mmio(&pdev->dev, regs,
-					    &rockchip_pdm_regmap_config);
+	pdm->regmap = devm_regmap_init_mmio_clk(&pdev->dev, "pdm_hclk", regs,
+						&rockchip_pdm_regmap_config);
 	if (IS_ERR(pdm->regmap))
 		return PTR_ERR(pdm->regmap);
 
@@ -617,7 +617,7 @@ static int rockchip_pdm_probe(struct platform_device *pdev)
 	if (IS_ERR(pdm->clk))
 		return PTR_ERR(pdm->clk);
 
-	pdm->hclk = devm_clk_get_enabled(&pdev->dev, "pdm_hclk");
+	pdm->hclk = devm_clk_get(&pdev->dev, "pdm_hclk");
 	if (IS_ERR(pdm->hclk))
 		return PTR_ERR(pdm->hclk);
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
