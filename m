Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEC5606A336
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 06:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xe08CrXM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvjNsoX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z/utoOPbZqQGAIp3/jQlfOuv1vg9dNd2oKTw2vCp43A=; b=Xe08CrXMtMQ/A0xdzAq/jbu+4V
	nIqT9wh5mpSX2lCTQl+QmAbBUEW59yen4c4TxlOkQBL2g0e6bZE7OWSlB3OCr7aMOgcErVFA7U9dO
	bMjxV17WBw3/8qZ8wzxMIos40suFRkLUj5g1ttrhpl2yFqmqZva6yRJRP9o0eISfiQrok6BUUPdB2
	l52daRLDLsDH1mS6cq2ejyh+fCQybglKsirQxyqSBVl9johiIiR21iAeQrkqM0yi7DBjFN4kW3bfp
	1R13+bChUB394xE5tNpVyqqL7ue7fpRt+GUCmBBxMqpYmACKkCwCm01qShO9IQhok/8aHsMc3M/KE
	IdebyT1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjRe-000000024rM-10fW;
	Sat, 05 Dec 2026 06:40:30 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjRa-000000024qQ-3W5N
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 06:40:28 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-386bd881d39so2983599eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 22:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452826; x=1797057626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BWxhzDUuEapzHv348rvIIcraL6BsUm2/pbowmnBmNME=;
        b=CvjNsoX6iIs4vSYMN0sgaDn38BTbyOPdPn4zlIfPZsxdPDbG/HU8gDS/4e6FP1OjmF
         u+0WPeqkwtyG5xhlGLp9B5QQIbXQxkv1bV1feupJ4TYX31BE5Zvb9921M7VyD188/luU
         nVbyYyk0nZcxr+2GNmDKUcSbLUMcaPvJjWL+26g/jyPtvDj2CORlGXNVAE8E2uK5ELmA
         W7hvoh+yapiI2VU1FIpT6CHCg/7wi61Q0NcPtOj8I/JTT50g6O15BflW1MCyGDjxxCR9
         Z+fyxDP2cSnWhR2LD+QmD/a8zd1qjL5lIbHo/wosH1U59n0ItTlh3mNxZvMPrKRC4sjA
         OArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452826; x=1797057626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWxhzDUuEapzHv348rvIIcraL6BsUm2/pbowmnBmNME=;
        b=jJi7pWK3NCJZMNqpeoSqnpwR1GBj6D9qGiOmBSHR6tPDnY/lwiTY0ay+8YqyHvy3ha
         8MmOrslpp9jtIJaoeb9DOwhKcZ/FA3RT3LX1aXDSx4cIZLTQ7gg/jz1jJkuvng1A4qnV
         xRIuKuKOtnewvTT8dOSeT5sr2G748eBcu7j8eJFUxSQIqyxBTIK/luI9r9dimygRawO7
         t77pbIJIUPKSEL3Id6s+DqI6AQuMfnrLyWOgDZJgKudET3bIAOzhUje8kKWKRm5P/8Kl
         pTvPeIbUloNljVyIIjWyu6c3v+mzZ8TTPNiyK9SbPgLfQlhAe4NZzqRCWwJMK02zmZRQ
         dfGA==
X-Forwarded-Encrypted: i=1; AL+hErEmA4nwykKm9A+kCR2mP562IF7xT1kicV9Yh6TlCEy5GRxMGj8hxFwyvk3aZTqaMiIpC8jjFg/Vt7JRYZ7Ndg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJB7tU0gGOZ4p/hprBVfXOeljNhoZG6UGgWEZSDyTunCA9/6KA
	kR9VLHQsPAK041Czs4vYVOO74FO2lNUjj7n4Lgd1SmjpDqfrNUzZF29Z
X-Gm-Gg: AZFdTZf9UMPVxqXwsw5ELvdSFsJTWQhvg0vrPTIVRiaLNooBti6WxOQOu1u+f1qyNzO
	S4xVdzFdMUHjZ83Ws6gBLor+vPuMD867YWS0FyKmGtuNZ4qf44axxJg/ihktNbTVQ2B6tGGEhji
	Fup7lhVM/NvApdkOJiJMz3WIvWiHC/mpj/MXQQsy314NiBUuUw411MlbiVj20b410X35bTyYwcG
	ru3Y7JGqYYg4D3c3/Du3aWSfU9bHh7hEwYs9J7BwJMlQpBRHUTa2xKx4J3IHM/8nYg9zqkU7hx+
	S8jti+43AENcLOEWOnkwuI7U0jy07L74OYKM7iEjOf/c46kHXns+Y5N7kjC/dLtt19MLGLYDgpT
	m9yTjGL9iQI8O/pb46EyyCvl31uZfhFN8LCeViC/emaHiUKTdpWsKf7WNCCNmxnDrNNrYHEvTKm
	CC6yeY15u8Jq1dBswWmzf1pSUwgyft2JebVcF94W1yt3QQrf8E+DqfsnOl3r433xNwyEZZWyELx
	VZI9fl7vmiADWaheShPBr6FjtxchpFzOYQvigU1LqT4H6S8941Sc7GDCsqkdBGM8SEC+rio14Za
	ho0tnpwFPB54QNkhdiTQof5HaWZbAJVxtVcUcUQtCWopHPG6lyFIFd2rTHX3tV7kxXqX
X-Received: by 2002:a05:7301:d805:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38751fc94b6mr4240814eec.3.1796452825882;
        Fri, 04 Dec 2026 22:40:25 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14766308eec.24.2026.12.04.22.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:40:25 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Fri,  4 Dec 2026 22:40:16 -0800
Message-Id: <20261205064016.2525825-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_224026_928716_C6427447 
X-CRM114-Status: GOOD (  14.49  )
X-Spam-Score: -1.8 (-)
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

When the DT node for a CRU has no rockchip,grf phandle,
syscon_regmap_lookup_by_phandle() stores an error pointer in ctx->grf.
For rk3066-type PLLs the registration code then selects the no-rate ops.
Those ops still install the .enable callback. rockchip_pll_enable()
calls rockchip_pll_wait_lock(), which passes the error pointer to
regmap_read_poll_timeout().

The only way to reach this state is a DT error, so the harm is limited
to robustness against a broken DT. Add an IS_ERR() check on the GRF
regmap in rockchip_pll_wait_lock() and return 0 when it is missing.
Without the GRF the lock bit cannot be polled, so the PLL is assumed to
lock after the powerdown bit is cleared. The set_rate path that also
uses the GRF is already excluded by the ops selection.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 90c590254051 ("clk: rockchip: add clock type for pll clocks and pll used on rk3066")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/clk/rockchip/clk-pll.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index d371c66800df..88bced1915e6 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -95,6 +95,9 @@ static int rockchip_pll_wait_lock(struct rockchip_clk_pll *pll)
 	unsigned int val;
 	int ret;
 
+	if (IS_ERR(grf))
+		return 0;
+
 	ret = regmap_read_poll_timeout(grf, pll->lock_offset, val,
 				       val & BIT(pll->lock_shift), 0, 1000);
 	if (ret)

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
