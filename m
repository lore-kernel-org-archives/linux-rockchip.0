Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E146606A333
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 06:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eglEkBPJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k84xvThd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bfp1O6s32MN9XOOF59wysXoixQqpnclfc2gkDWUQ1Rg=; b=eglEkBPJB+G1yV0jjZAApQINsb
	5VkO0wE2S44NA/jWFKV+ghIxh76WRxBfNYh0NcUZcgRLl9Ppcs5YiSjO3oAmQKtM9l6XP0pQmp4gd
	qMtAEk2DcXjmIoMzg9KDHAX9dY/r1VFn/HoSolTnaigFERj1m2208b6ltt+gEOwc/95wUllXI0lcD
	PI7onvEh5yzqxvPtqJCBjICVT7ySokWtG9/tMriWkzLDqEyi0VF07WVxwrNaSoMCRaNiEo98Sw5rc
	aeqTs2sMcuyqyh8zJn40I1td8a/eBfEM/G6xjrnmn8OVTx7UbxaImKtDp0iZfyX1PTC54skkkWtXL
	iYcK1Ywg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAK-00000007ILD-0LNw;
	Mon, 21 Dec 2026 06:46:36 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAH-00000007IKc-3GJY
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 06:46:34 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38a822cad67so2510390eec.0
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 22:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835593; x=1798440393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
        b=k84xvThdoGgI7rRedajXv2dnJlglASG/uOvyK5m2diapZGcC252kfT3jBk7Sz9bUrc
         hc6itXPrqbVyqDIdvfR74T6YHebvWfc+SQTpmjXlE3iDkuXOZVCLxzrWjl5mcS5KqaaT
         9bg+kQ1z0Bd8SypXPUovb5xw0VAoh2SnJJthyS8TABYEhfV88pxdYi1l8UJCERqOr75S
         w2KsDF9dj+sY6eBzUhbzIUiWPD0Gq7woMwC3mNGqFGNxWZ3DKKMJ5EXPrq+YP/ztFY8q
         mq0TmpdHqqy7vpxcgr4CW8OESxuVSBstHH1snFId9wFsGe++4esnMo49QUCCnDFeHBHd
         RlDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835593; x=1798440393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
        b=A2aFlpspXNGM98/qhvQt16/QVspdGtctu6jEKTNlypS4nlT4F8MBvArPRKYkfPPzGd
         ysfuqVtGDjP3zH9t+2sd+8oaqk8h7yIXRGGCX1YpPnUIUXoUk163SCApCfHiwrlot7DF
         CeZI964Gk9klLBpxUjcP5CEnF4OACbzvtg0wZU+GpAFBPaTfBaJ+HgehqrWysAhRxTbY
         CuyJF1k1H3REYgb5yn/JWqv0GgKWMEYJNVjVBLtcZ5eCzhnz7sEGc9Tnj2nLrmRlYduz
         MBeMyw4304rhhKgI3PfxNKJvpr07J5o49Mdub7QrEpMchKHGjQNDV977smL8IG/qYWAZ
         ByZA==
X-Forwarded-Encrypted: i=1; AL+hErH4Pf6fRdRfdE2d6lR7wkZvXPOkAJ7Q/jJFsnaB9r3wmXGMhV8vAoCW6uZUE/Ibm7inQo1xvZICBmhzPLlXRw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOe+lh+1/6PeJAiV9u+8PDNqVNNk/9Nxi1j/1ZdX6OyWf3z+IK
	m35KW3F58Vh4BxrAWfZx0DQvgR50TK9x/pNb81DTnybdPa9pMBRK1Q+M
X-Gm-Gg: AZFdTZfLeBpOesdIHe1b51kN2F6tRKtTp/Ul+J6qzZlacP/pWfzD+/ZkRMyTZ5Mngif
	lx+tXSwz97y1WeRfeGdCZOsA43pU0soznp0t0cuCCT5AKMK4xquEJmey4+INQXXOnhTh1H+FZhc
	eBCltf/0VTP1HwMHKPJ/3OGuaRN3pXNCLZAMJtEinKFh58xUi1ep05RO6UThs9275pK6G/LzEbP
	rO0MhMdF4q9I83m7r9Svbp+nq3I5B8WRtykzJohbKdTR4ufe7du73GcKuw+NSliLrlbQtId3JZp
	uUm48doABdlLPax8mRJIee/ddNBcHVfKYdRa+rWP6N+w4Pkjc6UbinD6tftCGV5xeeN9r2W32To
	B+qqO6svCiHL9FB/yKO9msnlfhvO1WASgS5q0rS4xchiY3NcqaQOoByNiU8tCXLwUVtdornQjPD
	wH7fDV2V+r3Nzc41RcRC2I4ifEplG54aOmFfPVAc2l40ydBoUc6P6VnbzdjqEd78eiedFLm4WXT
	jUDMppovDAlG8leppzDAfTeMiWcCtLUnNhhA5mYy7u26QM16z4Q75gYwwz0wlzRq7xO6ti0rUS5
	cDJ6IpnL5ZObgsNjgkus+ltY/6n67G5exLVcViuQ5Gt/zZ28Fs7oizp3g2Se5NY78rE=
X-Received: by 2002:a05:7301:9c83:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a9a371244mr9732113eec.13.1797835592608;
        Sun, 20 Dec 2026 22:46:32 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:32 -0800 (PST)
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
Subject: [PATCH 0/2] mmc: sdhci-of-dwcmshc: Fix Rockchip minimum and reported clock rates
Date: Mon, 21 Dec 2026 14:46:15 +0800
Message-ID: <20261221064624.129757-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_224633_818872_D5C60E65 
X-CRM114-Status: UNSURE (   5.85  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rockchip DWCMSHC bypasses the SDHCI internal clock divider and drives
the card clock from an external clock provider:

1. rk35xx_get_max_clock() reports up to 1.5 GHz on RK3588 without a
   matching .get_min_clock callback, so SDHCI derives f_min = 733137 Hz
   (1.5 GHz / 2046) and skips the 375 kHz identification path during
   CMD0..CMD3. Report 375 kHz via .get_min_clock so identification stays
   within the 400 kHz limit.
2. sdhci_set_clock() populates mmc->actual_clock from the unused SDHCI
   divider (reporting 187.5 MHz instead of 198 MHz in HS400ES mode on
   RK3588). Read back clk_get_rate() after enabling the clock.

Both patches were tested on a Rockchip RK3588 TL3588-EVM booting from
on-board HS400ES eMMC with CQE enabled. OpenAI Codex assisted with the
clock-path analysis, patch preparation and test automation.

Li Ruijian (2):
  mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
  mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip

 drivers/mmc/host/sdhci-of-dwcmshc.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
