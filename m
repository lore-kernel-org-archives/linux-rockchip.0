Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02A060A2627
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1BDY2Q4y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VraxNSst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Cl7EPF9KMFcrv/2XUD/FTu9TAKvitSvuVMXAoyZ+Mcg=; b=1BDY2Q4yoEthQCrz5sr674dB7C
	pmBlyDCkAYzuNJlJtqF2D+D43ktSrVwcrVBLUrANrSdrJEHkKb0E+Asn2SNHA3vI21bSV229LU5sl
	1pTrQwywt5XA6fmOvS2B8f3UnrzkldsMC80R/5332ESftUy4B4WzatU+aIvxFghffx/x7fUvQS91T
	Wm3h16aYhCFas7lcETY51hz5DGEKd4+lqtMFM/lx5z5i4Ut6uWMArUmJgz4H25Hu9gPujgtIaTo+9
	R3MMYWOpYGYQr2Zjw3BSpcWZc1p1Pz6muxFtVke/qwUUOBjmtL3mDAkE0CN35ck+dTFaXYQGxc6QF
	1WrGbM6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AR-0000000AmWt-3cjy;
	Tue, 22 Dec 2026 13:44:39 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AO-0000000AmUS-44IB
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:38 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so406351f8f.0
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
        b=VraxNSst9ulBPr7zT7yxSnwhGY110ZD9ZgOf2PC0EPtrpeq3TfwM9wxHSkgH/M6czT
         lu8n6vd5Y9OKnmRPsrXBp9X/wKw9noG50ktar+8RduutBlFZEDNljlyUVxkAndu17L5R
         e94GYADIw+gSIddxBhNInMLZLAmXG2CBPddGCq1BJ3+bImVijplyrzhnHYf0CnUDXKT3
         c8vyR34HCEPyUuZ07PGDIVYKwS1vyq5UkzUrRcL1nHGOHFrRw1H09QCbsUehchXWJDl5
         UxYZNWnvuKbjE2fUizFgajGoVgsTrpAxpi4I+Gn6nJrnxuozjaFmv3LJkk2lzPaq0tX+
         yvJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947075; x=1798551875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
        b=ju6vlRb9SVk0Xq+fsaHTmxODDhcDcNJGw2ZmMtendqpcGdyEQbjv6L2Smw+I1x6GYJ
         cH+607TmbxOjsu0LufIXgX3L0KdvNKmRGahVLgSWSwVAL6Fahd7u0WYQ3ESLOYzEcStl
         6KBQLd9JBqOT+oqIRDjErGW8VcdR+K+B5Zmr588urOzz/DF44tQx4cSZUrwoHCH7jDbS
         6g0MyQJ9DkbnQM7xbxlXW2tjQHwdzKk9r3uXR+aBL0A+KIfDJIsZxKC2KHrZ/DZpv5zx
         OYAxDeLL+If8llKWWW3iEWebLu/3Sc9dmlXF2pqQiaiV1o6nku0yynqRIe8MosjiMy2C
         uvwA==
X-Forwarded-Encrypted: i=1; AL+hErHXP80IKKBUnM6P8cfWD/cMqy7Nhzktikbg5oQ1Dcj3q+tWF68rg1Wnd4vY+ERGao7CmcNtqkBFyjnbgUKwYw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGvBuDjCC4+fuLW7lG2gbatUUJgvPpZ9VmvIC4U+/uLW0Pgz+gy
	WUIQpl//dcj8qZx6Hx6acDHH9e56efmGVkLSWtyf9dDRhkBawXFrRNYH
X-Gm-Gg: AZFdTZdLciCyp7RGf3sqssJyBLiWAlo9c+HncgQ/PlOu+pIKIPOMrHcmQzMNytU1dWV
	HNJfLcB+KkM4DYfhbOFMj76L75wI4KzCqzunZX8NyIQYOie7BZhdPdokv1DUDp+s6EgRI8sSFZT
	GWyGBe4yKGin0/j8w3q/bHsUbSAmhU1q6YCIvdCV5bg3xmXVxzoj68juBX3HcrDaa9mdzE0VNNo
	8yNussI4oOG03cyLV480Fhxxsp3zQ20aLcLqQcDGiHRak5k1A6rOIFB6lZoROapmqb1KxLVms0I
	J/Y21LN0bshQWsK+gUFQCFqRYniKhw/upEZclKEt6SApKoCZtTXkd5khNuKy2ymQlx0h4J0thOO
	n7yztFe8cHLrpOYUBlhk3jMAAX0+dPfTesXblfdIOmETMNV04c7Cmk4ofRPquE1WfFez6flL+hh
	YF3vDQWAoS+JXq9kUGUUek5682n2PFu+sGG9fZFZ0f3h7Pg4BpCcl4G0crt/2aZHxqrxwEoE1Cl
	mvUNo2bVzDgHwfn7fdhqZd1tsQPccPDJAwkGEknJRn9Q8ZZo1SWDPRve9m78b0J7Al9knNPOgco
	OsZxxg9SxbYL9LQ6UR5K3Ir+vXyFeOS5uSXmxshuZ2KzEoCqPugGxkYDeudSHoZ+6VVx7ZvhCU8
	4OouqKg0pe3kIdKAp1wCm
X-Received: by 2002:a05:6000:481c:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4f00deea051mr4207634f8f.38.1797947074740;
        Tue, 22 Dec 2026 05:44:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:34 -0800 (PST)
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
Subject: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator (driver series)
Date: Tue, 22 Dec 2026 14:44:25 +0100
Message-Id: <20261222134433.120031-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054437_045263_97E80593 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v13 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are in the separate DT series ("[PATCH v13 00/05] RK3568 NPU
device tree support"), which this series does not depend on.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 03/08: pc_data_amount_scale is now set for BOTH SoC data entries in
  the commit that introduces the field and the ROCKET_MAX_REGCMDS(scale)
  formula (2 on RK3588, 1 on RK3568).  v12 left rk3588_soc_data at 0
  across the intermediate commits, which made rocket_copy_tasks()
  reject every RK3588 task with -EINVAL and broke bisect.  The former
  06/09 ("Count the RK3568 command stream in single entries") only
  carried that one line and is folded into 03/08, so the series is now
  8 patches instead of 9.
- 03/08: the RK3568 PVTPLL compute clock (SCMI/TF-A managed) is now
  programmed by the driver in its runtime resume callback (new
  npu_clk_hz soc_data field) instead of DT assigned-clocks:
  platform_probe() runs of_clk_set_defaults() before the PM domain is
  attached, so an assigned SCMI rate can be lost while PD_NPU is still
  off.  The DT series drops the SCMI entry from assigned-clocks
  accordingly.
- Commit message of 03/08 updated to describe the scale and clock
  changes (sashiko Medium/Low).

checkpatch: the whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags are ignorable).

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (7):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
