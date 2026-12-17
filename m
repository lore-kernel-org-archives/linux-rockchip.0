Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405D3606A336
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZnqV+kHx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=paqc3/lO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0OzoEHu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtGWBpqaRqBG/pbjc0qu4ab92XkavirImWmONrGFIog=; b=ZnqV+kHxmlLGdJMb0QvKlFxe7y
	dGkvFW/DsscEK0Y+8airnmrpCZhxjS2OjVgoYXQvL2NA/ISrZqzFop0Ac5CKuaUAuXKMuFUl5swEv
	4O5m/TCi6pNCSqqdPl5nPQ6SXST1Ks5Vh5SF1Wj+nNo8oXRDhOHcel/E9FpXr4SDHK6DqCKjo2lBe
	rwUZFd4r8bwqlV099kq7fULK0fHLQO8VGLYVLCZfGqGXNbZg/zrc3Nkb2tzn6gLG7FopXzXHDcU/L
	//lffp8h3X/T8X2IzxhnXZ3Ctord7AU/2BZfIcVleC/CCg/UGCW8koZpj/qIN/PHNMFsmSEH4WN3j
	FniMAwxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCB-0000000FNlE-2FNH;
	Thu, 17 Dec 2026 00:18:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBq-0000000FNQI-2WQ0
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=; b=paqc3/lOulJl7WYT/ieBbJmE0l
	nYVJOndUeBPMs4KES1cK4Zy8g+KLnVW0f3PaZSjlKE0jJFhSOlY+hFZD0brRAdre/9Evh0GGbk/uv
	UW+1DCFNzn/pdoiInYbwkjqlN3XsXVCO98Leis6m2QNS22/CGT2wNpj7rVtFoqnxgn7YH3by4mk/z
	DEwmpcFITIQAvHhvRpSWHltPM/hlYH7hToniW/MDdaXS0a+saKvgfV8IDMgkw1uDxjz0BMYmpFb9E
	MELbyv2XQq71tfkp+PFglTrHCp/xyIGGErxlaMo6me2jglLvS//aZ5oFO27zbJ+3iL10aF5arVmMh
	k0Xqg+8Q==;
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBm-000000078KR-0CPU
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:45 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so673f8f.3
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466660; x=1798071460; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=p0OzoEHuh38PaOY1osOJKvj4B2xwr7vUkAxVflf29IhIY3rowG9QfM9BR6NOy85RaE
         jgdPEeinKuDiJoTHujcXBOgIEI/dx/FwksDrWLglcYjBHbfNz27d28v1GxuHcW1KNHvn
         Rjwqoa7frSzLxg3njMwgWojBZm+SPI6eTlFisek+AOqSsrIbNs6RWw6pG2dix2POlNeM
         tEWOELw6lFdvu1G+l7B2fG0gyBiUq8s+g0p5uFXF4u6gLIP5GX3uuHHPqihMyUqP/GqG
         ka2tmVwI85eoqIRWrulM+1Ha/IrZhj78VXTOJHt0fnQ0MDmanDU+VMgMJ2nynJFZv1+Q
         lmbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466660; x=1798071460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=gr/7S2iIfGzd16ACwO+IwhaXdV+C3UoS1C8H4wkGJIYhYLmhzO8m1dY0KOLcSz7/GS
         F67dbQ35T6d3ovScwqlPfA66iGRBiDr4z5Ya9Ox8Jdpjy18BDxtpp3BI3w7UXqQrd60N
         mg+EbBPYbLTSebR341PizOCtMc/eufLWy52v/XznLE9dbhEaWV2P8VGa19gcUgei7aa9
         a0hARo6gjtGOWjfbEoiuXJcFWG8mvUPKn/HbXZnWrRO8hFufBypdrsuHDZc/+m+LbwjA
         HCMEDekIKC3l4GodPcHhvi0jIZi+XDC5N0jNFNcZSholkoycBs6GmHHmNFElflembc9x
         6YBQ==
X-Forwarded-Encrypted: i=1; AL+hErHVgx7Md4lNl3SLmssH2Thrk0SgU/gx/6kNRWbqZJGCKx/vSrJQztQQngNAHudq13yxRwG+4r0UEPsxya/E9w==@lists.infradead.org
X-Gm-Message-State: AB4q+uELivbZyPxV/b5yXi+hyKH1BhBSXuPPMwQKWVgRpzqJgnUwPTsU
	8pONFuWkx63/clfFbCguZl54Uj2gK8LmpvT6GY4mSUA5sfULt2o8684U
X-Gm-Gg: AZFdTZeotS4lHALjlFKPgNZJv3TFNqVut2N+USvXDBnjDPIJEHq67nYR2u0Gu3dkpgD
	xp35n81r457EBMGSBdhJc4cJzearJKyPSBsFG5uWeG19p0+vUrbLfGQHKuDPZ1Dnmhtj29VHS1Z
	XBeNzTzSDORPWozDPtOKXvDWKSZk/rebSxSW45lZCOa6vHZQDhDUc7w6m8o5a0LOiYDNZao+NVB
	8Mi6XnpqwXN0AbBZwb8ak1qYK/bJVCsJgTMsZQo6Oke6KXN2rWcoIVpH6cMGIrtF/L+RPI8havX
	PK2OEi9GDlzwAX3fQNhUXJtTPNvRyBHjOWNUUmA1PdZ1rEZZ0SGa0zMhjhwWqdQBcqGg1IyQFKP
	GrvYs7qyyrLK4t/+rW5lGqhEL+OlfYPmkF5/5xRYnbnQfn+OCXhCvXjWoOrhmpHJymVk0o6jdI6
	mij4bQmq9WR3RUxkiKWj+qUJEe6J997FepwagA2ROUvDbh6L5QTyvjmUJtj/VlapZ9v/HNHnNYM
	PjmbOr0v532ZcOk7EYMSx9ZsHgZW2iQRPTD2KG9igMg1+tLXmGCDxniaLTcpHU31vhdvdZ+2BDc
	RSetsPKRoAbRQ3309I152QlS2z9kEVQh6xwXU1l2fJk2tVmeC+JaD9P1O7oOErsxS4gMmgRjqpM
	StAWjN5zlRj03Zj8/bIEx4tQT
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id ffacd0b85a97d-4ec1d891d4dmr149606f8f.14.1797466660282;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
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
Subject: [PATCH v8 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Thu, 17 Dec 2026 01:17:25 +0100
Message-Id: <20261217001735.3242899-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001742_309782_5979869E 
X-CRM114-Status: GOOD (  12.70  )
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
