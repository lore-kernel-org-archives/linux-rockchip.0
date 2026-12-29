Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A569606A68D
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OgpCGt3j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUrWa5gm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9J4VfxNar+q6E3sRGoagTwNz56NQw5/BR8MgjjoFRmI=; b=OgpCGt3jUmYufOsvh2VldxL1DA
	ly7WZsj2TTPUDaaIG5SVCl13/QWrIhWuEx00SSvDAuDHyMqrplwwCr82+9a1zzXdRNsFIhHt9YqXS
	ur51Pq7dFSlC2c3XqdxewUEH3cynzKe81VFyiieJoFrXqrEbC+hj4UgHrSsrIB68O6CH6O7QcmCA2
	vNe7/m6gzXuHdkE6V7FZCa/UenCEzQ7tmHOLH0tvVKzQx8M3Jm7NG54F+dpqkRWoFxiBekoi0hHjo
	Upfqn+SbLDbxcz+MSVz3WtinS5e/XVOwv6dtyV9fnnIZCg1Vl0V+55fpqyAUWqs/N4Qj+Gr2lmWOA
	K8qL6uHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLbV-00000003EDr-00Lv;
	Tue, 29 Dec 2026 01:02:17 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb6-00000003DuP-3jiN
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:54 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-7321702c4f9so3211062eaf.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 17:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506112; x=1799110912; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=fUrWa5gm3wc+zMwvqRqyvOIGnWoyHbwCykD4+afbp8tNzvvDT1O1pj+1381mU9RfAJ
         1QirmmbznzAlIkqB+A8bp0CbC9/yt+RSV7fdZvuMGP/qT4BEmwsxBmFlCYtHa2rON/5v
         GLaiZC7WubTsylYVHiWeFgv4j7C8KSLgTKBTxgztadXrMO98DxGc+lj7rDDkQQGRnXIR
         vSU9zbjU4kbrPboX1PJXJ4p0oY+7/9gFYiRb5k0lD+bzf9PUKq0XVI7N801xwBWYnOK0
         t8ehWPkcn9XB8Op2BqF3cW3iSzeEWtYL2EAmSG4hcmt4AitDiHx4RXCxGLO8fGSoAZxj
         UrzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506112; x=1799110912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=QzrZaiIpoC1dQQADSNPdZPrmb3U07r6abDY50c8SOOlNBdBp/kYUzBnmLD/6yoqNxd
         LKbRZ4EC7CY0m8ttr/Jn0UHJ0BcLiySKYO65kz4llbXITvwALNbsmZy57vR4TiVQ6CUi
         uAvhT9/xy4L2q+a/pXZRN4/UTZAS1ga25p5uR26/iV6koSFfvTNibvB1tafwnZOnoZ1E
         d15c8g2tBh6rAqN/tpExr61c9LvygAcMc3idwyHYwZUcJfZbu6VDa7bz14/Yicbt+3lG
         k/QXEWhB0JU/pRYQfkA3rlEwD7TqAymykx8yjX3DX2XXio8wgD3opZqfV/a6wt4/63HZ
         8OwA==
X-Forwarded-Encrypted: i=1; AL+hErHQvqThL9TmJqywG5Woe1tL6fGa5AYebaW9GEOlXeyzUQK7s7ZsiRcJ+gKG4GK9Gu2YxbGQPj5PIaSKGjSqkg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHFeuY8WiHFh0lHxB++uQjLsQ4a2lNiOePbqnIxH+1E6ZI+bixP
	FL7v5cq0XuLFfZNAZPIo8lBur3PsO8uah6uuVk/dOpDlnRttC2VAJ5/U
X-Gm-Gg: AZFdTZdOgWr0zKpbfmCf57fMtWPZuvS0/ADFHacPSsuWwyyyft8uuaeOIHLHCvEYy7o
	AKPwkuZjH8PRxFtieUBXc5BbuVmmPm8AIq2tH+ZhGHCwO6L3inVYy4DtoUa5m8H7Pa3ZpuyOqF0
	ppks5KhJnz6Hqg59SAZldZcjsuqLqqCR5+RUrmcQeyi+Bd0ZHoyjiHCgfMBotPC/UuLPU9DPeXn
	ngzCBYcZjZZk4zrJFfSUmDi1NVnE0J45JMwNw+DzY/cseY0TBB/JLgYHUA4Hk8mNGveCtQplWdd
	wU2DhNllMnaY+UKwPjX03wyUmpe+aJl8pSKJtGKe4JAPnovE+PcEGKqv+hSA096sa6WYtF1EDwm
	nrxLmIcq9dyjMQHQGOEQfW1IsbxuSnJRkJlVdjlwwy1m1qUhPrywcT7mig+4h4uyyFTJbzOMONx
	hlfXRJ9RD9hBYzirEq3pZUoegTlsyLpFXdPfgzixbzLCCtO4D0Rxrqi1ALF4PEmPAhp7ULfESsD
	CnTFlgOaMHS+G+7qspI1KwNVr7jCqB1VnkkvzPSYOyEhEMFyxIACStyyf7JaNvKUJ+KsoKFwtYC
	oHE+QlaeVJ+MkLlGLm8R8XWCHMmEm7aDrReZnI81w0+aD0zn1GNimKB/SLbAHCknLmDt8kfQ7tf
	i8Y57nEGWn3SvsUNI8PLWY35kj4wDQeCnE0YkfK+vMeJgtoszbdRgVK86s2i4Z1tFxCTx5CDIJT
	D3wOnd63APurpI8gjB7L+/rTgUK7DctoZOjJtcLQffTFJfUwdSVk50tf0VcEvpSTazmZLP8SI/Y
	BoZ3zLNubMuxQdoHKQiLjuiEBI=
X-Received: by 2002:a05:6820:f012:b0:71e:6d0d:f9a3 with SMTP id 006d021491bc7-73ac319589dmr12554297eaf.12.1798506112117;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:22 -0700
Subject: [PATCH v6 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-15-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-arm-kernel@lists.infradead.org, 
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_170152_989463_6FBE98B3 
X-CRM114-Status: GOOD (  18.98  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a clock rate increase is vetoed before the controller programs
its dividers, ABORT still enables the peripheral clock and rewrites
the tuning and divider registers. An earlier notifier may have vetoed
the change, or this driver may have rejected the proposed timings.

Reject a zero input rate before calculating timings. Reserve each
validated change and track the input rate covered by the dividers.
Only a matching ABORT can undo an increase programmed in PRE.

If another notifier compensates for a faster parent, POST can report
the original input rate. Recalculate the dividers if the result differs
from the rate covered by PRE. Keep an enclosing change's dividers in
place across nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
---
 drivers/i2c/busses/i2c-rk3x.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..972378aa4ab1 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,8 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that reserved the divider settings
+ * @divider_rate: input rate covered by the dividers after PRE
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +204,8 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long divider_rate;
 	int irq;
 
 	/* Settings */
@@ -932,6 +936,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (!ndata->new_rate || clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -941,19 +948,28 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 						&calc) != 0)
 			return NOTIFY_STOP;
 
-		/* scale up */
+		if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		i2c->divider_rate = max(ndata->old_rate, ndata->new_rate);
 		if (ndata->new_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata)) {
+			if (ndata->new_rate == i2c->divider_rate)
+				return NOTIFY_OK;
+		} else if (clk_notifier_is_prepared(&i2c->clk_guard, ndata) ||
+			   ndata->new_rate >= ndata->old_rate) {
+			return NOTIFY_OK;
+		}
+		if (ndata->new_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata) &&
+		    ndata->old_rate && i2c->divider_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
