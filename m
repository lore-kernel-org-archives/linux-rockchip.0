Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAE9606A330
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 07:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h2TreAva;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaeVntDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xAD4IKV+hAFNt2KSLkxZY+6KEjieg3HxHQmiFdgTEho=; b=h2TreAvage1N5AyGErc9BH56Zn
	RbSjsjojf8aNEbowpDA7vBAgGl9oI5suxcfT923YXJ+DQSumB66Mf5CwkoTWBybmMCfje+9F87jnG
	UrkwDCRX1Vw9BAMhA2pWZqCI9G/VO2dFTH17xL2KSeMSWqcO/jSGAl7jPxOuCRXH45JwAA9O9/q4D
	92yJ7jsogeKmaJ8etZ27DWS7/WIrLppGb6cpjHK3l+uH3E3a779wnlj3/J0Vb13xxdWcVXTjLj1R8
	LGpEbDNZuQCIzUpEsrXAaP9gq/2cmhFRnb1ubZ1SylupkFdpwAxjH347cyRZyXCiApIobHbhSsvug
	rnxj6Cmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0z5-0000000DjVR-0n8G;
	Thu, 03 Dec 2026 07:12:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0z2-0000000DjUF-3Gzy;
	Thu, 03 Dec 2026 07:12:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 337F743D3E;
	Thu,  3 Dec 2026 07:12:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796281920;
	b=t5T8VoB6xgZDnX8Fge9san+KpUp7JFFY3sZpkIOQWdP6calu0NE8oFLezjYhTX/gnPIC
	 Hu+Fx3onZ18v0tZAko4xRdQ+CsAVGXKBmqx3VUQCWD6vj14ER5E6/+2kCLIXZK2nxf85N
	 ngaD2JH0Tdl2Gh3D9Zha+CsHRTCehXxL0X+sr1KbcnbcgiuI0b21akxWycxI66GpA6WOE
	 UxYen8JZOoCmLjvOvtq3Ibf9fZicMuOvA5KLEGc4wSAbahh1F0Z/k9hnF5OKtEKcbD+t2
	 +3xwr41IdTxa9xgBXarnnFw3MbB2qU/MGGGju6QzqAKtR8r9IH26Aww+5Oe8aLLV1ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gM/sNKzG6Y1MaoCea46slXgqW8U7KC4UKp2GX6bEsX0=;
	b=RUKaNFCNG8ibqBLQX9AGja6JorkOPUoDZWjx+ocAffvNZKpArpShVPS19qlv/DrWIx9c
	 tU/grgCwL6eBp9KDNOHadPjtmd7S1eYQEvbRjodopf+7PuEHiXY080uxeHxFbqEttjA6M
	 uGkraKW4b5ks8HDqFJXLAW4gJF3nAPzVOlUaBWGsW7zGTJqbZ+9cysnt59jDBXLh5baC2
	 nmwwBvufls6m4g7RiZRA0z7Pb25T26zwmzhUATZJGvWv0J1JvWXmaeTUJmkPKFo+NsIOE
	 Ynyp4WLGjEJmSsabKOp2kvEFJCvy2P+zIdee4X4/Ou555Ir7l1d6AkOYc8qYt14QUuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88E8B1F000C1;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281920;
	bh=gM/sNKzG6Y1MaoCea46slXgqW8U7KC4UKp2GX6bEsX0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jaeVntDIrdOHK4Dozkt10FC1FUDSfC3FGw523FtV6H5IKU09HFB2uDG+ang/WEH/M
	 ri8Jjabg0muZVFOv6knPGIp94vIjHaOYmP3plQEuT4g1ebZi6OSQyW/Rx9kZyqNDPW
	 /sr2fKk/s5z/J776Uhky/jpAhU525H/hC/8/jh+Wf/KaZw95anJ7NvhOGA6gKPkbg6
	 JbCnxWJ7t1IqfDJtasabZU6KSGEr6NQh6j6jem4VfX9j8GuMwIPwTFqUC1Kxrlki5e
	 5FhWzVuI7u+an1CeQZX/sg//mw4RQvscWTUyu3+2zWlCCRUokqQfeVSrS42pObOw0V
	 afPNbm7B9IEfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1541B4F813;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 15:10:26 +0800
Subject: [PATCH v2 1/2] dt-bindings: thermal: rockchip: Add RK3572
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281917; l=1172;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=j58KGIDo+OJpnDS3I132a0e7KCTsbUZtqTR5KU5jJ1o=;
 b=xQVngqYdKUliSME1UZuIXw73j0w41rJcRKukGibISAap8rOHV2Pes0HH1ky5sHwlrvVtUszL9
 s2Mvr4NQWB7C18C21HF2e5r8HeU8e7RCISQot6Fhdu/h2lwdznQGDVT
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: 1579567540@qq.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

Document the rockchip,rk3572-tsadc compatible and include RK3572 among
the TSADC variants that allow per-sensor child nodes.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
index 9fa5c4c49d76..7102a581ef72 100644
--- a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
@@ -21,6 +21,7 @@ properties:
       - rockchip,rk3368-tsadc
       - rockchip,rk3399-tsadc
       - rockchip,rk3568-tsadc
+      - rockchip,rk3572-tsadc
       - rockchip,rk3576-tsadc
       - rockchip,rk3588-tsadc
       - rockchip,rv1108-tsadc
@@ -151,6 +152,7 @@ allOf:
             contains:
               enum:
                 - rockchip,rk3568-tsadc
+                - rockchip,rk3572-tsadc
                 - rockchip,rk3576-tsadc
     then:
       patternProperties:

-- 
2.34.1



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
