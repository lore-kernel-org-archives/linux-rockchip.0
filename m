Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD0B606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HKiQuGGM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=fzw61f2W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHtZB+vT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtGWBpqaRqBG/pbjc0qu4ab92XkavirImWmONrGFIog=; b=HKiQuGGMxWhnTh+e3GtYCHfiWY
	juviwK2f15wpTAZIWb5EWpF+alzRk9ht9e3Izkmv6KKUWlHHyhLniJ+jBOQcqawJfcxeTAKB/QjiQ
	Iu7rDcpl5JLxhGIAPRnSuobe/KxE2O8EuUpKzwJP7eVYo1ajXlXFMiSTyUJ+eicslqqz8tR23uA7s
	kDn4zuXacvFupilyYShylgMMQDSwcdEBlGyfULgXeqn0BQJ5W1I5PL0fZwpp+aVPQ9J7m8nncyTAP
	DKB2hJxPDiNqpbVvnDf13PUuqGPWeBCLSQclENPAb5EWUsxF4/lQieEHg1YqmKRWWMEx+MmjAa9Vp
	kxn3nSEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZV6-00000007Yz0-0jFD;
	Mon, 21 Dec 2026 09:16:12 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUs-00000007Yl0-2m9P
	for linux-rockchip@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=fzw61f2WlIKl/qspQn66bzEU5J
	O/z2EfX6Qg8BGfKDOpa1Qcef3YoVnYVrnGVNVvJaP8ibN4z37pIDUQdh5hu/UI11jRip4aPk83Kld
	EE1ADCXKmrnt8i4rzIeU+hwsyUHYUwe0nOUvqYdDHSQwbXakLar/SksDIGzeJ9mSSMiHZmhSo1PCA
	HLOTRgQ7PuOzYuU9dHnE6WaS+Um1vfpXun+qSqCnEZO37s5/C37C3YGav9o3LtBb76Jit0ku465Gh
	Rb4iSqwCYdw0n0gx1jYfLGmWBDKOvcbY2ZSDGMvSU+gclCBP0QcFxndVrHKe0XtDqx1Fj5c4j6lNI
	3O4AIYBw==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUo-00000009yPM-23fF
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:57 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so729441f8f.0
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=BHtZB+vTJXEidBcYaPeR51emoPeUwAR4ev1YqHgsbqfizvG3iSBI2xgNGLuHCxtcsw
         NLm0tFj7OQUEoFY7M0kvwm0nBRUirTm6xIRbI+y0EiUvlTaoQXlElruprrAXCOrLaMF5
         7w8lP8QRe9RSM+Cby/zHoNbB6sycEvArOwB3yrHR8txjPlknpI2E7tJ/ZJEpkQ6Q8Uph
         ZoTyOOsX335aQcwq9v1iP23D42gjMBw1qnfeI41dDYxxJryBtBI2dWc5h0RJXBDavdYM
         jaQVBMLFGew3AhHh/aDmTIyufQEQmGHkdADIpQvL7Jnfw9KdXL2FCP4fWT5X40xRrh62
         8NLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=Mwcf664xL5dK+hzAaNwecJkq3hemOeWtLbhYETH1x4rQ2QS+L1JLhsFAxy92+00Shb
         jiGV8vZJ8zTQnrfIO5FXgoAkqrXEdtmvM/zHk6GzaIOICJLFWArkE1W1yZlmwysojAF3
         Qdul64YRYAUF+hhiRzv4UisR+wOVYZ9GWhQHRPcmHRKmrwKLfP6LimU5Y+wNeKt5zJ5C
         zNLTO6kdRiUbj8/4LeW4vx9qb8Laq9jLR+fEv+lc6l2eTkXJrDHF+1Nll3OBv4AdMl8/
         vv3+oQGFhFRpufcFS44yKlsyPbtRmJR9YlpnmuTikzBHTUzt9TZLBO6SprY8P0dKhXfs
         Kqpw==
X-Forwarded-Encrypted: i=1; AL+hErFLST0zHPCsGLizDt2o7KBVAo1ks4RMStoBIA+7YcMiolfdrhfWLEXca0XayixseyhyEa6DEhsEff1X9tTwIw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEErG6yEJbjdwfP8sey1z/pqkhRJzS3wsPkrOLWJMeAAo6MzvyT
	IWOF0R3knTyORPsqUnb4bhsVqfg+8VOONgMUrdG91kdOIpOuTn5iHxcp
X-Gm-Gg: AZFdTZdtwZZK7aGP1sJRU9J/9t+zMURwPRTxgvpsWxaXJbplS4ZINg/xCbNFEAZzz+1
	u3ohmBRZPJo8u9vLBcYUWeEpE3jsq+dvW//GUPNmKiiZ8Gq2p03EYGhb2vFhrRT2ID5s+EAi5/f
	wQmbCSaIJ112C/soDIDPImk+a2VzfYjNPi8uJbKnAWhbuzLkzOoy6sjLwMGQibURFoM54hMTMiW
	3axdsbbTBrjaktNe6DJswW9YNHctJmptFyotHUzDInHJ0Y794qOmHerUI2+QnZwQJkmQP39mfi2
	BE3+AF2NLXVhK71LZS6Adca+ngUcWmWN313Y0bXbaN/r1YHzKI92m14hUz5ef8mqFj94eGEAlj4
	qJ/M90OlU4VrVD++/qwHplXKN8RzjclM3H+FnCIFEDqtu2O0bxrwG0T12uEoKoWIYBQzlwZvyEh
	hM5ycNYUgjDS9OgKN0cVjR69qA7xiPpCd8BZRD4ZfuDhsnq4Tq9KWEqfdOAB2V3pl8Nb0FVhzV2
	xpV6BcgCRsxiMbZidIcEz3hHLMNrnMOq+htTHPPyY0DVARwTHK/NiViJ8BuN0moBO1YkuojCdjb
	8C8lqEkvNOEkuh37bSo6qFCWYBTJwD9wAzoqG36Mn73m/Xfmg5MPHWL0Xb8EqruG72LdfaBL4cf
	nEps6QPT/PtilfoI1ic+8qO5JrF5ia63341TDBscPOg==
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr15032258f8f.21.1797844552843;
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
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
Subject: [PATCH v10 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 10:15:47 +0100
Message-Id: <20261221091549.17221-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091554_545443_89695AFD 
X-CRM114-Status: GOOD (  10.96  )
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
