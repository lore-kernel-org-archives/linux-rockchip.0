Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76EA606A33A
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 20:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqUBJn+j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xc26ppBR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:CC:To:Subject:Date:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XM1/tivAoEOBE+6nFFe7WcaoGZ8E7Epm2ypP22B2bGs=; b=TqUBJn+jTcs9rJ1TPOL37PfS7t
	AGxcUtekr21pTAvu0+pX7jwHWOcFPDLDUBZJziXdUamyAPxje9VShHqMDq9RF1NSj7QKWQ1sXUOd9
	yIMr/BNpdAsMEgjYLQ/R9V1uIy0GqDZLSVYFswfkRDbomAqjuvJbR/IX5xZbWUq3V1lhF0gUX5ozC
	tY7u+xjB5JDTCRcguuqcOBWsWXSWWRThAozihhiCdNKglQNxg3nIB5p6Y2YedJl+jwHCTBBCDtANo
	POuQNObTo3Nez+xcUoAgBhL7f0QYBOczjplIqAGTVlhg3t5GYgrkb7gvWVTP92en5cbBgQT3511nx
	j0vw9zCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCEM-00000008nJO-2pnA;
	Mon, 14 Dec 2026 20:01:06 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCEJ-00000008nHt-3xkp
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 20:01:05 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso2481772e87.1
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 12:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278462; x=1797883262; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HgcbXBkGT59+sondB7c22nCucRhlXTqgP1BXz6STx0=;
        b=xc26ppBR/3hOInUJmzveZQe+ujBMhlbe1sS50Nb20atEbSYLwL4IFoRxF+PRhp2jL9
         GJ3vWC8ST+hp2kGp2QZnBXT/L3CNBblPL/8B29CbF5+iHYICDtaDWhuGa6b9SANs27kW
         3KmTnRAX90GnsN10UEWhOHdYgn8uzdma8DToYlWII8EtybCNkdRpfuAmFQSsguTlhnnK
         Aa8WQXwFzJ93rr9zxvdnLRRNp7g91PfRFTEhPWg1o8508AIh5Vvh/tWhTPyLXZY6AvGw
         8KMKRKB1Afv4b09VE7Bq8I0uVU5peiAzh85eLmOATZwD6k4KMwFWoYZBx9iNWoR+oh0d
         AIiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278462; x=1797883262;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6HgcbXBkGT59+sondB7c22nCucRhlXTqgP1BXz6STx0=;
        b=k7I/msDbmae2wpKNTEcwlgUG6bI6AQB930n1dNZCymcIXg+OGce8LcfLINhHa4dV5j
         fn2Xm1agOrqGM6plSuZ1HZOR/V6fgqlLgUHIBoZknSz40bC0adwB/3H32tT155VylJkp
         4dmiDrOMr4v7zNwjn/W4k1kGuShmn9BIW+0hsXWxk9I4JQNGWSFZgaZfQWd8uR6v15Wp
         VqicamQHv8pdqvUCzoSwBv2ebMpHDz/4rNf0AOnW8Uy/KtP3rxCWVorEgg7YelT3qE0y
         1PslF76bs3Sr2vyLW8L11YYplnoTJ+w5YOXq13rMJ+QXbMr5r84u1yoonRs3wZ86UGUC
         4HuQ==
X-Forwarded-Encrypted: i=1; AL+hErHl/+HpKxufuT/dBG1fwHsabfOv4l2Ov6ANiE51//CHpWPhV577cBAcICZjaHPkOMyqYuo/I5VOHlvDGnFkLg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHbl0FYTPN+imUKTb9jfAd9fFrvN5XrMkoDAOc9GqfvBOiqGQVJ
	dtIqO/YcNZCN3rUgEtfylcAwCrxaziT30WUDOYTeOWAs1ehnYf34NxbdNelwmry6OE0=
X-Gm-Gg: AZFdTZcu3XA3ASrskGFvAify2+yW2p2ER2eBE3pmkcmsqIzuTEZjP///IUx7jQl1qkb
	L73Z/4OlcdiFxdPZtEypluwI4FPZq7RzU1cIZQ4b0UEUlCqAttoBBe7KqH5lCvoq/KEIFtiYeMt
	uovkecI6YbKsqeTZ6r82JJIxdhbKlIly2xz11vaCKDr4eQCBYwCpB8E5Jg1EpvFyjJ0DyB3ZYyi
	19zyieAvlMflnoNxC5lWNYJSsOecqixUIhjnWAFzDV1BK2hunZ0ppJ1+6RxsDTbUPMmf0iaYd4f
	tT0YtH7wFnssGDnO5ap9luux4rOF4KKbUvCtanmX/jV7Y+kk6EtJ8/sp47ufLt8yw8ta1LNMIum
	LDAiQQeaRReK9ID5MhzFoWzdCXw650+OKNDQgNl5HwFzIH4+3o8u/jCGGhvBZqUINSJG7gSimBT
	Z3kTZxaWeT+wRXlcMSf0PduLuR8yyaP7+/QJSKt6dl3iuriHcsyoPZyCKQrnD+xfvgiLG2IbSSw
	pmKzWpBn+G0s7LpjXVAUJzlrhJ0ZeHjoUuh6P8ueB8G2rKfpfG1Fh3V15ypyFX8DiA2Yh4I/zLN
	h78RZ2kNhMWL9JX/LQIh1GGfH2/z/Z1+Y2Ev+w==
X-Received: by 2002:a05:6512:108b:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c5189509aemr1778791e87.40.1797278461398;
        Mon, 14 Dec 2026 12:01:01 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b012e79sm1565244e87.84.2026.12.14.12.00.59
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:01:00 -0800 (PST)
Message-ID: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>
From: Nikolay Vostrikov <anergo@gmail.com>
Date: Mon, 14 Dec 2026 23:59:52 +0800
Subject: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
To: Ulf Hansson <ulfh@kernel.org>
CC: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120104_032645_C038F710 
X-CRM114-Status: GOOD (  26.73  )
X-Spam-Score: 0.5 (/)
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the NanoPi NEO3 Plus, the kernel can take a synchronous external
abort while genpd tries to idle the VO bus during boot. The fault
occurs in the MMIO read while polling for the idle acknowledgment.
This prevents the board from reaching userspace.

VO on RK3528 is an idle-only domain. Keep it active with
GENPD_FLAG_ALWAYS_ON and leave the other domains unchanged.

If firmware left the bus idle, bring it up before registering the
domain. Do this before setting up the QoS buffers so that the first
power-on cannot restore register values that were never saved.
Check the return value of pm_genpd_init() before publishing the
domain, as genpd rejects an always-on domain that is still off.

Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
Hi Ulf, Heiko and Jonas,

I can reproduce an early boot failure on a NanoPi NEO3 Plus
(RK3528A, PCB 2601) with both v7.4-rc7 and OpenWrt on Linux 6.18.67.
With VO kept active, the board reached userspace on every attempt.

Is there a VO consumer that needs to hold a reference across probe
deferral? Would it make sense to try clearing GENPD_FLAG_NO_STAY_ON
for VO first? This workaround keeps VO active on all RK3528 boards
even with no users. I have only tested this board and have not measured
the power cost. The cause of the abort is still unclear.

I booted from microSD with U-Boot 2026.10. Within each pair I used
the same DTB and kernel command line. A keeps VO active. B uses the
kernel's normal VO policy. Each successful series includes one warm
reboot with a USB SSD attached. The counts are boots to userspace.

  Kernel                    A (VO kept active)    B (unchanged VO)
  v7.4-rc7                         5/5                  0/3
  OpenWrt, Linux 6.18.67           4/4                  0/3

For v7.4-rc7 I used the same arm64 config and BusyBox rootfs for
both kernels. B was built from unmodified v7.4-rc7. A had only the
VO change. The board DTS came from the Rockchip v7.5-armsoc/dts64
branch with a separate change titled "arm64: dts: rockchip: Fix USB
Type-A wiring on NanoPi NEO3 Plus". Both pairs used DWC3 in host
mode with phy-supply on usb2phy_otg.

All three v7.4-rc7 failures occurred about 149 ms into boot. Here
are selected lines from the first failure, with timestamps omitted.

  Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
  SError Interrupt on CPU2, code 0x00000000bf000000 -- SError
  Workqueue: events_unbound deferred_probe_work_func
  pc : __srcu_read_unlock+0x8/0x44
  lr : reset_control_assert+0x80/0x1f8
  Kernel panic - not syncing: Asynchronous SError Interrupt

The PC and LR above are from the subsequent asynchronous SError.
The log has no call trace for the initial abort on v7.4-rc7.

On 6.18.67 the second failed boot captured the synchronous abort
in the genpd power-off worker. Selected lines from that boot follow.

  Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
  Workqueue: pm genpd_power_off_work_fn
  pc : regmap_mmio_read32le+0x8/0x20
  Call trace:
   regmap_mmio_read32le+0x8/0x20 (P)
   _regmap_bus_reg_read+0x6c/0xb0
   _regmap_read+0x60/0xe0
   regmap_read+0x4c/0x80
   rockchip_pmu_set_idle_request+0x84/0x170
   rockchip_pd_power+0x134/0x59c
   rockchip_pd_power_off+0x1c/0x80
   genpd_power_off.part.0+0x1d8/0x2e0
   genpd_power_off+0x48/0x60
   genpd_power_off_work_fn+0x34/0x60

On v7.4-rc7 with the change, genpd reported VO on after boot and
again after 30 seconds in all five runs. I tested USB hotplug at
480 and 5000 Mbit/s and read 64 MiB from the SSD before and after
the warm reboot. On OpenWrt I also tested boot and sysupgrade with
both ext4 and SquashFS images.

This RFC is based on linux-pm/next at c27fbf5a02c3. I built the
driver for arm64 with W=1 on that tree and on v7.4-rc7. The driver
edits are identical apart from patch context. I have not booted
linux-pm/next on the board.

I used OpenAI Codex to help analyze the UART traces, draft this
workaround and commit message, and compare the A/B results.

A similar issue was reported on the NanoPi Zero2 [1].

[1] https://lkml.iu.edu/hypermail/linux/kernel/2604.0/07434.html

Thanks,
Nikolay

 drivers/pmdomain/rockchip/pm-domains.c | 38 ++++++++++++++++++++------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index e56651de84a3..3d19f3b5650d 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -837,6 +837,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	const struct rockchip_domain_info *pd_info;
 	struct rockchip_pm_domain *pd;
 	struct device_node *qos_node;
+	bool is_off;
 	int i, j;
 	u32 id;
 	int error;
@@ -895,6 +896,28 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 		goto err_put_clocks;
 	}
 
+	if (pd->info->name)
+		pd->genpd.name = pd->info->name;
+	else
+		pd->genpd.name = kbasename(node->full_name);
+
+	pd->genpd.flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_NO_STAY_ON;
+	if (id == RK3528_PD_VO &&
+	    of_device_is_compatible(pmu->dev->of_node, "rockchip,rk3528-power-controller")) {
+		/*
+		 * Idling the VO bus during boot can cause an external abort.
+		 * Wake it before registering it as always on and before
+		 * allocating QoS buffers that have never been saved.
+		 */
+		if (!rockchip_pmu_domain_is_on(pd)) {
+			error = rockchip_pd_power(pd, true);
+			if (error)
+				goto err_unprepare_clocks;
+		}
+
+		pd->genpd.flags |= GENPD_FLAG_ALWAYS_ON;
+	}
+
 	pd->num_qos = of_count_phandle_with_args(node, "pm_qos",
 						 NULL);
 
@@ -935,11 +958,6 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 		}
 	}
 
-	if (pd->info->name)
-		pd->genpd.name = pd->info->name;
-	else
-		pd->genpd.name = kbasename(node->full_name);
-
 	/*
 	 * power domain's needing a regulator should default to off, since
 	 * the regulator state is unknown at probe time. Also the regulator
@@ -960,12 +978,14 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	pd->genpd.power_on = rockchip_pd_power_on;
 	pd->genpd.attach_dev = rockchip_pd_attach_dev;
 	pd->genpd.detach_dev = rockchip_pd_detach_dev;
-	pd->genpd.flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_NO_STAY_ON;
 	if (pd_info->active_wakeup)
 		pd->genpd.flags |= GENPD_FLAG_ACTIVE_WAKEUP;
-	pm_genpd_init(&pd->genpd, NULL,
-		      pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
-		      (pd->info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd)));
+
+	is_off = pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
+		 (pd->info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd));
+	error = pm_genpd_init(&pd->genpd, NULL, is_off);
+	if (error)
+		goto err_unprepare_clocks;
 
 	pmu->genpd_data.domains[id] = &pd->genpd;
 	return 0;

base-commit: c27fbf5a02c3b0fb7834cc0561a9764e283b67e9


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
