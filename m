Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81EB606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SDSmSrbz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRPDTVF0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2ypp+z6NYGk9dfY7lpPca7LyHe2rF/XCr9nisZgqOF0=; b=SDSmSrbza7Az8dFLOkEBp0Oqjj
	HgfZQ4OBFe04uuF1kEXDeMN9MLTGKh0rIRabZi7ErLLdV3792rC7jIF8RM2zXwWylCh4kfodwZex1
	g6i39I24A7ONbOV0lYdpozkdIUucZXSt9Nf5+EPvjlwB/lsUtU2pLDs5/SUjw3GR5KSpO8zQTVoXT
	/lky5WkxYQv9ruiLYB0GMazesLrRPxC2SnuF4j2Xtfdxev5786f+d9Jn4i7YNPvUyJDHAqmms12zD
	Pye7qLwOFduZP39JiSlvfSiRaOQhOT4entkBP2LqdiSXuPC3SQJl9yUT3w66YWq4+VIqeekj15SMQ
	i0z5r3zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUv-00000007Yph-3N0B;
	Mon, 21 Dec 2026 09:16:01 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUc-00000007Yca-0Bit
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:55 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso126365f8f.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844540; x=1798449340; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
        b=aRPDTVF0SBaqIIAYE+Ih9+Bsiy/ZXYYbjwBXsMEXxZgL5UdszxKeh5AYn3cAOane6V
         8JMMoaKJ23uF581d5zLLyTF6H7JlS7T6vjv8ll0cctef5YONiqFSP9VuIMiNYUa3mcdx
         cNCwi08eqX51117aC2y73qZK+kER7ubb7EIBbynH58OOJ/WiPNwLsFq0zA/8o+H1V3TQ
         iH03CcmHh3wbR55pD6+67sGi/nXMjQ4jl3m/w/itUvqu6OaUzhe9ImkTQnppwIBb4L2J
         37adhAHz0ZfgfxUEfeWTNQ9H9p4kErbF+n7V7qS2gdrA6xJ8noyQ4g1cnVMtXvX4etXm
         XUnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844540; x=1798449340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
        b=BrQ0ZZefUSkuP1nPW66//m1vc2wSwgV8ml9MLSVvf6P9QfDUCMvHfalTY/V0ZE2sZk
         Obx7CXgxCmfHNyG+IckOx3j4Th87C8Fv7fgJsU2cROX+ZWRl9VFR1/yiTXyx3rPEny62
         qDcuATkUX2PeYDvLv4EfovpZ1tJ4kAtUgfXFrtfuZJF/mCxSEkdfn+xhjjDkULS8mqwT
         +YnNuNnlS6C1vqLZlQzRnQSM8Mh6ANDQC02JopFItzLkUXUdcHzA87VGLr2I7NcOxmRL
         bu9FcseeBE7UoFdWH6koYfoch9hfiJKuJud04BKxn9jpEpiQBjB5L+5sLy1JQV1tHRTP
         7/SA==
X-Forwarded-Encrypted: i=1; AL+hErEmPV3wOOc+FtjRBhDc++yPchzMQ1CXhGRQA8wz/o0EKAVGIuol25VgSWM8yziIfbdEfglcwS1nAb0MiqvdHQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEpoZR5iOhgtYoH7N4ddf2cIcTWoOH8+Hzwbh8APhcl7BsfYfsU
	jwcmY+MVYuMMPsWmrkUiHxPUvC5PiGWy4Vbs/JHRT6Hafnt3HlsM6CZg
X-Gm-Gg: AZFdTZcJlDZBKW/JgWrEOp0Q/bNA5eqkEZTO4f9DXmWFtKWX4pGYA/Gw3eCOT/vrFl2
	WXodwBJ0Jd0kWBz4StY+iA606QivOBUEl3S4AH5vhadYWvqTqiCm6svPKiCLm4JPTeL3SHBWxVQ
	GtVwVJRmXwzee2iiO6EPHJdr7Rf+FQCW139AOI7s88GGsYP+CsKX+YVQ7LS+i9JT0jRf9LuCZfv
	U4LhgM1C9aFvzY+TRUFJkvL5yCMsP89EmlRo9HACG+3KuOLKZqQC0G2d5wE+Vx2j2ALETrFm1QW
	tomgbbVArvBdHVyUMftw8H8BrXN0oo3UtfLw5qLSnCcGEEF+vTCglGvbxfr3uOqiKHjhgG1JjS7
	JhwAzC1EUjIvi6ztUG86eZzp/vToq1SNAGSFH+9AA2vZirwshJFTOD0/8FjbI6JaCKsOaxkDoyR
	5jxZavlZUqkkO9K9pJ3Pv+6m7K6xOaqJlHMh7NvewQztZBqb0WfGIDriV+hyzjw4l9dJdLemQWA
	TNDqIByhYSh9d+FKNAFOShYJifDXv3WoKCFFDPXzgCb+sk6RbARgqv2KVTaLQAXcPOBYJGQWcVt
	w6lclwCVSkvgzdtqgozFIrGgAm/ZgFRbpLnAeLo3hYMpKL4eL6KKeiL1MVTgkKrOL2mzeW4sghK
	2Rzhz9WArWDAU2sAad0emzAvAC+RH2F/e5JdVw075oA==
X-Received: by 2002:a05:600c:800c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdb2569bb7mr100553235e9.21.1797844539288;
        Mon, 21 Dec 2026 01:15:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:38 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/09] RK3568 NPU support for the rocket accelerator (driver series)
Date: Mon, 21 Dec 2026 10:15:29 +0100
Message-Id: <20261221091538.17135-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011545_316673_52554284 
X-CRM114-Status: GOOD (  11.20  )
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

v10 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v10 00/05] RK3568 NPU device tree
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
- No functional changes vs v9: the patches are byte-identical to
  v9 05-13 except for the commit-message rewording in 05/09.

Same base as v9 (v7.4; the series also applies cleanly on v7.4 final,
released 2026-12-20).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical code):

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
