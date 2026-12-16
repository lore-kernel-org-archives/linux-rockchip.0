Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B84606A6A0
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Isd2YJxn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPAH+wSR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eJ2SuFuRd5voQs/LBPbtQKHIIfDQrsdyhEOUOAweNmE=; b=Isd2YJxnu6zVCpN9lpNG2C1cXm
	HrgWBgxD93JgSmGJr/30mLM1W3Plb8cpOc84WjBI55G2hvA+Ofw8XyoLNy/Xp1A2wl5ca94yvUVwo
	cNV4hn7E6/n8tB8dnuI+lVgAX0Lb/NzALfWsC/0I+cYiDKJdlwnioMF92EzpIpAg5+IA4t2oEMkKU
	FVxz3vszVwzPdlHetPBOK+B0hTyuJtAK+Xhx2hn0ZjOu2mWNGEzPa6WDIAoZtldJfJ2xUW1FsACIh
	5K0yWFNwFAFvJcp+OL1RupLfWJSjKH0PEztFHsCNN6LPx27uDVifVEyPsXm4f/u/yIX0TUHYEuegL
	gLh0Pc3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7B-0000000Cu0A-46KD;
	Wed, 16 Dec 2026 08:11:57 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk71-0000000Ctoh-21IC
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:49 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-49412eb1474so965933f8f.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=fPAH+wSRqZEQwXv0+SaRg6zvoaN8fExasiHybhgLk7ykpNlWvn/pNbzTzXMEREpFqr
         jkYZA7SB8UaAJ8nXNwH0pCcK8A4JVzHyuM7LAPLC2bGjxTvlaRjEapNT2ckwko3mussd
         aRhHr7lMbmumZ9q70F3ItgqHsPzYMWJCRI5OEnFDRyh1FBpSK+d6lTmx4p+G2DqaLHKQ
         ttHADBOa6h9qMMuqOByMPtHZMK+IPeXJpry/WymTDQMNdX7aykTYMbqTodJWOhuKOrEw
         AmbOWWxtQuEHpWD0vLCHhvY2UNhBuAbeRgAmzl53zISRKG+gXEuLdVEINJKGSwt5LIRp
         XCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408705; x=1798013505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=NefrjDg4goI5I+er0PhyKpGPcZYIzyrK8L1+HNBPCMn9gq/0ne7jnVQPdoaKlAxy82
         HwUgQJGpazCVp5FQdcV+VqVKWCY0Ff1ZRq+LmEl2JSfnladNQCeT9XmpprNwPUhTaayU
         yoXeY9PjW6CG/Bw2dOPe/ysVplGvlY8wAPXJgd2lJ5DHVqGTnpNvaVAPGL2Cy5heeoj0
         VQBKsik2nJTsT+HOHtMJ/FVx5p4UpSXUq7B/NbRL9lZV404PJQZHps725Piv0fo8rXDl
         dw7nmLQtwkNJwXIyBZfFvLjhZ1AYqRPHvVzKbIm7eXZ245VvmzKzrBqLDeBGSAH2CGml
         ATXQ==
X-Forwarded-Encrypted: i=1; AL+hErHu2ulbnFqlQ6K6+nl2QFw1EThh7U08QRd/n1wQ3hxNkfBjQaYL0iKvcVIPeYB4tirhRIK2Bi/jxWZ1lgD8ZA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGGf32lmNlZ6Ql4OpRtXqfF04x99ptbkYww3pLvhvJwfOC1lBkJ
	rAX3GsTAevFNcjuyVYlhIiFvaEEmU8WlZrys2u00PPP8bOj1R0JzK2XE
X-Gm-Gg: AZFdTZdC6Tipm0ltakO7ayzmzlpZOUJdRjNVX1miZLIKddU/QilLgDhruQQqFOunA7+
	6wqxMqbeLeEnzp6lCN9bfsyCXszu6anUrAnT+JQQw+4KrNKVs7bYGPoZM1/hdPYDokuJ209lPOf
	EMFUlxNW7VCFFSIJY9NwfdWZyNRIQD7yRuJfWgzU1wqV2E8ag2wEsMqQ2OOP+Q+qyr4uqA+YNNU
	sQhiIGZwLdVDQzVZq8uhtKCPntcl5Gpr28NV25Xb03qWeTI7jykJvoGKzl+8N8DMeRbwwXEQKdb
	/wuHOcrf0iDYCtAq3Sw6AIdSDWOOxyvPo2aYjUWOw+CAENBlVq9P1KAlFjCBaCJikZjq5inUIGJ
	RagZwNDK35CxPZYGvXavCU4eCQS7GsnHsnqJWFudDBiYBh1txuf5gRYOWJ8IlEqUNSPqWjVdxpy
	o9dXyV43d+5x3bLx7sk+3tQghWZBU9gzaZ4aROt2zXH6f4gElLch17rdogYzU1FDaRI/NPfHQUA
	2HqAb3+A/DDxgWzfcPEH9XoEBhZo7YhHpByUfkmPckDXxc4gOywYgp6mfyduPE8S26L5LuIIG8A
	lrE629XOQqOjx8AvV4CaaId+cDLJeB3yvtDZojdciAHuNSlLuEAu7qBqiCVqRAvS640DWiqzNrw
	ASV8elifFQMzpO6bfs5x5
X-Received: by 2002:a05:6000:1788:b0:498:7be6:8d69 with SMTP id ffacd0b85a97d-4ea596e8c28mr3600814f8f.6.1797408705513;
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v6)
Date: Wed, 16 Dec 2026 09:11:30 +0100
Message-Id: <20261216081143.2332759-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001147_623472_C0DA8F5B 
X-CRM114-Status: GOOD (  11.99  )
X-Spam-Score: -0.8 (/)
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

From: Midgy BALON <midgy971@gmail.com>

RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

- All split subject lines rejoined; checkpatch --strict clean.
- 08 (was 04): reset-before-detach comment shortened; carries
  Reviewed-by: Chaoyi Chen.
- 09 (was 05): the attached IOMMU domain is tracked via a refcounted
  struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
  with the kref taken after a successful iommu_attach_group() and
  dropped right after every iommu_detach_group() (domain switch, timeout
  reset, core fini), clearing the pointer at the same time including the
  error path.  This fixes a use-after-free when a client closes its DRM
  fd while its domain is still attached to a core (sashiko Critical),
  and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
- 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
  struct rocket_device (refcounted with the DRM device) instead of the
  devm-allocated cores array, fixing a UAF on unbind while an fd is open.
- 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
  holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
- 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
  entirely; the compute clock rate is left to DT assigned-clocks and
  later devfreq, and the NPU works correctly at the assigned 200 MHz.
- 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
  Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
  assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
  regulator-enable-ramp-delay; sram-supply and duplicate &power override
  removed (RK3568 has no NPU SRAM rail).
- 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
  walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
  PA, so only the page-table allocation is constrained: GFP_DMA32 with
  the 40-bit DMA mask kept.  Matched on the IOMMU node's own
  "rockchip,rk3568-iommu" compatible (covers RK3566 too).
- 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
  patches folded from his Armbian work (confirmed by him); 12 keeps
  him as author.
- 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
  once in probe.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match class 550, maxdiff=1, exact=99.2%, ~129 ms NPU
vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
      accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
      the remaining 12 patches (see shortlog below)

 .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
 drivers/accel/rocket/rocket_core.c                 | 16 ++++-
 drivers/accel/rocket/rocket_core.h                 | 22 +++++++
 drivers/accel/rocket/rocket_device.c               | 17 ++---
 drivers/accel/rocket/rocket_device.h               |  4 +-
 drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
 drivers/accel/rocket/rocket_drv.h                  |  6 ++
 drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
 drivers/accel/rocket/rocket_job.c                  | 72 +++++++++++++++++-----
 drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
 12 files changed, 258 insertions(+), 34 deletions(-)
Midgy BALON (ceab4147f):
      iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Jiaxing Hu (dbb7275a7):
      accel: rocket: Return the error when a job of a submit fails
Midgy BALON (ed19f4456):
      accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Midgy BALON (ff68c16cc):
      accel: rocket: Count the RK3568 command stream in single entries
Midgy BALON (c1ed03bd8):
      accel: rocket: Keep the IOMMU domain attached across jobs
Midgy BALON (3287c91aa):
      accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Midgy BALON (097f1717d):
      accel: rocket: Add RK3568 SoC support
Midgy BALON (daacac5f6):
      accel: rocket: Derive DMA width and core count from match data
Midgy BALON (635fd3ada):
      accel: rocket: Introduce per-SoC rocket_soc_data
Midgy BALON (56a11a27f):
      arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Midgy BALON (90c7c7285):
      arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Midgy BALON (4b1d74b49):
      arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Midgy BALON (30ffe6f2d):
      dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
