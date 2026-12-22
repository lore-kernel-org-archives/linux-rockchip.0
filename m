Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B654B606A338
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F3P1Udn0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRirmrn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=diP6X9/M+UEKdIKDpiVtxzG8U+orFHIh+dlPUTbL3Qg=; b=F3P1Udn0h11+6rcGVBj4WQxy2u
	DOpzcOIupVvjv5Kh/J0Ek2LHbkatZQJLVIQICVvOzH6/UZ1bFKMbt5arpXrJMHGDclJrNVQAiH7ih
	kEXUjqYsmxx1uSQWC+BJO7xYGeiUqTvh1wlmejqlSC6YyicQMm35x7PJ+A0JHOwOmjk/+MVrIzrwt
	b+0CQX/wMJo1kc0QZXCgOXaGBOr5ifjCeFc9QqLEiT4CEtB2j2hpV19MJACunRN96D4HJcfUkova+
	FY0/3Ke8E+Azz7wOKw+rIkcTt9oNISYjES0Y79NkQxlyd52lyh/35Ti5otMG1Ww5+czlu5pr98es0
	93YlKpKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B3-0000000AnPX-3bR2;
	Tue, 22 Dec 2026 13:45:17 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Ab-0000000Ami1-15eb
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:50 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd84544573so5876535e9.0
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947088; x=1798551888; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=eRirmrn5FQPsFp5E83OerQdIHvpUP96xHcLAq55+3j8r0/kDBcTKW7IN2OaJkDr/6N
         wW604OwDzfkuQ1hoeqOcUDvfB4BQHr5YhKHtETwj6e2yTUuCzt/FHpCTXBpVuU4n5c08
         /bBzQtLXUJVpg0qLNS6V5Xoo3gFB1lKPcmLeGye0sN74bLu9pF8OJIDQbPB3bmgbbsw/
         c7jUIzGFWgtmisdnwRK5MwzV/VjfCUa59y9dw6zPfEgqhJBuVq2/ZXsaqmTOmjcJE6HD
         /d9ibjtYWHIS8ZkFf9cUn9iECrcm5ohmwzwKRWmKHxpeZXEpWxNjzPZodxmbO0zeE6aU
         NBwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947088; x=1798551888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS2lr5Di74uO2WKHQrQVJjsToPU+PQReYnCrxUrJpJw=;
        b=ccJDZL76CjSsCi+iEThxTp7EyZAdxwyYVgNme5rEj5haDPbbMDVVIoVAGG/olrfijB
         TQfWBjJ/m5gS+kpgy34wiJiPuqBzOZ6opPEGH97TXkNQFwJNLmMBl2iEec7OUMRGoTe3
         jWwaXj8uegdXPfObvsmUDFj1+xaEZHf8ijz+ZACSKpFGgsKznRLEAZK9AADqEkJXJfDl
         81nb2/eCB+ahuZzY8eoZoIvF44NFY1rYsvvIq3S0uWFX3KRm/3/idHhLDV7uTG9We06Y
         InshetHrWPAlWbSZm72bYAZtlSQ5NubuoohDTrMi9gWNM23gNYPTD5+09nqLvecOGmO9
         H3TA==
X-Forwarded-Encrypted: i=1; AL+hErHZHUB05vRcNYKx0/XAfFDpjBAJ+YBTkatUrk1s7MJxUXNCx7sGsqL1QBrsFcVutKLP/i2i8TwrAjcWisZ5bA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFFTRXYSUwdYtjr8r3Q6fnfDof6D/wlE3EYA5+AfPQy7EwR/BeX
	ro8Vv7knxt673jWSDNd6Xrc+1hDwTADc/wl4j3qMD6VtLR2AilpI/PW7
X-Gm-Gg: AZFdTZdA9z2ad7gpgn+1/d/RHF2EZFdBrVcTcqwSKoQjost4YzYjgibgzqkyEOyWksA
	igaSTXPSsNq9qa3wP97nqBKgHb9mV67v3aIG79pFV68J1qJPNcqXSIaVrLN1+Lqec3kZu1+cA45
	paWA1OgIEOIQ+Of9JafPvB46qb5ojKOQaY6YpnsZSmu8jXlwWzEm0JAliKRoLRW2+g/Tn3tMTMG
	MykzHdYFK12vNLUIrdmQX9NspMmE2YPLTl16vwk8aZzB2Qo9IIHhdQdZxiFKHu1Ny23H/7ZQAa2
	sH7DA+pllt5ebnE68NeqC+Rgox8zTPTpSt3jDJjslnBYGZcTXjQeUBRm87jGC8tp95JYtpzXIsr
	HL29wGjVA8ZlhhjYuCl0yiAiw7n5BxPFS/Tn89fAGL5N+fGRpRdTC/AxLWtbV1zNl9AWAcdFRAp
	uU2BaskAMwyD4udpEyhe/hSRWpXKE1soXIU/zULN2vTD5KqWyK3ZO2DW3setx65aP87bWEIiv0y
	hLsAWslCeWaOl6HCWRnHlJda801IFpNZvEZw3cvQaZuAeM028uGyfy8+04ucMOUuymXfmIWS+ZN
	Gfh8HC969WqCmBOAXu/uYBTofQAIY47tAewaUYQ8OEaST6rYxkEhr/uyOdmXQiUFo42ds+NySDi
	pV6JsS0GUfFyryHKRlEI7
X-Received: by 2002:a05:600c:34cc:b0:4bd:c57c:ed15 with SMTP id 5b1f17b1804b1-4bdd0107caemr36873865e9.14.1797947087571;
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:47 -0800 (PST)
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
Subject: [PATCH v13 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 14:44:43 +0100
Message-Id: <20261222134443.120120-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054449_322372_713A1DDB 
X-CRM114-Status: GOOD (  12.52  )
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

Give the RK3568 NPU MMU (rknn_mmu_0) its own compatible,
rockchip,rk3568-npu-iommu, so the IOMMU driver can keep its page tables
below 4 GiB (the v1 page walker is a 32-bit AXI master).

List "rockchip,iommu" as a fallback compatible so the node stays bound
to the generic v1 ops even when the driver entry for the new compatible
is not present (e.g. when only this DT series is applied), instead of
deferring forever without an IOMMU.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 185595250..26138f859 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -43,7 +43,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu", "rockchip,iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
