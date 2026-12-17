Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1C2606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 21:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpSapO57;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Aynz+ICO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YgsJ2BXbswM8HT6xi2lJCZJOJttUoBbyxUBV1hCASbc=; b=QpSapO57SedzEtTXvBm+xr6/tH
	VMqtf3Bv9iyC+/6Ch/2lAH5SGSKQWFxSnT8x6PkpL1zoh+NS5gA9Bl/K7byXd/SWXQHpZEcsMlxOB
	11rAHZN1aPFq4uSFYQWpbBJMzHPmg1M7s6yc6fvAn8CX2eqivPjOBBS6FQnA3Nnh+zOPANIi/KVj0
	K9OdCV/YyLlbrGFyoppEopzD9Mk4OrnUci1HYt3VKQ7NdKl6p3fztw8Zz9pchINoZVDqVVLP9Zdzu
	EnikAnn42lblkRn5e4juaj0CFpn0JgWdxlxi34ibrH4izUkYn2hCBQFy5YQET39EnDWL7QPLc+EKp
	OPSJbBgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJSE-00000000UlI-0x7h;
	Thu, 17 Dec 2026 21:56:02 +0000
Received: from smtpdh18-1.aruba.it ([62.149.155.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJS4-00000000Ujp-3deX
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 21:56:00 +0000
Received: from localhost.localdomain ([87.6.138.161])
	by Aruba SMTP with ESMTPSA
	id eJRvxYAUsFYYXeJRvxjmoB; Thu, 17 Dec 2026 22:55:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797544544; bh=mvdoYKtZ5OtjZvru8cnM8xkB8ulyBi5Xb/m74nOJaRg=;
	h=From:To:Subject:Date:MIME-Version;
	b=Aynz+ICOPS8Hxz0RCcQ42CGC0s7h3j9T0239qM3tTVkhLfae3jF3qQTUwZFI/hiWf
	 DA24jEDy7OHku2kM0zxg0fzIMWq/0Dah2B6GifWzmv3nrG0x49w505tIAqCWtGgOyD
	 BRQ89xlnI9vJvF99cdo5En2Bd+b0RKjXBgsjJEWe7JjvCW3MeuIHmYieoiDkU+f57l
	 y4ymx5U3UzSUVDN0OimTHr+ElkFclE/MgP2HQ+QweCvCQLEPzBHWQKimhXbgrjUO+F
	 ONHXOALDpn++KCcdIxGExQBR+QbcGKWOSiiN8G3tcEUQot6Sm7WoxHQjk425DAjHq/
	 LwMeoPdcipbFA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panfrost: keep the GPU clock low while runtime suspended
Date: Thu, 17 Dec 2026 22:55:43 +0100
Message-ID: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJos3KzNi/TQ8FoU8fgx3gerlXbqPxa7NrRPuEOf0a2Up1bvZxKnTJ7LTkrg2Mvu2VbLf5TINcarvZj2yzBVuSLtJfS7C42DIPlyP0g5va9COTig/UYk
 GcwDqOYsfL1eb0JhypcvjwCAcnWqfGvOPmf+a931Jc0CnaRR1DPU8GiRk/RN/MYcSOO4frRjwn0Y9TED496GID94BLpnBNUcUAsOTvr8hvmPQThTSanQ0Zhb
 0j+wo/NFXy05ThVTFTTwqYHym/wsY1m+49e1V6tCCrWJiuFFGgtdtsZVMrQXOCE1TzdPlXcOwz2gyo4CKosTob7wygRzKhI3G8aYj4SbApBsHe9tR9MxllCc
 oTRgwtqu0obOIMfOXUf1Q+BTZLD+oBe8hpCFL7BPWdYu6skr6r2FJKYiqbd5ht2qjCota+fhmeJyZoaM89QTf1c6l6oD05FbPqcoeV+CEk2qi4fOsCx+Fqly
 5ou1+lelKb5GzhHY7NKPzJY+mhUdDuPsS+ajNjAvkDLEF7YYCYDOU1QJIUio8KD635ESCzNUEoOO6iBKrWgteLjerandQxZUxmcGMwg0ugN+1B0IIS3X2Xe0
 7JMGqt4rK0/2yA/Civ+RMWhEOxfJxkVY4xayQCoKK7Zz3z+NSpU2tUE+yaONZdO9D3k=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_135553_375453_55EA2A76 
X-CRM114-Status: GOOD (  18.72  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The power domain of the GPU is switched off and on by the generic power
domain core around the runtime PM callbacks of panfrost, with the GPU
clock at its last rate. On the Rockchip PX30, when devfreq keeps the
clock at the highest operating point (480 MHz, as with the userspace or
performance governors), powering the domain up fails:

  rockchip-pm-domain ff000000.power-management:power-controller: failed to get ack on domain 'gpu', val=0x41244124

and the next GPU register access ends with an SError and a kernel panic.
At 200 MHz the domain powers up fine.

So let's put the clock at the lowest operating point once the GPU is
powered off in runtime suspend, and also when devfreq changes the rate
while the GPU is suspended, then restore the devfreq rate at runtime
resume, when the power domain is on again.

Tested on a Rockchip PX30 EVB (Mali-G31) with glmark2-es2-drm and the
GPU clock pinned at 480 MHz with the userspace governor: without this
patch the board panics at the first runtime resume, with it glmark2
runs repeatedly.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 drivers/gpu/drm/panfrost/panfrost_devfreq.c | 49 +++++++++++++++++++++
 drivers/gpu/drm/panfrost/panfrost_devfreq.h |  2 +
 drivers/gpu/drm/panfrost/panfrost_device.c  |  4 ++
 3 files changed, 55 insertions(+)

diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.c b/drivers/gpu/drm/panfrost/panfrost_devfreq.c
index 0fe81d259274..3de05179deb2 100644
--- a/drivers/gpu/drm/panfrost/panfrost_devfreq.c
+++ b/drivers/gpu/drm/panfrost/panfrost_devfreq.c
@@ -7,6 +7,7 @@
 #include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/drm_print.h>
 
@@ -28,6 +29,46 @@ static void panfrost_devfreq_update_utilization(struct panfrost_devfreq *pfdevfr
 	pfdevfreq->time_last_update = now;
 }
 
+/*
+ * The power domain of the GPU is switched on and off with the GPU clock at
+ * its current rate, and the Rockchip PX30 fails to power the domain up
+ * ("failed to get ack on domain 'gpu'") when that is the highest operating
+ * point, which happens when devfreq keeps the clock there (userspace or
+ * performance governor). So keep the clock at the lowest operating point
+ * while the GPU is runtime suspended.
+ */
+void panfrost_devfreq_set_suspend_rate(struct panfrost_device *pfdev)
+{
+	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
+	unsigned long freq = 0;
+	struct dev_pm_opp *opp;
+
+	if (!pfdevfreq->devfreq || !pfdev->clock)
+		return;
+
+	opp = dev_pm_opp_find_freq_ceil(pfdev->base.dev, &freq);
+	if (IS_ERR(opp))
+		return;
+	dev_pm_opp_put(opp);
+
+	if (clk_get_rate(pfdev->clock) > freq &&
+	    clk_set_rate(pfdev->clock, freq))
+		dev_err(pfdev->base.dev, "Failed to set the suspend clock rate\n");
+}
+
+void panfrost_devfreq_restore_rate(struct panfrost_device *pfdev)
+{
+	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
+
+	if (!pfdevfreq->devfreq || !pfdev->clock ||
+	    !pfdevfreq->current_frequency)
+		return;
+
+	if (clk_get_rate(pfdev->clock) != pfdevfreq->current_frequency &&
+	    clk_set_rate(pfdev->clock, pfdevfreq->current_frequency))
+		dev_err(pfdev->base.dev, "Failed to restore the clock rate\n");
+}
+
 static int panfrost_devfreq_target(struct device *dev, unsigned long *freq,
 				   u32 flags)
 {
@@ -44,6 +85,14 @@ static int panfrost_devfreq_target(struct device *dev, unsigned long *freq,
 	if (!err)
 		pfdev->pfdevfreq.current_frequency = *freq;
 
+	/*
+	 * The rate is restored when the GPU is resumed, after its power domain
+	 * is switched on.
+	 */
+	if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
+		     READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
+		panfrost_devfreq_set_suspend_rate(pfdev);
+
 	return err;
 }
 
diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.h b/drivers/gpu/drm/panfrost/panfrost_devfreq.h
index 48dbe185f206..86df87f19031 100644
--- a/drivers/gpu/drm/panfrost/panfrost_devfreq.h
+++ b/drivers/gpu/drm/panfrost/panfrost_devfreq.h
@@ -38,6 +38,8 @@ void panfrost_devfreq_fini(struct panfrost_device *pfdev);
 
 void panfrost_devfreq_resume(struct panfrost_device *pfdev);
 void panfrost_devfreq_suspend(struct panfrost_device *pfdev);
+void panfrost_devfreq_set_suspend_rate(struct panfrost_device *pfdev);
+void panfrost_devfreq_restore_rate(struct panfrost_device *pfdev);
 
 void panfrost_devfreq_record_busy(struct panfrost_devfreq *devfreq);
 void panfrost_devfreq_record_idle(struct panfrost_devfreq *devfreq);
diff --git a/drivers/gpu/drm/panfrost/panfrost_device.c b/drivers/gpu/drm/panfrost/panfrost_device.c
index 40eda3612f84..16b294fcf95f 100644
--- a/drivers/gpu/drm/panfrost/panfrost_device.c
+++ b/drivers/gpu/drm/panfrost/panfrost_device.c
@@ -528,6 +528,9 @@ static int panfrost_device_runtime_resume(struct device *dev)
 	struct panfrost_device *pfdev = dev_get_drvdata(dev);
 	int ret;
 
+	/* The power domain is on: go back to the devfreq rate */
+	panfrost_devfreq_restore_rate(pfdev);
+
 	if (pfdev->comp->pm_features & BIT(GPU_PM_RT)) {
 		ret = reset_control_deassert(pfdev->rstc);
 		if (ret)
@@ -558,6 +561,7 @@ static int panfrost_device_runtime_suspend(struct device *dev)
 	panfrost_mmu_suspend_irq(pfdev);
 	panfrost_gpu_suspend_irq(pfdev);
 	panfrost_gpu_power_off(pfdev);
+	panfrost_devfreq_set_suspend_rate(pfdev);
 
 	if (pfdev->comp->pm_features & BIT(GPU_PM_RT)) {
 		panfrost_clks_disable(pfdev, true);
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
