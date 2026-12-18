Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459B3606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ebdYhz5c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Srl7yAg3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mprL6KOu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sJ0O4P6yhnojBfJ5oaniEfEDZzaJ06sZWiDUTcQp+qk=; b=ebdYhz5cF5+7SVhotvtHtwqnru
	oxvbTf8G4bjUdH1wj0PEHjlY8eIviLMiS2uP76wKPxIgnROLld3ZLL2YLS7cbVbpbTnS1sWxZUN6x
	3hAp9pVvhwPFaasU81CVQ5UaMvFzFwYCV2BOQKdlefQoxng/1QcfdCiycFtvs540NUPc6EO2AIqKt
	gI+G+ZNsvsHz2uDxZxZwtsLNfO3bQA1c+9bRA8V50jh/7rHQ+/bahS+lLggwN1fLCt6HKJRZk9nv3
	aumZTybEKhNhOrd7L11EgTBQP2ElfUK4ioH9CNADc3eQBxPybQLesuSargRAaYyGL9ojUZDcj7qDv
	K2DaC/1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedHA-00000003TbA-0z33;
	Fri, 18 Dec 2026 19:05:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGn-00000003TFd-0CnW
	for linux-rockchip@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=; b=Srl7yAg30y6asVOxZoDhx20xKA
	uKrYkX3oOZS+5TwgFikGiqhkGkqQfcFLDIJQnm+RhT6FdZpJXGcgtceUBpm4Cl9IFbwBOSERHwstT
	/yINJUnxXTRx7nTV76kPmE4nwlpG90j4I3VE7UIA1J8atsSUR5zA+ZbwYZSPYXa/yfxbcBiwsF5Vq
	ustmMvCsYWSyqrc19V1INj5ebIop4r3Wc8DK+CScuLown8dWULkOgLpBTIb12LAnrB1EujhFsxJ5A
	4hLgR/D4dfpGcymouQQL8BUGMrTL5e1UI7LT95Pvqjo9h/IJ6zpmDVs9WMsDsOXTucT07tUTo4T8O
	2OZpLTyQ==;
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGk-00000008wFa-1rT9
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:31 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8247955e9.0
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 11:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620729; x=1798225529; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=mprL6KOuXZNFvEjBSRJvMCmkllPH0qqw1s1mPJv5jDgd7E+Vm3StZDIxOXXZcA35Pm
         GGUG/4Fq4ODDCrzicxCxRsxGiYMQp8WFCPJx06z2NId0412U7Hp2UQiboa5icYYuofQc
         jw9pXGmTlAgVAVEFPiQLEkpw2hjmi21qnYxnjJmC2J2+8hZDmdZpqIrh9ERqPaQ3dr+0
         GAvFn4arFa1nxWuykz6xfbYot/xUwL8TCcxBeGKvN8H0TCGk1iJkgZHK6X2V+ReAvlIA
         +Rdc+/rqFKVvXfB2I2BFtCX3xi2uUdPb5VEeWVtz0klc3h0dcNNvgDw0hEkPG979in6e
         hMHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620729; x=1798225529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=AGboX77otEeG6FlJ/ldolkPy9YUoVd1l2+72lO5rquYHOEB1q5dbh0dxiKuztG79Vn
         eZHZnUGci52Up/uyNog47L0JaaHzsGslEmuNAdTwf+/fb8Evl04yc5t5USEAxepAJErV
         PLBTbCm2xVIWqorV0DlOfDjRYofnMD3FmvjR/U2ZRFAHj92dc8cIZA8ZucXP8Q+VY537
         wig92AgmuOshfT+rpkQTs+1E9CriGTBT2/4nJOp6uy4eVdeX076Q6gAhllz/8bsxJTdj
         41i3bLfdUyh8aF9FICZ+2Mfah9RNpZCTzX8/2s/GfZU4E62JH4Q4SVYn7pozCvidbx4R
         lruQ==
X-Forwarded-Encrypted: i=1; AL+hErG6HZK53YLhsgBf2br8QsppKFo5dmN89Xk/12c4cIoOEWuW/XXlerB4xCp4RjTwAxV7AyVpCBV90XJDKk6kyg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFYga8G3MCdPkKhznczAxprnm2A1/9CBKe5AA7Sf4W0eiFmlMG5
	zl91EP/GDCVP6WJ+8upzBXtepqyrF6++ll6jFcYwXz2kLpOKdYr0BfqKeS+iBrO9mhw=
X-Gm-Gg: AZFdTZeKIINWlx2NIMEpJD/E6cASQtw76eHi3y1QC7UvedllBK4ByyeRcFZThDRo0RT
	9kfwpqfSSSpBsw56WYlHH0mbHGsxn7/V2m46SedrCoYuP9XZaq1aogoZXKnkIFzxGosfXGMdaNF
	C2loBEd8r6fHed2dBR6rdgie6BtmULGl1QoU81TPj7NWNcLldChVu0JXm8xgEazZndWStIpC0vA
	uTN7LXFU81BAqdRJLCTodiG7N2lWnBaUvPyB6I9JiFBAmVSB+3snZoUlvU3ymKHrbMt6J7TaOp2
	uHBNXbbGZEYtOQVbYMQs/zAhP62fa6+9pD29VvT2pK9DNUJskyc/aA379HDTkBFx5Tlxx84YhpZ
	nJ92s5Dd68r4FQtd1cDlVWkOH+Csb6B5q0Tser4GBZUe4JZ8QbTRBcrMkC/EQZZcM0TLLoMcuYl
	ToSKewvKaC+jb70X0HBZzVO8O+1K18GbzeBUYna8ZqHJjj1eR2Nho28IvDO4NxJ8ujRZs3ehnGH
	ZpwJ9dI9CGshLwRGmk77wWtIqkkscfWaJ+DZJbsXwN6UFDbAtpZeSzai2W+RlSYEMsDoFeufLxz
	MMJxEMx/wdzIpEDooZzO+UXEiW/GU0AqTxdV8/iZLk6xDKvS4N8QTkcEimqsklwa2zQRsA==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr16931615e9.17.1797620728737;
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14030015e9.7.2026.12.18.11.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:13 +0100
Subject: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=WWSmcLDESHGyjm1rpQAuJqXiymdnRFO0zy7bPPGMyTI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza+eHXqrIrPzl03q3wCduoepq4vy1dljOWemFMVrc
 5wp1hPrKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQUZzD8r9u0+3igyqrPdu45
 C8N4L/imnNvUnfL08rqfs4quFL7I3cfIsGv/9CrO/pqFAre0jhyy6E9wuF4olnhp9bSnlTqH8qr
 4WAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190530_341732_3A4C45C1 
X-CRM114-Status: GOOD (  12.55  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cpu clock has recalc_rate() and, with a rate table,
CLK_SET_RATE_PARENT, but no determine_rate(). The framework handles such
a clock as a pass-through clock and sends rate requests to the parent
without change. This is correct only if the clock runs at the rate of
its parent, and the framework cannot know this from recalc_rate().

The clock uses the core divider only while it runs from the alternate
parent, and the rate notifier sets it back to 1 after the PLL rate
change. Thus the rate to request from the PLL is the rate requested from
the clock. Use clk_hw_determine_rate_no_reparent().

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..1ae1a129ed6c 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,14 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * The core divider only slows the clock down while it runs from the alternate
+ * parent: a rate change leaves it at 1, so the rate to ask of the parent is
+ * the rate asked of this clock.
+ */
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
