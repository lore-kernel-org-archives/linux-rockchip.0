Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15336606A336
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xzWVQMDZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C24gi+dd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RH7GCkbuTIwqKfrVVo75t/Ppz9rw1jQlvzs1+CkfnZ8=; b=xzWVQMDZ9QN8dfj6TXBjVqxOEH
	hv81xeCv945sjNN1xFE8cpCrfQk6J73OCaNJUAcgDF7x62A2DCXSH9HvHC3K5v+lGpL5TFLmEF3/I
	ovk1LoEiglhaQH0F7+yApz2hyIFdoTJp+NG9iUyFAmfYxGs9/Epab5m++Bn+ds7wHI/leAy4SlDja
	pP80KmLCxS+6ygFqjhfX8oGk1e8t1saoBX6eS7yUjpHoL8h4gyeUeDTTGjcvVwmpTthBEXbQlEXE/
	XCNmH2INf8nTThIXHn48Yz1f73f+hxE8ixsofNYU7ZyX5ak0DQAA1FrF27leXm+S+fKiR5CFzr1OS
	C+606b4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHx6-0000000CADj-2pDP;
	Wed, 09 Dec 2026 13:43:24 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHx4-0000000CABB-0SEE
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 13:43:24 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so920332a91.1
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 05:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823801; x=1797428601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=C24gi+dd03g7V/8KnH2dq4t4DiPv6sVJeqj0X9GpNdJ6e8wnzjUb/1KaEYetVdK4Kz
         uqwPayEkLhvskVi/3D/drrR5I/7QTmlmSqbXrRGsWYKIhPzJ/DVsasMJoWHhJNNoLc3C
         HpTrLbvrEdEY8PYmcyMZP3ra9MQSFNzV6xTzZtvnDMTpebVqx3GmnFbVKgykiGvtD+a9
         xlWX5KwLd7lataWw4JMUffbsLtvpSiaJmaVZ8/xMNU9qctV9xautlIUCTuZm82BputYz
         Zw29SeLVCEG6R/IFCCp5KxRhZZKYJ7QytXafBYLhYfVF+3K/V/f7uBUVXGYHj+d3srjN
         wptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823801; x=1797428601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=FpqNQXTukxmsXJ6pY7Dv1e9lj+p2+JdseVH5FgH+EGZWUtkL7s7Ot5LnJSKbaSMQg7
         EIQKgZv5/NBeNRNjYYu5wUWNcoLJoZKqoScY/WIPW8FzGHlzvafJsQbZ3qMKMFPgvYZK
         l4j9bqkJaCtREkloUq0WV2Dc0e6xvdHmQRrRU88EsjSzHMpHi9K7AJDxhKYwkXxDl2N1
         a5lyluFJtVQI0kSK7h+G9avxDdk4nYKgUNYVkPerChNdrEFYB5M7s/E3jkGAMTMC+b37
         KJxWLG9NjzSh6D69LVWHtSeC4RrmVBDEeqGYMXA78AHwSVLTuBdNTr+IvYUD++tbrtLM
         Snkw==
X-Forwarded-Encrypted: i=1; AL+hErF+Obnl0DzT66aTWAvPAqgE/3aBTTGgh0K1DYFmtnxPXQZ6jP7DaCIUOzvra2yKTdpRj9Wnm2OT5Uzql0MCzw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGDWy3Kosx7/ogoK0FfYrEsppjr65xqVtSabnFol4/y2VpFejmt
	6LJ2vqqEuipPfrpRuIC3LLwCexmttjXvi6LlgByo15/uP1srmCBIk87O
X-Gm-Gg: AZFdTZeUsHYro13s4LwKx7CPpbeA4X6L1YbldJs2N7Cc5FbNYnVPzpYipjAvgcZnE/V
	vUhawjJrPvkdLGJORJ6DFxDN+bNmqrY7YycWq+mzQGWCu/XZdxmrfBHWhI6jqmYeM53DN+wFsUv
	sg3rJ7gY8eVX/+ZSTA27LVBC4pQcuI/WjueDhPFhW8kpQglkHC9uchfbB3fnaKiVirPbDfGBI+C
	vA4qhwd94o5DDTbNNMAPYPel21NWJO239cvHdxjxsQ1lF7TvwrmXJzcyHqOQdXYgeA/t2ykgBEX
	Z3EudSijRxkllRcl707E0zPF/koB2CuMKo5IHYuyMq8c6ezSRNW11LxFyWGZr4R1ebQ7dkcB51U
	2WpKGq0QoU7zq1N8kLESaFqHaTY3vfOkEMFoDMTzcIISc+zYBB/j/4CqdJIxWexdEo5MwHo0EiY
	gNaeK55gRw2fw6nFadis9THUOnR37qs2XdvrAFkvifQpr69Buw7rdlGccLwZEDiq84rFE/fMsXF
	5U71rqcuv6/y7X6yt/DrJin8dzJyY/OnNE8RIMdKF8i27rSYH8y+s7XQeW6rOV9m33Lwo2RuXdj
	f8udAnpxyuo6xGB45JsDKFkB0xy8jc/0PPq7vDV1a9zZjxQm0uf8Z8GYLgQ6TUZet/CySvYMWJc
	C+uGiNfOT7vPzbp6iKkA0wlPK75mt0NzdC2wEm7AzRPU=
X-Received: by 2002:a17:90b:52d0:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b86f319842mr2232573a91.9.1796823801016;
        Wed, 09 Dec 2026 05:43:21 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:20 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 3/3] spi: Handle runtime PM resume failures in setup
Date: Wed,  9 Dec 2026 21:42:49 +0800
Message-Id: <20261209134249.28957-4-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054322_149521_5000FB1B 
X-CRM114-Status: GOOD (  12.94  )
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

These setup callbacks call pm_runtime_get_sync() without checking its
result and go on to access controller registers. If the resume fails,
the controller may be unclocked or unpowered, so the register accesses
are unreliable and setup still reports success.

Use pm_runtime_resume_and_get() and return the error instead, which
also leaves the usage counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-fsl-espi.c | 5 ++++-
 drivers/spi/spi-rockchip.c | 5 ++++-
 drivers/spi/spi-rspi.c     | 5 ++++-
 drivers/spi/spi-s3c64xx.c  | 5 ++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-fsl-espi.c b/drivers/spi/spi-fsl-espi.c
index 4ac8f9b067835..568c9ceb853f5 100644
--- a/drivers/spi/spi-fsl-espi.c
+++ b/drivers/spi/spi-fsl-espi.c
@@ -479,6 +479,7 @@ static int fsl_espi_setup(struct spi_device *spi)
 {
 	struct fsl_espi *espi;
 	u32 loop_mode;
+	int ret;
 	struct fsl_espi_cs *cs = spi_get_ctldata(spi);
 
 	if (!cs) {
@@ -490,7 +491,9 @@ static int fsl_espi_setup(struct spi_device *spi)
 
 	espi = spi_controller_get_devdata(spi->controller);
 
-	pm_runtime_get_sync(espi->dev);
+	ret = pm_runtime_resume_and_get(espi->dev);
+	if (ret < 0)
+		return ret;
 
 	cs->hw_mode = fsl_espi_read_reg(espi, ESPI_SPMODEx(spi_get_chipselect(spi, 0)));
 	/* mask out bits we are going to set */
diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb28fb..cfba4d712361b 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -809,13 +809,16 @@ static int rockchip_spi_setup(struct spi_device *spi)
 {
 	struct rockchip_spi *rs = spi_controller_get_devdata(spi->controller);
 	u32 cr0;
+	int ret;
 
 	if (!spi_get_csgpiod(spi, 0) && (spi->mode & SPI_CS_HIGH) && !rs->cs_high_supported) {
 		dev_warn(&spi->dev, "setup: non GPIO CS can't be active-high\n");
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(rs->dev);
+	ret = pm_runtime_resume_and_get(rs->dev);
+	if (ret < 0)
+		return ret;
 
 	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
 
diff --git a/drivers/spi/spi-rspi.c b/drivers/spi/spi-rspi.c
index a1e5fae8563fd..a11170ca0c46a 100644
--- a/drivers/spi/spi-rspi.c
+++ b/drivers/spi/spi-rspi.c
@@ -945,11 +945,14 @@ static int rspi_setup(struct spi_device *spi)
 {
 	struct rspi_data *rspi = spi_controller_get_devdata(spi->controller);
 	u8 sslp;
+	int ret;
 
 	if (spi_get_csgpiod(spi, 0))
 		return 0;
 
-	pm_runtime_get_sync(&rspi->pdev->dev);
+	ret = pm_runtime_resume_and_get(&rspi->pdev->dev);
+	if (ret < 0)
+		return ret;
 	spin_lock_irq(&rspi->lock);
 
 	sslp = rspi_read8(rspi, RSPI_SSLP);
diff --git a/drivers/spi/spi-s3c64xx.c b/drivers/spi/spi-s3c64xx.c
index 46501ace39c3a..5946fa84a882d 100644
--- a/drivers/spi/spi-s3c64xx.c
+++ b/drivers/spi/spi-s3c64xx.c
@@ -1004,7 +1004,9 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	if (!spi_get_ctldata(spi))
 		spi_set_ctldata(spi, cs);
 
-	pm_runtime_get_sync(&sdd->pdev->dev);
+	err = pm_runtime_resume_and_get(&sdd->pdev->dev);
+	if (err < 0)
+		goto free_cs;
 
 	div = sdd->port_conf->clk_div;
 
@@ -1054,6 +1056,7 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	/* setup() returns with device de-selected */
 	s3c64xx_spi_set_cs(spi, false);
 
+free_cs:
 	spi_set_ctldata(spi, NULL);
 
 	/* This was dynamically allocated on the DT path */
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
