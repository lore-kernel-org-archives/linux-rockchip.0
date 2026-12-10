Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFFF606A323
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 01:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wmawmjAf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHkPGtdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f/UrkwA3ADUArKvjJ/zEMSt+FkvMuawk40oilRPwAjM=; b=wmawmjAfUVgCKW+ouMzgqMoAO1
	Gdtpaz8n94Xk4wi8MyzZahuG0RapTQEcmwX2kP5HuifzxsvYA8UPQu962Gn76FBlLzMbuR1vqOKp6
	bXKqxY2U2CC4WANBlEWiMnE3gStzpogtb0ahstUEMrEHNam/XQD8IdDgboljqDjuyzRUDy++ZRMxH
	/ai2WD91QP68how89M1/UpEVtje8mXjkyq4JHb82v+hsNZp/PfFbz61Zm9Sd7zaWEtIOtTYEfj7VP
	2iSpdiQk79Ha/v1mpK0GQOwyzyjFviYOlsvHkWwxrND4yJVRhkk/nQy9Y+exH1rDM8dVT9Ht0BwzD
	eCUM/DuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTAp-0000000DeXj-0q1L;
	Thu, 10 Dec 2026 01:42:19 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTAm-0000000DeXG-1xZj
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 01:42:17 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-33fb4680717so260103eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 17:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796866935; x=1797471735; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUSj+71LuQS8cLnawRJXygvQDwqNzGJnPmigcYzJPbs=;
        b=pHkPGtdG3fcewcJDiXE8kMFMZYJ5ssw+m3f3nJ7jGoiscY6DZ99SBjbsd27cIfr7Ev
         hQQTB4HzQP4cwvlBwohn2xtVzUgUQWmaT4NjZQ55UF/6RNh1OjWRoHKNgUOK2C8GVKlZ
         nlF8rZCvRx+SZrzFIAwiRs0STfIlCAIAjdHOZmemAZWvw+fWli2tUHvFvsqZbiQa26/p
         YvX93PS7yQsPoEFb1RJCA01p7HRd8eKIMNP3l921xuUvJGdoSYYbMojOUR6v72wJOOUQ
         YCtzOMik7zKRTNGMULHJ0NLJR77vS+lOjunP8NUBY3/T4Cwe8fHl0JA57yCZvYY3UEgk
         Dc2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866935; x=1797471735;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUSj+71LuQS8cLnawRJXygvQDwqNzGJnPmigcYzJPbs=;
        b=exdAk40nSt+1pjsxbvsUisSoRMNi7Voei59eCdjBthI/YnVv9nGBb5a+mdP2xNngno
         Xr7JLysnzfdEEcU4/S8eX/pfCS87j3xjnkucv+KPHoQhL5IapyhBqgzASGVQEUpkbfFr
         71B+F85RFFFLDb2C1AcSgvVHM3WZDuttze1qBWBGyWrIWJaR/D1GltdvlQZFtqMx4fgJ
         mdgwdyDbqic4uY98WM41lsn65SNowCLunitUIcipnui1ecTnRbrCHkwSHviCWCnsJB1k
         WkMqf2hOdia3AoDVQufA16IVlfFZg4ywzuYX3QHLPGk8YA2cpzaJV0hOfOjoVI4K7w1g
         cN/Q==
X-Forwarded-Encrypted: i=1; AL+hErFrxxYbVOAVnv3ZIYKUsxuJppkAT/Wn5bHOcf0o8iaFW00+JQuMWCKAv6/z2q4o71QkHuymHCJ1nRiX/rB2Tw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGWt+46LNGkRyfxD4mMl0RahdRSe+gHhyuAQwuakx7mmPJdyqM
	eLDfHeUJ/5OA9zIHG/6Y9Ygg7AZpwhmq2HPLXzLm9i9TS9NMBosW0BPH/9GaeZH0
X-Gm-Gg: AZFdTZez6ocaKzcCO2spKptSGBxstOmG/sMTSOsnMMwShaweB8bB0utC/BRUlGQ2axP
	ZzXkCNKjtJcdn+HBFgK7wYMpIJW+KSaT+wZ1QurRtNuMci+BOwXcoqUyB1Th9hqYCjOUuutv8D1
	nGBIu3KutoOc9NhWPoAkq+GpvGTLGtJXSDtXBXjC5rtws8+z8K8V8SROOvfa2b9h4NO/m8aAZ60
	Tr5CW4jec66wcFM5xVkFyT6dpLJU8YHJfIirhuevuZGkkzqb51wv+n2FqnO6LkC2JDxa+zzK1+N
	bjV9UpfAd+d1Ksnh+8l/0c/k9Tbi/a7pp7AowR8pFQHS4/ImVV+sJm/Wu6PQ/ehgeh3KggMhHVZ
	qRWzyURmapO+ndX6HJ2Svhon1qq2uroSaX1nX97qADWOdM/oIj6OhR03AgT5nTZB3Kf3WpxDyU1
	vMlpaZ/WbLY7HqMc/vfmqeZxPFm8O/uZow7Wu5inkeOBsRKe5FPuSl6nK9FQ0WBBRONWPQ0C3tk
	/vxOyFYV7/FG9F3KEIpD7T9C3oQlsdztUST2SgrC9blNoetthqh96m8E91FCYfIJ21Y5ntWw/KA
	J3NvMfhvv3GRHyt6KGbQMfAg5Y5VjUocWh1vEoaaqZKIPLQkxe0v+htRRdDyM8JtYl3N1cZ1wA4
	=
X-Received: by 2002:a05:7301:d813:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-389bc346eb9mr4540979eec.20.1796866934732;
        Wed, 09 Dec 2026 17:42:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15943566eec.29.2026.12.09.17.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:42:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Eric Anderson <ejona86@gmail.com>,
	mfd@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 01:41:55 +0000
Message-ID: <20261210014155.1436295-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_174216_547558_2C4746B2 
X-CRM114-Status: GOOD (  14.51  )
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

Since commit a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in
atomic phase") rk808_power_off() runs in the final power-off stage, with
interrupts disabled and from an atomic notifier chain. That is right for
the I2C PMICs, as the Rockchip I2C driver does atomic transfers, but the
RK806 is on SPI, and the Rockchip SPI driver always sleeps on its
transfer. Every power-off of an RK3588 board with an RK806 now warns:

  reboot: Power down
  Voluntary context switch within RCU read-side critical section!
  WARNING: kernel/rcu/tree_plugin.h:330 at rcu_note_context_switch+0x39c/0x3e4, CPU#0: shutdown/1
  Call trace:
   rcu_note_context_switch+0x39c/0x3e4 (P)
   __schedule+0x9c/0xddc
   schedule+0x34/0xe0
   schedule_timeout+0x80/0x104
   wait_for_completion_timeout+0x74/0x154
   spi_transfer_one_message+0x3c4/0x640
   __spi_pump_transfer_message+0x1ac/0x480
   __spi_sync+0x2a4/0x428
   spi_write_then_read+0x11c/0x200
   rk806_spi_bus_read+0x54/0x88
   _regmap_raw_read+0xf4/0x174
   _regmap_bus_read+0x44/0x9c
   _regmap_read+0x60/0x108
   _regmap_update_bits+0xfc/0x14c
   regmap_update_bits_base+0x54/0x80
   rk808_power_off+0x64/0xfc
   sys_off_notify+0x40/0x6c
   atomic_notifier_call_chain+0x5c/0x88
   do_kernel_power_off+0x54/0x6c
   machine_power_off+0x18/0x24
   kernel_power_off+0x80/0x90

Keep the I2C PMICs in the final stage, and register an SPI-attached
one in the prepare stage, which may sleep, as it was before that
commit. Sebastian Reichel proposed the same split in 2024 [1].

Seen on a YourLand CodeBook (RK3588, RK806 on SPI).

Link: https://lore.kernel.org/linux-rockchip/20240730180903.81688-1-sebastian.reichel@collabora.com/ [1]
Fixes: a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in atomic phase")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 16 ++++++++++++++--
 drivers/mfd/rk8xx-i2c.c   |  2 +-
 drivers/mfd/rk8xx-spi.c   |  2 +-
 include/linux/mfd/rk808.h |  3 ++-
 4 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed6..97b585354 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -761,8 +761,10 @@ void rk8xx_shutdown(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(rk8xx_shutdown);
 
-int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap)
+int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap,
+		bool is_spi)
 {
+	enum sys_off_mode pwr_off_mode = SYS_OFF_MODE_POWER_OFF;
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
@@ -874,8 +876,18 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 
 	if (device_property_read_bool(dev, "system-power-controller") ||
 	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+		/*
+		 * The power-off stage runs with interrupts disabled. The
+		 * Rockchip I2C driver has atomic transfers for it; the
+		 * Rockchip SPI driver always sleeps, so an SPI-attached PMIC
+		 * (RK806) is turned off from the prepare stage, which may
+		 * sleep. Drop this once the SPI driver can transfer atomically.
+		 */
+		if (is_spi)
+			pwr_off_mode = SYS_OFF_MODE_POWER_OFF_PREPARE;
+
 		ret = devm_register_sys_off_handler(dev,
-				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
+				    pwr_off_mode, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
 		if (ret)
 			return dev_err_probe(dev, ret,
diff --git a/drivers/mfd/rk8xx-i2c.c b/drivers/mfd/rk8xx-i2c.c
index 161b25fbe..f6e137ba3 100644
--- a/drivers/mfd/rk8xx-i2c.c
+++ b/drivers/mfd/rk8xx-i2c.c
@@ -243,7 +243,7 @@ static int rk8xx_i2c_probe(struct i2c_client *client)
 		return dev_err_probe(&client->dev, PTR_ERR(regmap),
 				     "regmap initialization failed\n");
 
-	return rk8xx_probe(&client->dev, data->variant, client->irq, regmap);
+	return rk8xx_probe(&client->dev, data->variant, client->irq, regmap, false);
 }
 
 static void rk8xx_i2c_shutdown(struct i2c_client *client)
diff --git a/drivers/mfd/rk8xx-spi.c b/drivers/mfd/rk8xx-spi.c
index bb85fe605..fba4b0582 100644
--- a/drivers/mfd/rk8xx-spi.c
+++ b/drivers/mfd/rk8xx-spi.c
@@ -94,7 +94,7 @@ static int rk8xx_spi_probe(struct spi_device *spi)
 		return dev_err_probe(&spi->dev, PTR_ERR(regmap),
 				     "Failed to init regmap\n");
 
-	return rk8xx_probe(&spi->dev, RK806_ID, spi->irq, regmap);
+	return rk8xx_probe(&spi->dev, RK806_ID, spi->irq, regmap, true);
 }
 
 static const struct of_device_id rk8xx_spi_of_match[] = {
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c8..1c3ac851c 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1469,7 +1469,8 @@ struct rk808 {
 };
 
 void rk8xx_shutdown(struct device *dev);
-int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap);
+int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap *regmap,
+		bool is_spi);
 int rk8xx_suspend(struct device *dev);
 int rk8xx_resume(struct device *dev);
 
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
