Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459AB606A690
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 07:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a4xw+jxK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPe2weJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2I0NS0zoLo0fuQbMvTLLSY/MuqQXAUMd8Yy4z2tfQt0=; b=a4xw+jxKA1gZX2L2Q0ksO3DeOc
	HYJW9TCUsn86zd/FYdBi5E+vfIWM6wmADNNd48Lo0wuOf6MEoVsauzNJxeuLqX4gCNjrE/9hvKBwB
	mYHLk/ShBWoBQ7R7FemuaYUtfveBSxUVSJnYkWuZZafqvqg3K9Klcd8l0MBCFpENRcPNK4SfaHgUC
	2icUuBCnpxEEVnGV/1sVzrSxW9gFpmHiBkrFfYfm5kDpAHGPRIY3uJQ73kkDx9AkJwdoZyVgeWRol
	XzbxlFwk9ijd1+O2WaJ9NA0p6w3DD/2uXqKqCQ0K62mCZOsZ5hqWIa5i0wWu21YeQ9bzmf5uqOOj6
	OZ647/Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCm-00000003V89-21cB;
	Tue, 29 Dec 2026 07:01:08 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCi-00000003V6Z-20VC
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 07:01:05 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2293081eec.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 23:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527664; x=1799132464; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=bPe2weJPHdmm/y8FwczYzLBtyqUcfxiimbC796ULDCfDuVChhfg5y0faY+w0ePqGOW
         Wt53RWkjErIzgA1MWf//1uymFUu7Aj2w8a/ffXcEAAiN5eHTLpH8AqliXvmlFKqb7j6m
         Gg4vt7LUWZIZA0WSJK8HoLF/4TND9zyi1g6NQ8PqBlamNcWNbLcs3+91ZrpyI6iu8M9V
         gbhvW4Bi1ZFq4QH7eeOjt1ZzLCT9PYYRO1it2D9LvfOjLyGDLQjnv6CmIuDfLvC13nn1
         dYZS7LN/5fMoV+oItNWDJgaL7U9Dl1hMUyoyQE8govIb+E4YX1BqvY+eeQwk2Pykksfw
         KZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527664; x=1799132464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=GoMML4CUHwAAPAAEMgT8p58PKczQc9Dwa4ojl41fw5Z85Ia9qkSYnszdkUr/2/SIj8
         WwsZfoiOegdPzDrp2j3yON8OttQHtXSQxvTXAnx9XzD3fmy6t7oz/FaxYUYiIzVGum3J
         NO4/Nfpy5V9/rLNSb6KMRXmjXfourKsN5+VI3uLhpq/u3pRr0w8U3tpv+LaMxvStJE34
         M6GceZqSqa1BdfPJhbAAsg2i1khrYTplKDOAyl6Z5gXDBMF/xuKMWFM3kXfhyCpcPNRA
         k19wxN0vjJjDrOKOJPHZvckcFa+s01SXauk0CjcvYHxKXwTz9KaV0D268nfKPuHFQJew
         RGxg==
X-Forwarded-Encrypted: i=1; AL+hErH2C4nzlaM3z44vazYPHGmM5DydUcqCfYu6pjp9hmAE9BUlsp6syVWVI8NPlJ1ucOFmMoKuydhtDHEehsxzqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF47v4jqS6fpLVRciYvA+nlZkkIlfhEOZMItVrLitdFCmmacjMA
	fiL6+mUndqRn/9BjnXe6dRjVXQ8DbFY270rf+8nICQtLu3JJuRWO5aKJ
X-Gm-Gg: AZFdTZf/vGiQIM43CnnWDKsgDsbY7j9dfiDje6IWQScDJJHljisTCFRM6AE+sQ/6+b6
	5xSh6gVp7yotmPpLQp5ltfVO6joYUChDRSeZQ2wl3IPnfQKawwkhh7ZOy8qXe7/kI2vza6WvV3M
	do+AZiICIpc4yNECqufCBqS/63ORCUrBRuw/CTsH0Cxj2cmsgWjfSYslDCc048NhStelDhESsP3
	QqOhdwEPCnYELmwVNeP2vXBAW0TJF7OB797nJOQFI9X9d//WgL5N/N2QXjKo3gZY0mh8vUSOTKY
	+riWp0eusSUXvcWpr5ZMTRd7OvCZZIbNLCt+M7FdSCnOLGvwiuWFPi1W+lXcdWbi/pf75vaWOh3
	aAX/41kegIPF88RYqLaLUeZR0ovgs0CsLTPkXfh9ABHbL63aXAqyKeCwMePrUdCKPw48dyJVyP0
	nFoOaCsf4B2FG7Y3BXVt0WifBSBXMGkuE8kcUrFmyjCSz6qdaOBncwQmk3NSyVDAU5h+V/VX0ub
	EvvaInTtIvHzSwwasXQSLMXa+9we/RjyxValSZ7QcHCWhNn/vjmhojXlYPrRKlgFS7O7xjfoUsd
	/9X1pKNQQo3Ik3NCyM4CyTv+rqQBvErjF3ukFvWFkuPZZfpqm2Dks+fKO3i7x9ja05I=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr24797180eec.7.1798527663304;
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Tue, 29 Dec 2026 15:00:24 +0800
Message-ID: <20261229070025.647-3-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_230104_533436_1FC77B84 
X-CRM114-Status: GOOD (  18.37  )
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

Some boards require the SoC's power hold GPIOs to be released before
the PMIC shutdown write. Request the GPIOs before adding MFD children
so a deferred GPIO provider does not require tearing them down again.

The final power-off callback runs with interrupts disabled. Release
the GPIOs in order and wait for the optional settling interval in a
blocking power-off prepare handler. Register it only when GPIOs are
present. Leave the PMIC write in the final power-off callback.

OpenAI Codex assisted with the driver changes and commit message.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 46 +++++++++++++++++++++++++++++++++++++--
 include/linux/mfd/rk808.h |  4 ++++
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed..7d887b68 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -11,6 +11,8 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/mfd/rk808.h>
 #include <linux/mfd/core.h>
@@ -667,6 +669,21 @@ static const struct regmap_irq_chip rk818_irq_chip = {
 	.init_ack_masked = true,
 };
 
+static int rk808_power_off_prepare(struct sys_off_data *data)
+{
+	struct rk808 *rk808 = data->cb_data;
+	unsigned int i;
+
+	/* Release the power hold lines before the PMIC shutdown write. */
+	for (i = 0; i < rk808->power_hold_gpios->ndescs; i++)
+		gpiod_set_value_cansleep(rk808->power_hold_gpios->desc[i], 0);
+
+	if (rk808->power_hold_delay_ms)
+		msleep(rk808->power_hold_delay_ms);
+
+	return NOTIFY_DONE;
+}
+
 static int rk808_power_off(struct sys_off_data *data)
 {
 	struct rk808 *rk808 = data->cb_data;
@@ -766,6 +783,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
+	bool system_power_controller;
 	int dual_support = 0;
 	int nr_pre_init_regs;
 	u32 rst_fun = 0;
@@ -851,6 +869,22 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (!irq)
 		return dev_err_probe(dev, -EINVAL, "No interrupt support, no core IRQ\n");
 
+	system_power_controller =
+		device_property_read_bool(dev, "system-power-controller") ||
+		device_property_read_bool(dev, "rockchip,system-power-controller");
+
+	/* Request the optional GPIOs before registering the MFD children. */
+	if (system_power_controller) {
+		rk808->power_hold_gpios = devm_gpiod_get_array_optional(dev, "power-hold",
+								      GPIOD_OUT_HIGH);
+		if (IS_ERR(rk808->power_hold_gpios))
+			return dev_err_probe(dev, PTR_ERR(rk808->power_hold_gpios),
+					     "Failed to get power hold GPIOs\n");
+
+		device_property_read_u32(dev, "power-hold-delay-ms",
+					 &rk808->power_hold_delay_ms);
+	}
+
 	ret = devm_regmap_add_irq_chip(dev, rk808->regmap, irq,
 				       IRQF_ONESHOT | dual_support, -1,
 				       rk808->regmap_irq_chip, &rk808->irq_data);
@@ -872,8 +906,16 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add MFD devices\n");
 
-	if (device_property_read_bool(dev, "system-power-controller") ||
-	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+	if (system_power_controller) {
+		if (rk808->power_hold_gpios) {
+			ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
+							    SYS_OFF_PRIO_HIGH,
+							    rk808_power_off_prepare, rk808);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "failed to register poweroff prepare handler\n");
+		}
+
 		ret = devm_register_sys_off_handler(dev,
 				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c..eda111e4 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1459,6 +1459,8 @@ enum {
 	RK818_ID = 0x8180,
 };
 
+struct gpio_descs;
+
 struct rk808 {
 	struct device			*dev;
 	struct regmap_irq_chip_data	*irq_data;
@@ -1466,6 +1468,8 @@ struct rk808 {
 	long				variant;
 	const struct regmap_config	*regmap_cfg;
 	const struct regmap_irq_chip	*regmap_irq_chip;
+	struct gpio_descs		*power_hold_gpios;
+	u32				power_hold_delay_ms;
 };
 
 void rk8xx_shutdown(struct device *dev);

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
