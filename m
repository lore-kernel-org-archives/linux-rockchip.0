Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BFC606A6BA
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y34oWF3p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBui15Mq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=esz/gxfzoFRYEqYR5kFLcPu9Fdrou65j5S5mhAObr2M=; b=Y34oWF3pr7Um4CHUyvprUz0bGZ
	dtaJ6okLKoLiymej+M9qwL+dfFPFoh2VNUPrqLueSEftGAuiIN8UOpS7vS7HjqzGzBJQsyrc3rATs
	o2znPZ3YHmbILQ/0/PlZrgwjiJRa5dXb5FJh/P4WEbCdeI3LRVnjZ+iQ8hG8eFcJUMnOxsS2j75ww
	KncyxHpEX5FsJpNh2u6AvrX3vKJJCpQeFL0q11LJRnY53L+/nU5bZ6O64HZXJxkqdYs2RX7WCAl9T
	3F/kWLRptQWQHKP21u1EyqEQI6w8ValtWyENc0JS6Bx67lXcrjHRliXHnfNpyEMNgpu3Rug0WDS/B
	2tOIgfbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0r-00000007sr7-21lB;
	Mon, 21 Dec 2026 11:57:09 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0o-00000007smP-0Ezx
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:07 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so672125e9.1
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
        b=vBui15Mq4dlvaZuOmUZlKeQlvdYWeFVbHzNZ7+JByRreJieoGth6uT4V+0YIlkLRNl
         sHK9NW3N+UTSrI90qSLGWMVzm7vbiUdlxVVk2vxPLQVoR7LvGKadHmumFt8Mzx+8GGDf
         OvMCUlDu1RKF1ffjXBxJVgNhhMXTf7L1HyOuKcNom/L+8X2Dp+TNsSzekoCXp+Ccs5Ll
         5BA4JlLk52h2BhbnHt/pmzUVsILhamocaA/vnWjVKUyCElvB0i7r5WTFXVCUS9CP7php
         3ok3NgWM6f+LWTRe44P1wJ9WX9kE3b9Yss2DrpA9t9wm61KXrLcr2SIXP+TnGR4eH0T9
         JD0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854224; x=1798459024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
        b=oYL48DpNIMoqpg7FsHGX6VRqX61lV5q1H2YS+VLxzSekw0BXF/mlBLfUgDHtBsQq5v
         3PGZZo5ZINTo+5EAiuRfYdancak5EiDeeRHVcynLFcjtXhTMlRmKz6NRCTOdAH6LUhz3
         Neszsno5HMctKfGc70twe2b4Wz9sAiDwy5t/z5EQLE7CxQgwHoHdEaPJA/HTG7rpuZW1
         kTlMLu6vWT3TxuiSj4RqYXvuhGPtNrHmcXQ6ORXqvBxQFsbxkN+sTHLvNw8GQ1Ay3brZ
         PHVs4XnhpjNI8hJ1G8JZapUh1lgsa4NND9c04MgYG1GxcHfS4u7mpcNISyEap1XMu2Rl
         JzHQ==
X-Forwarded-Encrypted: i=1; AL+hErFCWe4pixfNo8wIrVud258Efb+jpaHKtmuQTnHhVxiSPp4YDG7R2eFSMgFl9NGJq7Hb0QT+9BQ5oXo668q0hQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF+pFxH8y439VPYZrh47fdRyL2xSt8FLnLydldIfgDj2594LPhS
	Mz2CiaCH2P+B/iLJbaf6v5wOheEbVsnZUFRJKqaz9ThfrMNLLgNL4a1F
X-Gm-Gg: AZFdTZeGBdsdNtyLTP+dJad/clj3wFfPJVaBix/Y5aHPYYCG8CqgiJyIz5LWcrQmcyP
	KMRHYbg266FiZhZQQb5bjTTw3Gb6VPmbY+kt4QE/bmFQB1xyga6pdD8KbqWiG+HfcdUZb3SLC10
	dQ7sjWMbxFd30dxGaafrHET4KoH8LilWyRTT1UIzlpGyiYiD+ZI2RIvFf49zxAcb/qY//s13aae
	HdDWt6gaPy1U5a51tlOkHUDEf/fDEoAL7E2A2rmUrX5ocZBBMCg/NeWgRYTaSMdDs9tUowcZ4l3
	wmZyPhrXgillplS1tnbN7TYm+UrqVNSnINpEAjBTxAOWhNcV5Fmk9iCi6Pt/j8Vfx1Vmtf7n9/7
	VremWdlmp0hl1v+BnYlsIwITnMvjsRAI9wajJmsNicLgsbvFczzK/tYfXTGlZ83vrwk7lXm5ana
	DqLl6LLgv2/eFsMR8sisFYD5XLOveFej9bjQxi4v+oUHSa07X+16pj19pV4jgfad8m0qJZWTLKs
	l67onaM5MuyHuEQ45ZYgT/eLmgko7vLzS2EG+3o7RhDHlEVZ71P1MH0U9rdEy7/Onumf3HpuhoD
	bsFnRp5mZcYAKcSkQyNA+kZKPsF3WURsxj4BbqSWxFcfBryYB89uFKYfPVFDtrWb72TTq1Y5M+r
	s3o5HWTAGsPnCm1wjrvPJ
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr48994295e9.6.1797854223895;
        Mon, 21 Dec 2026 03:57:03 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:03 -0800 (PST)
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
Subject: [PATCH v11 00/09] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 12:56:53 +0100
Message-Id: <20261221115702.99742-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035706_144958_134214BB 
X-CRM114-Status: GOOD (  13.88  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v11 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v11 00/05] RK3568 NPU device tree
support", sent to devicetree@ / linux-rockchip), which this series
does not depend on: the driver matches rockchip,rk3568-rknn-core from
its own OF match table and simply does not probe until the DT nodes
land.

Other v9 review items addressed here:

- checkpatch: the whole series was run through scripts/checkpatch.pl
  and scripts/checkpatch.pl --strict; all reported warnings are fixed
  (the "DT binding docs and includes should be a separate patch"
  warning went away with the DT split; a "fall through" comment in
  05/09 was reworded).  The remaining "Unknown commit id" notes on
  Fixes: tags refer to commits not in every tree and are ignorable.
- No functional changes vs v10 except 05/09 and 07/09 (detailed in the
  "Changes since v10" section below).

Changes since v10 (Sidong Yang's review of v9/v10 on ROCK 5B+ / RK3588,
2026-12-21):

- 05/09: rocket_core_detach_vm() leaked a runtime PM reference when the
  core was already active (pm_runtime_get_sync() returns 1 but still takes
  a ref, so the put was skipped; usage count never returned to 0 and cores
  never suspended again).  Now uses pm_runtime_resume_and_get(), which
  returns 0 on success so the reference is always released.
- 07/09: the create_bo error path put the VM and NULLed bo->vm before
  drm_gem_object_put(), whose release path (rocket_gem_bo_free) then
  dereferenced the NULL vm -> oops with reset_lock held, deadlocking all
  later create_bo/BO-free/reset until reboot (reproduced via the 04/09
  -EAGAIN path with a reset pending).  All error labels now funnel to a
  single err path that only calls drm_gem_object_put();
  rocket_gem_bo_free() skips the unmap when the map never happened
  (bo->size is set only after a successful map) and the drm_mm removal when
  the node was never inserted.  Also fixes the rocket_device.c hunk header
  off-by-one (wrapped drmm_kzalloc line) that made the patch "corrupt" for
  git am.

Same base as v10 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact series (v11,
extlinux l26):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (v9 05-12) on an RK3588
(YourLand CodeBook): patch "Keep the IOMMU domain attached across
jobs" (05/09 here) saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 ->
37.6 ms), same correctness, clean open/close; Tested-by on that patch.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   | 68 +++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   | 26 ++++++
 drivers/accel/rocket/rocket_device.c | 29 +++---
 drivers/accel/rocket/rocket_device.h |  5 +-
 drivers/accel/rocket/rocket_drv.c    | 73 +++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |  6 ++
 drivers/accel/rocket/rocket_gem.c    | 88 ++++++++++++++++++++++++--
 drivers/accel/rocket/rocket_job.c    | 80 ++++++++++++++++++++++++----
 drivers/iommu/rockchip-iommu.c       | 34 ++++++++++++
 9 files changed, 393 insertions(+), 50 deletions(-)

-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
