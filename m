Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE9C606A685
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C06jvuDv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLxqwDum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C/95ENBvUeGKrGfwdwoMBToa/TUMg7imoFB5nsRq6N0=; b=C06jvuDvWJhnTvFoMkJ3sYxtqX
	2lus2/msoy8KKOsKuttvcI+cxhCzNerHbp3fHDWDe41XA31p459t46aLOt85Brm5YDhyMdwD5bYZ/
	+ug8YsJ11iB1qhoTwx8PKQ/B1arM79ikXr+Z06fdTvPeOKytdxqvlewACGXRyPL+aulxLw6XJAhsF
	WJS/4uw/SMQTmcTHcwyI3cp+S3yrd6MSS00IfdTViuiREomaqPTubk2aIswuvfyVTGQptQ3Y+zuna
	cf54Pvq7rYmegpB7MmH/pjhnY8pB/pEUFTuB3XQWjQIuAnVOxEN5kR/ZKnrihNKA77JRPUMt6vNQ4
	qxUrG0nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0m-0000000AD1o-3V8Y;
	Tue, 15 Dec 2026 10:44:00 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0V-0000000ACXg-3mVr
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:49 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso415322f8f.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=LLxqwDumlU4R52aqa1TeRL7fUzmPCE70pzZij+wNgMxw3iZptYy19AdCv2Fz3WVek+
         hmItt2lkzkUnwY+6Of7+WY0SjZ21rKMSTwE7FL/YzcTXoedcsS3dqIQpYWWx/lF99LFc
         wHp5ueo6jc4ZwhvrCcOAjB6/8eqvq2Q7/roa6gXJS3F2odLLuWVNKMpOdFGa0PVoiWI9
         B7RIaI6m9+NMe2W22z8ypFxznwDD73L5TBp3l5z16OyEE1KdtzRtq79fdESBrpIQD/ld
         5V0VAi3Rtr6UQjCAOP3ncVqm6KPJe/wkwpRFP7E1h7UipHehs/gccLdiXfewI43I05en
         yn6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHb5M8pQ9pzJFP3bSGAwOSIrc1b2Z7SeWh4jgm4uuS8=;
        b=G4DCwIWXpOcmzXLRTNggxh6PKYEQ5x3Kn3usKVTP7ZJlHYNcMV8WEZ9iAiWzcWnGkz
         bVCveg5LP6d8wQ5ObcyVMwiw2/NOvY/91V1JkkwRxwcS6JL8Kt36MsZ0pNw6Fas+uNKE
         fk3A7LIK05atztry9xQADV+FLz6T74y+2/ue5nkJ0JaaoyC6Z2azcp5Ww9L2Y5F8v71p
         M3FrCtM0WYM3ZzcBbkFDcoaG4o+2OTbwNxhSodyfinLKPKXTs5ahv9pqKid64F8qjdFE
         oXlBl6rJIV2NOsg5QD2Z0Mwmv3lrYnj1smhVoAc5fqMVzxJ08isivPPqSCyXkhy+Xtyb
         xiMQ==
X-Forwarded-Encrypted: i=1; AL+hErH8pUifREQnSe2tihyTezJsgBGY91CdLc/0kmX983LzezhqJmK5XTAJcL1E73b2k6bHUBHwku1qq/xAl47fJQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEg2WtOAtPZP+D/UcZ6c2heOgkNI/EnF1UPt9swYc4bnVymzfg/
	bgUnI4SSsv28qWQR69sJN2bMUPVvuvWc8Vw/EVFB/lmp0+wMKKrxQJ6V
X-Gm-Gg: AZFdTZfookc79VmTCFFjTw1IrYsP8droA58irfteIAo3wsqGZ2hdbmCSxy6Ut4I0idM
	ryGd3T5Zf/Yeo03YTHO72Zdndt96AUEE+BY3lmVuCkSTajCEiM92Nai1EsJlznTBMcJ1uLs7rQj
	P7V4B8m433BU0ylbffuce7LAv4pOue7iVsSPll6ALNVagCyIaQYteKj0AIz7E8xmkSax+yPL536
	rTmpIqJ1JE4Mr8H2x5m+mv0LPeg50/D79xUoegoWuyEv0NdxTPoDnUplo1gSpgl9yqz5IorQIO1
	UeTWFi1ooRGgm3fKGibA9Ye5pMgkv2s/B47pPxIO34PumdUvaYlolGIj/liqEA6gXReoSpBJn/1
	cDZeyqPRfG/pAOoyYWvm52WNEcsgeEC7fH3bkHzxWN0AaB03KAt04LO4JclkFAZ8lN0KhARx0H3
	g91g/RWF7OZlBgHJNU3GHICSdfGXe9+ZLrZRXbfmEu48LnFvFhXik3OZuFl62ZidCU3LtV3t2n4
	qoB/FCRRN1eGPcQBABlXqWcHQkQAFDU60ap5ZrsjpIn05Ax9bvInMkfXVczpNsU/4B2pmVMj8Gv
	uM4kNjYqYnc5JjzC9DROD3/tpysPzS8KJlcB4FG/4683F2hqW0IwSfk54BA5DLELZid3MT7kpK3
	p+udmvvKNm4WbcCqk3eMo
X-Received: by 2002:a05:6000:2386:b0:4e5:b38:b720 with SMTP id ffacd0b85a97d-4e55bcf25b3mr14032259f8f.54.1797331422217;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 11/15] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Tue, 15 Dec 2026 11:43:28 +0100
Message-Id: <20261215104332.1959585-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024343_965692_99A0BE60 
X-CRM114-Status: GOOD (  12.38  )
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

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index d10934c47..31e020ecf 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -600,7 +600,7 @@ rknn_core_0: npu@fde40000 {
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
