Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5443606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 20:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+/Q0g1T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouJd7PB4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TLOWoKkHpTYB+3UruAFp2IP/16Lx4mSWLy+lI5V5D4M=; b=m+/Q0g1Tlfn/6WOb0nT77TeK2c
	MWGFOYsgRSXla4xpVQwj/hhl8RoX7W9djeg1/z738I8jBLFgfnHZfW+5dZntTdbHfLs8B54BSJ4qq
	YKQSIDT4oxLanqYR5tQwgOt1NhhXErrcr7MDGFE87E8Myiw31un+rPfyBvq9QRDlmPwSdSODEqbAz
	/R4vGc4MPVlc2KhYehaqDe1tluBwtRxndKBC3o7lk2D9gKQDybl+TSv5foTTaMD+KRvce/hO+U1mN
	DWy9zthpYF6Mp3/+EHqgC1UOJjkeM/zVEusMhr4P0WBEgR5M1lEdQLyETDfFQT1kIxnFj0IelM/oB
	eveErAEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblEr-0000000GcLs-0mbw;
	Thu, 10 Dec 2026 20:59:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblEk-0000000GcIM-3IEX;
	Thu, 10 Dec 2026 20:59:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A8DD45514;
	Thu, 10 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936374;
	b=WCJz0A6J9gKhOyXGY1A9H68ujF6Inhm6pyMAZyrDDBdykocC3yk4+XSjoNOvHNVahND9
	 rmTsKS5OBnXvOwld8ohQaVunQrxhqImYkB7JpCJcPyO2g3H/hs63rhVjaok+DAOHMPyeL
	 kSrpC/iLkFJWy5oXwhQ3iw+XT9Fl0t3UgSZ4deWUG9tNhOc4sitp4mf3XaUL7XpDrLg/C
	 lKJMPJVZ4qk6BHOZzuTyPJakWeS/YWoJrWigCLM2gszWvLMgzVjx3WD095HVp6o47qwuP
	 jEID6Ti4y/oeu03OVx+/oPWXNmh7nJxXRu9L3Klwt2CM2yJUUJ6Wgv6iRfFFMrAIMaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936374;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJBGQYt13WTEHDVBuu7ASJrLpuA3tCn47LIvpi3sfF0=;
	b=TFA+RIKPiM0rgx/W/RbunKzRxCHwD2DSJmJ4n/pCajfFijoF6fPZPLWCMmt5l87j8w+K
	 9PO4Omun5zt4DlAUY9e3ruQnYKgmjzikDq8UGn6jlP5CuBfSWYKIiexpor4vdRsepyxpp
	 2svPumqHvwbwtjSHlaljyp3C1OLFlXhAq9bp47Ls/6q+0bRCnPaJE8rwLNP0ZnN8rQD06
	 L5M91w8lRfQ7iZ1aOmfmw4ZqaLghszSbvtmYNuUzGNtHaEFvOT2HisKr9dl5sOr6vGy7z
	 4yvCT4fbmX/MuIJ6g9zZTQLdC3rXY9PKINTqItCDsquTTVHwJweBnBk0m9NFBntR5WQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B74C61F00A04;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936374;
	bh=hJBGQYt13WTEHDVBuu7ASJrLpuA3tCn47LIvpi3sfF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ouJd7PB4z12MWKD/ReKVqv9GHhvl6XX3HGf+z9UhQ0DkXJM59G7K1dCNaFTugsjrz
	 MMuQF7uXJrUXaKfNviXPeq4mSLakymXhv6OzeClHai6K2gx8SKlh7MJtw0o5L6gYd8
	 6SMoZ9fvHVp9R7ckhCXsLVOOKQjRsit1++suzrSq0gklMsmXa+3gHzW4ux9DD14h7H
	 T3cmYcYWwkUR88MjFgxvmgia4NB7DlxDNEoFWIY4e77VyDD+ZEBJ0cNUbFrZtemYJ2
	 eWsIR51yYypSxezfgTOCsgRa6+KRI062h5gDR0kzcu1WXYspVQtnTkqX6BkCROBqIt
	 +bZVmFfZRAVhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42A3C522FD;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 21:59:13 +0100
Subject: [PATCH v4 2/2] arm64: dts: rockchip: enable hdmi sound on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-dw-hdmi-qp-bridge_attach-v4-2-f68ba87b630a@gmail.com>
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
In-Reply-To: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796936372; l=957;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=SKGYqxTWn7Ux7tnnSZAkPm8WudMCdVuULW8gv5kLEjA=;
 b=Wd6DjteQpWvsmS9zOCgTfcFm41hEQglTM8DTsX0Jme7xN0Q4i2HsP4PflyShwu8HPY7MbvahL
 Xo9gtseLyEEAhX+FiiyHzU532oaqiaCfLMHDbY7bopRwnnL2eIjSN9T
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: joachim.eastwood@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Enable hdmi0_sound and i2s5_8ch to get sound over HDMI.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index 94fda3bbfbc69..8ae3469d8423b 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 /* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
 &hdmim0_tx0_scl {
 	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5>;
@@ -294,6 +298,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s5_8ch {
+	status = "okay";
+};
+
 &gmac1 {
 	clock_in_out = "output";
 	phy-handle = <&rgmii_phy1>;

-- 
2.56.1



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
