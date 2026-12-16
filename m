Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BD3606A6AE
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=anY305GD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlqN1Q16
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MwkXqCDUs1Qmdix0D3a0ebVqzkjpN64NM2AYIQO1zqY=; b=anY305GDK7H6M3RbMkVvpreHBb
	3rvuDlFnEuozLYxYie9MlSXOmVFuUC9vpzKLX4xDJogAo0dNqU9C+/+QYK5re7Zbp8YoQm1T0DIx4
	Ln0VA+pKX3Iz4wRp6r+9AhhnnD7ewrKEP4GO1bB7mpbIThbP4p4s2rspUZuxp1lUW92CjmhvZtcoc
	mQ0EhzxMJFfattil/j/1y4KyOx8z6nSJryEtoZduowazK1Tsnpe0fh6joT2R3Rh9oYo59MENSr4ja
	x/auYkt6N+GsV9kbsB21Zn/sfsbENUCQOACW5DeS4uC+kVYwKCKm7d3+D64iaJVdS/ZplJQvVHtbS
	JTv901pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7E-0000000Cu49-20IL;
	Wed, 16 Dec 2026 08:12:00 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk73-0000000Ctq5-2D2P
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:50 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1289961f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=HlqN1Q163RZnA+0CP7c2w6gylsH3XV8OruSeCNz7nPucMYAKaWPCo9OrFMbw8DOzvS
         UD+5X6qXcLq9ubcBS8xFsfXE+pvcMXD44Gk110fRGBTQPIktrZqJPhGfxNpkj8LEO8eV
         8nHrahMSHfJpaUNyPdwxCW0hpUNBwvJ16ZQJKL9guUQNURQPyaMzHPQGMF1V7XmFWtNg
         XnvVjaVREIoh1NKQd1wDyYcl8PEkfvRhgSn6jf/M6xfN57goxDE5z4+3H4uxPn93cJIr
         9L3lpYdwUGgbB0iT0hoSx5xJdtEs2rxgmBwPlYVE23gMTKpi5ad1YF9uoC5e9uxQCGYd
         qQTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoCZECPIuMrtVwu04y9xmWUBJzcSTOeZSnesgqWH+30=;
        b=ljBm8KVo1bDlei9PStrJikF3FjVvREHMHii50O3LP9QXPA3mDbpjQzXE0XZx1ifV5/
         U/kFOIXBzvgpYBUl9NAbKxDX5kGAOq33jSRbjRqlJTm1gOazQJfKNE340S608OQ83HSh
         S2bE9uF8cdDAC87ECTzDR4dnLNLiVJqApJaD48IHyUoXQIptz0sO/6lNga0yxXyhkhso
         AHa90b39tBKj+p0R8S+PB2OXO3fhUo6GTBvv6nDtpj1+6LrKKjLzwKcRBi2BW6I++P/E
         +D5wyT3wAeRwJgjVRcHyKAx87I2nYFMHBUZu06vXBDPOEdqYyH0jTkMTDp021JOk+3AJ
         K7wQ==
X-Forwarded-Encrypted: i=1; AL+hErH01SYJNrIGP+mdpEjqEBVVIQtiHv2E8oPjDipdp+hnMOhCDdQQRrv5IV153MMEtsV9YaU4JaaG6gC097huNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uECRJKHQqEVDqQeyWO2x1qG23bmZWjiQ6Z/sOQia1DagDnGzFf0
	tze7QIZIokB3fWXRJGLZFSmEsbv1tQ/lYDpD3mkJNKsqCPhAqQrq8NZk
X-Gm-Gg: AZFdTZf2gc0TOiY8f6vrgH5GUl5v0LvTfpLnYGvI2hQc+F3ui6fASmllpfegBqLXOBu
	tot9vl+gR/R1Xgz8hoaJgUjLdlR+UswcX5rwJF8ZoT9n2FWMhDuZjWn5C4g7/NecaJui5N9bywk
	Yg5LmbUWdRowAcLEtPN3qqaYTw6yo+6yRSnF6lLWQuolC/KWlBg3xtor2oOqk57IsRekHdnlHHV
	d1GQSSyyi96u3PRlI01cifou6LRIrOsnV6B+cDjkvaxa+DSXMo/+V5q6B/SpubNCdhSj/H9oUw/
	DxPCSqT5D++p/s+I7EUzcL3AZ8X1scYrqacCZhHM7NV/Bbp340pjNM/KlNnvZQ04ZmiEDwgERqP
	HwoIs7bRkytQq8nvssaMc072jA0XW+sqGhr18GKnnvLKCFCetFzui5mMx0bZ9x2z1bTANPdA6k3
	SNxC9WKtVFT6CjULVmhQ/te+IsDY2Eyb1XcoPIWqHkjxmjZ2L1Jl/DtgrXqcHQi9iD+qANBQ8+T
	lTApskgDjH/8cUe3q9qOa0lQsCq1Z8PIN6/MtdKN7CNBO8Ra81wRGjr0DskkQaDguy3U4X27DXO
	VeZe6TP8jeRyyGjleaFouSjgYapZtu8mHphcz2riIPbABMmz2vpClfrKejEmGy6NVx/tnfTy440
	Zp7NaD7VF/cyOsUZG//ZQ
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr2479194f8f.22.1797408707819;
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:47 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 09:11:33 +0100
Message-Id: <20261216081143.2332759-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001149_588881_8E694CC3 
X-CRM114-Status: GOOD (  11.24  )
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is set to
match regulator-ramp-delay now that the domain power-cycles the rail
dynamically.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..281d2c08d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,10 +383,12 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <6001>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -852,3 +854,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
 		remote-endpoint = <&hdmi_in_vp0>;
 	};
 };
+
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
