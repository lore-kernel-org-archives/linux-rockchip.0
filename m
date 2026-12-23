Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC06E606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 05:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mQ5NKS/E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTJ/7Riq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZrGwgHoLV9gcQML/+7a+TBJkcR/f66qriGOFAkx3III=; b=mQ5NKS/EkrZ3gvQtLUWaU6DXra
	/oSvkDxmQWcU2gvvWvPR9c5To7JjkaM4iO+yyh6v1PJ3Z6JJAh8Zph6gFH8oQo8bbr8Xm99aIYJQr
	9+S99J2Aw4WIdRSeqGwwVp+UcEEong6pC07Idf7i1lOqkNr9+s+Mxh8jZX8X9X8t8KE2qs5AvvQl6
	nBxuVizm7gbdaHZ0kyKIxPl5n7un8fVxJUUHy6FNNhC99/XZUY+D62vYUxFGAt13oWrWQP0Bl5O0C
	QCiwwCsPO8Zxh45I5e4f6wiluKqew9eIcQGSqQSHXpfqzwLag4Jh9mP6sqBQLyzB0BzOGMCQGYc1S
	tyZ/hLDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4e-0000000CTP4-12d0;
	Wed, 23 Dec 2026 05:39:40 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4W-0000000CTLf-48kE
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:34 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so912240a91.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 21:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004372; x=1798609172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=VTJ/7Riqm0XpCwu3lErlsS0iSCzXXcz5QtbPKljotvSiRsUfquRs32NiIBqd2cAy5b
         nXZ3DpU75fEdL6fwIpDKJBi66h/dIG/tYCc0xBRxH0HD6DlBT2BcvCHJgTdesFM0OZsj
         cA/7oe5LJxIWDEpcu0cQYLsy3hfuBvqfXqpJ4r0l1HDEdq+23MrffgptbPAzkUxm+I+S
         veX72iTFUwIu84yz064F103rpJAJPmrhihLMpL6E7ZY3ibHiF7AO7ZJvJsecShwXqjpT
         DCqGQIIoI3brbOhxSiPXgiFRssUnONJ5C8Pmza4U6NhG93JTXoDGfcIP+nyn1YnR6Fnm
         Wicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004372; x=1798609172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=evJN5LsO/CVvHoGW14V8AiFsRgqJqjFLgNlbOFP+N9VxkiVBWLD2i6LyWw/iCJafyN
         VQGUsIzLKtHXraLA4pI9IiW2Doi8GTN+xRGRShiTnrw8syyylA4WiowTdbdSG8RGGyPq
         R88poaHyU6Aoc910VfI5Sisbrf4Ulj13UXAryrn4uynwWCFo5IcGTz3ttZ6/qbxsHsZ/
         zBDwmrU6oYe7mPhKKAeeTeUrkvmqEWP76u6RcXQfbaA0stGfxXF9wveJDwwLGf2h8fO6
         vuB1e1l0BDsYgkl9GAr94Opk3dhpuYLHyz2Y44rT9rJfsNqS2eKt2JNAz9ElwAF5xsiB
         ycuA==
X-Forwarded-Encrypted: i=1; AL+hErG8+5bWZGbdR0L420e4XUwYWFqJCatlq8QgAg30RVI+ZAKr95XzgPXScLO14hKYTkgxUTk/Quzi+a/VghqpNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGpRVzPEgEtFaNIsvvcTJNnmJEFKMYB579gvf+Z8SAVTj8XLKFC
	M/ps/wADMFHZaxkDhQFIYbWh3qDODlmeMMEGHABivSZ6b0/97CkFUrkT
X-Gm-Gg: AZFdTZcfkfvDbHzvCDjpY+0Q+c2AwZTYXzI38i++8T3YIiv/gp3HF5NPRQCUfagy1NT
	FfsNRg8Xqyu2dSJtvoakBQ9yI1jd+wU99tl+zxlKSxEVgCbSJlPMLkK2CBk+W5MS09QkEk9TIzb
	IYJuCWe098LnXIEwiklak6sgkR1nKVYLAHC8JZ3kcHNYOz2HMJuMFUilub8CZKUqB1oStKiAxCY
	7oJsWJnEjEaQ/Mh8fs4LQXLnfjsgl2JnhK2lBTzAnf14WaCwok8BTI1ShBFmTKB4CfcAWwG3SZx
	E3BI5kDZNoXyJpGNv3fK66TJKfOYmMaxsJHxG/7taTrZQHePr+4d6My/QafYQsAFCajTBQChbr6
	PDG/xZV1X88ILI2eBeoMhXXYa/isPI0E1AGOZDw/PIp5nDbuYiXRWVZiwS9jwrKG77hELrPaRKb
	IJLNXFGl4VxBagHfpQOdxb7hYhriBbuRwwzkr3SzcBfE768WUdErbWMyTJXYeIoGBPZ89uFg7GU
	QUVBnbHpSlLcpoU4hRVhot+VLiQLKbKYbLAd/ttrs3Cxpdo5YxATynLzzSKRPPBfudPERbfXcKl
	xre8ImIZDs1sAWnhzPY8jCNwbSafVZuxwPy2gUWhP+xFtZIJnXyPSKUaCokm6vSlVs7FnPn7wcj
	7Rt6ry5Ds8FlG792mDiPkO82t8TppX7aik9mPf9xzf5mSkft0gdFP0bSXPSiU/xpm+Q==
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr4156674a91.18.1798004371844;
        Tue, 22 Dec 2026 21:39:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:31 -0800 (PST)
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
Subject: [PATCH 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 12:39:03 +0700
Message-ID: <20261223053905.184995-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213933_036420_D5C6EB49 
X-CRM114-Status: GOOD (  10.96  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

If regcache_sync() fails during runtime resume, the driver disables mclk
and returns an error. However, regmap cache-only mode is not re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while mclk are
disabled.

Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtime_suspend/resume cycle")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 32f10b1d0d22..d518362905ef 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -111,8 +111,10 @@ static int i2s_runtime_resume(struct device *dev)
 	regcache_mark_dirty(i2s->regmap);
 
 	ret = regcache_sync(i2s->regmap);
-	if (ret)
+	if (ret) {
+		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+	}
 
 	return ret;
 }
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
