Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4D0606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zawhHTpC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2gc4nl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NYBB0gYQMnMOavnHRkfRn7NPp63lJS/VSZQPUP+mJ3A=; b=zawhHTpC0j5rKmNM4TW7yrsyLB
	YkyODu+5dKpX6+BbyuHt5Qr+CiHbWu1qDvkBWsrcEgoLSphMoXXrWdwszvuxFKf/Ik4svTPelm0tU
	a7zp4a+rzec+THQG87+cbeY+OnWffVV+17HtyUUOaH7A1R3U1pDYSudaXW6RMaYsuPygng2ID7YHZ
	HGtz+bBHnZn/zLUPsiCggsdfms5Xj05nixjjLqIYBMgZgCg0pHWE0sZZxxpjAk8VXVRoOKLcdvs/N
	d5H9GVZtDS0ROInSTWMy4BjhrUxn5ZTjO54loBcLb8DLRGu2lqdDOzH4aek/qdmD+riBGUlkveZa8
	ZJpcoeug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4V-0000000AeBn-35KQ;
	Tue, 22 Dec 2026 12:34:27 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz45-0000000AdUV-3hKi
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:03 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5380885e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942840; x=1798547640; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=u2gc4nl5zJrU7tE9l21AzhDvdVucn2TJwKEWuV5nkQZV6HF5jbBgST/hRhNfuVZuFS
         3Q4dsi2rE3ksVZ+48qRCGymq+CPBDmgJ6kncvmI0Ccyfs6fd58v/C7hliZpGe0pSqDoh
         /JpzA/pRj9rRZ2TA177jBMz+7L5Fo3C+sswBqWExb0Div6hIARH/lqnHNtxQwv/spaHM
         0ihyq1eFUizruyKvfzMxbt6K6ua8fWRWoNjNwJ1bCjlwsNVxRU2nY/QkTOue1XlNam2l
         BX353OYCbBRJfDfHUIPNXJwIkFqMRxZB6g5e2bU6puhuNZlgFrFtx8/VH0Z84bskzVcl
         7Ojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942840; x=1798547640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=yJdC+tzptCB7Ve7G0CgsM4SXXT546lpocjSp55WwydpmtPhyPzJF0pNBa20uk5GCuO
         AUax5y4yB+Djssi8JmuRRNKGca5sxb2Rdy7mYK13DIsP7hGbMiyaJbojRs4+SiLowLCc
         kPP1YtX9U8SVFuX5WN85QnvwzLc04760MYa1nzId44hW8Q/D2zzHAv7/PehKjSfhmqWG
         B6cgXWUz/uUKHHSyyiLfBqlzmXi1YB/vEo6Y8L277o0zowO26y8oWSC0wDoyRlCBpWxF
         X0AnUpAx73e3f7OHnWgf1aQObANXd6ugMG5U1usf8ZZYqRlv4G4buMNxPdwM5r8s6MTb
         0kNg==
X-Forwarded-Encrypted: i=1; AL+hErH/lDFCJ2SnBVc+UHmMUQoy3svRc2tZmHGkrQdiRL1rrdMw8RkppljM5hNDQeqmrest4dPTkgab5vbV/jVBlw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFOU0oFB2hqgwSpYWeYHldW5QLJU4ZSdodde50Sbk8UdyCLbW7M
	X9z8Otcuv2GQKyj4/1sRg1SYM5UXTkJPGujaFRzQKJQfbRarhbCb6JoZ
X-Gm-Gg: AZFdTZfiyLyOT5+uO8HOfyBQMsUCZrN2jAU7WBl/F/xivxFqKw9MJ3taIFedYGAuNAk
	W25LdT6BuJSklB60sOe4A4o2Yt6eg+w62CBUb9b7kKKvZox6fH3Uh7K4HiKuoBjBC9loZVQXiJ3
	qmM26XWnL4DWdBex2cDbqFSi4cOQmWzjcy2VqOqCzBppr1KacTF994iY4FSm5AT0U0jObRkosLD
	BzbYRWZO12WRDHgWhxv6ozu4fwnJcnFlSPyqwtz+Tajb4Kp5rNKBtNGdbMan2N4noAXjrxlEvls
	aiNOvu/nzMj5dJYPsorbCglHkxCpQddvitSBBCfNqRu1ZTN0perzks56wckeUlrNkn06nftqmlP
	gqJkQtSS3fUPzROFxmsjyVTVjBezOGIJ5A0wADM2AM6YVAOuYcpQPFIj8pPDu9W4Xm96k/AUjZK
	yOIALj5DAbhFWS5ADkb9Rihi9ftVGa44e7J6oaV4QCJ7zmOR7pQLO0/DHw3Gb3sUEzUYXBURwux
	ftgCnQ9jfl7j2wKtYBHJSxZfSw6D5esoJkgPjHUJugiHuYABvnG+2ciWAOPvK7v3JKstO7Gl9x/
	wXsu4vj5IkXA4/SfUuU0FEoOMkNN2o2GxU+Xku/SrUn0cVixqFDBiNxIxdvk0y8kZ7Y2jPPg9Om
	Tr8YL3u9cqJVb2VO48foo
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr34444295e9.30.1797942840180;
        Tue, 22 Dec 2026 04:34:00 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:59 -0800 (PST)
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
Subject: [PATCH v12 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 13:33:54 +0100
Message-Id: <20261222123354.89289-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043402_004804_F2D18987 
X-CRM114-Status: GOOD (  12.44  )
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 94ee0c6f7..a7c2fe560 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -36,7 +36,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
