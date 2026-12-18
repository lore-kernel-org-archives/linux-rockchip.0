Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDFC606A331
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+oZcXJ5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VzRX+dcN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c1GXfq9I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GuHcjTfMIut4B67PVTvQaRmS6EvkR0QHE1tlRb0ytLI=; b=J+oZcXJ5vxdIS/dQxrkT/HT0J3
	P88fIHWxjhEcgjxbYa8p4DERrZX/S7T+isdElIzwTt9DjQ8vcgJwbTG2K1dZID5renhVc+6KXcYHc
	hEqK6rQ4F8Q1Q+8aPW6A2BKP0GFRVMk5KFaI74iOdIBtoIWcD/fFgntOTE/RA81uDbQipqNIrCNeJ
	p3Yi9rzBcfMxDTSSbNNgdev3cTu1SeR1vW8n9wCn9QF6QORbmiXX0uxIzWTDj7vx+ozBlQqv/N5rQ
	2Bi5Bcz+lMwoZcyM22K1B9X4U7q0ef2SxpSkH7gieRitEvN797Yjcinb0/kosK7x+21dHNUB7+qTE
	gOll2vKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedH9-00000003TYL-189q;
	Fri, 18 Dec 2026 19:05:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGl-00000003TEw-3xUA
	for linux-rockchip@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=; b=VzRX+dcNS1CFePXgzXiragxsh8
	pl3+XldMmDe+mLJjT61Sxnlq/8XBd6kE6obo9z+leK+dibsA2ahKY9G2ew26gT4rvVbeBL4Z2wYuS
	LOkSsYT9tPM7EtZgBi9rMmrjQRmwAcaf5uXzqV33ieTDEOh4hsJILZf2MghHCo/ipFL4gfF4RqCrU
	5UJqFrPSzCR10OWroo3aNhyGrO6eTUf9gIPSw+QBWLsczhicMkA6i3IcPiy4NuYmiDYuMhXtE6u5K
	SwnbeS7zV57h9MqnC53/18o1z4+lX4+68mkryybwF5AemlUzSdnEnCL1foHrC5pPFQZel2PfbSWnI
	yfo0dEfA==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGj-00000008wEh-0y0n
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:30 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso758520f8f.1
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 11:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620727; x=1798225527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=c1GXfq9IfIqXua0ZQZJ1GpG6xt1gsDx/a8UJk6XaQ8CWuHqQEAZj9qLb8Il2zP5P4+
         Bai2L/anxpaFNDH/R3bo0IUIca4Y5zFO+4zuR2qBFPKMjDj7cD1NZCqY1kpIJ4YV+QQp
         NyYlH7GRYtCgz3MLlxLw/Gim11at1KTQiYzRJBJR5qNbnJj6txBngTOw8xOR0uS3DNBh
         AAYpkAhQqZsHrgKxRMasXkppDd81k0MPsm3cvexSyrOp+Nz7EnCflrNBS8QPrbd1Ww+2
         Ox6ILqvyd3Z7oO0lua9oK0dWpEbiG8n77vW15JO9BlqWWjUAg1FoHwVwBZDfy6iS9CTa
         JaRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620727; x=1798225527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=i36jZjawa+XRj3z3rCv/QvMpGSASUS69A6n3GSWaDR9L5zubjyl6vYqRT8Z+00ByCl
         NTj36LCjdaZvNSlYCC9JEkbLED0E2VVRlJ0WWe6fr/G/RI3G52teVgbs7W8ysoEh8ULw
         gCntCdkbvHW+z/4OtgXolOTB6Mrjn2psbQIuvuIQijJe4xb+QyzPk8FYyqLhEjD8thf3
         LtH55Z7h77SADaPoehCaf3/BCsF9OTTryHMmNgtTmQoAfZ90naYwGLsU2AUCCSzNdZ8o
         QJllRQHYIuMPVDFEyP2a84xYqu7rgOrpHzUAKxgNP2bvDPdNqrgPMnyUyK1TlvNdQoV5
         Li1g==
X-Forwarded-Encrypted: i=1; AL+hErGWPgLH+j6Y4wDIkzs/nqXFKbsW5sp2FLovA8MOwoMEXgBPQ4Ga7gqy62ot70iFLndP6ib+RZB5dRpAvjZQbQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGlF2uL7wkSzXneCJXy9kRAlvYdjuR0cY+xElDJdIwmcvXEx7yU
	9WZ6jsKRiW+G+bkeuEOfJBclY3uoVGVy+ZW1u2fif2M70GrEoi50KNbiDF2dhC+Fmhc=
X-Gm-Gg: AZFdTZfCWjU225sHizWvSyzu+cgC/8tT+YiEyUxY9F9c63hk8HdHE80hOv9dKWG5Uwx
	zG5HVAqqcBF2wI8NZlSfcD3S0FKDW1kuVM3K+QrSHl9lwla9R76hp4zcpaT+eaKc50ttZXttlta
	GImqMiSAhhNhr1I5pJAKYNL5aFZaVyJLYiU8q3R5balnvcBgFH6VWEiGiQcsf/tRSCIrZkZym8L
	6YNkxVLkwYF2hIbuWf5i4yLxZPtYP+GQYFOCsrsMWa2q7I7drLZBX9Kdid8gM2otd+9NILUlceZ
	UN4wU1eFrflyt8tvPS2DvzVlDmLpnh/S06XIZNII1oC9YSqExE6sJgh2c0ocOCRp9gnpjeZNXzz
	ra1N3vK+S+Olb1M1/0MbL2Norw9FaVZ/8yaHQobsuuh1WicMshw5P+DR1Imfm/beBfHlISh9DZM
	rwzLLEUAgID1rXTyxhvvdeFLPGy5o72ugkEpWG0V9UYgbaS6S/1GwmPAGsrzPA/QgfTDqIWSEHx
	dUYxhTIFBsiHxy+XRiaCal6iraYtPpqzPJBDeVS3oDveZJWAZp0Qz/77iwiZYbFM2NJtJKvcKAd
	HXU4EchxmiFopdWj9w3V8zJBoNHAnivTANkabdnRNn1BAnjseQnozqsJBixpcGxYKeK03w==
X-Received: by 2002:a05:6000:1841:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ee5041dc40mr1801336f8f.4.1797620727500;
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm20254818f8f.11.2026.12.18.11.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:12 +0100
Subject: [PATCH 6/9] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-6-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Kr7H2H0WQ3BIo5cYWOBUFJUMzEfW6d+1eWrpPHFVNrw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8aUl5dDeztef3n06eVDaILXyfFbba/ZLl+d03Wu
 sdaUsrlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImwAjw82DexTvm2mH/Knz
 ZJjmYMeUlyjA09oaZvkp7IB8VYXmV0aGe3ziKerZkTkMmx5/eptSkrrlwlKj7V6SE0RuzggJEdF
 mBgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190529_152266_2EE5C3E4 
X-CRM114-Status: GOOD (  11.37  )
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

The peripheral clocks have CLK_SET_RATE_PARENT and no determine_rate().
The framework handles such clocks as pass-through clocks. This is
correct only if they run at the rate of their parent.

The recalc_rate() of these clocks returns the parent rate, but the
framework cannot know this. A clock without recalc_rate() runs at the
rate of its parent. Thus, remove the callback.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
