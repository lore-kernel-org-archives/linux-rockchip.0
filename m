Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A6C606A6A1
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DccmtNRU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFKmAggL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k/chuWO8EO9S07+qVoXl7R7RRxUIHe97FbbdPtbvxis=; b=DccmtNRUjVBc2xAOViYEEA2Wkp
	g9MAQ/oqKHQbqJ9hyxU9s11EzFyCVRgQIsWBzDBUeE9RzQlX7wKT/dH/mUmJA9vyR1MxXKTf6WOT+
	S8TWrpPoW5nmIsPjVaP+Nh20KD0OhMIBM1W70Wu+igDiuKK6v6CQ3nG4WDtIjaZujUd4mAo0CM/ie
	ONdg5zmRYaMzFH+jWzER8rNwSrHiTxBG1vMeWL8WqBO6cU0LLQFAE8g/g9ce+t1XLWN1/WZbus3o2
	DQYw9xqZBTwR7i8WbkC+fX5mts/SuLyZdlaBT48v+/Mo3KYlpEGQPCApxrYXvPaBzUj6G57yEH16g
	neH0TIIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBm-0000000FNMR-2rIY;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBj-0000000FNK7-3SJI
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:41 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso96773f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466657; x=1798071457; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
        b=sFKmAggLiipU8JbgFNeKIfFaoE+a8eHjT/v6VR5ydRcqcGe2jyMY56z8v23gYmvWfa
         OZ0p2/ctPtYieRhyAg+xyfxVabWykhieaTH/BUBTPGqMy7qyuzPmJkiJ3od/+Tb69XFx
         1MFErKkY0DS8Zd4FsVluBwlM3YoAnIFHUb2enhnRCrbuwvC4rsenAsXFtgfVj6Jqm7Wj
         jXBsW2PyqxrSF01xHL0juEj9NQxyGHEaK9d78WiS5KZctTfgyWJhyrOFP9Dzal2rH6Nu
         YPJgzZ7MAP9UXbAxP4gc7/zhEhQL5ks2Zy4tb3fxRlu3p+vI7opDgG+C4o0HZviNv9Pt
         lDUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466657; x=1798071457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
        b=sMS81uiQ0W/7eC+sqysXmeKveSrqxiCuLA7p8JevWpJv9Y3YybtEZtWlO+KMPue3Ka
         wfNGNxrZEiCNj3eNLQ/FFFiH+TUnA+ktdjUyaYXI7Sl4LHp8CCTW2xCbWKws2aob2Afq
         zl9Ep+CChsTpweRVa2GYtkZ9aITfKa4psGgZB42A0Ax1oATUZOjEa1okurB9wMOws3du
         ANIxE83K+/XzbhT4XHhW641lO6xkFb1MWlC+tz2Ic3paOKARQJD2AQ/cHt0FtPIqPm2n
         Pkm+D0nPO6gGMj7JoMwMt+gnLXgmECSjwUGrbDkV1JEC9+BAKK0xZiTuhu4eTRmQAcuf
         JgGA==
X-Forwarded-Encrypted: i=1; AL+hErHIVSP2ERmWDPssrB3G8ivK6N6S2pHY6V8bylV6tMZ9MCU8/77MyeGxi2RwB5GoSFagzmvN9QbVgLsfmAZgow==@lists.infradead.org
X-Gm-Message-State: AB4q+uFjH4RAFoV0kx3G8vgCLGI6r0ljJeBJ/Dccqp0dLRcZ6LHkiYrB
	YqRc2Toa+5dPj2wPkVPcATURgMCLHiB11bjcA8b5/d4qkMDR3T1+UMAM
X-Gm-Gg: AZFdTZeIGs3UgYX8ERc4xbpQi+QYlmeiuPXI4BGWKyYfi+8zTVg7qVBoEV8wq+T0rTU
	Jn1+H5pHJdxcoi4Wpalf1fiWwV4udDAvl/Xk2Y1I3k57JKebPbcvWOQNrjOvoKVxBOKex5QmQHc
	G011BbGZrWpDKudanp/sg65djXdb7ILXB64u7UxbvqWDPgLdeia4+fC8TFVtcdk+CjuXseGms4l
	8hptYBdCMngJcgywEVLTiq6mKxMNZis2pf8cvbtlQ10Om2HtsMGRNH6x8YP3N7e/1Evtpm5yIt6
	ywgMmbIuyUWdCjiF2Cv39P+ZavzxIe5WMaZ5SYfptXAbMcpmMv9zaTv5as/AZ/uqxMAbB2jnvPI
	vr5iMYtHRfRoh820KlnbugtAIttKfHp+vykir7CU9+PsTP1J/EgM9cbME/uLY0HF830f1e4a+mu
	CKZyo8O9I2I3XyxVFCxRdy/cMpz0xrI8KF7PisdNLs3rzq0jU3Gz4JL1tS/juxD+BdKeFn8Ty7V
	fMSAV2sQu4kZqUucqS8yxpg+m0qj27f+T7kGO+21Gp741hgM2rCemyp4gRYfLOSYntPrg0Q1OWD
	7W0dxWO3AYZwIasA5uIPMRciC72pwxNNCXYNyECuST6Fyyaqy5nrGG5ltl3irGV75UxbPjYinXm
	tAD65Adeeo3iUQCTCeOKgQPoGRb1tMsu2+hXscL/HC/VGJqQ=
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4ec1f0b5d2dmr172312f8f.35.1797466657192;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:36 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 00/13] RK3568 NPU support for the rocket accelerator (RFC v8)
Date: Thu, 17 Dec 2026 01:17:22 +0100
Message-Id: <20261217001735.3242899-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216095343.2504526-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161739_909179_0BD93063 
X-CRM114-Status: GOOD (  12.59  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RFC v8 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v7, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v7 (series-id 20261216095343.2504526-1-midgy971@gmail.com):

- 02: CRU CLK_NPU is now assigned BEFORE SCMI_CLK_NPU (assigned-clock-rates
  are applied in order, and CLK_NPU is a writable mux, so writing it after
  the SCMI clock could reparent it away from its PVTPLL parent and clobber
  the firmware's configuration).
- 03: dropped regulator-boot-on from vdd_npu (the RK809 supports state
  readback; the rail is powered via pd_npu's domain-supply when the domain
  powers up).
- 08: the reset is now serialized against BO map/unmap with a new per-device
  reset_lock (held by rocket_reset() around rocket_core_reset() and by
  create_bo/gem_free around the pending check + iommu_map_sgtable()/
  iommu_unmap()), closing the TOCTOU between the reset.pending check and
  the IOMMU MMIO.
- 09: core->attached_vm is now protected by a per-core vm_lock across job
  run, reset, core fini and postclose (no more unsynchronized double-put);
  postclose skips cores with an in-flight job so we never detach mid-DMA;
  core_fini no longer disable_irq()s the shared line (unbalanced disable
  count), uses synchronize_irq() only, checks the PM reference and puts it
  synchronously.
- 11: the cores array is drmm-allocated now, so it stays valid while any fd
  is open (the reset-pending check and postclose loop were UAFs on unbind);
  comment wording fixed (without ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL
  and the BUG_ON is drm_gem_get_pages()'s, not the allocator's).
- 12: only -ERESTARTSYS is remapped to -EAGAIN (the syscall layer
  auto-restarts it, replaying queued jobs); -EINTR is left as the standard
  retry contract.  Comment/message corrected accordingly; two-phase
  submit (panthor-style) noted as follow-up.
- 13: dropped the unneeded forward declarations and a stray blank line;
  of_match_device() picks the highest-specificity compatible (not the first
  table entry) -- comment and commit message fixed.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this series (branch v8), at
both the stock 200 MHz / 825 mV DT clock and a local 900 MHz / 1.0 V DT
(overclock is downstream-only, NOT part of this series):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2% (122.6 ms
  end-to-end incl. delegate setup vs 157.2 ms CPU; pure inference 17.2 ms);
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG in dmesg.
- 900 MHz / 1.0 V : identical correctness results; pure inference 5.6 ms
  (3.1x faster than at 200 MHz), 0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).


Midgy BALON (13):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  accel: rocket: Return the error when a job of a submit fails
  iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 ++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 16 +++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 ++++++++
 drivers/accel/rocket/rocket_core.c            | 43 ++++++++-
 drivers/accel/rocket/rocket_core.h            | 26 ++++++
 drivers/accel/rocket/rocket_device.c          | 22 ++---
 drivers/accel/rocket/rocket_device.h          |  5 +-
 drivers/accel/rocket/rocket_drv.c             | 51 +++++++++-
 drivers/accel/rocket/rocket_drv.h             |  6 ++
 drivers/accel/rocket/rocket_gem.c             | 64 ++++++++++++-
 drivers/accel/rocket/rocket_job.c             | 92 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 28 +++++-
 12 files changed, 365 insertions(+), 42 deletions(-)

-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
