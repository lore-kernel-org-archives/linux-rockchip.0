Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095CB606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ac44pOai;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzB/AXCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hhMh2IImB5AV05MT9JGilQHDmQ5ZTG2Jzz2ks24/d2I=; b=Ac44pOaiZiAY8C5XHpEGjKK1jy
	1yjN3NuAoS1TZ7HOFhWvwOX2HpkTsIqUaznU1us+jYTG+/idwRxtUJ1aWduoU5RqUfV5Ad0q1pO/g
	EvGXp6tlWIK6cn7xwXqQ0qSFXHJYDklWzpFgMubQ0EvOGQh384YHxce5sihqV3J5X69uPOG3ANqej
	j/f/oy64E0CrhuEkVe1EGhZHJCNKvZ5MkHhQArPgOCBg99o7ns5Aq/J+CLdJSJTplryoxziTyF47j
	L+wxqL9uZ731W9+alWT/rwwZgGi517uhEU0Fa7hO22EZLMsm0wD245t7NfEQ1tx4hP9HfI0H1eJFC
	Flatgpow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdliG-0000000DDxG-2WcI;
	Wed, 16 Dec 2026 09:54:20 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhk-0000000DDNq-2dYE
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:52 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so12209335e9.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414827; x=1798019627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=yzB/AXCLmQrWI3zMJYc+DHXbSNnAUGMOSivOEohYJf3ZI6V5jci99IgC8ptOtQzKeH
         FhiddoBZ7p4o9rIGV7ClRwVxOFgjbGGdpgLyGm2RDZzWH0Dg+FVlu/CMeksesIPY4JMi
         ST7vFKY+YujKrsc2r5+3s429uj4hZyTdHLZZlazoE0oPFfVoAmJfHeL+Yup4XtxbQMJM
         XrBTV180pAziqhI++hGOS3pJRIRu3D2bxVRixr5z4EnB9W7u+T3oES2S/xkv8/lkLqpn
         pZfrguD0jIqlbbHo1Bcj++qcOB+CkMFT+OCWG8S1PoZ5Gn72enjMg0xWT9G1vrv3Wg2w
         SpNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414827; x=1798019627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIuAJ/+cPcP61QXBQugqsTpoeuq1o/DMsaIuopLfzGs=;
        b=jAkkl+nMkwC9K5DPPNfgn678Zn6/iy4pf0mxlGQp5GooZOu3CRKaL+ndQ529FKkkd4
         8UmTSEoBFKeh+oaYzrmyWFRc/FUMecIQic8SKwVrlCNTUwC03QPamOOprfHRoOe7Cqy4
         AAWaUr9su3Ax+ONsFcw07lQJ6HVlu4M2bJAoVBNSwIBO76uxK4ggJcRHLYoYhnUv97FE
         2mQp0XKokjAMCEREHy2k+oBDU2nzcSzIJasKFjBGZeQ003D1AkvOEflqbfj6uPty2TRD
         9mxZHLTNjhdiwenjjPoq8aYneJPLDt+uQ7ShYjYVjHBmEfg2EM2gGwUP/BAOWUporE1o
         /cFw==
X-Forwarded-Encrypted: i=1; AL+hErE2cQaSexSeRjHVgmF1N3EbenwyOUHJL5ReE8aJ+cuJ4cbW730ms5wn2/sicnq5bZQCgEoU8/yhQtS8dqB4EQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHALoyK82f5MbnoEMi0F+2eO21S2B5ngDB7Aqn4zL6mtIHAvVAb
	76CXe6tHeGN+aTok6Mb3o8nzFdlJHf7ifb94XcWGoq3d7s9LRib2G/7j
X-Gm-Gg: AZFdTZc0rblrfbt+w7EY3LEqlvSsk3xXDvU3JWYB5Dyb1cZGO1udJH2cK0nvv70FSYT
	zeKROaXjYfXqPEIukFZ4l9ixQOSqGepQ0uHW/IV2g7lrB+H9J5NySBTrP+4c12MkmmKRTPz8W4K
	2AjUsY0GkPSGRp6yinmVXo72HWTMCa9RFsqBo7RltX8j2GGsp6for3TXlR2lsMf+rgBnNNi0yvq
	A0bpL9XMaoPOsdTcrFAcHj+seIBYjr3eNB4zDSxU8gwZ8vzCL8xbeg1yY22nVXW13v2RryTgafZ
	K8ILhyX94d/8fLF0m/bhnQ1AggbOjOOEDGX/iznBcjYTFau1v0i/72I6hjDGV69mYzTZn2Cxi2Z
	CrRbk8QbJ6aVp3uJLaagnSZwg/o/6VllXyi/uPx4O+8MGv4uSvSG5Vyze6/xenLet+xrVqOyzGO
	II3a20fpzIkM4aYVHL6xMiBpynKPsGZraDNGhcmsw72C9uaT1sVr2gSiB0b4gIFvhxUL7kAkx6i
	mLM+zm4tTfgCNWgj/bz+TrzcL9aSFAAOVEvIen6MD8scgzshj7P2JSfirZUr6GvZCgJUvQfXbPS
	yHB50wbxe//EB/acC7EhVPrbo7kZ9BkCeMr96RMvwc0XRzjzVGXg3yAdyQKq6rX48kngMvg4MGK
	lpM2DXfROn+Gj5TABggNF7STfO1n66k3qxXT5K3/Tgm4=
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id 5b1f17b1804b1-4bd936a9e18mr32536665e9.15.1797414826554;
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:46 -0800 (PST)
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
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 10:53:34 +0100
Message-Id: <20261216095343.2504526-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015349_081437_CD252DF9 
X-CRM114-Status: GOOD (  11.99  )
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
