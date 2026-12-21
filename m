Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F79D606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kVjcGbLW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=X0Vv4EC4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2Fy3MRC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P6E2yhM3Yf03mWdUjoRFqaIydURArcmAJYIYNyjYMnI=; b=kVjcGbLW/L7z5uuvUovAGA40ro
	VxF4EQlhZBu2QKVXQdjwZhAK0JCFXzd1hfdtd5hLUahqi2v0TUKFhMBuVQZ7drSmx5nrA0xG+w0YM
	WEbkqBYhsL9KuK1cWI2EQ/6I8apMNJBgvV4P/hZotb6pjjUtfuTO1BURDUmqKwRnRaW7auBTVubvr
	T2R8txbJCi/kFJ5GZmS84Cx64+MSMYhYuP/c+8PgjQ9K6Yf0R711HexGllqSXEkg4Lwu9n2wMWNFE
	cpCrsxorHbGErFHK6BH/hTYPXKgMOg1X0hjUFaiC1pKJ9rVlxUDTk9w1dOOb20oBCb4bV4baSa40B
	TzIrwttw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2S-00000007ubB-1c9S;
	Mon, 21 Dec 2026 11:58:48 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc17-00000007tHa-0VP0
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 11:57:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=; b=X0Vv4EC4XJDDP9rqoFKa0AyiZJ
	AD65Vz0YZJ4oB2TMyM4O3TJzciGBb3SluUbRUvJEAdcYSKAYq4ChaDs/CCMW/O5RqPxL2ZmRf2Q1M
	MUPhpA+5uKumTH2Z5xJuFJaq41RlSZpVNzqAYm8rY4r9c3WjkSFwjfjEmjzO/am0xxkz1qqinVhAh
	AelXh7ni0xJRZuPP8mtf4Aod9aaQO+8eqjdhGf++mWxhRbt9jt3ilhkXNz7HHybRzKw4PdBA3EGb+
	Q+TK5CZRjP33bbnlaPj2UpC8z/UwvAgzsYBwqsMmEVzA1/KQ1B5BsiEz19Hb2T6AltMh5W6c2Kx+O
	tZmNkb1Q==;
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc13-0000000AQAS-2NrS
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26957485e9.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854240; x=1798459040; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=f2Fy3MRC6TAUxVru7mI0iROsp0cq73RPvqoWT8lY6xzVT325kuixD9LLptcmc48QQb
         JmBFK7vw90CHxEu3F4t2ZYID/q+utxGAgNE3rfiWPGkL5QkZLWjhtQ9taHFYc6t4KBYS
         5lWXVxpT7velhwIQkaGA16r9JDKBrm2sG4PRIXbLM9Fih2swI9dLw0dh1vGPri43C3f5
         D73hEtf01sKEnLd2aLkL9swqQnnTB1lFtVJMEzXeNDINvhF9UsFcsHtyR1s/lpWSXpvr
         HO0grpXlKooRShqnVWAtye5N4eNkP0YTqm+ceg2ZmL/4PxkNiq3nloYroH+tiw9ZYRTC
         6nhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854240; x=1798459040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=yiu8HzMbF3IIbT6poca4ANrUSPbCjufe4H/0HzBM/AKVKHmK563fEkrOrD5JSjzCcT
         kLGYK/obujGUivUMZStM8QDCfwSIhjTRHlOwVXwIutjWX0AKPf8pFvky1b+LQBysRBit
         VrNI+/w8SNqYfg9MmKprDJpUt38hVNu9yGnxl/ihiS8VqKLS8Nrn33JpYv51GvXUaPgy
         jlAxm8TNfUFexrOXK9HeCC4QO5YvbkcXIiamiF1fETi8HlIzwuykkqLt8EnkcwxtAb8Y
         gjH2XcGmM157B6Otoz5QEFr3R2rTsFdTNU4DvZ6OEffXIftx+Al3Q2G/tYrlWgdRrEVr
         EpWA==
X-Forwarded-Encrypted: i=1; AL+hErHMkyp7p7RB8WM3/T1taJoRFVmdwEMw9BGdDbkzOFYGykPIy0HpaqVQnT5XoqLHeWvYmrsWkwctFJmG+3y3wg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG37oYpYGPFR8eVPAl7ePb6dRv9EYBykC3PERxlyWft2pp+I2rV
	d3OwZlmgwUq/om3nINTBhWcT6/dSWWd7MPmSTHaM0qNSyYo242FPi2Z7brEfG/Dn
X-Gm-Gg: AZFdTZftg9Ur7U7JpAxdTwQ2ZX99H07H8dA0ZAJDJXi9tmZ1yFLld+KwXvt+5uILmqR
	NZJJHaYHfv+KQ3LY2e4EC9a3VvfvYw7X6/GqigkkSwsGn7ugQaG8eKquGVuw75IJGeQE2jsqTyW
	GU4Wu0ZK1uNB5zikYLOfsiSqhPyEIp5a0kbsR2JuQKi7cqHQfHRYAk2GWU1oYycEcIp2zouwjax
	E25GMNBmNE/w5gDGiC5CAJ2/SHEBv6DcOUV68kYWfgra7KdpszpHjHzPxhGs5kwft8LP/spmq+n
	8hodvEXzNf39Xd8Xj+GKIG5LgbQp6Opw+nMcZzKVrLtK4rND+8DPAEJLoSNw+qPlcTbFlQb7YE7
	S9nBbb7k6fcDD5ZKNIn6mex1zxY6qix9EE834VGxpPlvKHbmCTK1s0QI3oprns3/SsAdjc4uoyM
	Cj6+pu8w4bju2wG0yLX+OBDeZNrY3NFEVI+hGrSc+riKlzBNAFKpyqX2KbQFQ6UaxCregUJY1rG
	u1BL2VYQAbjphCO1PDtsN+9mUpCSlN1G0SNWkxHSDcUxpjoT9GPcJ12vzrXY4Gj8jXxMRwvO/3O
	iWNXZJsorRhnNHQWkh/oRq9o/JxcAbRHXY37ftGY0N2IJAnzYPKfcFBQ+NWwJsdmN412ZawRPWX
	5uSt/BwmsAbeu74CRxTY5LvITu+xHKkvoJBz7kwG+qQ==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr115503145e9.31.1797854239970;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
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
Subject: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 12:57:14 +0100
Message-Id: <20261221115714.99826-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115721_849357_6EDEFDA0 
X-CRM114-Status: GOOD (  13.10  )
X-Spam-Score: 0.1 (/)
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

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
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
