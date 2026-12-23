Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B956606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=obBP144r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/Ux+qrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OMpVw5PkEFtlyFx0Eag6XWwJ6qSDbUugj6K63wlHCrA=; b=obBP144rmelwDGkqUqhEu7TOwy
	qlOTLtMrRXptDnyfgKRu37Bj2xuDp7InEHiE7VxG5eneI/PWL0JNgI8GtNKZizTqZyuk7pkXmy0Qp
	HSdcWQdcFCfdI5zpLwbNj4XnRv8KW61PbdiK8crbG54QVsvGUFXSVku0jVVYuiTpmX0xCZPpNF+MV
	lWJ68bFDTlgsu2YsK/4e29YO6hUDDgbX93LpDSuKiKoRl4qcx4A/D1koACDClxxmUpWZ9n3xIY50p
	8ar4k0v/FBYhhqxNEGNMVyhHyjE3C1OyHBssXf+vVy0VQ/xY5Drn7h4qssozv8Vaq5dagVLk7R6Ww
	2Ja7gY/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpQ-0000000DNfE-1bJt;
	Wed, 23 Dec 2026 12:52:24 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpJ-0000000DNao-1o6E
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:52:19 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1104302a12.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030336; x=1798635136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
        b=q/Ux+qrt9neaDYRjlbexQPCmyCnQDQAJY6S1r7vHim+BLnjQLCWXg02xmI367dvvsa
         sV/eK1lep4PHIyhqq000jZHibd0MXW9zplzCzwdwfBay58rYJ//5MdL0pdHoj0m+EPGk
         gK+fDxPSlxbudui/nkCPAC77zQuZUNO0R+oUD9nJ2rZn5LJoziZIgpWrXsjKOici9u7H
         u1NDInxYFcSOvODbAIqMCBON/LA3MlyFGeqXRDcScu+PQul8j9FEGYcjjArzxSb3p1of
         cuNVG4BBiS23VHU9ZM4yc8X/hFLfnXiIIhIyIYHjM2bzdVcL8dzr0hm0YfPU5p1HIFzO
         ScEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030336; x=1798635136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
        b=pYD6WLubumvH8deHNcNBOArcwNlMK5Zfey9LpfhGoIyNyVZE6lo5HzENjzGMiNWXIZ
         5IzqAxPg9wVIvilqJkEjChEXNql+N156GVIKJrnEydE1lTOYlsa0ijrLoF/2eeFaCDWX
         hNuBmKuV3xa0Rn6HKP92bgpQ3PxZfzwLuPHWdlKNG+74B1SG4Qfj9V62R9avK45gFSH/
         JV9crq2+7I8mI7lKCtNEpgjgGjU1N5rTTfeqDcRUemPNy0LamZKxvJd5n77N4O+S3t2d
         evSxjYD5a78xqs3WcH9w3mEegXqjqs/7UHFzqROGQVukK5Xliyd222yWRrmNANdjTix8
         QoRg==
X-Forwarded-Encrypted: i=1; AL+hErGVTuKCmcRANDRwIz+47iN7Zdi3vLTwej3lOkGIjHcUFEm/gq7QkM6aXW6PCxyC7hKRqqfVL7iuaqFtZIjqrw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFLiPxAOnJ+XGhHatEbLp2Nl69DM0mcG5jUaTgCaL0Ec9lIScKe
	HVrHj84Wew1zyIYz50WrniwohggVp3x+hEL9u4kd8NQjI0jCjIEdMF3j
X-Gm-Gg: AZFdTZdCBS9iji40KFPzwq7SWPDLbNA4bjrtepwLkPuBDqAE3R1B81CI8wDFWWPHVkp
	95SuIEYYCKN5FtaqZs3B3MMccNvuAGrIgIPK1ZthoKpwLuPdQVpVESGQBnut/kx4Rhpa94vx7Y/
	aedN74s9/fgD2FXd0nXl2IKTwxe6FVa+Jq0XM4MJWio1vSJHTMYGHyA6viT/Jhn5Iv71k8qD1in
	hSLsT0xgCDNLVNbLedb/e3Sr9qonJw7uVQ/6/Br3msVzc6pCe5621s+NUI+NZSCwGa+PgO9fIE3
	DL+EgW5HJF7ht0rolkDnmDk7MQnMlpAyhtG/WGqi2S2LUW5e7LQzQpCr0sszOSEp/6IcIF7cLA5
	n8rGTx1FnktoZjzGRYlng2OgiGC4p+VMaQmjC857FjpXQUC6374b50zZIJgk2ayLzE41G8ytSEU
	wUDy9ZE5Q8qecvbZPIe6mLKDlwFKM35AOJrQxcxSUeTnXXOrKFgseakSaZFXHFH9Szb0B/yADbF
	PCnbeU3C/osgio4hEKhGxSwiJTiUTDJhHhc8VfRIZ+F3HEZehVUMisUuKH6o/Bb+9k0aqz5EDX1
	6ucYgo0vpZxJAREJCgD9VQ9IQQthPLyBdinzRI4080zhbd5Rxxs7naix3ILx0Xv5F14tDPqmgJf
	pJF77/Bzv/562xR5MX3kxUDqV9jGIYih4Ui0DOTl7nBp50S4fcWTQyMnfuukZBFOOSCQY2LV2zY
	/opAfcNuorO6kV9gZ6RKf5rsefUQ==
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id 98e67ed59e1d1-3bbbb48b4b1mr4839956a91.15.1798030336385;
        Wed, 23 Dec 2026 04:52:16 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:16 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: rockchip: i2s-tdm: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 19:52:00 +0700
Message-Id: <20261223125201.4888-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125201.4888-1-phucduc.bui@gmail.com>
References: <20261223125201.4888-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045217_483851_9702BAD2 
X-CRM114-Status: UNSURE (   9.35  )
X-CRM114-Notice: Please train this message.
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

If regcache_sync() fails during runtime resume, the driver disables the
clocks and returns an error. However, regmap cache-only mode is not
re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while the clocks
are disabled.

Fixes: 081068fd6414 ("ASoC: rockchip: add support for i2s-tdm controller")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 9f575d12d11a..270a72da804d 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -158,6 +158,7 @@ static int i2s_tdm_runtime_resume(struct device *dev)
 	return 0;
 
 err_regcache:
+	regcache_cache_only(i2s_tdm->regmap, true);
 	i2s_tdm_disable_unprepare_mclk(i2s_tdm);
 err_mclk:
 	clk_disable_unprepare(i2s_tdm->hclk);
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
