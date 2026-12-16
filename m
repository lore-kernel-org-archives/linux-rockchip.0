Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3D3606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lArErJdE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO+DsZFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2s19UGxeyfzU0/cgToUuQIYc+gAJ8KP+GYm4ojKfE64=; b=lArErJdEi7o5TSlb7mwF+3ZIjA
	hhhVMgYlreTFSwpNfwXY4jzv/pYcD80FXEYTTO0aRMecS3qRfktYpl0AtV5xCU2IxQ11TQZIloH4i
	P7Vqud6fF73Y8lRu3SqlxTYcYXaRhbygJoKikU34MBGC4gkzjHI+C5YOiuuq00fIOMQpjCqfvOcxL
	bTbk0aUhel88rbLmioqHkcVooRHgqpYy7llsQcETlcX5M/Dq+BjwVO74z02UcvkMT8IAvrtQ5N2py
	mZ23mR6v7EDASB4c0Pbd6qZq/JFE51FZigxPAfqfHAzszVcxXrEVwxajD51pTUvbZr2IOsQhtYtBX
	JvWmxTvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdli9-0000000DDqw-3W2G;
	Wed, 16 Dec 2026 09:54:13 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhk-0000000DDN5-0M5k
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:51 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso15540655e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414826; x=1798019626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=bO+DsZFJJc0opd0sgyjMnyc2Ff9bklHtlCNP1xhIxGOrC1PT3//ACyW21EE2oRUpfE
         tfz1ORmKYiFzXxNKscG9MCsoDnwYjMZ+vm98q8SYLrqj7rhamRQuEH+LyTYXwgwxLZhI
         sx6AEMrMfIzbnqiu675z+iewasI6CJ2P1X1riqKU+wnJfgv9TA/HLZcnpIjT/PYQf/lJ
         aLlX8MTXMznXSKroDYE5v5A/kjIZty+btJdfMRmuP/nn+2uA80SzNfQ+ylEiBZncuHDr
         dggRmAxBCG+P1nkq5cD2hByUe/BnX3VY6noRNNs6KsGfCYRYBQaHNZD3wRhxG8kRtR5R
         NeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414826; x=1798019626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=PvlptW7DkzMqeJnz119TjjsKO5vuw7M2PCEKGiDxvRQerwbRJFpnSFnylg3rgIIYbf
         Gw7SbSZ1nIUdnvK2M8rKyaU4Tbx5SEr9ppFsFwL1lJSY70dl3ocF/SBKz1w8fRKvigtW
         +yEtcJ7a04bwHcdzl45GvuWSUSGaqX5RcBMKZk1oM1NkdT4rhg8HFTiHxJPZFUui6vO2
         gohUZQH+Rh5F2NUFGjyqz9pmIu2aYswJAmqaCSCXkhjLS9+tEBkdKo6zh/q+IjlCL6UP
         oP4G4Naya1Hi+XLueAqdJad2aDg/B4mA71OB3Pj2I2RC3X2mAzOyuNQ/o7nnV/TJ81WI
         sdFw==
X-Forwarded-Encrypted: i=1; AL+hErG0SOrfLA8HX7SEtB++sdr75b//yXiDqa9Hja45NFj5GYxP6wRtVtp7a3Dmqxd09OWF2w54toWKearSSBX3rg==@lists.infradead.org
X-Gm-Message-State: AB4q+uELOLU/U2Mo2KaLA5vB5XEJsth6x/oaDGgjfxnbUuVPzE0fSQY3
	kIpUfj6NtNluZDNaA2S/+sVUh1kCB4zh6EbF4XyhqZrokeRtp+Zndr2m
X-Gm-Gg: AZFdTZfzRJjZ4gkkgqm1BDUU/jXjM4VKC0rLKhd/J/yycJoJE4Yxq9pBEHHmrffe8fh
	W3USD8a08X/FEKCPbGzzAJBam/iah+SEjiFlQ07KOtz1LgWYN9ylj7SBk1Ud+0a5zZ4vLevdUQJ
	Sz6nt+KaDky0nngGbLcOprsk7MmfsBmM2+DP88NIYo/ELexSqxQ+qG2hMhoS0dkgY4U12eAVDjz
	9oi1rqMW0qfADJD30q/mRZu8osz3n5xNsJAWbMGKq7xnYJNC2+yfn4pLSaGmxjaRGXePnajFE/Z
	YehqFGVIJXUMSalqduncPAKZjgQmVMMCS6QXtqQvYDPLNPUGFMIMAF5JCLE2r6V5E12ani61+nz
	8ZwgkUIm+kqm1G+OUVIanlSm4cjHf34NFDjo9Dm7R+9OKFoREduG1BtzXqFh4tGJ0WfbGx0MAEh
	Tuf6EwAz4mlGQhQZ8MyqBtw3SlrDirXC35HUvc1PwtKLEiE0hNixDkW7NSCYi9KGjHWsFxKAvB7
	6cLT3JjtMQqfYmG5AcMLsBcv4/zfG/w6+YKYdzC5MF1tzxczyEG5XdT1HwmCDduGNqh7HrwLQ1i
	0VuT0wQvveuCGm7IH04Gq943ja7fP8fywvZ9TuYbh7Dn6mVSa9pvwtUuznI6olp3F6zk1fXIpL6
	BKhm3tH8uDDwwM2efo/xK
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd93a12160mr28717065e9.9.1797414825956;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 10:53:33 +0100
Message-Id: <20261216095343.2504526-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015348_141772_464528D3 
X-CRM114-Status: GOOD (  11.85  )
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

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is an enable
time in microseconds, unlike regulator-ramp-delay which is a slew rate
in uV/us, so set it to 500 us (the RK809 enable ramp time) instead of
copying the 6001 uV/us slew rate, which would add ~6 ms of synchronous
latency on every PD_NPU power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fa745facb 100644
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
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +622,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +727,15 @@ &pwm8 {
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
