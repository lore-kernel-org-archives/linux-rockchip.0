Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADD4606A33C
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fSx9wBrQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgVlhDxf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QO2AyTY+783oEODdnqC/bVfDnSlr4Zn5yN0n+dK7iDU=; b=fSx9wBrQHje4mUlx/D/YNG59nR
	hrmTpfHdqljvYB7hhXWRf4XwppMYbo9DqAVXBIrFwKaKxo9eSfXU74NlmE3RBEX5PLR92xU/9tXD/
	NDs8BavKGoqOEQRdEuhLfflSSy3238I9cUndAGX8f3UrNnZmJvvp6N12Rs4HXbXznSxDSGmB4L/ef
	OhC8pLHq8hJOljCCaNBJiLYzo7Q6NtFfTY2UjWoYVwX9ycvd//1lpP/8mdMI3NikjkpKysl6VEvor
	0Qy6+OBkj/l2w8pQ1Y4w8p8TgyonQoNMqXEx3TY9RLRHHNiWnYwNgipNVwnOXQXwDNRGgaoOh51SB
	4Fc/HcBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf38A-00000005OUz-3DjB;
	Sat, 19 Dec 2026 22:42:22 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37t-00000005OKM-1phc
	for linux-rockchip@lists.infradead.org;
	Sat, 19 Dec 2026 22:42:06 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-475920b9ca2so1034338fac.1
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720125; x=1798324925; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=KgVlhDxfQGaV6RD6H36pkCNuHcc8Jxy6aWgMKZHNxKShGXMI2C7uXeoadTrDlSEhzk
         bseMSYIf0tdUhRbdCTL/5nDGKGdYBGglyXjzJCjyA04kDbWjBZUyWq1/NVUDiFQJ8Ae7
         aibhGidnxh6AryJ+064AgNL+YQ4ao0TZp0tz3+6peP5HVGsIpjk99HkmxNXCzU2Z2UuD
         uLkkC8kPnlp0dqizFsKvChF5zZ9d7dpkX+Fg6Yc7AiZEyBIEz2wZgHodEdYa5ttenBg5
         MUDbjXrMv9UqEQDgGXJeJNGn00oLIp4SBJIVMwVsEK43e2KsKqb2ez7ISTj4PR7T/fuj
         vaUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720125; x=1798324925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=MZrwIvYAMxUg5jp3nwSfLlkKoLQQInweU5rvD5jBq5zG2pSfegMze9FZYEcg1wQdo1
         ZsjNCN6Wdxwux8rqdP6EczndAws4lGYBb44JRhScBF30DaHEjPfFFm8pnlPku2AuiAs2
         F1pcpAnW5pxYqXrOkzyabUri3vNIKU58rhhEl5hHtM5cJaQn9OaDm4nr+PCjOKq8IdyG
         QXrK9vCG8f3IapcgPHAqe/bE3RF5iZrGSpVhgy1bNUMxqSOlHkMLzHQNEKXH5dZa1XXr
         n5+/F9vnVqM0vkLrpxs+Rq80BfFcnfhc1OGRRhBQS6TwbV9VgyMgPLAZBvmPeX8W1pfM
         FSNA==
X-Forwarded-Encrypted: i=1; AL+hErFIr6ZuRCpLd8PUh0HVXWrMFOjUzuL6wLY18VyBjxdHFWfBCpPSjhzBMT8EyPLWe6TOG5STiuzvOOBEsIj1kg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGEWUml7Z/kK+mrn5zuqu8JnodUfzcWjHz9i4HV2qGs9dnRdLFg
	jiAZ0+E88o6Fh+/vyPJiNnwVEiePVG0KjKkxtAHDeR16fR2ZXhX2Uet2
X-Gm-Gg: AZFdTZeeAjML8nhWkMm7u2geS1zhPrDlfoiutd3bvt6i74HNuFA2b8dr5KFBkfnmWr6
	bLCSdishj0/R5+7vPRYvhXk0lxUXBP2y/cyd7x2zZnvmmnRReOWMRUg1MsEkIkYLnxBQgX5kdut
	90ZvcSxs9DcsH7tB2iPB5enBwcmA8KZ/gxGZWVN06iv9dLX2iSJ4gg85QEd/8vE27t/y2t1qEFn
	nMao3RA4CU475Qii1OkBxK4r0mTgVBn1m3OLTlcZKQTnlDv7rsWhnbsgl0muA23xQ1v1AE9g0Wn
	3Ck0K56Qh9iuJ+AsK/QOVU3/himCoerdzDjhRNgj4zHZAtBrxAZycLspbf9Z3w3MW+GY9jHpOmj
	rzF9e8ItocY8GqEOjhmNq/0XSvm2ui7DZ1/Dcu7+bHSPZBzCwfA4B/PLPo3usH6TMeNUp95HVwy
	7fOmJMnQr86tHOd1Yvte0r8D82ShP7wLrBOne+L7ZgRZ3CD5F30+MOKy6PJrWhn6kBx7cbgiMAm
	P/wXzFQ6enhg4xOD9JtQehbTTd0ehOayGnNuicZlf27Fn4NbOc38e6Q0fAmL0J74Xph9D+iupBL
	TdPIfnbqal6FqEoPUGxm2+Lgsyf1VBITLt8tqFZsylIUZ5rCOI96usO+NLSI+0wNXN/+acif1jo
	LoQm8ZsnMpbBm2Q0xviXxFj2XeYn3dglGzcM9IQfWRRMAa0/ysuS8GSP+5MVQdQpZJVgguzMstv
	PpqWaJArtL3wMvc9KBt4yXFPT5Kk2pDroUSgfe1sInDvg+Jmt9P7sldJ63noiYC9LWEUNSpMo9p
	FqR
X-Received: by 2002:a05:6871:c017:b0:4ad:5c5e:5e78 with SMTP id 586e51a60fabf-5126e437ef6mr1780659fac.36.1797720124694;
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:46 -0700
Subject: [PATCH v5 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-15-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_144205_503222_E0316877 
X-CRM114-Status: GOOD (  19.26  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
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
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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
