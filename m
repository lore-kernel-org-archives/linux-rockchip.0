Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72A6606A336
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XzsQhs3y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZzGIGdy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LH7m+Wv3IO8zEPEJlrVGMCnN5NGQDHaiA+EXDXQM+Mc=; b=XzsQhs3yC0CwJeCPbwXNit5Fto
	VxuRhynGlL7SeOgLR5hpNIngHYnIZNcSUM6CYfI8XIqtDtLGnE/BAyUCkOeeEQa/s9BSojgHjFYNW
	jp9qVY8bPbT24lyS3Mivr8iZhQHbbYv6jxFfxwnNAwVKSiDPX56YGY0fFE4HyVfnRx5LFadVH4xzE
	HC5q+GCkasKq0KmVERKiRMfj2RuFXKxNFZmw2H2PHMcCSOLkIPi5ErAMpp4C7XvUv3YmoSIGyhsJY
	JE7VSMOsBV9+nA3SWyL0WXYUM8cSeCIbV2YpW9sn4Di0lC9SJKwhDsynf8e3KGoPuWcJyDTTYWdYc
	fis6YRrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4J-0000000Adhf-3eYJ;
	Tue, 22 Dec 2026 12:34:15 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3u-0000000AdIz-2IDP
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:53 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso413732f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942829; x=1798547629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
        b=TZzGIGdyoh4znhn0vEOGJj7yflXbiK8Zn6G8BZQ//fG0yK3jQtNsajzrh6hKME9VLa
         P3N8LKsd7pMQjWH5oc8nPDFg7vkDL/wtswxI//+AvfFnkJ1aiaJzC7g3Rpw9GvsTCobU
         M4qovR7Jd3r6KK1000zusJZrVQQyPmcvZRb4sGSmoozuPp83TAIuOUmJnDVTD6jya1Tp
         2Wm2JZy0W2Id9BM41ihmvkmYB+2wk1jLCgHb1CpByttX5Iqgb0XECcedFVIHxYAV8MuL
         dbEDNrIjymyZ9bU2SOfHlPrjaQ7J+aXEkIbMpEQw4pLj3ErUbnA95ClVjMSpUqLr8TKo
         rxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942829; x=1798547629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
        b=yl5Ow98J/COtPPvEXex38d/7qePWOvgsRec9+A6XhoOXmB7o8IsuNJcmOj6xGiSR0l
         NuLAajwAeWvgKf9CPuUwQFPj/gLO4r/wq3oF6ZvHdGGBSdpecS64qLpU3zhsiLcELasX
         /arTTpROVhSec6hrgDfiwdWyNsWdqA933rkSHSKkyqg/MDNu2SkPvA6hgSNhM9VrLwLK
         HNncZtSRipGF9zYrCAYyFrCNyp4ryGPjPtg3WaWSFuJQVCdTPupLzrB/1SPUU+xNZOs8
         +YiwflL+Tn21hro7j69+k9MATZwM+lpsGISG4Sod/f1yPkqhjEImMNhHmlYziVXWdM3q
         Z7zg==
X-Forwarded-Encrypted: i=1; AL+hErHn5efv+F6kCR6n4Icd23vCJ9Zy7tDgAboO/Jt+PYstgE6ySiVCkB4dvUPxYrHauo238cjdf0ar7mDaV8D12w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGFIS+WHMVlPpE1YDaD/1t87UUS5WeJLSyAeGhitSfYT729xlNW
	9YtSLG1XY/vkjeE0qhSBveh6PCzmLIXoXbQOiDHqYxKTN6W9f+stbrEe93MDGOpr
X-Gm-Gg: AZFdTZeMacy1x4A6+qLxHYr/oKt5s8z9PX4zKyQz7ZEFT2+1z3LD9sjhEfOg9aAfpCl
	vMF2WOhVXCa/Zv0AyOIpSuDyaHJytvaGFD+sMf9ZpX5y84nV2ZaESVnB4Cw1jM+olXBjmSWKlhI
	cUeIGTh0u6JBbP8bwtzIfaYqNypYNkjp4wnlwQPJZ4iHzm/vPNoylKC3Cc4BZlQKCIy82xqHpxt
	eCdmF5ttngROuVUd6TnyScVcIPlFccN/x2HrVmAgWVoEs5FGqQkExjCW7ucdp3nh5GSojn2VflF
	wZRDvfSnnccT/rURRMjNbuYbZzvV/aS7uNXgfisOf+NNPHyTL6NYMGhaAlVUxPG3b6hyRwJihqd
	6BhAqsNYAB9sg4zM6DVJFRUNUzYIz2GknuB0ruQgTUQ0bUkPnAGBx4aC3D0HM6YFJrquzuegEWL
	UV5FUqqL4ufU+IoQI+fzK/pHMYIuOGDt0rlLM441dKrQFWBnZkP1MwJOAU5KG3/azHwYL9v3Byc
	y8jbwBMi34/WaVUlaEUeiABF598mBYTeV1/K7HBPHk4eExutiXCJagVKTNXeyZI9ykYNY7mr3h2
	HyFvJcyq5oSyk55hWbZBQ5vovqklD/EzXEZ++xyn/m/0MpowNqBIQiJnKi9BIFIAjTg9Ujb8cKk
	59lqaHqNRmZGWH85oN1mO
X-Received: by 2002:a05:6000:2489:b0:4ef:f291:26b4 with SMTP id ffacd0b85a97d-4effe8b8e48mr3605151f8f.38.1797942828867;
        Tue, 22 Dec 2026 04:33:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 06/09] accel: rocket: Count the RK3568 command stream in single entries
Date: Tue, 22 Dec 2026 13:33:38 +0100
Message-Id: <20261222123341.89205-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043350_642274_C8F4DA1D 
X-CRM114-Status: GOOD (  12.37  )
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

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 1c569ed86..02aafe3c4 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -293,6 +293,7 @@ static const struct rocket_soc_data rk3568_soc_data = {
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
