Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610E5606A334
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=snyWXq3d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrg5VPKF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtGWBpqaRqBG/pbjc0qu4ab92XkavirImWmONrGFIog=; b=snyWXq3dmpGMA3HmjzAJ0Rg8JY
	cZ4/3/OtgI4KK7t4mwyF1wEC9NDwWLDLlKu2WUJNcRjnN/8rMjD/X/Oz9evmAgZ+daXfYLHWPrq/M
	o034ZCsgAf1G1eMdjZsBePfN3QHj3p3D/ocVatQh3bh85GUizm71gKSkydHzXQS35ANh+6XH0TMB1
	ZT8uB1mjgR8yfI8V5xNc2Hjdf1ion1yYFHxBUR0YstrCbd2kICeUzQMrtF49DosWIwTonaEUow5Nr
	q4xIqLcGopO8i0p7yQH/87xTy7B+TiK3eTGwCE9Z1MQAcr3r0xYM2UJVSZucByH4gXKKZON03fU6f
	L2pYuzlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0B1-0000000AnIG-14Ic;
	Tue, 22 Dec 2026 13:45:15 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Aa-0000000AmgL-0YnO
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:49 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so416342f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=xrg5VPKFsUSzgNjfPtxFExMhM88ex4MyrK9aLW587Pr4XKHH8ZMPkTw9BDxSUbqGil
         CaPfZXusLTcZCv1pvImC/2rRwaVbQdf7eOrbmDtZ65GFLR9GnQNKrAmCg8Xi8SUsypq1
         kiHSjSArBklJmkIgDklcUY2BWkkB0gGGyntDy5GzzpxNUO3fqE94xCCe5Edgg2EOoExN
         Bc5xGgMkQzeg9Fcuf9zf0exGRms+ANNKgr4ILrf/QipO4hx3KPOa+/jHw0P2W7RB3IO0
         EMD2pK68ADVxMA6pp2Qum+vA32i7XkZvRa5ENicc64e6SbwXGeyT1+T2ZQNOcDJfcRxJ
         zTjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=v1II0OLz+IiHusmgHY985VgO/kh/wtIQoA6NG1pyICLVYyJK6Ydb9JmSe0UHN0CIES
         dykKn+P6umPMQIVk/TDSfnSabZjYQXeFmEWEiVhW9oMdt+7uflyBCoeoUX1Y97u8+eS2
         880GTFpZBn1e4j4So/VO79+pUaB0kgLRCPXgnXpaeMrxHS6qUuubfPLLuA9hI6MF4eA3
         Zit6DTC7+EC5oRew6DhSN0M8ZAIt85MzssE5aEdTRIYNVVwNG5yq7VkBdsp99UkDB3VE
         6Nh3ecehFNg8Vta7XjgOKL/yFIbqnhRjmClJmNLOp6q1hMnCCRW7lF1dlp8MlUvlErHi
         BG/A==
X-Forwarded-Encrypted: i=1; AL+hErHbXokiTRnWsvJBVuL2b7Qi3+WrF7IwBDvQ0dM0Ywyk7UQy+f3LZZa/aQ8tfZYayVa8JpqVw2e2W40tff0d5Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGDhOy0R6OKPxrBPFxv3rqPcgZ1jkLXg5xcsAw6YTHZUeFMgZJu
	mfRtTLsVcrd9SRtpUjUsAAB6XZCaM0t4ANn3jmQGFuwIa9lZd2oiG7G0
X-Gm-Gg: AZFdTZchcWL96xAWjWXHjCId1nLT+EqORKJS3gv6F5FU5Zg4k2V+XWQONCI6kLjMPWt
	4irdsib6sj8j3OSwdGwWmAApIhffKatqPnVM8HNuIYQAHLxjQ/viNFegktIvmulUbMMFUCbX1Z5
	pMBeO0+B0mqlNDLhf2Pl3C9TPnZ2HOGgqfk6U4zNAbhMCgF6mAbBIyk4BQRcnO0gsjNj60k1EQ6
	sjH6ZtnpsMsfzB87lKM7scm4RhKN0oVmzHD+n1482ySsW2GIhBykbLbs21zvQY6rapK2e8YqDc/
	AJl0SdqK98AR5GKhW2M9X0/nshHNphX7zgVlV10osvXUOmeHUTJYBjrPFwNuuf7ZWjuA8UUay19
	BSrhkyu/SVWYD0PwbSnD/44UJ7wrSrx0Y+YGRpQ9PMFxtdcZj/i1AVpi7iQeePwLiVaxnhswpzt
	5V3nUeKnGchWji6J2ULDBg/QETi2tBLpEb/RtvYaxrMg1qERz4Scg0zldch/eW06n3CJNeDTlwG
	yhhiJ3nwFZsr3pNwjZo8ra6pwOQD45hG8Ab4iM+l7YmQO4MN+/liqMe2OylBRJiuwcM8QNu4J9d
	owJL0JTkRH/eEaeRkJ83oRFqFWZruu5LBZtvjtASNhBu+7CRovoUzqYhNQ2ffJ9S00ZoDCUDVZv
	sLl6fHzDCwjk00wa6kz2ijynVkshmb6u/TZPo9El2Lg==
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr3009608f8f.18.1797947086376;
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:46 -0800 (PST)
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
Subject: [PATCH v13 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 14:44:41 +0100
Message-Id: <20261222134443.120120-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054448_189545_0A6DA57A 
X-CRM114-Status: GOOD (  12.54  )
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
