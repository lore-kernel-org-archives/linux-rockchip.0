Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5A6606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kLVHuSdD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HhyHx9mh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2Xeyy1i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtGWBpqaRqBG/pbjc0qu4ab92XkavirImWmONrGFIog=; b=kLVHuSdDlksfMIGmA1FqpU2g7p
	h5OjJY/c59BpzMWmvstSUsajV/CSOeAJc3GSyeiY/PWUS0vWFf8CPTip1Igs0GkAHUYDZx2UbRFXq
	ZHwVy1dwX7JAoh1PmdsWy8y0W4R5S+VFMmyYioyP/c7TrgXYrt3caw2Nyi91oP1+ijSbD6B3ild6p
	I4Nrhf9aHMphyqx+IX7jG6k7n4lFCms4EO053NGmddLe1/niUo2PHK4Pxhs4fClqX5k1sFrpwspV9
	v4uZ/Sm7ycgAGGgd/1+lKWPyhF9VRwtoX2eRBVLLjo1/dwcIWOb4E4dsg/4oAIb7xtMBdbqSQUd6m
	ihkxeNfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2K-00000007uRv-2O0R;
	Mon, 21 Dec 2026 11:58:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc15-00000007tFV-24Vg
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=HhyHx9mhEoYGwEB+LH3yNZjfoI
	P0Vv0DKqOCX6X6cAjvE0I2iP8GkdjKBoxel4h7KN8E4jOCdAZD9a6a6qVhasZKSmVjbVfAjAsQa7x
	YFnk96od8OPubUIi5z4CjnaA5LRLVkKHAQacTlgCRfUAO//G409vaWI0+D5zBIHBavAPNLMsZv717
	w0S4iWarelyXDDSIQTCvTKKIiMKE+YKHYbgr4tVd78Bt+g+iai29/pabO6kOpOAHZi/TXEqpimGgh
	gmI9JS3n0epprNTTXT5kF0IEUaf/YxCu2bYpXSWkJei5JAqoPI0uR0KI/bvQTP+YEYrPQMNmCfE+Z
	PmIMtgTw==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc12-0000000AQ9B-0ydO
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:22 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd999df950so29422975e9.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=J2Xeyy1iAKZ4jb7acnglff0ruDb4+NKeKRa4R473t6N0NMLN9/hgD/+G6+zvyLNYgq
         DrdDT9+Hir21kcjS0NqSLuDkbbZrz0qaUDCL7TueUVVBheMrGcEqoII8u8PDzt6iVMcs
         ru8Y4UUCo+EcCKn3H5BUlpXZPO1wJqLIO2D4QrWKBb9vnfQj6NfHri1y1CYlyFX1HbP6
         qkl0jGbNwUyqXIlTYQoBI6G7q+N/7uNG/BUmtxXgTSyN927ohpBXm6AjjyvJGzJISiD0
         L6uKKnvCZ+V/EsCMhCYclFJzdJk/AT3wPNtIjoM5RyoeJFwp7g/IBo9N8yRU9LLk/QgZ
         74DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=rLVM6vkXaz/72N9ZlsdGsgD0+uP/fPpD9ErHshJU4+58uVe9FwxtPR3bnnrzXgKYkC
         fyeTsp3DGZ5+LHy+y75aC9lq/HoMN7mfnehCVzjLztBej9kGxS9dd0fAMq83tY/34lUU
         t1/VTXflaMGSTo6GiaNEQtL1Kk1EMi9B9Y9sUSE9XaNBmRomXbnZuDanTkEV2O8mTlyW
         R3Zlw0DKGz9sNRbN8RHeLpebUTPppRPjXeZ1IdCwTgXD1BtsQNEkCCx+8C4nbkjDKnst
         2TKp4J2bciNzMKDjntE9UI8003DbcVYm0kY2PemTAtKwjdUm41dwyV680ZfxHd+cGx6x
         qdvQ==
X-Forwarded-Encrypted: i=1; AL+hErGq4o4LlBj3vMtiDVt3wWY5J1JlcB4GBkRUbpFRu4zebv/TqahPd7cOwDH4Wd9tY5DxDIEWg81ChKdNOfsN/A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHu3wm1LyKQo9cXpbP2ac3/4Ma4EUYH4AjhFk/Iu9ZHW2mVQ0Cq
	Be/e33TlXy8LnTsau9hk+Td72qcTR70SLRXBour/4Uygt2MnHSdCzcl6
X-Gm-Gg: AZFdTZfKJiSx/s0c50zOQuj2F74wxZ5EKw++dmS31t+XU5K5hj4+q5KVVMl1yL1baSM
	XIJCTRTpWDzgtFUJ3szKwfsGQ4cesapVIjKozXuB8EDxKoH3hb+hq3yFX4chGnzDQLcfpFcYFyp
	X0bHQC7F+oMKJiVj6XhOyw1bYReQD4M4GvD0kzRDgk74NPpbXNSY+I8TLVhFdtxD+o6UUZWyWkF
	68+cOdGCvOI+88w74mN8B/pK9+zjebYULaH/58Uqq9hP4pRot8Iigr/Jxwnsen7oRLoduTOFVxX
	nUIWD81KULgF2/mAI6E8FfdwmAPziFrUE20gCp7xjFjjCSiVtS03wMs+ycEbPvHW2AYEhr+/766
	0vzbC3F14dt12AubqVsq9B3CO4TtzdQiHFGRqHUIvjs5fzbff/ZNSIx2GOerib7b214uBrpJtlQ
	varIKAiZ0z2Qr0Km7JpXK0ozKdLX66NlYaP5bTlGhnI3lonl10dLHTFW0dfk2ZJ3mYbaRQDHKe2
	H2P/pgJ1pKT9VJoncSWifaj8EFRozbI7srgfau8kDozJ63sS1Mc1ak75U1U3sXRqvUSJ1IHoIA1
	f9NIqO4lurWsPSvcIZvEVbLGIIuz5+GukxyBFCIXNI6Ycye5BoYdACSrH1hkH7ewxZRuljdhxPd
	LBAOPjwcQcu1YzSnGvRGswJFWApX0XuH3yWH3bhNG+A==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr111113035e9.7.1797854238419;
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:18 -0800 (PST)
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
Subject: [PATCH v11 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 12:57:12 +0100
Message-Id: <20261221115714.99826-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115720_406305_FC3903BE 
X-CRM114-Status: GOOD (  13.09  )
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
