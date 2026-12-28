Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E852606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZi7kJPT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IprolfgB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CBdtK1GcgdlradN82TjPV+Y2x5t2CYArVCFJmP8wt8o=; b=oZi7kJPT/xJ8CJjj+ylblLIXkW
	AeJoxdC3cwWnupQi195U0GcNiT/FMEnHEFo2NTeE06GjfQ8hJdPRbsRgs7kfw6d3HAe2bFMwr+w20
	JkJ2ST+BjvKMuwG9r9KXnbIIlcf2uFijJQmCWrYtVb+OMoI00vgkU5zCE93vlUvPX4/bq00dOSqKr
	tTQru0jE5567pqMH6v77zq3RzKGqtxTVId+GyfXwaUW/cGHRqod66CEKtetOUjCQ8EjtGENDZtsoo
	lhu71OjP2gkpaMb4HexudGrPcrMBgSi6hNP03+9fm89yjXsl8DbKMtlOCjiRwMsgEMYXVS129jUS1
	tkN9HGIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gv-000000025WW-1uDH;
	Mon, 28 Dec 2026 11:15:01 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8go-000000025SA-3gw4
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 11:14:56 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so2520620a91.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 03:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456494; x=1799061294; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
        b=IprolfgBDtVgZ9UWs7pjYdjtyoE3F/FuiY4L/XYqPd4YXHVYvrlWnZJ64Q4WkohpEP
         q02EAAa5n5KBEO2YCayLOfE6sb//zy8oAk4B1ia22OKtLWd3Rw3Fn0MGuRE8+sCz3GVD
         CZILxNy9QtMDys6a7fvltggc3tneVQrdW+Y7WGyYKE15Rjt6YxjSQvUdrM9WFpejKtsG
         B0mLBLk7N6PMxDUtNRNPvINr6sdZJwbhIc2CWUc8sntPxHKjj2hr22slGYoUuw2CKL4m
         FsO8p/10/UFQLKbp1dbQQgNGdW6yvXz04hzgIvgxZbqBgYywwEr4Qxc9w+oPypcVWNRz
         N34A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456494; x=1799061294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
        b=Oa/05KW6XLd+AXBImmILJ8SGzQEVcn8A6d5QyVyeTbF+9b9WXMX8D5bvaf7cF8OxiR
         hHsq1dgl+PeIZXH6qCqRQslhaWjxPbMr5vU8Y0E1P5I3vcLbcfrRBqcqrT4TPPjNxURJ
         PAyGvOW/DXqciyhk+8e6B8KgE2i1eCmiuAFWm1jwRcGzhkA3WKOTFve4bFuql/HR+Bt8
         jXJV4xOH+MK7Dgj4+xF0D0+t2MgiJnF0g0fbku3lBJy0+qv92o+5JuLOpT88EBjJbgpE
         fj9orfx571jEYWUg/4TCaQx23qFT5iLZI9Kmgc7Fe295lU9UecmYu5xn8zXlLwYw3fTT
         TvSQ==
X-Forwarded-Encrypted: i=1; AL+hErFt/bJVLvo8FWBjcxXqjS7j+dsDdWRgTaIeTIsrz9NM0UQuXISOIR0IOA3JTIliRJ75mwpd6rwk111arLaixA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGl53wLhU9szhjqRW5zE1248iwC1y6Qg0UNSKvaxzecO0UAu5em
	4+QFaA0VfKQ0ao3/GiubI6uLlxcwdFWrWDNLFsw5Umj6HXvPGx6vhIz3
X-Gm-Gg: AZFdTZdV01Er1IaaXpqM81ZmvjD9nqmKH3keTomgn+OU4T+1hSQgHZvxmBp7u5B7Rnz
	GmVPhKYslgFV4HC6LjlMFP3de7Pli1VDQXICx53wAIwEA6oh6gdsI4YcBnTf1nvE/4DNJXuJj7I
	j1byLsccrz66RNdcApDGJaRohmelgkjSYkhfpghoA21hK05r6AuXiytElBWvb5XlpkUvmk5Cx+S
	Ea9Ubl/A+vTItI1tvL9UdtISNXF9uIco1Sv1SviMHY6ywvWzMpVMp9FemPn2A1nbufn0/YLc9zu
	u6vEBmfvvR78MwBGHqoSljlRaKHx2obcIJjoWvLSKM+jffw61K9osam7khnMdBk7f2y2tnn4dQK
	NzhrkUzWB7ww+brcDttuJwE1zp6jaLnsyJQUgkEdwWpdw/YZUPFqINhD1UiQzDks6fWuN7enK+O
	8cW+q46v57lHKkQ4z27JyGLZkAIVllQ/DHIEia5vqmyBPwltciI2g6k3oHj8vUv/a1mqYrQI1bV
	DcHsrOpPMnankdNNQlWUu/WUQINOv9nHjTEKjEJ0wr/rZikIxJKoxcA6YfYe1v0/USryh41OYWr
	u28uHI4PuzMCUiLNjLEZVPnrGS+eZPGpnEHxMlEh3strSIkePYziCd/KnDbyu487GWmM44WP5Mm
	AHUgj0/lu30CV3EwPAr7Gzi3fM/MHmiPjvJfflgvSY2setU3SUZOQUa5Su3FKFiUaCQ==
X-Received: by 2002:a17:90b:390d:b0:3b8:4c98:a1be with SMTP id 98e67ed59e1d1-3bbada25d09mr12558948a91.13.1798456493808;
        Mon, 28 Dec 2026 03:14:53 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:53 -0800 (PST)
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
Subject: [PATCH v3 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Mon, 28 Dec 2026 18:14:25 +0700
Message-ID: <20261228111426.153806-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031454_942675_3A185B18 
X-CRM114-Status: GOOD (  10.63  )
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

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index d518362905ef..0791045bb790 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -836,8 +836,12 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = i2s_runtime_resume(&pdev->dev);
-		if (ret)
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_i2s_suspend,
+					   &pdev->dev);
 			return ret;
+		}
 	}
 
 	ret = rockchip_i2s_init_dai(i2s, res, &dai);
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
