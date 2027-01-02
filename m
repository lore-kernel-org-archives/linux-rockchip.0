Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F6B606A695
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 12:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P3X9jb8G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECSYFd1o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NSXivKx+Pjnd9VYtTXMunV/lQNNh4r8QsOBB3PxRcvc=; b=P3X9jb8GUDcAxBp5rPOFvD0lf5
	WTMt9DIU2M7oQncn+D0NJXlcxMG09tvpFo7acSeQ0uonmLyhfreUqmrqX+sF3i86/D9TJYBKSBO8Z
	Fjt6MQNKqfYjsalJiHHXg2TYAFD9t5eNaAbQHap/NlALh/pFrDodYnvOSYHQyUpCBeM6rWv4KJTE1
	zE8K+5/eOvyESc9ZxmbqLXez9ObBrSHt3oFrSg60QBwrpHPXCtwR9iqvyIAEbqyYAq5malu3wWNP4
	z7P2yO369ekjMu426qqOJ8ghqyOMcqmp+mSvPxMpc3XWKSfeC1sPczSShQGb/ePzpKzk1OnhPeT4k
	8aubNviQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjygX-00000002XmA-2EQF;
	Sat, 02 Jan 2027 12:58:13 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjygU-00000002Xlm-0Jsk
	for linux-rockchip@lists.infradead.org;
	Sat, 02 Jan 2027 12:58:11 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38acbc73b74so8975447eec.0
        for <linux-rockchip@lists.infradead.org>; Sat, 02 Jan 2027 04:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894689; x=1799499489; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLnwSpb59+66tWylQcCQCwD4Vaq7G+O6p3khJPqZoF4=;
        b=ECSYFd1oNZqIujEiYGdVRR7Ka43soJxmmIlsLIJ/P2ZTHGo0mIfkMruFsmNPnASmOL
         GtQ3Ua3uFegSAxb/2uQXCyAc51P7DHe1qv8uvHi8YxPewsIkJ4k2IxHq+tMmWNGi94/h
         FNZrLDVU5wxN1D2rsnr0DmcTZEkxZB3wI2jAnTlI2QNXj2Tvb17BBjcQL7c9zKH77A0F
         CNjbBEHxx4DnzD8BaBO0yi3EqT6t2fDz7OE1rUUC5hD5vwjWo83ncc37TyWI/h4wQLOg
         Srwmkc6K92xRAkT4Ofq1VOvCCPdubnGHIalCmYITxES97i/OsmL436ZacSxl8jeOYBXK
         Q2+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894689; x=1799499489;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLnwSpb59+66tWylQcCQCwD4Vaq7G+O6p3khJPqZoF4=;
        b=iOuKG1NBDBTul9M33DnVHqMmm/I1hFgwta49FcdcqNVpbCGPyiKf84XyAex1a5GTY6
         yxT8H2G8cX6g8/8uKBut6kn+8rfalR/HnernEsPDmbNV98Iy0GA/1H5ln1j17gh0IrC8
         1nuXfzbkb3lZelZNGvIoA6hj4ufHZ4+soym9M8R3TErBSkb9wfhPZsH5BhADhob4Tkza
         xlkcqyMEYfFfT1dv9vVXcUPCdBe32VajWOg8TKHD+qm+HE5t3gCeNfVEDb2JBnsD4fIR
         1DsL4SpQFjsOlWeMoYzyuvf1Ho4JC+gwYV6ky3BzweCl7j4OqmgcC/HkcETUumbhHm+F
         VhtQ==
X-Forwarded-Encrypted: i=1; AL+hErGrTcPFsZ9hw3yEmTuJUe3gulFc0MFNw43nQaSMF9imqN3/GK2yDRwi8LhHGWDFX1aPi+9njiZvT49kUiEXZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEU4seJiCBiNB+gfMBiTgjNCz9ZajFzk/zduPzpiekm32/uxSjm
	MPRiFWRy0p3sThYdypsmh1Fj+J2V+f3TodFVf4rRx821vWSKuUdYRHeR
X-Gm-Gg: AZFdTZdINu0RcWQbCBxIeJzXaUGV5aApY6qrDAtN33r08DOgqpiOP7MsIZucxWzFwxo
	p2itq+9o/osLvtLbPiwN94dM2RF7GftUNXqCLyWlFxQsx4lRarxODLIydEHd+lvjl14268pgbhe
	GQKCLjacPUT70uvhuMwmqpBx/tDKc6Ayv/axv/weW3WRVlJYZq6Qef2185MYVHJ+9EdjPyosnR8
	yC7JPF/+fTQ7CrHbvYqqrqRHVEt4U3VWnEQXNT82/CPCqceI9S6X54HiGj0Qhw7eQSgCJg5gkMM
	c6/tFhOdy09EEPk+tVQ6FCZfgz6OcEsYLUGWsA5hrXKybYMc6OB5bafYUlqWsG/6HRSurllhVUa
	P7aBYmfPxifiIsYH+xt/vWwWzJQrL3ky37j4weum+x1HBS6xQkFCEjoZeEWLk0nTVcvEm2NfD9F
	IqR74cJo1ga2+MBUf27cVIKFuM5sU5TC0qapssuTu0q93rHrnKQ0200Pwv/IVxWGl9RZBHR4WAO
	944g8/IBdxUJoTlbohaXtZ5u7AF4xTjySp2vDGja/1Kle1+Qbi8xMMHdBRoZ+2/zYhDBQbJnx8x
	/OzpPI0BnCt1b6gCRodHwW9cPwY0idgkXdtg7nzmlmq0CAhUtlInP/QrlTJUz/E4+4Ud7sQ/XR1
	JeI2u8ZI5cKLaZ62qJ+IYBWZtnUavhCx2qIp0wQ==
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr36704175eec.3.1798894689110;
        Sat, 02 Jan 2027 04:58:09 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm84210694eec.7.2027.01.02.04.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:58:08 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Doug Anderson <dianders@chromium.org>,
	linux-i2c@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: rk3x: Keep the interrupt enabled during system sleep
Date: Sat,  2 Jan 2027 18:28:01 +0530
Message-ID: <20270102125753.d41d7510c9c494d1@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_045810_143838_E1CD1C7B 
X-CRM114-Status: GOOD (  19.79  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On resume, genpd powers domains on in the noirq phase, when the interrupt
of this controller is still masked. If the supply of a domain is a
regulator on I2C, the transfer that reads its state times out after one
second, and the domain stays off. 16 RK3588 and RK3582 boards in the tree,
the ROCK 5B for example, have the supply of the NPU domain on I2C and do
not keep it always on.

On a PamirAI Lapis One (RK3576) with the NPU idle, the log shows:

  vdd_npu_s0: is_enabled() failed: -ETIMEDOUT
  rockchip-pm-domain [...]: error -ETIMEDOUT: Failed to enable supply
  rockchip-pm-domain [...]: failed to get chain status 'nputop', target_on=1, val=0

The power domain driver then waits about 40 seconds for each of the three
NPU domains. With next-20261229, 6 seconds of sleep and the resume took 130
to 137 seconds in three cycles of s2idle and three of deep sleep. With this
change each cycle took 10 seconds or less, without an error.

Request the interrupt with IRQF_NO_SUSPEND, as i2c-imx, i2c-omap,
i2c-tegra and others do. Also restore the clock dividers in the noirq
phase, since deep sleep can lose them.

The same flag was turned down in 2016, because a client should not start
transfers that late [1]. Here the caller is genpd, which works in this
phase by design. Jakob Unterwurzacher reported the problem for the RK3588
Tiger in October [2].

Link: https://lore.kernel.org/all/1737869.ycGphUXI8X@phil/ [1]
Link: https://lore.kernel.org/all/20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de/ [2]
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
The test kernel had a few more patches, for the NPU and the USB PHY of the
board. They were the same in both runs.

Jakob, in your RK3588 Tiger series you kept the GPU and NPU supplies always
on, because their regulators cannot be reached in the noirq phase. This is
the I2C half of that. Regulators on SPI need the same in spi-rockchip,
which I cannot test. Could you try this patch on the Tiger without
regulator-always-on for the NPU supply?

The 40 seconds per domain are a bug of their own in the power domain
driver. I sent a fix for that today:
https://lore.kernel.org/all/20270102121714.3e60f76134b803b2@lapis-mainline/

 drivers/i2c/busses/i2c-rk3x.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 6eeab2aa2fb8..d0b9faa70b8d 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -1144,7 +1144,7 @@ static int rk3x_i2c_xfer_polling(struct i2c_adapter *adap,
 	return rk3x_i2c_xfer_common(adap, msgs, num, true);
 }
 
-static __maybe_unused int rk3x_i2c_resume(struct device *dev)
+static int rk3x_i2c_resume(struct device *dev)
 {
 	struct rk3x_i2c *i2c = dev_get_drvdata(dev);
 
@@ -1311,8 +1311,9 @@ static int rk3x_i2c_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	/* See rk3x_i2c_pm_ops */
 	ret = devm_request_irq(&pdev->dev, irq, rk3x_i2c_irq,
-			       0, dev_name(&pdev->dev), i2c);
+			       IRQF_NO_SUSPEND, dev_name(&pdev->dev), i2c);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "cannot request IRQ\n");
 		return ret;
@@ -1393,7 +1394,10 @@ static void rk3x_i2c_remove(struct platform_device *pdev)
 	clk_unprepare(i2c->clk);
 }
 
-static SIMPLE_DEV_PM_OPS(rk3x_i2c_pm_ops, NULL, rk3x_i2c_resume);
+/* The noirq phase can need regulators on this bus, so restore the timing first. */
+static const struct dev_pm_ops rk3x_i2c_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(NULL, rk3x_i2c_resume)
+};
 
 static struct platform_driver rk3x_i2c_driver = {
 	.probe   = rk3x_i2c_probe,
@@ -1401,7 +1405,7 @@ static struct platform_driver rk3x_i2c_driver = {
 	.driver  = {
 		.name  = "rk3x-i2c",
 		.of_match_table = rk3x_i2c_match,
-		.pm = &rk3x_i2c_pm_ops,
+		.pm = pm_sleep_ptr(&rk3x_i2c_pm_ops),
 	},
 };
 
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
