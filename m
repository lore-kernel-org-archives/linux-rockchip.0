Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE89606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kpz99d/W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzikaRdc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hg1vMPH4FbNig4i9W+xyUNgsfjm55TqusWPQ1BLvu+0=; b=Kpz99d/WymR2NJD38Z/+43c3/b
	HMH7rXSvkaZw8J/b5O5AjEPdkS9Mi7Z51k5BHAiOmSTvBslSrYbBXT0Obo1t9TZhbFkcFKxOPVZ8d
	xsh1m8IlC45xQI83buQqxRYy1NY1ll7PH4IYmy7URiMkPOk237HwijHrd3OGLu8opBtB/LI09jt74
	LLgxdU2CTWLUuOyqNlqBRpI8ZdccemZMOEjPfns8UaJ1ipc8i57fY48oD83V1VU2q0AHt3367ANfi
	xUFrHVnkT3J+jp+4vUl2jIwlQakUsrZJIs1k10Rn/oVcoWI7ByB96sfV1eZcCNkeBXKtvnbV6ZCTm
	VKpPeq/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZWh-00000007aJY-3Ba2;
	Mon, 21 Dec 2026 09:17:51 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUm-00000007YiS-2mOD
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:02 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso33300065e9.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=xzikaRdcSCyBhtevm7W2uKjjto7erKyZumAFX0GKrkugcBeZl+SM5TQ2auQK8J80YY
         FGEckF0C8ewOo0yl5qPc+e69v86dJl1oZYNINQ6/PxAfEjO6dwrzDU/BcDDM8PEnb9Bb
         dUoEAEbHNLFHAiEcBdVubMEDW7TvVcDl6mIGlOZZQjETbSCGVF49FWa+NQJ0uJbi1Evq
         017KHs5xwDMH0K2UpS1EwqN8twL2VyWKexhqQSGXsYyCEp1VJ4RbCe7ag2hnqRffncAZ
         WIZXxostATgw5q/CAwgwbkK3aIi+QQ3Y3vgNeXPr0uqPvvd7XxMGlxwXH52fWFIo7zip
         gtPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=bu8MLSJlRUwehBlZUzYKX/ayKCVeUo60+G0PB0nGFHfd6r7cO2EWQRSXN5/ZJ6d6KN
         Xvx6zYDdkkI+6bFkRW8E9wrqe0PtQuUBHiR5a3uRHge9EgGyQ0jkvkich2BcGO7xqDzH
         Men0/N+IpMWyJnCobKApYT9ZUyZtYqguE3ah099Ht0FGE7SRFzkGDILJ+PpIrd+sjjSB
         ia7vUXOYMbWWw9Fk/qcDnzOiHrMglSpwmXCzs4iH9pGote7PFmF2CYzGDAEwdsIb0CFk
         OtQmH+B4X99qOFG7JMPIPAC9nMsf6UBy8uj+olhxKtfEYPZNA4wxk5GM71DhQrV3Op8O
         +PdQ==
X-Forwarded-Encrypted: i=1; AL+hErFayU/ddp/axuk6NAn4GWLjgay5fMzf2/Bc2u3d5tnDNNzf8yEsAIr0AzlkyCqNp8aXKsg0k9UCrZMTulf5Gw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGCB8vStJl8vx5uEywgCvsLxcl2OSbLsgF8oFenXK1w2QZ7l1t+
	ad5bC53s2Lzl37mPuTMjeGUO4c+e+xwsP8vsVMcskeOB+OO8hIe82vqN
X-Gm-Gg: AZFdTZd87rDiesaG8olkQ3G66mGim1bqgOZVWp62zEEu4V6icMU0rHzsxQBcpPT7N5R
	Tx6ZDmcP3IRlz+QJ+HcV6+kX5UE18s4+tzkmmvXNN/YtejMEjhzaaJLErKSkKDUlHVBLckFTJJR
	7hbczAR0OYYDM4dwO//y4a3lobl6gjDCdtBJiQsQl39r58n3ULUaUrv4USYXoHSxKqXyJ29ObDK
	d+NAKOXQOIIKJJQ/cw5DrrskQsGBtMFhZgsusT6Dtpq2D0Vzndzc4Lljc/6KqzYVu5B5f13j9I3
	HlwM2fGdmkUCrjyPQrAPSuS8Xb3vs383339KzLDj2SX7dgteYWTF1oX3GnT0f2hRMANLzgrbPJA
	/FT+/Xh/QybmyKiKW6axE8LlbDhuAPJfdh9Q3eEcUaTRjYTPIURrkQxIVG2yeVnsIcnUTD0bQmi
	mZhjvdQNzNeZLycoGlFXjOWsui2ohglO8BoqEMZlj3jUfCLRABrZJVq6u+8QwA1wWo9ZksuNgwI
	jNZOFaRC3O6gwObz/o1KjEMq5dEplZOjcp5MxnJNxRs5hJnzl1QMeO0XSalUWCC7Wk0WrVIwb+W
	GEHAAO5MVBuDFgHeDy6ZybiI1IGAf7xLORrCDVDtJUUa8rliliGXEHdJBw8g6vSsGYMEK72BEzn
	tNHYYqw0IQhFO6x1WrOcNMHdssTyfLLNTKNgMiWxsOA==
X-Received: by 2002:a05:600c:6748:b0:4bd:94ef:40a8 with SMTP id 5b1f17b1804b1-4bdb259ec78mr101595225e9.31.1797844550627;
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 10:15:44 +0100
Message-Id: <20261221091549.17221-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011553_737749_AE2F083D 
X-CRM114-Status: GOOD (  10.83  )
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

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v10 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.  Please use b4 or a fresh thread when replying.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical DT
content): the NPU probes, powers and submits cleanly on stock mainline
(v7.4), conv2d-cal int8 maxdiff=1, MobileNetV1 int8 top1 match
(class 550), 0 WARN; Fluster-verified above-4-GiB behavior of the v2
MMUs on the 8 GiB board.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

 .../bindings/iommu/rockchip,iommu.yaml        |  3 ++
 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 33 +++++++++++++++++---
 4 files changed, 67 insertions(+), 4 deletions(-)

-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
