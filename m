Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC3F606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GP6LXAFp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=d45GHPs8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDREVSEf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bvSJR6h0dyye5J0ncezA8yz9sN1E0jLwAeBqNSAszig=; b=GP6LXAFpbG24xmqnhIMF7bU++I
	BxboEc9TPttEL06yI/tJgL8yJvNdBkNKWYZyEC2Xk7pDC91QP4JOmxZxzsGgMwt7IhsNRyFndu9zE
	dNxO540bLt3g+qn40AsmKTaDknNJxSLsB/oDkMfTs2jqW1Vtb7T1xxBB41WF923CMZiI0K7O1TBiC
	vI3mGwpgl8VfLhne89RtINAOVby8ytEdOaSBjGqknaojuTEkH83FYJ9kTWc8HxNayTJUYEONospsK
	b5XVBx+HfDZe5009FhQ3T/mgD/f2H9Gn/xhyfApfxrzpf5dRFxmzyE188UGZEE0vTbSicYKkaylfo
	rlvAoAMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLoy-0000000DNJ2-2rWc;
	Wed, 23 Dec 2026 12:51:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLou-0000000DNDb-3fLR
	for linux-rockchip@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:51:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=; b=d45GHPs8HZbH21vktizRl173tJ
	kwjViOK+PsJlmAwavzfIm3Rzxk+/XAdVd04TOWXuQoe1wljGwuvLIGR4jbhjOvKjeqhiJMxXQY1oQ
	reh4inIcMXNvBigCk4GMDH+80WSf6aydumzkUSRMmry0yk78Xcxab3sJ0V1hKrfRvhM1gEDlF5H+H
	pWuqAxlZPHz3QmkUC2hM7RKZLAbxFmEIGkoZ/v5IQrxX4rsfww5e+GO8GvTXtIFF1NW+eNkTwPbba
	PnShIcfGWSdPTDoq+H3nFvhVbTQ2bdgdhmPvzkyOWptZxvHdl/dcXjAbVjQp2MhK6FEW63zsUJvx8
	Bq2Ctt5Q==;
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLor-0000000CEvP-29wy
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:51 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38ab8092b33so2934850eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030307; x=1798635107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
        b=KDREVSEfTWJKj74jRkaqB7FG5olNAunaU0berkh/zM73rafiXWBTMllrm/FHRClJFS
         V87CEz2CROY9i1gOzIudgbT/NoSP3zprFj9NmO7N39ykVhayueEXcm7lVCvpnYFKUEkB
         sn1QWa2ubVvI/ysnGFMto+DiDRH9XSaJn5k9QThg4G1HcSHJjmobzC2cB370tYzK4yMJ
         ERKQv9TfO6JkcuPjhiXcF4RMhRaflXbtN1Ek29MKJNfQ4KxtQQ3M9qrE966ZrvFw1nm7
         KpzGkGx/MVP8vE4lpjo0puSCrWuzsVhL0RCTwnYe8aB6+jgZQMRlfOLIqzts7X68Hb9k
         C5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030307; x=1798635107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
        b=HXrVQ6PC2Xcel/Gqe4tykHNOhG5fj0X2QFVrFpcJTBjJQfKwMTGExKRBcHDQ25gKAZ
         1Y3OisOsIw7jBbyoHYSAPlJmCLyd/OOzyta/W+3MGfH3IqJ6//Q0CUAWHPR1bC5dKCe4
         phcwtW8A3OAFPRcBQOX+s9aQreAEMECQwp16HPvG9sIytHVbaKGxJSPBFQKUIs80MJeB
         ZXOV/pkinNhhiGv+VlzNarTGVcMVth+H72hMXeHuOZDaLoArZFm+oFIUAskfbIsdp3Ud
         nTtaMkqK+kDvpvOtKZlLQaIq2ZBOzDchwDi0sCCCBM9OzoQS4bMRrM5mJ7XnWT0qCoCh
         7JqA==
X-Forwarded-Encrypted: i=1; AL+hErGTKvniIcwcJOmXDadlwPTaelOZGRcIhz43YSn06aidP6f0y0gFMKc0OBFq6WjEuUvktfyFf5dT9jzOMtrTIg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGU4MRVCqGqjWlXG7QCZYejsRFCg14v1siohsg7DPRmKcdvMdWp
	tfdmHYtN+4AUGM5qmHFooLkHa6RdnwTli8KkDocAhUVJYnOwt9EizQWq
X-Gm-Gg: AZFdTZcI9fbjiqde4lyk/iaK+oePhvJW7LqkdLrbCUmLX8T51rTTNddxcMcamG9Voth
	4zjZ2rawMa7uc6P7MJ1kABcqDIqai3aLKjjhks9BueCZFMzGIt/noB+Rr7BmnQq7IZaw1qFX531
	5bddDliWRcRjyQHFnJtPA3s5l2fIUq91ZFSLkjqEViUqw04zWNLnad9YOyhRVrNmG+XeDy7Rv7/
	+HuITRWaglI7QjanUywy8GlBzT1uikIIMP97vq0En1WFRsj3PwY4jjmliWjVhrZumEB8Rm8VG+J
	Q6o6JYNO9YBeds0wHd7OYoExZHgoUFD0fxfxef/hJYJnRq31PhzLCIwqRDe5i9X/69AjnRb2b+R
	a81L/11ZERUfZyrOthrU0EglfPLHlzLjW6MV7w3A1r3zHDDYv7EWYeMdgIF0h2cCspgwAyV/1Ed
	JJBqGo+y1hM9KE5Flb8LfxJ0Xi4uuwwLdzsCBv/SV3+OtKpl588SCU74xld3KKn14uMzatp7upM
	9Z4riO+bzbuInkFT2r/+Thp7FsnatEBPiOr2lHzuw1Ib0kA2yeCBHZEjIvuDtTlzYF8aWYchyyh
	GlXlQSR0JFRL6XGrJpbsNGDvllGoA3wbQu2/G5HxNV2c8QTIDsmVSI9aS8qCUWPo9amFV/Ce1yv
	EQUAwsPe3SUEAqPmeqrFhHGsfgy21Wfa7iOYbF81QSMRJlLmepJoi7pla5jmav5qp3WuPOD8pxm
	/hVtzCHDoILx/4Zv65GI/5J5G/RU4fHnvMhG1QaOcRocGFqbg=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6869103eec.14.1798030306826;
        Wed, 23 Dec 2026 04:51:46 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Wed, 23 Dec 2026 19:51:05 +0700
Message-Id: <20261223125105.4862-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125150_043077_5DCA680C 
X-CRM114-Status: GOOD (  14.06  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
together with mclk, so that it is only on while the device is active.

As hclk is now off until the first runtime resume, set the regmap to
cache-only mode in probe() to avoid accessing the registers before then.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1: 
 - Set the regmap to cache-only mode in probe()

 sound/soc/rockchip/rockchip_i2s.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..0aa0c1410e29 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +121,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +791,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
@@ -805,6 +813,9 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 		return PTR_ERR(i2s->regmap);
 	}
 
+	/* hclk is off until the first runtime resume */
+	regcache_cache_only(i2s->regmap, true);
+
 	i2s->bclk_ratio = 64;
 	i2s->pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(i2s->pinctrl)) {
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
