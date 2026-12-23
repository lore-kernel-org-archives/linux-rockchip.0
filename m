Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08596606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o4hWuXaY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwpbIF/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZrGwgHoLV9gcQML/+7a+TBJkcR/f66qriGOFAkx3III=; b=o4hWuXaY4NwebnqMZgHdD8xqGd
	PAKSOUW3FX4j6F+1Cy5uL+2YdGiR7GK14C69PXSOjpF4rS+da2p56ixwzziH9ozDWoU4gQD6DDCu2
	/8jz+vBEoBKtbh2YFX1v1uKInq3hSciiTObnQXPle3fTX1MHUh+6bbvadcQCDT2rMMqXIc9KwsejR
	i7CuvS1jjUHIMEa2oZj9ePzi50P1LQ1TPQEzOBLMJvRwu6XU2GSBtgUroqJ0ac/w0Vm5C4nZF8VjI
	0ZVpN8CSoCrjbbiMQ43AVJrlCcsnnMnkN7rQODhokeBwVDTiFBBNgseMfkrRCGO1kJCKWiM9YmK1k
	MaWTxDSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLoh-0000000DN8J-07Ki;
	Wed, 23 Dec 2026 12:51:39 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLod-0000000DN7m-0LuF
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:36 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38d01d7e090so1144647eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030294; x=1798635094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=DwpbIF/C1Ir4Su6I9TDu+bSLcKHhaPaQ0y+a9KHY569geq836FPn5pKqcEZ47tLMx9
         nmk4JJgljw0Om3/nUTMxRF6D2iIJRDbqIZ21eD6BhduHzAfHbMB5FHAeqgNkxKdJYYeL
         KpI0UP3aqL8N9sQAftx/18C7kMegmVY+sEr0eRJEbWadbAw3bxHdefve/Q+dXYiJtPt+
         H17yrRF4EjsMrnco1OxckWTdFLDTYbur9xvzVQ5yq281ojcNJWdb5QnW0eiRY+Gej1Dn
         D9DVHvI9EjzDkHlSCDMotPaFu55cEm118WT6bSyJwPHspMaHG7ULuoeSUPtYdHCQJmon
         BaFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030294; x=1798635094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=XUjDCqho/6rmhE9NnhQ1KwYGUylTS8f12zPbafQgTUob1YIb38hLWdhgpsv5/1NlyM
         e7Y/LSb0uVM86WBcKupTyK1OF1SvSUA5yJKqXOhVq+PL60SIK+FPbB39yiF3LCwZVhz9
         k+9KFut92FUc/aQhbTzGtN1gJ8XMJNNO4nVYizmQG4ZrzBd+kv80ki9XPCaPm+NP4svd
         DR4fvC151PqCFqYYtRYWEqn3hjRQgws4+f+jsyyCoJZa8xkDvjhrt54++NMxbTLPCcQz
         g7S4LSWwHvuf/Hmm2jaKajTvQDlEkKDZ2gMAkKPoOkNQtylkr3tTYGzY1NyYhJpsQoGK
         AXww==
X-Forwarded-Encrypted: i=1; AL+hErEnss+qyOntlLuA/rkGkvmsjKa5cbWfpH3oKvQ4rk+8GlUIl66sKH61JuBqVAYecluiwU7Savr1CP0u6AedJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGkTZ+8h1C5SqZXGEnVmGwpGJ1HN73BOC8De+0jGC5aKLje3XFh
	/pxHDt0Ne2D6cENgMqAPzp68cZdjQcXWtrN1kNf7inyaOe0sJi0BqOw+FVQpzA==
X-Gm-Gg: AZFdTZcepUCQxtW0dPkCoSvtuUJdPw7kzpTWCA9wo5z6SMKGTCL8sjZMPAk3WWfxaaH
	aNBX6BSWKd41p4Or0n7Xic/utJQZryEgSRf92UTy9cO1ahRxIEisXqiIrzNvamizBjeNUDf6pqG
	dsm/iBFYbGPKJJbLiHaPqPFxkVAVMzp7ejI/QFXgB27IZlEjXrPQScddBqwGM5nk3HuRpIVGBnc
	+bkvADdGaCsdF0Jm8FKd/goTEkJOBPIn6Ax3IvLYPwDzT/uMrjfrVJuEyOgvDCI3k5IKv3ECGHO
	FtLvZWABlIUb8hStulxUHNakM0YLnUh68wRxPt0POreMf1tqS4xmN+pi08S+Z1h/00vLlDheVJW
	w60TWLgSu7q14mB86RMhWrrYGz1E3bL2AvtpjDlsnvJXgywge5pUA7ctRas6iHrQN3+AEku/tCu
	LOW2UpWY4r9hjUGlQkiKXfLEcdxH82KPfvwwXKrMCdBZgj9xA2YA3KPPM7dMPVH8ilbgRwwu7R6
	cjdmo8M3GCkN/ZjNvFHjSYaQPzljzbfE27uLMla9bs5cl0FZjhf4gZvXyFBPG9PlhQv8HLTpHnj
	Qcjue2clBanrm0DEkMeN3w6cgDwK/OMrvIi9xXPGytOrG7svk223kSXcRD/RGEQCqam8fAlcdux
	Dt7aHRByi14Vx8ZtzSydHl0HE6sPWgrJqK3YxqPaADGh1ddKwBqexcbSnqNi1HA+aJYExCGiVh8
	RkOyDfoA1a353r+nF5crI8kS57NA==
X-Received: by 2002:a05:693c:2253:20b0:38a:c691:1a37 with SMTP id 5a478bee46e88-38ad4ac9421mr6629318eec.11.1798030294115;
        Wed, 23 Dec 2026 04:51:34 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:33 -0800 (PST)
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
Subject: [PATCH v2 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 19:51:03 +0700
Message-Id: <20261223125105.4862-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045135_138084_7EEC2A08 
X-CRM114-Status: GOOD (  10.93  )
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
