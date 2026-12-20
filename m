Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A32606A686
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fO+8aq6r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5OfobYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtGWBpqaRqBG/pbjc0qu4ab92XkavirImWmONrGFIog=; b=fO+8aq6rqRujuQTBk/BEOIkh/B
	jsN7dcwM5CCGT6LDmzr5l81wTpCSJyW/oGttUPqIBpbenpoNoOss284p+qllWjgnaWbY+5+3AHaBY
	Sbg/3Xz/DqcEpS1eYAygZTb3F17xatxYiic+VttmRa+ag28RN15zU18GhPi/lqZNZW/gk4csQqcSo
	euLAIh2YHfh8GZAtPDWNnYt8rk59SK3Br1y0k40J93h/1EPUPB0bVjw5N+s9EcTlr9Q8zUG5kgXqr
	U3LHINDrhj+zD1JDy5UD0ONNG5OqYcyA986y4AWSW7+jcmB6w5tIaPM36SRbuEiWYH+SRu2YcpR4x
	LeAA+tJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ6C-00000006slY-10Gu;
	Sun, 20 Dec 2026 23:13:52 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5Z-00000006sMR-44tZ
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:15 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1333158f8f.2
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808392; x=1798413192; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=t5OfobYGsmMVZVA+pkRLLQXIQnwhJhi4y+nzUSBBhAea1sGK8gRgoD+isQhmrqFpbp
         QVs0I0TfrrhA9MUf/EWr0sLcTO9ZuqDq+jltBVKXo8mfAkjkVWejrbNjz1dJZL7awxrx
         kqFdSCKhrSGmogpvkc2zi7DerMDPKQwpEnct2CmwRC+kHxpMXseYxmtJbegkGd2idi7x
         rJDLAK2DNSdMeD5Gcljcfo9PUfm06vauY8g+Mf/iqo/j2K9CWow1yVucOFs52oawcg4t
         AGvigtlGGiIq0fjQ8H6Qcp5P7kBAT+UzSCpFrP66E92vVlu7sOA3IIpZh6fwrHBXPo78
         2Byg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808392; x=1798413192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=TpK9tdadEcJFXBfg5inTzGs7SLeFtLTsXwgggrisBwgZAEBay0gSOB3SeLsh7qvj5i
         rJvv9Oqx2PLeLPW9hcifb2UtCfWtvILcKVO96u//Lo5OgNTnTp+Nzmp1J3nx5ViOky9Q
         ly1wwRjaONnxyNKwzwWAuRIdlmlmqqcF+pShI+gi8pEhQIstlOIizNTKKSD2sbp15nJ+
         2wLMHq4Q+ErdcALJfeRuv4+skh7qT7LIWI0vbhdT8U6pyW8T0gBjAYXLTF6315WpmcMc
         cGOvo0jslerFQWQG9f3RK1X6XcvkUYDRZNUlEufczX/1Y74tciLx0DolNthfigRWgjVf
         J5NA==
X-Forwarded-Encrypted: i=1; AL+hErGpBJ8bRQErNx0lb+FfTZAZfimsfnqmOtZtAwGucvTbDGmnn7tnzwUaprSb4wmNVM63zZhGcATvtxzZxWJkqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHgprXIWwDgO7P5u0osKSYO6uBw9U+JriFJxu4YclNzsWvyRFFE
	nPSnMhWfGrbQ/BlSlwbG3kKSNCNs8VWEpPGRkOuiKIJ2St5syqQMO4EU
X-Gm-Gg: AZFdTZdX21WD2+JhUB/eqlLPGNnrfqcaX19pV5/kbH6NfhKdi1fpIceIxdw8+CPrf+9
	Zb7wa4yvgkOqT0DJIdgM5w6q7I7IVnTYtEU0WYmmnkTlTY/ZjlhFaiXQN5taRQW3oJarK/vSzI5
	h/hVZwnMkAliyq6Acm4LDkIpaCdXeQOZsJa0C7JkTysvtVEDWM6t8WvLPIqvtERTmOBxyl8rTBA
	CLq6iSRJK/nCfmENKUpXyCDds0R3kp1jy6GbJvwbVzsW7s/F3Xs+poudjm1/AenEogMJW0LyhP9
	v+jl5KWV1vDKaRxkxuyAofZeYZz1vkb2WAkOKEaKxWXkrePOUMLdAvxC21v6PreVy8qvvaM7gGd
	1qbx2l7xpNn64jkFvdcr7QijxZmJoIRIO2RiYbpCgKK4Fk/foH9TzTR/h/wZdcf8Jv84ysfotcw
	ZB6Wq2liCRGUQ4f6Mz4ozH7TeutlMlswYdwFfLucK8t0HAj3zXP9DC5JaKTujmg+L1vhQkeGQT0
	lTN/tG+gecRmGNmexzEk9/82dOK179boZZYF8PrijghTFDzzD57MpvMZ8jjoKQvieOwDzVsMy7J
	gw5q0I0DUemjU/qd2kdGJ/MC0MfZ9s7wRpTuaU78U1+e6+oFGKjsDNsiS0fGhZKHn/1a0PGLic3
	zozeZ59DtQ5MoR/qQRNobPrcS
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr1460498f8f.29.1797808391974;
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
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
Subject: [PATCH v9 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 00:12:58 +0100
Message-Id: <20261220231308.40951-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151314_033206_EEF4A6CC 
X-CRM114-Status: GOOD (  11.71  )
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
