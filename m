Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2B2606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B41/nsab;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Cmqp37Cl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNI033/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1ggEXKatPqOwOeGi0zoE4sjmZ/fe9ucMB9KTJ2c2D6E=; b=B41/nsabfU4oC7cuoLj0dmbuO7
	vauhE1/UM7UmSwZZzw2dbjT/7H41DHt/1boKqiLOGJs/7m0qHejZ7CnofipvqSuvJy4jrGZPZ72TW
	FSDFu+l5gvSRsr6RPQAyOYBv4KuLBMJfxEP/A8ZljRClko4ADroy64Tv5zLuRgNWlHBeC+ReYJZoy
	ZQ22x2ZBU9P4dKveh85y/joNX4NWkCJ96DUXCFp9K7LQJmjpMTOjHUrurgxv//lEP2Zbad2/Jr24X
	zJvRb0C/NvZHmOozDOJri//R/w8E84MInaHDrlbSszQGtmPGPiEgAmo/5dA4ryYDd5Bc7p86sXSdp
	uCx5O3UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedI3-00000003UG9-0gxF;
	Fri, 18 Dec 2026 19:06:51 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGp-00000003TID-2tX7
	for linux-rockchip@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=; b=Cmqp37Clg8IJgg3mR57/hSPdUq
	xhrTUiJv3X09Rpnxa7aIeETKLv3HrjYRwN0vsSYe1Z9i7gI8ou+7G74Xkcy8Xot52ehxDJzIWNEMv
	SyqowHQw/UYopuhL4xP7vtnLSqRnru2WrVG7xdPba5UVvRdhI2897lRGp5xtoTyQMcek1ImE4lD5h
	qhOKrJ03I6YY3FZLY+hnMaHvlZNCl9Qas4WiiwHWCsKyjhR43dTfXTHduT6g4Ua6OdXNj1ZSVu4pP
	oI2RcOSgJ/g/1+DvBSgyLpoafdZoS5ZHtrOZ4VOyGVQdOfh6fk9b+4OTsuaTSTaNT7EvoRNKn9Ox/
	7ylqdVZg==;
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGm-00000009Fux-2EJx
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:34 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so16341575e9.2
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 11:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620730; x=1798225530; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=kNI033/1Rd0C6qqz+FWA8pFoqzSCbOEeWmr7kZwgTlRl7fHHIEhsI7cVCbp/U62Eag
         6QrCZePiDS1dXxUaYYNe+JNFyN+iPv4o7LNHMwzl9QGmx++E+aSkuxfi76sMxl2Z3i73
         2ZOL6qs77jcA4jWEoSFB94XzMRxPJu3b5k5U/kFNzStajiwdFaBVz7Gli5r7PJGW/uxM
         znKK9poL7otuUrAcf9G+l1q5aR6IRTgyYejUy8OmPR628iSA6ZPjkd9HEX6A95gujE1G
         5+bGzqFtH+LwDg0u8WIimaVy4fWR9Fzg8xdDfqzjrIbq5efkf/vr17x3SxGpBnvlz4Cc
         VtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620730; x=1798225530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=UTQeEQ1lEghQg5F+ixf6tSF06gQ3ymqyaWnDwCPQxRiCgSyuDprbwJqNY66DIfMkPK
         PT0p9P+w2SbmfPpP9F8aXA1jEyNBrIjWTK5MXrtZE/ek7jsuiR909qKAy9rCWEk0V5Ad
         ZAn7nK+8d02D3q2L0qNtd2gu6dc+T1a1z4PdXO6OCWo8Gc5sFsrKra6Yavu+UJZcD+Jo
         D0zN4loONVvDrhym5pRx4TodqNdNuUCqs69V0xaFq+4VvUGEfq/HcJNFrCroKhF7OuVn
         tFv635AwEA6lJhm6iUqEyoWTlf5QkFcbwGU42ZiG/H8Fjwr9nYrGNXw8DRkYghF1ocPZ
         iFsg==
X-Forwarded-Encrypted: i=1; AL+hErGAtRq2cyBv6zZqdzTO49IgUjO2YWbdSGcVdvkdVcv8o7LgMez8mKe2ww8C3VOxQS7PkWqYQIQfQZzLqZktUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFz4rKf4WBGoVKmAgZxP2WXmrO7bCgw3BFlg84dfyDFwV2ixjld
	v0enXmybMTSqTVw+N84GeLWT9wnHSpYrwn7FRYuVhdPVMBEiGCSnU+gKYWVASnyQ+fc=
X-Gm-Gg: AZFdTZd9u0Ev46VLoPVarDX9vTQDU6JHxYZQXOnBgIMqIT+96PIRi4q8++QfWD1j0+6
	DGqAqUzhY68vLTjGLTZkvVfyC20pJLJlOl5g7MOqlJPNdXs+q0tu3GJi4iwSzOvlOZTwuQxHgoB
	W04kwL/bhWq+iJeV7Z6CfKjOLLRbBHdGr2xtPHkCR1+aFmUdpXK6UPxQhpnUcOkqpy9L7CpysOk
	den8Lg2rSreRlqbwxHZ+w4Czo23s8CZe6uYxfZgglHHjE57MbFF+1Vg4ky/6Vx2xho23eJdR7Cy
	5jR97WROe5joe+Q6VK8jtuLgnlv41Pc8VdT8+5wv4pWsuBFTtkOQ/VcbzFiCdx8zRkDt4m275KQ
	QMY2jLevFYBiRw4GQ8AJQ6yZVAPm65aFTghnuFswW48kFUfNbQ5rsSUp8MR5htFwICNXxJgv5H8
	kPPKe9GX4stmETTk3VmimMmTZOTyJBmjaQGCKHt7ULAN/2saRAMsESBJWqkAV3/xioHcKDbOkau
	O/jrJVrIih9JDKqNxzZhrSo3sKQAPYz5KnWRsCFxbzBD2GDpk6zKblfMHCD04Np43z9o7aIM/UF
	pQgcUUWI21vfMcq/l86bkEFTc1WYulwUjbfjmZ3ceX6C2vUIC899iODa9ZntU0sW9p7JeuXQL0g
	1JRMsGuTEnyuEhGw=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id 5b1f17b1804b1-4bda3dd1b21mr69419685e9.7.1797620729965;
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ae2b32sm63535735e9.4.2026.12.18.11.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:14 +0100
Subject: [PATCH 8/9] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2015; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JhB78+Q9XUcJvHvlny1WWVGvocWQW2Pkt8XZWmpEfFk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8SbNY8+7l1z8azr3/3PolTqe18t222hkmbSmn7O
 u8eg3VlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIfCAjQ1vGgRmtjAmy0/9m
 r33csnrWua0CVctXPrNheVaqOm/9Mh5GhsMqJyY+z3r/T8Pn8oZbV85pOnz77fLoafumr3rFqzf
 szGcAAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190532_568377_46379D50 
X-CRM114-Status: GOOD (  11.22  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
