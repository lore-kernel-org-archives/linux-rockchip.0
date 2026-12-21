Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1F4606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ClZx94IX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=d6NdNhIJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY3Gefre
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P6E2yhM3Yf03mWdUjoRFqaIydURArcmAJYIYNyjYMnI=; b=ClZx94IXf+wt3EsvzDRlHXsFj7
	VpvSaXnA2Nj4kzfLBe7VOTSID6XD3s2RK9td7CzWewkk1Oxt6vqGAz3htSgbjR8qRxo82/aRC4MNx
	LuyEdKP5P2RtFWcBW9NvBM7UtwV6A+diL1Fn53/W/ugGKjnqTQiJVhXH8e0GY8ulNHwhDrHZWJ5Jp
	A9sbW7KYY/AedjocX+65YG0cCFTCS4oDB3Je4wN9VlHug9CwVapxrGuqxh+apdWOIefxkvC4APT2P
	NZ3hBLvAKM0AG6gNedX44U2b3vaDZC6rg3f7PCK+65Hm9ZWn1Wvzyzgwt/JOW5wqLsfmpji0GM6i/
	6yXFTgUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVm-00000007ZZy-1o7l;
	Mon, 21 Dec 2026 09:16:54 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUt-00000007YmM-48sg
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:16:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=; b=d6NdNhIJLBB7ZNPZSF3HBFI2rM
	3RdAWXQtuV1L/GgwLnE+XvmwrAwtd3KWOYquW+V3NkEBjomVQsam9Q+zknrvParobRrM28it7/+hl
	56vLr0bOr8lEYoNoRm7E2pMtyt/8grayZBRhNyD1nFPyUzb35zKetFfo/ROCOP12YJgZbVN2XkxC8
	+/mh7I9U4Hf3sDPiwWKNyiP1Gi7zTvcJofDXb+jz+j4K5SQSKxZGyET1rVw9shL2FLZPhulrpvdAt
	KdNdUtUyASDmOrbhawLh99VZVFkG76TAaQz0kugjBgKV44he9vR50IhQ/P9Edhe1HgIIwy40Rjjy2
	3zENY4Rg==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-00000009yR9-2IKT
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efce145bdbso518950f8f.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844554; x=1798449354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=WY3Gefre3dO9CM5FImql7WkRGQM/csFeKb5IG/t+mxFEfv0vkcNETjv6IbiytikSs7
         htpmruoLJOT6W/wSdzJqAWHzs+HsMcvpJTBjty8eIvnuLugArkiTxeDXfDYuV0riLHCf
         c55zmyYdAj4EJy4OE445yeyojLD8nfZ1w4rJAFAcgJQqB7r+mTOPwdn+RyY7ED0Pnu6s
         JrGU5cCeombS5otCforyYqlgeSevmWmYiz8fL5PR2XnlqltAo4yv4/+sGe+HiRCOMdYH
         q1/eZY6frMZl6NXnfEMPc/QGywyY0f2bXnxdl8H5BVovoZRd+g/ejuOC8aqNt0mjn/6N
         +mYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844554; x=1798449354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=ZGy6TRWVrc5MEX0Ojky0Hzl/0SzftUsvfjC0mRK8QNmo/JXCc4T+p+LngYVMa4NcX9
         ORLJZwkox52r01NON80Kfw9Rn1Z3TBe8HdlpV9vZM3rvqSONxAXEdEutH51YigX1eYN5
         2n/Femr4wXgkbqoPPeJV8hXdsc3exwIKVVTgcbMR6n+/Sh74ngm/yoOgvbr5/BeytBM6
         jLKci0OtVIKOYinwzZ1WXKFDpmc+KKKWKTcbA/DUjy8ULodq0GdSuSmKd5EyrWb2EKdi
         3VNTjgtfadfi6oA5RHmDPkJy8zXB8pxVr1tJEh1GRvxYpEqnxg1xNqba904Ac0dsy1Xb
         EoVQ==
X-Forwarded-Encrypted: i=1; AL+hErFBIgQ4a7aXnjBUGNEQxaeUMesKQTByEFlj9/k/hsIVBs8681zSV6pjb5wZyax4eMx30ccmWJ5ZrNokq4gPrA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHzwiIJ8+E/ohK2d6N71uaXnfHJl+1pkSoCyQDZ39QAfBbBQ7iM
	XHu30bagCd2s+PD0x3icNb9RvW0rYdOiJTxfwNLgwoAujMQqMFd+mIz4
X-Gm-Gg: AZFdTZeDXz4Q7IAfrY9VasrI6J7QJvTAcLUcqyLacmSbK0RZjYF8/RLT47OIeZf98MA
	shKGE/U81MA9xdmQ0+vrlmoehxaYwKAkV4oVNA0fcL8T7+XGnMP2eC717gnPcZUnSCrTBOmmeil
	qAhh1EIm5r5pCcDwOzHWpi9smeU9t2jY9Vq7xyeMHOgd2LccuRKmEyufg5UlkiG1le6SFP18Z8b
	o3vFXZA32ZcbJlpBi3mJC53zRlP+rBy2jD2URPZUBDxDVd3SIOS9GWG7tnngqITNezpXaMzLWjq
	ivK2FFeRmNC12RTYUVq8l64kFHll01+cIzu8/z0/RFU1eEzN9TktZgwjqajY/b3CJLI/KgOkEgS
	vxgwY+9jA6p2xR7skz2/S5DJnXBnXuHCjjI9RcLa0Y1Icl//xW2GX6JAvNIZK68ZaKA2qeh6jmv
	DLQRaXZn/AZ0jyQ1YmGregzuJ6H1nuN9EkmR0hWiRWr/5rPDRffaDvpRfSsaGOqZPYTqb2ovvwf
	gYPqX8yCqO7m41VwrwigY+7wnsXoKDkG1UdvOgs5kXesR7ULnHkjHuuOV0/0JxRcsdKjNwcjAu9
	vKbhS1wtvsbOVMIqOJ+i6bu96TwifaBDkx9/mCoOae69m7doCK7aeMb6/duzkLbcrHJOrsYFgxY
	D3ncsgDlbDEDc7JglmzWs
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr107757675e9.8.1797844554190;
        Mon, 21 Dec 2026 01:15:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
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
Subject: [PATCH v10 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 10:15:49 +0100
Message-Id: <20261221091549.17221-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091555_944817_0A8A8141 
X-CRM114-Status: GOOD (  11.67  )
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
