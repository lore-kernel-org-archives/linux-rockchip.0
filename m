Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB115606A338
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jU0EPzp5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n92K29NN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sBYFP1WmgyfnNh0ncSrvSqNy3AU1JcCmzroEcMei1EA=; b=jU0EPzp5gP7j+2oGVXbfSLH7Bd
	UystBTwdpCShB8wWxuVgGJwb/9cibeTVoVB+szazh6ZOKscnjh9HSvmhG8RTL75iWQEg7jlqYW3kc
	0etDikI+11rWXyo1OYDdqPy7lPcYAOTTcT36Gw1ooWTFX5S6fa4mCc0Sql1L9UPB332bB367/WbCV
	GjDTrAeTLvZfoNq7YHNgaD0lqzU1VrZPONgZOzzHXt0LkiPqHLPCwtF6bpQZUytiBs0dQVnPvDGxg
	4HPaYlHyi6Y326bxEK1II+1gBR3vfEFK3bESRWUQKKEckA94kBTlsWC4WEtlKCFB/ZXmxTkN1qbiQ
	bxI4ew/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2Z-0000000D6Eg-0H2N;
	Wed, 23 Dec 2026 12:01:55 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2V-0000000D6C4-2mnc
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 12:01:53 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f775b08c86so10824795ad.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 04:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027311; x=1798632111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
        b=n92K29NNWGehqf1EETafLoaU9/HYoRpLZiG0rYj8bQAjYXCVAzIeg36LVtTY0LqCzL
         X0jDpTnqz9lt+IowXK1S6RmjgRsckYfwzIt3xmhoZoohA8UPul/A1+lload4a46mv0vC
         NjrKZkmmOIIckRFaZOWsNRFzo4YJ9QMo9s6HLHbQF50pOB1JTjRaewrmrq+Zz6yl86Qk
         Hr3Dx4O9vUl3M0smWGbklJNpoedeOCiZTEcqesmam4pDiasKUBq4axIoi5vgg2sb/yQW
         MSsk91rSUx7kwlw0om7u1HRF3+sDZgUGtqKep++1Q1C4PuWB4WUnrp9QM8CnAgYtb0nF
         lR5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027311; x=1798632111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
        b=2KwqpKaYFJHsdPJNIBwEBqZy74zhGzibn5FYzgUKGnRC4eOae8Xy9O/tFYRj+xfe2m
         UlfvkIIUL2FdIma+hWWXH8BTyUjuUq1Cg2/WjvYmJihUuZIgjT071umbaevIhaJQTG80
         CG2vtt8lbXbxschctKFXU5lFu+nW7uJuPp0V8TmA4hWHNicgew3TQbJ9wRhmtckqtOaX
         Ai63lrcJ0j05KhzLfdhF7qPIPydNH0A86Z1xByH/kZDIrrEHMK+qzfShyuiq7PbOqsHt
         v2xU0RxLRztPg10x0lB/T7ztS/2NKT76tMaNyjYFyeH4gAlsx20fjYrssibgNdqynhVU
         UQ0g==
X-Forwarded-Encrypted: i=1; AL+hErE0BApvoyhEMJ+mKfc6fv8nWd2gmkwqQvYeBklqser/kehtO2fQkPwRfZJR+njAnpWoRycyqgeR8pIWEqqT5g==@lists.infradead.org
X-Gm-Message-State: AB4q+uGVRehxNpnZMZSCcYKi+RuZreDbk5tpYfrwKNeNZ13oYhdUp/yk
	occpZs8AymLjkI01P+MhLZOPQFO0HNiRm5dvBGgaAvav7weygwkhdNNtlb+NHJpF
X-Gm-Gg: AZFdTZf+YDOPbAO6W52ov3+JMqHEFiuFpA3R1Nt3/6hXahTzLB7fAv3c0UWerXxH8Eg
	+/ahmIW0HrhnPE0klvFQmAxOlyMdWAOL+kDaFHonmmJ+loRLbiLbs46S1SwjhMEy6A1pLyGBTib
	T3NNygsOnPTszW8ksgiDXLO6PiWboHQswYBds8VH4clfXEZugsmBoW/s0xoaPSQ7939juwRxtsV
	slEfjgjW/ThInsBESxClKvCMwmj5IDJeUDGqEozLpfXs0cJS/5SzdN19zi+XtbhNrtsXhBAyRrJ
	XSJG7VoeraRXG3POeyF4cEkLJR4L/fQdw1qqDYSovAhdieTztCaiNfAAdfGadWiBprXmLyNAjAf
	Nbgsm8+RFI5PY8n0i24h83mcFvrwQzL3Nvzyzdjo3CrQWk4EW6+Del0ejgELvh+5OfYELYNWvyJ
	FXDSiELkSNRwD16eKPIoTUXhEgQVkGwZ18epsAWYCp0WMFI2PCx/5YDEgbiQ9Tvl3HmiwA/ChGV
	G8Ku086jraZRy3zt4P1XfDdys1ztHIiybn+LUaFxmLy0uQjeNSwQL93Mi2/NEAhHXqqz8V33WAY
	9mGEdE6hWAqkVeiAHHzBR2yJEAEneUngF3Ylcq8bjK7cb/Dboz+sceVJQVdAm+cWRC8Vw4IeMsb
	WBWL5lWxy/7VT
X-Received: by 2002:a17:902:ec86:b0:2f5:3a4b:e040 with SMTP id d9443c01a7336-2f7723da0e8mr41641765ad.58.1798027310624;
        Wed, 23 Dec 2026 04:01:50 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:50 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 2/2] spi: rockchip: Preset mode polarity before CS in atomic transfers
Date: Wed, 23 Dec 2026 20:01:16 +0800
Message-ID: <20261223120116.607-3-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_040151_721622_2C48F374 
X-CRM114-Status: UNSURE (   8.48  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

__spi_sync_atomic() invokes ctlr->transfer_atomic() directly without
calling ->prepare_message(). rockchip_spi_transfer_atomic() currently
calls spi_set_cs(spi, true, false) before rockchip_spi_config() writes
ROCKCHIP_SPI_CTRLR0, which can toggle SCLK (or flip a native
SPI_CS_HIGH line) while chip select is active.

Call rockchip_spi_preset_mode() before asserting chip select so SCLK
and native CS are driven to their idle polarity before the target
device is selected.

Fixes: 324d55c0103c ("spi: rockchip: Add an atomic transfer function")
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-rockchip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 4719b8122..428314608 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -786,6 +786,8 @@ static int rockchip_spi_transfer_atomic(struct spi_device *spi, struct spi_messa
 		return -EIO;
 	}
 
+	rockchip_spi_preset_mode(rs, spi);
+
 	spi_set_cs(spi, true, false);
 
 	/* make sure all interrupts are masked and status cleared */
-- 
2.17.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
