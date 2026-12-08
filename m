Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79006606A33F
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xEorvFva;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drbdV3Wy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V8rVqdcXBbzTTMux3gtw2VswJGgSQZdbakuLCwcl32A=; b=xEorvFvaZv1tHccgHxHCLJgUYB
	t0ARpBYmtl+dN7DCrDnpn1VEUZ5mWJ5q+jGKxzU8qsMWbk1pCKrTxl/SZZMaM2O+2Vxz2BqjrBQ4a
	6gPZcJNBwuRCQKTKedLpHipreSNRQ3PYrBRM6ZfzqurcZ3DjaBdJLoBRk1fZUN73GQtcVEr1DEZgT
	fR65ZitWWkst3FNnTQF8tiZPC7xL+u5DrnJGTqRt90nWQFVieshDN5QQlTTWdBgU4iEXxxefcnvzX
	uh6nMckTLi+K+lunHZ8Eo007So4bGRrvvuwFCHAPIYWKEraXebA6XTF723U8wra10n2HHkq/3WQYT
	UbfD2K+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartd-00000008g5D-2M8V;
	Tue, 08 Dec 2026 09:54:05 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarta-00000008g0f-2DNv
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 09:54:04 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-49d05d51553so29610855e9.2
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 01:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723639; x=1797328439; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=drbdV3WyTUMs3LefBB7PcTovbH2wcfH2J9edCWg8T6H4sw2mLA397cmXu9d148I9Hs
         IJi+EiK9YV0cisJPCLihjN/ROvZHWRvDXg/+bJzNZVQROCi2846E2AbaCDknVtYR+2A8
         uCeIPRATS0juEPrdkr/WAPZELssGFAORw3g+KW1pdmIjn0m4uy5cbzNLOlN1SqXrmfLD
         zLTjE9eg8w5I4P3YH/s1ERh+jFZbcGnEzVGREVWkQeRU+RnSpUJZqlIcR7uR6819GYE7
         zmCtMbrUgSWAHuffTwUE1fwX8TBeXiky8kuzKwN/uSvmCONv9lytmegLN3BiFZKokt+/
         KWjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723639; x=1797328439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=P+H8tjSS6Oryj5QrHzD0jFwBsp/5d6YebJ9cpNTCNSYdnxU5qernmzo0zNHsv6ykfK
         4at7Bt6lyOQVHJYYlgiB8zuhlBTTBw/1U7Hhl9HibRbEDRtvGZIptm4nXICmGbp8Fh8/
         YzHMHIBNLpwncYXd9SaWeHFxFK7sFJiZlzvAothYzAsLr6hChdFqjvznsqayt0lwSKzU
         M32BHSisCdiTIeaBnBc8vgVX7vSjzmaRJCQJs1qSqnpFIf76BL6P3eWDaLi9/K4HxTYw
         2lpR8r9f1V7bIhZ1bWanSLydobd9tAoW749rV/JrVl6qNU+74uUOTVnxN9RSHzOMh22q
         vcWw==
X-Forwarded-Encrypted: i=1; AL+hErFwt5uhqvNP/E4IyjX6nyP8oBVIXceUlrLw72Le6R02xwHZG2GmcNhiYGS6uNDGVUFxo+yKZLV9BLP3Br2GkA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/TRKjkNdT0JYbmnGTnUwEcoQQT+1RphZP5aP+cKsnuUeLrBnpR
	Wnjj0OOtBBrhbU92f2YynpI/YHuQVL3TkKR1rbiS8nRKehrx4q8iays=
X-Gm-Gg: AZFdTZefPQlPGwj8Cg0PPosmZ7BToU/j6N2qmGUlFapSLCt8q9MDRGPauOkeM9S0n8S
	nyAtwedM9smvPMmuCdfqri5i8ynj+lcaPLwY22z4EtM4igMWdYuVh7GpyEDszyzUlqL+ZsS3LSK
	7u6xSH6lZOtggm8IZdibzp2i8vIxTCpMlxAP95UXfc5YAO4aCOc4t8bVkwdsO3GBzVlw9SnVETH
	QQ616Pl+76aROl1dmfGdigL1PoWXAYMyugClGUufH32WhE/d69WBEy3Z8ZFU5cmCk3BzQsVQNLG
	bnJgUEPQ83WsunBMEIq0c0GHRBXpEyKPgVdzRMZOKcTptWfQEabBRWVf+ske6Uo4UKhW4Y+dbJD
	BJsb01ioCGai+Hf9fNuQ4/tQanxqNGh0oBsYyQQ34DIholk2uLev/GjwSfYgQPaWZa99GXexFt3
	5XusRFO71AdkETvc9MKQ3RTR6XPI6s95UF/u0M2bxcfqGFUUFRdftX3UcOctFXkjSLPlVTxErR5
	yjX90OkHYlok9oX1+0OmK3S/eLaymefkCGSLAkN6zqp8gdKyM3Ww0ffnTFFMe21GeXlWljniL2t
	vNttoomsSP0pxmOWTvsaGwqFXGXNAlqtsAxHdNJlCcpJ4BcmJuRUjn2Ek0iQQcLRKWUOEuHO0HL
	b2tuAV6PcrrlgarGU
X-Received: by 2002:a05:600d:82c1:b0:4bb:eed1:4c49 with SMTP id 5b1f17b1804b1-4bbeed14c66mr272743435e9.15.1796723638793;
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Tue,  8 Dec 2026 10:53:39 +0100
Message-ID: <20261208095342.67877-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015402_614754_89F9F661 
X-CRM114-Status: GOOD (  17.51  )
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up on an ordinary unbind, also of an idle device.
__device_release_driver() resumes the device with pm_runtime_get_sync(),
which marks it busy, and calls pm_runtime_put_sync() before .remove().
rpm_idle() adds RPM_AUTO on its own, so that put only arms the 100ms
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
on unbind unless something holds a runtime PM usage count.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: left out the move of rkvdec_v4l2_cleanup() to the end of remove(),
 the previous patch splits it into an unregister at the start and a
 release at the end; wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index cf5e34f7d7793..81686fe322cc7 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1916,12 +1916,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 	disable_irq(rkvdec->irq);
 	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
