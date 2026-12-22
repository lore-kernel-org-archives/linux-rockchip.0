Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E64606A336
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TgNm1yD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfuwxxPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtGWBpqaRqBG/pbjc0qu4ab92XkavirImWmONrGFIog=; b=4TgNm1yD1BKZ7lS4shGp0I5ZIQ
	xh7wZecunr4MtW+IXLAofrxRSgXU06rGR2d8jZW22h9JRk21WayYgTK1Q8SqJ760bBYiEWhVkuTx6
	Xxuu58kPcLaMCYMaFn9g/jDSeddGhyos0Q0rXZmRr0G3ORr4DVRcM2AXtm+o9WoVPVkG3wMFbZ75T
	SmFEidaC+NBilodNzwyGfkqYUrtKkBOxkBzjAtr13UIcDHklss1gvVL3Z34knJit2B9IY6VU3DY/1
	7VWBaqgrQn5ntbakpXdwqv9VjQ2m9MOXSZAiojyPFPkF9z6ehIQxM09r7jGhYlmoBO4tNOTNu7T5s
	GK15ZEoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4S-0000000Ae3M-28jh;
	Tue, 22 Dec 2026 12:34:24 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz42-0000000AdQq-3vFt
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:00 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso4859025e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=cfuwxxPFJeS1PLwKaAJ6aspP9fmaOnghOINLz2Iud8zyuyllOb1vXm6BYbwHMidtsm
         ccnVByZhlaglRn7V146hbOqE/AZn9fLnptll7mKd1XlNuRjF8aoFm7V4KToRuCJqfpZA
         X3tiNop70DdErXRI+eOFa8jxq3ejuNKtWZ6iw3pxlufPJe6wp7qy9BKZW8YvPL8S3g+i
         TIMEZTvmJgyF3x5F5XqM66ObfErE4sx2jU3YCIYTSBCDKHKuOdLiSU8a3WVWCj/IWTR0
         Hsrj5ax/8OOonGJWZRE/DdMOat8BxMwEF/0O3ilOK+x8MANqifIIv4Htzbj8EJQ+Ujhd
         SitQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=MOidvBuk6X7BQ/xvllXpnPIgBx6mGjQk+PXo/JyAdLZrOt06fVNnYQx5pCZdjJiqUw
         N+EEsRJlPcsZTW890wWLAj8Q6ijxevXR+R82xQC4bsoKYA7e799zzAwBh/uA6VhV+2/z
         rzgbOa/0lKxGFsBaM7kVQdux7WX65V07U/NUWnEom9EVzGmwIk63YOlVV4UPkJ2tRo91
         tuxbgYUO/8DKfsnh1M9DdHQ7Q30xxAVU1T8dAc4ZbdqLELV76vbXZUYqkzIxackJmjyD
         7SFCQ4lyJNgoAg0xti6U9ASCU+MNjVZfikeADHEkBTemWo3wyk+Mg3pjZGqmxalHVaRB
         1zcw==
X-Forwarded-Encrypted: i=1; AL+hErElUvjhJ8xDQBAL/3EGGmXFSZmf9v5RugMYxBh7EJC5HIhCkxQdWZfUB6BDWUVKnRpywZ7+qr0oqiNzAi5ejQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEX02mKwx1c7gW5cHoQVSWiemFdkzWWAUdvdCkEVCqmqcOzCtWS
	WyEaCIns2KHXEnrWO4bsH2l0p6NJeiRoUlliUC04KjMDIxRkKXrrYxbp
X-Gm-Gg: AZFdTZdVszbTQjtU5HNrHXGL+5h/i5Fbka4vUSVwnA/wSDqkibFkY9UiiOo3cOFJm2G
	RNNVvQL4Bd2bCqWFT/Chxvt7fxtZ32F2RJmXvVSwcDr3tYjOG/dZFefeC+7/G3Kj46zw2jlSV35
	nUGaEg/Pldpm31fQzhgN3Nqlrp3/8DQCMuk58EqOqiEix3CdAuAcGMiqF23zdGq0TvJDN/hgx3B
	wXADlF27cutNcnsEvhi9bQEgLnf1hCu6VE+r0EXiDBz08vKKmljgGt6PqonLsusD02XNOiGN0xv
	s0pUkABH455X+iw5pAOeQ6m/TQN9Sy3b5m2NbczaPkLjYr67KmTRUQXCM2+z30K8eRRvFjr7kri
	Uxg2kKpxhtilDjHUY2OVfypB5/wTyv40e8DF37gSWpclsof3AgZBEixiUU/iBdIlCTqapy7eNOy
	sZr/2r/Zt+3+ZdoZKk3jiDxCHxGi+w/KxPvW1PKEJfCV8uga8+WzF1UlVWzVmV+qJxurTrGLfMQ
	4XaCHO14yJd5bm2o4ZbSPZMjk0PZ1BuDm5QAtvR8UskFg2cHNdwQTYt5LAEYZMWujcnUnYylMaS
	x6qt5jUky/0Uz06n6jgbeAStlI6v01mWKMTb82FaE+FXMaiDzfGimTZKmO8nRWqAfPdj9BpEj53
	fIDTwFhTaeRYCgMl2gPZt
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr30428095e9.30.1797942837207;
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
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
Subject: [PATCH v12 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 13:33:52 +0100
Message-Id: <20261222123354.89289-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043359_555695_946640B0 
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
