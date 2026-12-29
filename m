Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA8D606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 05:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eBp3qbcr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE+u59r/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rvz4KQgnx3tuDlnnAowXehgKUaPr5VkJABPMJrcjRkc=; b=eBp3qbcr2VzldjMh/uAu8+7Bpr
	misRpnPnI+288469I5ZqmJ8OujM4Is0029w9J8Hd+cXsxPMsTwtlPOcG+SctZL14cjRKQdyyTHU9W
	1ikz+KVSlx3TM21uQRRI+lFI2O4NEOtHpGKFKy5dtcb2j1YpVklbqcne6R9q/ZmapFfO+593qKTfy
	d7Exna0UAWC8wnrWgMenNmO1LiB5Sn6YDoN000V8/ut0/stwYu7GSV4OG0S0tZlH5BhGLFSdEyvTm
	pR+n+Kcm+OatHhmT8FP8ktBulEaYWecAC+639xiY/suEaqcRxCgOvuMtjUk3w5+iuCMzuaimwObjw
	hbj4c4rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPhQ-00000003Qws-3J9T;
	Tue, 29 Dec 2026 05:24:40 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPhO-00000003QwC-2WE9
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 05:24:39 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so421475a91.0
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 21:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521878; x=1799126678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
        b=VE+u59r/d6sn/cxPIvm3xjabvCRQ+sLWvu+n6E1KYcPNZNb/tsiXpcfIxHqg3Vutt6
         gxV3+jtGpsf7vfuKdal9EZjSdvKFUQxElSgx1dB3/XZeVfPqKt7p57oBc3ZWEFuj05tQ
         0MLxM39/mep3UfLjxQu1x4Ovx6YGX8jfWHJUou1XM0nkMx/SbMOATaGbAwv3jFUmsLI8
         2rT2POzpLbF7CekCxxvNk71b0w8qqmRDJeiwrBOWrrk0XRMAjhpJD0pEzaVhKnxUb5+w
         6rwgrxQgQcSwLG0F88aopyH8WDjSiaomwmTkZzsnFA3/KLzV0CZYFAyq/puZJVxlACax
         4lrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521878; x=1799126678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
        b=EtivT7ZRXt/XKpRHDIgOwhFVM4HVkHV7K0xrFBuqMtqk0/SSyG9YSGLM+Vo5LABkOe
         tEwFqYrxIB87KRVIdoq0pwC6ahqn8OYBf3v9ECde2YT+3fazyKD+C/aNXhFZlog1riaV
         plllXlzUUbu6BbwZbFOfiK/WNDQ6xX1CcpWCGHigxRVFTESBK0OtT1dU4ZiHRwzyxT8m
         APR5otJU+6SDVgQnuBKn/coB21nLCK6XedQAcgbLxBKzmejqEdcSyaaB4x4jwIbBgo9F
         1epJbZ92IrvPYxqgIpXjTvj53JEMR19yPCDsseq7FFrE9faGom8CqHhVDF1YxlOO4C5s
         9QLw==
X-Forwarded-Encrypted: i=1; AL+hErGEMQISBlQyAAVRUn85x2qnnA7+SZO9HQic+TGnJsSwhTHOAH/PZdKOy0tHH+NVrTBb1iAd514HgOw3KXVSoA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFdfR6MiR01ykxAyo/jWK5hnIzQtb5/NnVRO8L6NB2kNeNw4jm9
	judpWDmXX3W86sgc76gtyY9ndp1PY5vi3nA4ldUb+WOXHfKI5EjdKRgS
X-Gm-Gg: AZFdTZdc6GBDbDj3gRC2Ky5cY9vxBRiIPOpKA50pqPj2dnUuGCw+qOMtVp2Os5oHon4
	Ho6CbZIBjaVGhbj8+akiaPt1vo6ACP2+a2fYDmXnajKChd0rQb2MEyDjGYJiAblsFbHf8mdndJP
	ZFrfpBIAAMdLtK6T97ZprihqE9Wh0bnQhaNhg/4OuGRRodbkdzFM2qr2DmQtYS2xZsZMahKVOpB
	a3HLcEFIbMRkwaiPYqLajJhQ3WpnLlSYiUlXTi5J6qtJSkMeMjAvQE4yZXNJLYZgOBKNg9kARkI
	08McjiicHROdF1znh4WRWXJxIc99vI7ZQfnohVg9Y3VqB/0JFxX5Q6sQsIkgBTFqg1IuHtaIAo4
	678QIoPOy4B3I2kKV6+08BIEIojFeadccj2pJeprCqW/us9rHvyt+pZAhd0KkLEiYnnTVHXGAJy
	t/wCzvOidv9SvusxBDkOjtiEx/w9yXzTPdxNynz3YQHsxUwPOx1inUdkWbOBdnlUhMATduHBlaF
	/aALHTwcmkZFUBEBCM0iXN6NKYhT8dzTVmAp9yPKlh22arXs6Bhql0HGuJQbzakhrMKKD5X1Z+R
	ObneMuzchFU31g16I+zc9rPNog96XxsPv7gBQ+Ua0RONL5GHVEn6IqTOyksqNIwhLR1bIOCDhcX
	XWkGQazix/kPGbBhbyQGaqkxruIfIJwMVnmrKmqxFinxa5RYCDN8LtqXihQe5Pv3knw==
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr17813937a91.46.1798521877574;
        Mon, 28 Dec 2026 21:24:37 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm46177034a91.5.2026.12.28.21.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:24:37 -0800 (PST)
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
Subject: [PATCH] ASoC: rockchip: rockchip_i2s: Add a blank line between clock enable calls
Date: Tue, 29 Dec 2026 12:24:21 +0700
Message-ID: <20261229052421.17802-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_212438_651343_687B4B45 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Add a blank line between the two clk_prepare_enable() calls.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: 
This change addresses Heiko Stuebner's review comment. I initially planned 
to include it in v3, but since v2 is already in the CI queue, I'm sending 
it as an incremental change as requested.

 sound/soc/rockchip/rockchip_i2s.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0aa0c1410e29..424b7c81361b 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -107,6 +107,7 @@ static int i2s_runtime_resume(struct device *dev)
 		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
 		return ret;
 	}
+
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
 		clk_disable_unprepare(i2s->hclk);
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
