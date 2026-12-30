Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167DD606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 09:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wWRp4gHF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIkWHJMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zKCHoM1ZQa7A2brNtpL+NLubIZt+yr+lAN/H7+QWUwY=; b=wWRp4gHFCFhTAXt37LSaM6fp/o
	3jjlSTIXhZyEP+x76mwdJdqPq2i86EaTWrjyFhG1EBnELsW/r1HQmhQB7FY+Kr70SLIQ14x65DbrN
	tXn1sH4ugH2LzJpBl/AsbFKCCHoLEvNcvioPtt99C80aoCHJhiISt9r/fqr2+afNmY3XojYfo8HgV
	9oJPFQx6WIdVHIMJUWTaMl+p1sEHsvSL5EK+zk7BziK8iFfMPAZdM3DjI80+lFWcn1iSqC8hWw9CO
	wlTX2oSGGZeO5MHBw6OpcUVDJCOTBBF6fvFOhw2URpP7akEWVN/FXa4wFzzgRhqRqIGO6wKoigEVL
	wE/rMMOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNc-00000005N3A-2Phs;
	Wed, 30 Dec 2026 09:54:00 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNa-00000005N1C-2SD2
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 09:53:59 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b271e573adso3237776b3a.2
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624438; x=1799229238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=MIkWHJMnJJP+lOsRn/CCWSf0rVAQO5rosJmIGQYvoSs7N/DNx1ws9zrt+2zy8KUiYr
         HWU+ohyNEsqxhZQicJgVEEAdKeqhR3och0Lg0wmlmvNd4XB1a1ShGlTKzwGKApJWWkQA
         YUMdNIN7JGo84ZuUoNkETy4W6rt9tuhGplc1FBZlz//kKQhBd43i4JGIIMgDn6Jh1ptZ
         XkUUIxPG9j4opGSevfkmbDiu0oGz5P/3ySqG5GMjeVCpPkR3yyUHUb3hN7cXXSm4FA2k
         qjYVl2R51qL8gE8j7sdCG9YaLVQFI7SNrYWWcg7SaFH0FxR8KfnjUDuw3oB204VcBjPI
         QF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624438; x=1799229238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=SPSsBYsA/MXjpDCZTH8D8E3aw16NCn6zIsTgQFmtWWzzw6ijdMzrL4ENhFu1RZisWG
         +SuGqJ3m1EhxaxlGqwk8NCb67imHrCkLdFobaoPG6FxbCT+nCicYTywBzP/TaAHbtKFe
         n4U5iRmbE7gtDHP97H6Zhf78rjjfigUmuyonpRScC1EWiwOIiXM/Kp9f/c+0LvaqAd3F
         jZAZOUPxPX0SM978t3TFTcn3Qll5YaSuFJBsY7D3cdg3Htkd2ozeYS0uMztpQr4AgNYp
         KUc7hd+7oa65slNtNqh1eHHb11t/bWGSnrYhx7DbPSw5VzlEYGr6m+RwjF8y2vdE0psv
         DIsQ==
X-Forwarded-Encrypted: i=1; AL+hErE2tU8abV1JTNQPjL6LQc/i+RZOtXUy8u3HFXLHk+0SdtQXAO8xLhVgxiC5h17/jK47ls64wPX7Q53Oc0WIZA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF58pzDVnKq1nNwu7oFAQ1cAzDuZRuy+n1qgbODwAGzUJBn0n8P
	alVuZtgGuyD8MzqAeoSkd4z4Z80kjFpdC3nzLz68okig62LxqP10tU9+
X-Gm-Gg: AZFdTZeNGZ57o6y/5S5KBfqUmX3kmun7amN7nbod8VnL36DaA5n6E+38CjMsiJobfhc
	YI+cUfU6B6Ir6S52C9RgRc5i7O4p+QYbktvqM8q6/vhlsiSgSSPi7PgCTo/qf1/XzxYWhLJQMdv
	mFIoCo4b7R92vV25gTQSJjzwLOwVPeCc50R9ZVyHdY/f9lrRk5a6H7Ufg4/ougiSrWHme7SI3ev
	B1QEkckHw9O00xN+txiZMaSMI1MIQEuX1RjklxKV1VA6EhOCSaM93yc0vlxFzvg4P5MjM+jZtmO
	efvTubPZJYq+d3p5lsOQGNOPcCMaKvVIOsbNTApGvUK/deLpKpns//BU6mslY9RCtiMbbbGI/l4
	xwpp65xmiTdSbmMOaEBge0mj6jZ6xxaCsCo+c8U2H7aD0H/2zMmdosEg4m0OHuar52cpP8H+YDc
	dpWk9fyikAbkqab68uNWoURmZUM4/ZO5/C2f3Cahbc0vwC1HR2d1V0C2DspNT+hUHlSyc/7uREu
	5m5oms9+q/7YyDZdm6JbuJbGSFtcOsXxEslVrJosuU8xLmLXrWMKZW3YammuK1A+UeQj+iKv1lo
	VMczZrgd+4hS0E22JNwmItSHfBmreMKuVxsBz1ZPb8k8J1sBaBV/chwncblCD0X/TxWSi0kG2pO
	D0Ui7EFiLPzVOZcuGv+RFe0ngrUNc6hU4Us2UWZbZV4sy9n7/3+bWdvENW1Fn+36VnWJn3BImFL
	oXOAEHpqDz8w0=
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr20904612b3a.54.1798624437638;
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Subject: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Wed, 30 Dec 2026 16:53:12 +0700
Message-ID: <20261230095312.164558-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015358_642225_0836B9CC 
X-CRM114-Status: GOOD (  10.98  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, Shawn Lin <shawn.lin@rock-chips.com>, Liam Girdwood <lgirdwood@gmail.com>, Romain Perier <romain.perier@collabora.com>, Rob Herring <robh@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, John Keeping <john@keeping.me.uk>, Bob Hui <bg9oxa@163.com>, bui duc phuc <phucduc.bui@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-rockchip@lists.infradead.org, Hsieh Hung-En <hungen3108@gmail.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org, Kees Cook <kees+treewide@kernel.org>, Jaroslav Kysela <perex@perex.cz>, linux-arm-kernel@lists.infradead.org, Takashi Iwai <tiwai@suse.com>, Chancel Liu <chancel.liu@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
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

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: 45749c918129 ("ASoC: es8328: Support more sample rates")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 5a0fd72bd00a..74ae1eeb2783 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -599,7 +599,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
