Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B38606A339
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4wrrWsLO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SuF5AuEN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IueCntTO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3aH5bKlgG9GofJcRbXhwkbuSQeGQZ3tYhOt5cFCx3M=; b=4wrrWsLON7iHIIgtJZerX0U+FH
	zJMnmZj9zpIq0KALICazznErfjeGhLhfF2xqH65g/JJv3BvICfPL5yqBzoGHygHilmsebXu32PYjj
	ONkAPWuHx/fUKeT9l/Dtfbcg6XTaxQL+NLs4cYwdohGsGvP6TfSvT0mMtVvlMkjR6CHHdg0iAv3ZR
	Yx60x4+ReKWx1LF+VC9ovYHeXjz70LSn0SktN7wz/YAfmL/gzDBbxNPu7NiG4I9Jv6vfiND4MAFJK
	n5/ur130RthAj5EVvVCyryqWO0m3xCOgjywGRBp/EIViRlmNMXoeT5W2//VhIfVIoME9UwntbMqPP
	B9W8MkAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0w-0000000ADNV-37mm;
	Tue, 15 Dec 2026 10:44:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACik-1U6f
	for linux-rockchip@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=; b=SuF5AuENKfRH7o5V0ZmpKaXcSI
	Ox0AWPPWrYqslx4+NecPga39i+Wi3+lzh+N3TaAc1Qe5OluYovX4CPCT+Kjc1khzsszyQRujB5sGb
	SqLpZQ1gTupwEDdMgbyDZoehRSvvV8+dCt0rE0zjmpNdKlirCy06xIAH/usm139oV/pUbr6vHZ4rX
	vptmzOz2M+Zhe6RgQ8WDdHprSqVgdKQezypCzYCwos2sZyxm/UJT4Pjc3zEEEwl+TQyU1gsFWB7Lc
	zdF3TqJKwU+0wAUXcEOoY+dXRdEgsjpiFMM0nuMygSdF0HCRVhbFyt8jj+9Menf1q3GaSS/zhco1Q
	kDw0lhjg==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0U-00000005VX9-27AH
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:51 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a9be758734so372517f8f.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331420; x=1797936220; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=IueCntTOgydX3U6EteOk66OLjk3elLGqPQ0J0KWRdExcVghuKBsfq7NYSsVH722WCe
         nd0uW8VLR0sHvf2MwhF1q2YZcMWKe1ljTyKGf7z4g+oEuZpqQoi0VXHaMzUzrikVqoFI
         IRYsLkv8czUmQCAX4scs5AdrrGr+RW94IEdwWcqs+GVD0bQaS1p4VOQwCGurgJoo4bx5
         l10z/Q/8SYBvmmFxqVqUhZUxVPQHWx8A/JZIPfDvJvVaoexSO7JT9Az5cjGLm87Cnrsh
         9WV2hZ0jRXmQRtmm+zJENHIg8z/rnBEd6oH1EVq5ZnrBWsnwPa8rqOffNUzla7X8edjy
         hGug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331420; x=1797936220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYHLDkUsC/vGlPPj0LACWq9ZpGzfikQfFOFJiuS0Zm4=;
        b=yjktwZ8k0OxLM53NkwH/ZXXQaezKFl/V1W3+SY6evVDnl0heyV8S/ufBtpWtOsBnh7
         4ENW5yyrVSQK8+sVNNWnklkxrAyBjquUCSAPyD0NyuI91WgevjNT9qJNR8mdDt/mTiVA
         TaYOnPB5w0vpOBPB7/yLqCRxRcSGXOukQRqVioCZAaWY4yylE2RwCJ64F43DD8jN+r/r
         yLyOj6KOgAqFUu389PFpGhHYbVQl2KH5Zq+d0DQEcvZMSDLIERZqaWyOiNd3s+XI/gFe
         QXzx4dPrN53NrqJ2RGtSRcV/R9MlnISTDJmppI8G39BrLe3nJ+ErRgPeKBzpKLVOHRhW
         w2QQ==
X-Forwarded-Encrypted: i=1; AL+hErF4bjd8iUQt7o6y1PqGSbT8GTqbOlxXZFhNIt6lgSVePg2a3TyMekPae25k9WT23W3NqG8iDVfqRXXcKmUqHQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uERPYoEvYonOQv6yUlKl29U5mzmMgMQxoDkWzVZ8jpEEgoK5p4f
	6dYWmNfo9k6uuj16EYep0a4LVrlGoXLUfbmUYIYT/A3VqiO3RE3RDsc7
X-Gm-Gg: AZFdTZegPsp5GA416MkMKbIdutINW0k1iYz+JQpddZJ+W0W4qAQzmdJ3N58nsXGKy27
	ORWuREGufG/DpyjFw6qvqZZPSodlTj0q+mzmqbZtQUPnY1MZUXO31JmotA2bSQU4qnqJAIAwnsk
	AoqGmJ7Aza9FlGWLrsd+iSv5oZbxcFW6VqrT7Ui2mbouyL+JadWd9rHcITLQ9q+AhI2lua3VJBI
	2BzzqEJ+NpBMKw4pwgfXSbgdnqac9hiM3qnYK3C2NAJUkO1ak3DQNE3UnJMFV44tpKI1hZXoldV
	GlEpDftCbRfmCHSh/HaCHUWmI9JQPZ+9D/PYaMdRaot+i+bjQ+GwMYAgF1IKkXlG8ycLgGI9M6Y
	o1JlVf0SU8AFT9Vi1gfMVi1Np0vrwY+EIdrXmIOuIUnLLzrS9vfcOK8Qn9cEfXDPQS+lvNJs1hy
	ikgfMhK1S4y3xbqWFPZmZ5FBcPjfQfzFMiPSGdglRgJksIoq60lzSCbBsK2Xqoj9Vk9QSTcEJgD
	Gpfi/YX1WY9DIcQ4VHnIuLotp3x+XOs1vYHahOXGmFFtpBOz4kl2Ct3hHCXIkQxgyLBibB6Uyuy
	uAJ9Tf9r8UPo78inOadczaZHwtlc5y7O6zHGzQll/Mp9GtPiWD7WuVwoHaFXrE+0tzFqnonq7rA
	=
X-Received: by 2002:adf:e003:0:10b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e924d46cc8mr2167528f8f.13.1797331420024;
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/15] arm64: dts: rockchip: rk3568-rock-3b: Enable the
Date: Tue, 15 Dec 2026 11:43:25 +0100
Message-Id: <20261215104332.1959585-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104342_677352_21215525 
X-CRM114-Status: GOOD (  11.66  )
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 NPU

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the driver.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fe5350f2f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,8 +383,9 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
 
@@ -852,3 +853,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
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
