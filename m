Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75237606A69C
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IRnDZSUX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PKOWPRX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CNKwYAgmv/usX1iws5l4Q2oq5KDVT5RYjApFAVBKO2k=; b=IRnDZSUX3teKp8m63uvmVFEmWu
	uC/Gvn7WL47ZO2xT3RUzJvHSz2EdT9Pz1hZFp5/fehxv6mDYcpsZzK5xNfnnftuNB2Sxkgqdh17lO
	5hUzkx5cOtR212Ftj2ra++E6AVl7orPvoN2Irg5Fr2C+mZi1bMtqOWpErlml3Rcm8iRQ+S9Ml3tx/
	kAIVDB8Jn0hCXJVRQgrZnVarubj7wZAoKouRF/aFXgI/7/YLeDMBV2tnWYWZerDJzTB0flNkfMGd1
	a1zSxtPGuoDmEE7Wtgo7eyVGaXVHHCVIsVdPea+4qjW0JswI3R1kFSsYLGIByVVqzcO7K7cEXqT+k
	51P0F/QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Ce-00000006VOn-46QP;
	Wed, 30 Dec 2026 22:31:29 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CB-00000006Url-0OZu
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:03 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4486219f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669857; x=1799274657; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=PKOWPRX5cZwpkKihbfF7jROz5axq/r+rD9oDy+WBHUkPJHxGMap1XkKe7gk9mu5RgY
         xYbP+49x12yt6o7xJVsq7xe5sDWPVO+hcwNRA6WnQniVUE3aJKsWsukrndOUrTD/WDZE
         D7rRC7WZUQWnI8qVqmTH0Iipy+C0sUwuK5wT4m6mM0HL+wxEDyE65+2X4vxl+ZQmnYoU
         7myzCMaUD7Ngl58VtdGXIB0m5eAKZwd1OW4kNayXtmxXQZjPBZc+SbVxvPEmlKYkJkRb
         sWzG4xFwTTEC1COcrnuMqafZ3sR8CLPmrta2L8Ox7q+1cIYILqEq4N7j0Pc3aC46SwFW
         daLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669857; x=1799274657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=FMy9MVh+6S1bLRiz3cvpCX6HPF0oglQEs/mT83+W+lW44U1MxJbYCdhihBDAB9C8kP
         L2X7gJ9AdcfgfO1hgd+BlT5RXMTnRXK5LrhuXa+XgvS4e339YUqIN3HBnLrpwiHarSBl
         2ppHX00YrP3BMrmlmeKUc7Hi4nVfwbqI/Fy5MGmh3i7UgGXqVJfG8lj8On8GpEoJm34Q
         w72MA07RI0KoH/tDvAHkGOnQRqFr6uRjZO7c/kR1bvt6nvL1joE5oBUXujM29xdrQQ9C
         nlyiuNn8jwj2alwvN88kSmDwnlLSjDDKJp/D2kN7ovOaFlC9bFdi1TBmocCIb4ANI4kr
         7A5w==
X-Forwarded-Encrypted: i=1; AL+hErHG/X+jACxRgFjVZ869nprGvb7JS1Y/+LQATFqzxSxRaUa7zNIEZJqH7hHex4NrjIGzk/iI59SoMjjM4bugjQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF4ElvX4ShnHzggBzLcRQkop0Bia1qe90P50cP1SADufHFIq0kQ
	5LgKYhXOraRWoXUAWbyeyaL1CkYK6OOHVUpTEyygA/qmKT5SNARUC5WkSfZ1vD+T2yE=
X-Gm-Gg: AZFdTZd48ptxhbjNHmQeEBm03V5YnbYypm/0ZxNYDDUFJGyySogBPKntsJmRgsgNNqf
	9fjRYOy/SY6I2DaDigTCt3tybEYATdu48Gn1fbfHu6ct3DxfRAfGi9/sL3mS3R9AZRWYJsFTCTI
	vQdBaACfjPE7Yo5+WYoYbj/HW4HnOlRs4m4B2vGALrKnLWFW2GAUpjml88oOzGYrajQUS1z6qgh
	io7y2dM8GUgAocyRfwPcFLH/rbmEWnN/2g65+NaEjt+7iarrTfWilLYVX+clYQV+OOzSivHAIXs
	4iANrqBPsZKuA9JsFk7z1BiC58t11dRk7nF5r2dGqmjZunxGWKYC0a/DOS0lKC6HA/ySKG460x0
	vv6Cu9wrT9qzhQjQxojFhVTxRNXV14gjHihlLunZZm6gpaEXT69Jxl56UkxqZwHLJITxPF6zDCv
	MSe+mh5WgdSnDCCJv5z/op19jrO1gsYgEokO+UPQf6KDUEN6k7InCHQ5g6sI8BG53HOfZRZGuxj
	w+uoEQYkuuqblbSncWquVTx0h4vFjYlW8p1ppmELdSYvoWo+U2+KD3Wl5UZHR9PAZdzkZNcEmQt
	Ak7vQkWP1/jdIERIiOQH+BjKgD0sDBwFLUwWQ7W3+DVrG3+lZbS6g27xuBIprGXTW6g2Bw==
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr26845237f8f.44.1798669857521;
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm44643140f8f.2.2026.12.30.14.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:38 +0100
Subject: [PATCH v2 03/15] clk: return the rounding error from
 clk_set_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-3-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=aDxduL0HEUndMr1bfwQKlLHjWg6R3uNe/j5nyfaIDmc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZKrYp2lFS8wPOkTNJ5Sqj75wbXV/twnn6gW9ppNe
 zzFrFm3o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABOZup3hf8Wn+XY7Vkbaf8j4
 q6VUlfnvVt8ST4k5cwtaNZKyuKSlGBkZ7mSVOk/U3MxW+yxIumDpFVHh+q0GMayMX2JXFko7X17
 DBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143059_173843_06340660 
X-CRM114-Status: GOOD (  16.78  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk_set_rate() first rounds the requested rate, and has nothing to do if
the clock already runs at the rounded rate. If the rounding fails, the
error is replaced by a rate of 0. For a clock at 0 Hz, this looks like the
current rate: clk_set_rate() returns 0 and does nothing.

Return the error. clk_set_rate_range() now also fails for such a clock, and
does not keep the range.

Fixes: ca5e089a32c5 ("clk: use round rate to bail out early in set_rate")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6f6ef93a6339..bb6b3aa6807b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2548,17 +2548,15 @@ static void clk_change_rate(struct clk_core *core)
 	clk_pm_runtime_put(core);
 }
 
-static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
-						     unsigned long req_rate)
+static int clk_core_req_round_rate_nolock(struct clk_core *core,
+					  unsigned long req_rate,
+					  unsigned long *rate)
 {
 	int ret, cnt;
 	struct clk_rate_request req;
 
 	lockdep_assert_held(&prepare_lock);
 
-	if (!core)
-		return 0;
-
 	/* simulate what the rate would be if it could be freely set */
 	cnt = clk_core_rate_nuke_protect(core);
 	if (cnt < 0)
@@ -2575,7 +2573,12 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 	/* restore the protection */
 	clk_core_rate_restore_protect(core, cnt);
 
-	return ret ? 0 : req.rate;
+	if (ret)
+		return ret;
+
+	*rate = req.rate;
+
+	return 0;
 }
 
 static int clk_core_set_rate_nolock(struct clk_core *core,
@@ -2588,7 +2591,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
-	rate = clk_core_req_round_rate_nolock(core, req_rate);
+	ret = clk_core_req_round_rate_nolock(core, req_rate, &rate);
+	if (ret)
+		return ret;
 
 	/* bail early if nothing to do */
 	if (rate == clk_core_get_rate_nolock(core))

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
