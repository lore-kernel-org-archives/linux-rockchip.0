Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2868606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 00:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqZ56lqb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLFJIY7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9J4VfxNar+q6E3sRGoagTwNz56NQw5/BR8MgjjoFRmI=; b=TqZ56lqb4gD1ubTHM0Pv5FM2AI
	0fxdA84pmR4HS1sJKQVQtdZkleoAbl/dwj/mlvz/M035CUq7o44brL/SsEF7/NWE4UN4CAleMoyM1
	Y/6Uka22EDfnpOQjbBLY6tD1k4RQ8fiyXq7bNKl83q2HpZKQvA0hfIub/8+0FzCO2Xa6qCArl32nw
	ndttyIPe9AUBpOIeELEdbwVAJRCZp587BCWzGocYND0yvyT6yO6hUvdXXMFw0MqWOegk3O8AvtrBP
	OoITZmCFZJ0Vx56JxL8Ipnq1Am8lNcNBKt3K7JzJDmCrUmQghuiviUROguZO2+tPp4FtSyWvbdPZD
	nCHgfYtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4RU-00000006iam-11Ot;
	Thu, 31 Dec 2026 00:54:56 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qv-00000006i9e-0Cr1
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:23 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-57309bd40b1so4360675b6e.3
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 16:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678460; x=1799283260; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=TLFJIY7QYNTMtKQOcmedTo92jJX4wgrp67lWNQtvry6GPiN8n3+GIpr8UcTUqpqv9r
         QaA2OH4brSkEFOXVlA/NrtrDYpvRB55wmsssK5ogc3lA9REBW02KLeWiL6w9MTwUDAIu
         5uuXysUh6xR3eQXYNQx6OAOjflhSBdhejYNcbiMdyk6pX9ttOv0TZDLlIStlzr3k9jW2
         NGehpowVoTQhB0z+GBoR05kWvlYTsqjWDA0CBmTBBKTPAlHOWX6myLtQAs65lHo8oSJS
         fC6UmAaxaXGhXpo6vSzXEEYKz9/Lwd9eXe2GCwhUh/kjcLp3QpMmWh1YQHihMSH1pL6p
         jORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678460; x=1799283260;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=1rDv3wjk4ddHn3j9F/mIDdnULkunP/X1mPikOTm4dhnPDc2hGy3eRgPHSkgKE5c2M7
         XEkJv3HRYjIVY2sIqwCTQI6oxszxeYyUolEmoDON4VopfSoPmGx6j8VDJBdwWbAZYcHt
         y83MYjhkByCWao9I4nbfwwkvme1ATIFiGJpoJ4WDsFTN8TDTxLjuhp6dIdfnDG84dG0V
         eo+N3u0d5oZU+zGv+lWN3E1Xhi7vB8l4PFVDtrZacZHVkl+vARF45ps/S/Ee53yzNVe5
         L3A3r618qwCnxoJxpI/2ArpHIxpfDmX8yn/Bzs25kmr38TaSoJKeQUeJOjh3uExWJOJd
         90nA==
X-Forwarded-Encrypted: i=1; AL+hErFrDGFdf723UPTtu2YdLGUU6ayTx4VSnvCJVdRvpn/VW/GU+lGUb1XoDFVVVRi3HKzQEGk9qI2MSL7uPsPqQQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFrhz1jWFiQDGWgsLq+ZpUQ2hXTtG0AaXOoDfJ2MWEh3wpMQ+MB
	Xb01XN5Sta2uXOv0IBxerz0NR9jy9XGMMljAVw/S/5zlFUFsnButikyw
X-Gm-Gg: AZFdTZdTIhv8Vlkx7tSvu/uHzbtDBHy6vHhwi7TVKvgEUG6KTEfImodjb0NeW1oI6wB
	k6JVbHwomRXQNsmCLq2hylnUCP0y5tvfAeqCStkSm5apn5TODVNYXpVVrNYPOWcTJF83eDWnFIt
	VeZQ7R9v3NLXj/GfmUiWfu65YjC4SH0+Me8fyR5UDTEaqOGhK89d0ai5Kveuw+4PvFnypTuIAdN
	Ioo7gY4U8L4kmenb/EdcCaFl0Et80jBGLcXLf+CTmD9/4iFeyLP/K/HmxTU+KcffPA37LbWJvfj
	a/faDrJuNulkbiuwcVoSB6CqM2UA+Z3T0niJyJ8p0v4Fxs5nqnz9X7dfiQFYZ/6loxf4fTPhcX2
	lUIrFrUqvtK61EDLLI0E8g2M0wlxMqhltHGH+n2kEVrhNcpw0SxyhGReF30uaoD9V13RyfFSAtT
	RvlNXYMoQL0RgoCTmZNPphUGdcmz6nBCt2tZQOiF7wKbAGXrhdTrmtBrNXDbVQsqLBv437LaPIh
	xgmqXAWbjK+5rj+Ypbnm9xGVCO73Nm719erP20VZVZ1P6wJWAxkPdWX+d+00yKaov5atkz6c31U
	nyjUS9DrzwGByRGs7d890xtd1zZd19iZ1ZemH6tsNAFMoSMAXM2DZjSWMd3dPpp9ASwKyUBF5X/
	WkoeaTzFViLgErTKIRl4vNL6NS5M7v1iE6Du4mCNfXjVep8HOBNZhX9XU+7Gf4f5nExNkf0kl7U
	J30CXwDdoiiliLUxj7Gmo4ogqcOFQqoni4BFfhgasm6363BrYFpoRhkA4HRbhZYdnWvS/SuJUfY
	QA=
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id 5614622812f47-58beb53d310mr12461324b6e.66.1798678460277;
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:42 -0700
Subject: [PATCH v7 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-15-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261230_165421_384526_46087602 
X-CRM114-Status: GOOD (  18.69  )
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
