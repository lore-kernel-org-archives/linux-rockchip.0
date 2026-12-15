Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D62606A6B4
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZlaf8MJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pp4QQUD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zTZvXXuqVJtoZTOcUiWCLXNfK2Ymcw/PLwxK+uFRF00=; b=jZlaf8MJNyGNNx7ou7DuKTYT0/
	2ffKsJrB8QwV1QNjLbiv1ZhAVPzPOayp0ng4dcNlQfPsdrIWQwt2yFaXU07mmH+MhCxnm/sJ0z2rd
	vZGldVzIrnJedxShObcN1JP9raSuJ73qkkJQ+xWpCdyqTHvbNttDnSiVbeWWNnYzdXIJhv0BNcx5Q
	zVkZ1EFTma5iQILTzisNzbRaLGaNDp7sOlJYzWxIKg6W3Ohju94xe+6blx81zqU6Twv4sOKsz4yZT
	VvGapVlTQ8RZU8QbhhjE0Z4TL3GzI3jsq3KY79bI/QmzSPE4M+TONj6jO7XvplHUvpucuPZXx6SlR
	wsz9tHdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0h-0000000ACpj-3sBl;
	Tue, 15 Dec 2026 10:43:55 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0V-0000000ACWh-2ojF
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:46 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-48dee593f18so466469f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
        b=Pp4QQUD3qu2Q2vO5UFeVV682TShVNWqM+JfNFaDJZlC0G4t35iMSxdkqSkkxhFGuet
         kO1z9k1tfaS2GwGx4fYR5DwN0oq5/DrwrsF2Do0jiCPF0XNhqVKOJgO9+h/awIwBoz2V
         odmrm0i9SXUFdNpyBVvWXMzT1xAXxNsY3BH2me9W3TrGGPk1tizfb1wFyWq2H/MxW1TV
         Qo6ajyH9k+2OZC56O2+O53s018iQ8hbHeY6ExccWPfxm/J/0xD1igHOium/Ew7mgkFvb
         hlvailPEMgKRoNaVuM5GEX4O5Kdb/BWtsUtjhC8c/4vtinDVHNRhbKBGF9J2pV2537jj
         0SRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
        b=h+sly5K2SFq1gO63MPYFqZDl7kbMxISSy7Jn/9XcARGa4zbdHZMddJo2Nxo0DAwuMt
         UWWQP0PtjK23sDHzD9k3N8CWMwnAbOmXhqcRmnYiftNeyfU9wdI7GAW7ljxaKwEk4Ot1
         TqW8ugh96DlnxJRtkNUbNyYJKdkpkIfkPgGLw/ZPGYKqzmjYN0jkUzCD/EOh6+hPiFbO
         hF9YXdmMlSn+FM0CHAAC3H7Mlm5UCi27uhMDAGf+Amz/T+Xxv0z8rxMMikRfCE8IMj05
         cGX5UH9zjZGfrmyeJSf+oGKZpLu/gL0cePZ5Sf/BG3BXM/h6XUZT6ONZ3NO8OaXzhHcE
         OPkA==
X-Forwarded-Encrypted: i=1; AL+hErFTodK9JWXzDkeLy1ml6KsWqxb+djjU3U7SiDB7qZarFdmkyndy6sFuXTNUIyEwbQaqq7Tn3t1y048taKVQrw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEKFABbCIoKRx1kSWHi9mQLYuGccul824gFb/EhFmSQhPDOlfgw
	vzvHaKIBqhepEGnPGwP3bT1ZO7XKxtolhBYtcyM62WeVpgwHrAf9ecXQ
X-Gm-Gg: AZFdTZeXuMxP++elje/0Gq+tWC3THK7xEkFzL3hrNlpNqaOedJUolByqpVP1e8cYNns
	khikK7wJo9spgU9IN8uasZjr6G9rPh/Y4ynmIrqMm5xK5p/EMZygjER/YPrJdNcEjsFyT1H1dAs
	+SxeCZlGNUIEIu3XohqMUmAaLuv3OWRE+Lq0ddZwgK+ZP+DIgM3LGQrshFiGw/qOXSYIPIXNSyN
	a0eR09ZIQBH0JIWMParfoIRxtW9ZcgBE/UzNMysjiYuiiwCh70FfdveesXKQq0Oo7PGSUq52Usk
	WuVhX46/ezmfUHp0Ao+liaxdUTCsVrilRggqW3KLw83cHqb+dZEqepqU/U3wcU/d0LUCHKMQ9wI
	SDmpDKcOZYa3R9pdYSRRmqku0W/CL8FN2uG1VACY+vwHHfd2eMb+YX3q0RTtjGaDbfWTveiAiPI
	YHwJeipyhDm4n2N969R/qm/sSZTDgxkBPO4BnHSFmetw212e3y0TMt3icXz52lHDIgBPEFdD8L9
	x9Hzh7sXDkzUesPH/Cq0qtT+HSlW2oRlhiV3+gDZZlDDxQ2H6vV/PMBEfY8Dbk4i3nQNpoizF0m
	5AUx0tKQMrCewuWX79RJtMnZTfR16JBlV/ZtFHOiPo1/8B3eIKVilwZjM9dQUZJITJuBGKaspak
	=
X-Received: by 2002:a05:6000:1868:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e558ccac15mr15416673f8f.40.1797331421499;
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 10/15] accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
Date: Tue, 15 Dec 2026 11:43:27 +0100
Message-Id: <20261215104332.1959585-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024343_753002_0FD012B1 
X-CRM114-Status: GOOD (  17.93  )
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 support started the NPU by asking SCMI for 600 MHz and then
1 GHz at probe. Drop that callback and leave the rate to the device
tree (assigned-clocks), and later to devfreq with an OPP table, as on
the other SoCs.

- 1 GHz is above what the vendor runs this NPU at: its rk356x OPP
  table has the 1 GHz entry disabled, and in TF-A every rate from
  600 MHz up comes from the NPU PVTPLL ring, whose length is trimmed
  per chip from OTP. Requesting it unconditionally, at whatever
  voltage vdd_npu happens to be at, is not safe.
- It is not needed to reach the NPU: with the PC_DATA_AMOUNT fix the
  NPU runs jobs correctly at the 200 MHz assigned in the device tree,
  with the power domain doing the power-up and NoC de-idle.
- In this tree the rate set at probe does not last anyway: the core
  goes back to its boot rate at every runtime suspend.

This removes the noc_init hook from rocket_soc_data again, as RK3568
was its only user.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 ---------
 drivers/accel/rocket/rocket_core.h |  2 --
 drivers/accel/rocket/rocket_drv.c  | 23 -----------------------
 3 files changed, 34 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index c8cbb96e0..f542c43e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -93,15 +93,6 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
-	if (core->soc_data->noc_init) {
-		err = core->soc_data->noc_init(core);
-		if (err) {
-			pm_runtime_put_sync(dev);
-			rocket_core_fini(core);
-			return err;
-		}
-	}
-
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f3062ae0a..d154ac271 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,13 +18,11 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
- * @noc_init: Optional callback to bring up the NPU before it is reachable.
  *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
-	int (*noc_init)(struct rocket_core *core);
 	/*
 	 * PC_DATA_AMOUNT counts the command stream in units of this many
 	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 9f567082c..250f4225e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,32 +253,9 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
-/*
- * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
- * with a real rate change (an intermediate rate defeats the clock
- * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
- * NoC are handled by the power domain (genpd) before the NPU is accessed.
- */
-static int rk3568_noc_init(struct rocket_core *core)
-{
-	struct clk *npu_clk;
-
-	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
-	if (IS_ERR(npu_clk))
-		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
-				     "failed to get the NPU SCMI clock\n");
-
-	clk_set_rate(npu_clk, 600000000UL);
-	clk_set_rate(npu_clk, 1000000000UL);
-	clk_put(npu_clk);
-
-	return 0;
-}
-
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
-	.noc_init = rk3568_noc_init,
 	.pc_data_amount_scale = 1,
 };
 
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
