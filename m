Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19958606A33E
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jb4BIGzS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkA1Z/iW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JZMGaHZwswFIEfAnPxfdny2z1iZWT/a8vI3X2ZUAsmA=; b=Jb4BIGzSlZFUN7hl/oM9OYvzx2
	qRq0Uf/tCFGo2LTG12C8KGC0HNjsSi1JOkYb957Tzhshjiv9AqI+VSmwieun5Hg7VdA9pa/lRj/Cw
	41LtrP4J1AO6r9QH+6VpqEBZtCLbYbjwh20tDrhgsu9BC/Fx8KpKOt9tFW9joAahCQ/n2hiE748T8
	YRXn40D70rPN0ai9Qi2JTpR+0LHe6r5b5anLzvRjEm44tcI8/rAOPyVmt/UntNYmNtSXWY+k21h4A
	kexZpf1bbV/3mEuMVfr7pGqoH+r8N4dkN63nr2GEyS3OD2G9W2/51zrUNKotm4nvvviunsjn6Bkds
	J5hBgcBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6C-00000006slm-1TXI;
	Sun, 20 Dec 2026 23:13:52 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5a-00000006sNH-2hSn
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:16 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36400985e9.3
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808393; x=1798413193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=ZkA1Z/iWKntST6vNKtx4i5StEpHE4oGBPZZNLES37SFC3CrwYw6ysHUGwoJB6YJcF1
         RpFlUvu2xmDqnEu9M4GZam+pc9gnrSnFffQi+qktqoOLa6OUYKJRqaW4qSxYeqfCXa+w
         G69ekVtnAVzlEDOe4IXp/WhgHW257VwGv7cf8SzuY91Z+QpeaDz3S/jd8AY7tIMcBzWp
         dqKytjakMdu+tHcZK8Yfn9CNOupFFiADDn92/655+KYcRIcRkOdGDNM23zR5g4FO76hi
         bOcpv7WmraedA/+eBKY8eMHBVXuRD9HreY5KUaia6w4eOGRarnD8HeR6kT5fwXTu3t0l
         mNPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808393; x=1798413193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
        b=MNjeMbOy3je7ftXmByz7rdulFt2DB/FdzC95NCGqeepOMj2UB1+0joRlo8wYZAFvlD
         PlEQtInsP13UowjI1GdiNbJ/tlAotCDx8ULaGLTw6bc9f/9fACj4IaHSjuzTZQjXgVjA
         bC7DI2pVshd/v2j8/3NjkiifmXvBAGmjg7TH9CRT8p372C56E6PJV9UgSttcSJMblq0x
         V3RHW1nnb7LCYiQ6GMD3YEaet/yftYXeRVFdCxe3BV4cXxP8TcCFYm8PPzcCmgHrEF3t
         fZ/AAU7cOXNhcR596BSc226BxAFiygjwVA7GssDgktRNVN+ilbpOKvzj8yNuoWRxunRc
         UX8w==
X-Forwarded-Encrypted: i=1; AL+hErHcrT8o+ggBjBUHxD0GM+AHJjvnhO6yMuLsMLkomTsrrEzIZuSYZxs3jyspL/nyv61KtsuOU/E0uz1zQGfFkQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEqeigDm2TJko8AwI/Q83918Se9c64TMM/2WJLwu5vWmvmwuzzR
	+GpPiX+EkT0r3vBkwuHnJiyu5wozzz3ejxL+zq+8OAme4ngqfi4DFntQ
X-Gm-Gg: AZFdTZcloXbraU6yIZ9AFT/PSLf2IdER0JFo8OQCLcISKLNAdAiCvLVntpQbUoOZ8km
	DI48Y9bbe18SuETESpP7RcYwTRUbI45yeArsQ1q2pb0UWudDCiiE7Wpf1fHMNPDLh9WznDe7z2o
	bihsuE08iKbxPaEtO4JFnYMLR/EDgRxT2CllhQek1zUv/PqOBWfJYY5+cwSEZ+dHcDfd/lOGq8c
	eqDevG2KlRN0ktNCNDNGR8SwGziOVaH1rOwsry1eAeHZu7MRIhyNj6p0968UpyWgk+7/EroYYTk
	FKiMYRse6yt0p7Rhs7YinFxrGXUAZnvuV84cstcZnWfk1Bp0tUff8HP6bm6//POaX6p+CVppbIA
	TnSLFuvs40S0YmyxZUNj+7n/a5lZKZOS580x47TeYelmhVRWPnpMS+i2Qoif/PZc9CIePY/MX7r
	YNDdUjYlCCIc2PA9JjlV/eMNedov72gZqstApkBQZCjnpfkm8M97dG66398nqUM/xoEilGmI6o6
	EVNlsbSwJnJ8uMvwZvhRMX//CNRFMw11oWPH/7CFIi6bPQrkrQmRDBTugjVqtKlxXINU2KmJgPt
	JPKIBV0zIuPW3FtYrFttYYXNxy9NxhssBi43dlmU4osZNvpGTo1MQwI7pvxcDWDWpz/WQWDVFja
	oXojiLqdcMa0YE/BYuk23w7z4
X-Received: by 2002:a05:600c:198f:b0:4bd:9711:25ca with SMTP id 5b1f17b1804b1-4bdb2482212mr98840845e9.0.1797808392956;
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:12 -0800 (PST)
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
Subject: [PATCH v9 04/13] arm64: dts: rockchip: rk356x: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 00:12:59 +0100
Message-Id: <20261220231308.40951-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151314_779016_4E0E0A11 
X-CRM114-Status: GOOD (  11.74  )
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

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 arch/arm64/boot/dts/rockchip/rk3568.dtsi                    | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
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
