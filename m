Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E8D606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 12:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npHgu4Dv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLlE1MBu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XQXtAENerNLiiqraz0Tvz9YTB9ihENQQ5LOo0tM3Bow=; b=npHgu4Dv9MzKte51D74/Ux5w97
	LEd5pIcpfLQKmC6TGtIuc4V8Rbnv2tdUFrAPBVY2SqIklKIp0xxtRXPPuyylhjVd2UwOYQJwry4hD
	4pvCw/n86FxYmtNw2vxXqgBaZKRSgMODmnQwlG5gRACGI6JrxrEjpd3PGekwmorzAVaf7onNoiJob
	sKaAwcA5moRgK2qODAbVZSPaJiBpeLRRKaI+rJObqEKBjG2TYABq1+y3lMRrFGSP9Wsgm5+Eja2L0
	BG9RpfdQK0ieB/cRnbi+OqJJasKKBqekqTGdxVA27CL0Pu+VghfneE6m4Sj/waH31+n5UaHbuljyN
	kAojilBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjy39-00000002VC0-47Pm;
	Sat, 02 Jan 2027 12:17:31 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjy37-00000002VBd-1j7h
	for linux-rockchip@lists.infradead.org;
	Sat, 02 Jan 2027 12:17:30 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-33fb4680717so754991eec.1
        for <linux-rockchip@lists.infradead.org>; Sat, 02 Jan 2027 04:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892248; x=1799497048; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
        b=gLlE1MBuYj1C4WvUIeNMGbafqBHayc4ThvBkph0lRi8U2fJ2thPQzKdKt3joZHVU72
         kPklfKQ2ouXWOu0DsC9QA7l+z8ictErhsInwRZfHsTX33bxgzydvTk8tXKxDU/DjXRcI
         lAIkTTysOuAKfnoE32a1N5Rk2TPD3owAYsN1i+VfewFSP4+ragwZOLa1KewW0wqzu6E/
         tYN0VbqfoPnTo4+md0cQo10/nRSFSdwe1slf6nx6ptL26yNgy1idsi2IUuixpC4itrla
         W9EqRWW33IZUiAU8ngmZJeAdOG9U9X9A3ekCrLjuQ8dL8yDCfHv22+0xlxAKJxu65lsG
         Po5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892248; x=1799497048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
        b=ZbT8+rhhTuk5YSFslPsC0lhVkLJV0Vk6ElxKm3/7J96t9rRMwfskmQ9s5t3qPPBXM4
         +mUlSNQpMD9955BXMsBrFRxRG64FCKXU48UVkDcTAITS05WUatnTmmZVLnxO/Hu6Bzn8
         lC8LRYphp/ePn/15DdWPtUnjznfPfHKrHx/+YLXqyMpKcJaq9c6S0uO2AaCpWfnOVO/K
         ut3isikZjExoGTFhDAXUaLLeJl3BqIiQ6tSFmW9+ZPBYGOMYipHIv2Ux1M7tUzoxE6VG
         /XBrJAcsAQTpaZvtEXAHgFYPo91Lid+pdv2vwonvz07wCv2t1TGsPS29pYXaVROMzqyq
         RmZA==
X-Forwarded-Encrypted: i=1; AL+hErGFIfCdCMEtnsI+JOhjs3dudccK7sdFW1TVJyTJ7Krt465998MXMRjrbGJcfRLsdY3RWEtUjHUYN9zMgIOcwQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGWIrpPrFiaQ00EjNk0XLYcRC6Bh9AM3BAGYs5YDHxL4FGOkxRO
	bBIDKPWlD7HwxRSWXn6r6+c5lTtIxJsbz6AzHwoYyc3VCtfpxxvbvcyU
X-Gm-Gg: AZFdTZfj8e94Z16XYZAKRNsjvHOBZFAh+0dp4QVS3yTRzMMalvpu9+zzSVyrWjDNZDt
	yz+sQmsuQvcoCpvSep8L5KUdqqLOZmwyFQe3ylKgRUJxstysMSLnNjEQW0mNx8yL6HLfHbSGxBf
	M3jY4ub675bcRgVyY2wqK1xaJnBu/0UXZs2ifnYIIMkVt83NObrrdyq5IhscKO4xRuS8uizvVYq
	5Ezfdi9iY5ijmonsnU9mHcDc9Q3v/B9eOAJ7886sWk60JC3HlTtyCF9CTqkTwOTa6xSVOaVMsen
	5vdH03akL3zYXSE3pmznHLPtKnI2YXzst3E+AhnyIuzOV6biL1SBJikXjUKUO782HLv02b/NR4N
	oTDZxonSJzG5FAWc0Ay4HSwWXLD5+xvnEPW3yxjvdDt+hCc1h9yk5xnGYNo+MRAe2nnvQtDX3g8
	8LC+357JeRr+LO6bN9HfnBjDnyT4wv8bHRW9Gss14hD41qtBF4JPKEIH1qFt3XnoCc3VISoAlWe
	pMgpc4in8n86kRq3D+Q18vfXpMY4T8d9s0QZJiOaAgcc/NYOCsGBs7A1BA21/p/D0fTA2KkiV1N
	mdZVr+luTk6bf3r20pWxvBnykIXhIJguA2zD1zdLYPwSpjn2dj/1qJwZ7vGEEovItuo6vGlr8WZ
	3BANSI1Y+zs8qxvzOHiTFBg3fUNVFTLheSHLSnQ==
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr53482680eec.14.1798892248244;
        Sat, 02 Jan 2027 04:17:28 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm79944766eec.13.2027.01.02.04.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:17:27 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pmdomain: rockchip: Wait for 1 us between polls of a power domain
Date: Sat,  2 Jan 2027 17:47:22 +0530
Message-ID: <20270102121714.3e60f76134b803b2@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_041729_581175_58FF4EB5 
X-CRM114-Status: GOOD (  15.77  )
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

The driver polls the status of a power domain with
readx_poll_timeout_atomic() and passes a timeout of 10 ms and a delay of 0.
Since commit 7349a69cf312 ("iopoll: Do not use timekeeping in
read_poll_timeout_atomic()"), that macro adds up the delays instead of
reading the clock, and counts a round without a delay as 1 ns. The 10 ms
have become 10 million register reads.

On an RK3576 a round takes about 4 us, so it takes 40 seconds until the
driver reports that a domain did not turn on. I saw this on a PamirAI Lapis
One, when the supply of the NPU domain could not be enabled during resume:

  [  766.231389] rockchip-pm-domain [...]: error -ETIMEDOUT: Failed to enable supply
  [  805.865214] rockchip-pm-domain [...]: failed to get chain status 'nputop', target_on=1, val=0
  [  845.583515] rockchip-pm-domain [...]: failed to get chain status 'npu0', target_on=1, val=0
  [  885.303478] rockchip-pm-domain [...]: failed to get chain status 'npu1', target_on=1, val=0

Pass a delay of 1 us, which limits the wait to 10000 rounds. The driver now
reports the error after about 26 ms per domain, and suspend and resume take
5 seconds together instead of 124 to 131, without the time asleep.

Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested with next-20261229 and a few patches that the board needs, in three
cycles of s2idle and three of deep sleep without this patch and with it.

The supply could not be enabled because i2c-rk3x does not work in the noirq
phase. I have a separate fix for that.

 drivers/pmdomain/rockchip/pm-domains.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 44ad85baba05..5c601cf9d150 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -441,7 +441,7 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 	target_ack = idle ? pd_info->ack_mask : 0;
 	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pmu, val,
 					(val & pd_info->ack_mask) == target_ack,
-					0, 10000);
+					1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get ack on domain '%s', val=0x%x\n",
@@ -450,7 +450,7 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 	}
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_idle, pd,
-					is_idle, is_idle == idle, 0, 10000);
+					is_idle, is_idle == idle, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to set idle on domain '%s', val=%d\n",
@@ -563,7 +563,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	int ret = 0;
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_chain_on, pd, is_on,
-					is_on == true, 0, 10000);
+					is_on == true, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get chain status '%s', target_on=1, val=%d\n",
@@ -578,7 +578,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	wmb();
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_mem_on, pd, is_on,
-					is_on == false, 0, 10000);
+					is_on == false, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get mem status '%s', target_on=0, val=%d\n",
@@ -591,7 +591,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	wmb();
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_mem_on, pd, is_on,
-					is_on == true, 0, 10000);
+					is_on == true, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get mem status '%s', target_on=1, val=%d\n",
@@ -636,7 +636,7 @@ static int rockchip_do_pmu_set_power_domain(struct rockchip_pm_domain *pd,
 
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_on, pd, is_on,
-					is_on == on, 0, 10000);
+					is_on == on, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev, "failed to set domain '%s' %s, val=%d\n",
 			genpd->name, on ? "on" : "off", is_on);
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
