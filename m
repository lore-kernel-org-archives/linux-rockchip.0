Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372A7606A331
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqfVxOOC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhP1LpCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j168uWb8E5R5TN1S6oV/byDk1TUnouhUfjH1pE7OvDY=; b=eqfVxOOC0sdomoZv4cWvNM3oWb
	Ys5VLY75fHfjqYc7dO+M+1VLSLPwQoqhnL+Y8IPxIFcQ8Y9eYeaQKui6MVUlIwp+Lw7MQAh6rJFOh
	8THEKTNe0pZu/Z+xoGmaWZ5tU/7u0hgNfGsEEL8/79uSn3CfOkDXtJ1ypBKjIg9oLjED7sFTIKDZX
	l/NXjx/dyYTXbYxudBN0YdSRYsslPznEdzeuLr8xaHuL4IT0bzQwnjfshhqpG/N1tqf+2l4UodzRh
	fWAyHGjWLxa9etG3uAv2omCQsKYxPqwFXZxAJfJNCizi5eNf2Zf8/YhY3Oe3YAn/HTsXKWvRyfvHO
	6cVX+37Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCO-0000000AOTR-4A01;
	Tue, 15 Dec 2026 12:00:05 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCL-0000000AOSi-3sFv
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:03 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso329981a91.2
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336001; x=1797940801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
        b=NhP1LpCgnOMmxrpESTV0kfGlbFyXf4VVe8TvcUutEZjdioTXHuIgjGGf8TVSbb6nMS
         Z5STUP6kjLYIkCkPcZTb+sRLuT9ej2+WbqV6z4Bpbqh1XIaVZaX1tQEmNZoPJXVmNIcH
         3+MgJNqe+B09L6/UtpXGGmLt8KJolEFx9pI5OU47MqUH9BfTa5yvZ542B3gT9dNdQiUE
         CSq+1lXgx96jVuaCi7kBbnyBndmZZXWc8axgWL/fsfzFkF7inpKD+PbxjK8KB4plH5tE
         CpqP1EvWAtHzZ7j943FGVQsbEM0DUKyEApmFM982uCUzpph9tHtAwo8MUN+gu0aQCZ14
         ELfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336001; x=1797940801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
        b=SP+3ur+Ji8Bu6CYoJMSa4DMGOqi2km68JT7CDr3tJ/fH/9LGAFAHqIU0GhWHTRBtYo
         D5w2Z+4iqD7IFC3s7cp7YtMLJg0mB5C5takbjyiTRGHzu802ZypRfWyuq8hCcWIdR/uy
         5wVr0r9YB/tQrTlPO5BnVqL5zPdXzfURoHq9R8OJ+hEnXkpOSKkxcQnKc7DsA+LW/TgH
         pboBz2eWEJ3m0eiJ0XQRE5VLVzdIrDriSJemucQeWb7RhmJUkLz4alIAHASR2PA2NYY9
         1zfFDw+5JJanX1Pn36osgdPN5crVK1jY/FJBUOGY1/DLHle0UwDWLwOX/YWbkYERIzuZ
         okMg==
X-Forwarded-Encrypted: i=1; AL+hErHa74NLXMCvv1IGuNHxDgWKEHzvzxawyWOeq3PWTjbBCM/1TytLSWKtngoo+P3uBtQKDOZIBpZ608PHQ326oA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGeDWLNWFliQxvT1Qov62C7cHEtNQ78qa6b8dU4ocRdy47IZrbJ
	brAkztXciy4duJHctjUlUUWiB1PYqkaNAk1CcN8LG5JhaSmSKieNqFSW
X-Gm-Gg: AZFdTZe21mui2fWuVX0/Bt8BhNCB8wbvr4wRThz6EiJTwLUWoV4JsSwc+Uu4PPd84kM
	QCd4K5uHO0JsCttcOHkYi4A9BJ1yjVEpj8zdQvJC7uRIs+q305TYScigjJ1Qh2oWXACXOXpch+Y
	SdKrltlFIMRB6s9YKmoEjtZKaRHl4OwbS9BGxIHzEozePFAM5tQ4syndLD1/1n4Q5f14N0SaE9J
	1AOOADw0p28lm6t4VRBqgFLF3FB5DwLlf1Z/goLZvAi/aRQbqqugX8IDzLhZrbu5NwtyqRZsyrY
	Whd8rtVVdCVWyWGY8TMoMa4nD5uGSleHf1tVGlmB6O57XLblqbzlbs00gvSULivsXFZt/R4ksAh
	Ds0abVMSQ94cr8R7qByUNcK0Tl8JEEdgy8Kv+M6ASpU/ADSrELUIcDNhEjCm/Piv9gF2+AS5UVs
	b8g6xG3sQBAbrE5c2XjkI8Lpc6HxPsT3zjELcZaAqQpNEJzSRiDL64M/0vOZWBCwjc/4mVrPTVb
	qBIvR931rZ4u8ORuP/YKGXt43LAmF1T8ieLy63CGejxaUjrbAvrE+wZPEI5Mj7Y/WLrS7XWRGfN
	5io7UVu+26NYzKQ6zQGG4EPEZQzZcqYWiMYagsc9tGgqHZsmSpKnpmr+QRoP1zC87/4wTctySqr
	BvalaEWa4i4C3JVpZBsp89h94WoX2r+UPlkbm1b2XKxMVloYaWCjMn39xbRvYUFNpTA==
X-Received: by 2002:a17:90b:4a12:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b8ea024748mr7938228a91.31.1797336000401;
        Tue, 15 Dec 2026 04:00:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.03.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:59:59 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/3] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Tue, 15 Dec 2026 18:59:42 +0700
Message-ID: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040001_985300_3A567C9B 
X-CRM114-Status: UNSURE (   8.02  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Acquire a runtime PM reference in the IRQ handler while the device is 
   active.
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Link v1: 
https://lore.kernel.org/all/20261214112640.532744-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Restore the pm_runtime_use_autosuspend() call.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

Best regards, 
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ
    handlers
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 127 +++++++++++++++---------------
 1 file changed, 64 insertions(+), 63 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
