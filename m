Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66CB606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 14:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X91d/tMu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRkHrAfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UZTKmFBONyJe97xYPOg/Y0mBgQxMjgvvsMULtk/qx1E=; b=X91d/tMuNB2V57z10urCtomBzN
	WUVKok6jmsROlhd+1vt3ql9I6yXM/lt3gB5C5B5tP3sJGbm9hpwQCnnQ8L83GsAM0bD+ZzNKFVzmg
	vxU6pNn8vkYHvrb24rATUlvbS+QdK5zlifCMDJfYiCinzjK+h0O4GsER9bFV+C1Z/da5imPumBvV7
	IdDFtyfNN5b/He4J89VA4qK8Eq2na5H7PK1BnfSygUkZ/ZEd/sbdchrsbHcJC1Bt8wDnoEx2lN3PX
	7IIhJLLrRafU6Mcm1Hf6pdsePP1dfLZvq7awetuoQ46XvVX1c9qRAQ7riZwJAN40r5jOeXHadUd22
	BOGYjWdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk04P-00000002dDj-41ov;
	Sat, 02 Jan 2027 14:26:57 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk04N-00000002dCQ-2Kur
	for linux-rockchip@lists.infradead.org;
	Sat, 02 Jan 2027 14:26:56 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso8249878f8f.1
        for <linux-rockchip@lists.infradead.org>; Sat, 02 Jan 2027 06:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900013; x=1799504813; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
        b=xRkHrAfb40KVaRn1AkhLA2IDgEw87Bop+YIKHPRW0DiaZJ8KEa3glsjdZVJF8/LZvM
         cUWZUtQkS5UNxQoIiRVxfoFwSlnO1VVT+JG+XSj5H10MN0slVTioTySWsrUHZJWdc2O3
         YPL3Nx5YaLNBlT/w3KuHvrZBzRIaC88DBjKxfKcyK/vY464tBBIQ3ioPTkBRcMPukH8X
         4vuU3HqlkafJogwOhCVojHdRCMTYmbKjvYd7Ty0DGJBvUhQYzoHAERkz8VZE+RqupD0U
         bFZs7pT9xRSB6n1RMvhm9eT+g/lc1mRHPwlLU878wBqEs+LimQKRfLXHhp1osKJ5aMJ9
         yegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900013; x=1799504813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
        b=OYCY0IVAxtjkpS6K31fUQKQsgKX3W6EY+PDUeikHvRdA0Wb8Anh69d8Sc15dv1DHtZ
         pbp1NrIEwIwyYjRmMw6IVFxZuhCQcZp2kD+HLfk2WMkNvzJVP6W+0bRBHNaUdPfbwoDz
         GPhogE4Un9FOzVpsrH49GYavuWK75iK801ymwubA07bx2qlA7tcQATk8Qt4zhJc4gBev
         taHrVzWC/hgFCaslDrQq5bowPe6bNSIemg3VOtn0MIsy7kjegHEGqbzvQBOdzDUPplVO
         0xhFo9xbmYibdUj1/5MASKheoI1QC5HX00l1KiG2SgpmMd4LS2x0hyXLZHMLL6On2Stk
         EcDw==
X-Forwarded-Encrypted: i=1; AL+hErEY77qLUs777c+hnOIGfC/cmrppQtLEA12g+L7JpZ/qmfNB0yu5vNbcFkdzogcVITAISjYU6AREu+OeyGrwrg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqXBRsj/dB50TuwQurEcgWK8PeN8tAb+67eHj6OGwIzkFyDqyO
	f1xk1HHM+koHwHo89YtasFUfsjQ9GAQ3qynO7aghdABI0hiurBxl3B7E
X-Gm-Gg: AZFdTZe592lGWykQxy/+yJ82Z6LaK3hzKrO7cXN+jRJMAur9+aX2Rh8yG32ud8cPd7O
	oxCEMd3RHy0sVxjN789dGMbwvg1ngh4l1a0ZhD+jKUPHcrXshIjOVTtWKN+zH+O1Ght0rYNLOgi
	/HDV7T47W+rEimgF1kkIBcDQpjq3eJhvHeycYLqSqbTZUWLIfvZLc+odHu0C9xmqAX6eZtkPbln
	JFrfZSa/jolsvAt1Nl/ZGuEWUhoQ73tZyrRUUd9MFYcIYzE04iPLtSKWNwmRpEo9lFstZW5J4by
	CHdegf0HNzgWY5nqy7qZPT2u+Vrx8HBs4LzoYmyJesVcyWxhrpBwew3HbqH9Bi+6XxVulVa8QQ8
	KwzD2qEtbPeivijrt58liq9tLNifO7UlU8ohvGw6Sr5CKLchJrGSmj3pWCDcQ7JdGYn6mMv1Z9/
	sW9YciJX36T95c9avK+HJ8ewj0OrCrdKF3JjgA5akc1jYtj8K/DrU6HruUSFDRD6rFT2Qha4hg0
	n2BotkFSJiB92x2c96UOWpqIB5WQJADVv9Wy3iVrcjFhJn2FbvZjElljEMMBvBrdkTbQrpbhouQ
	UjFyioo7cf3CNaIxE165ryRfSsQ8tVx8Zh8ngMzXakk1Y+4MRf/6XLlCSPnMaUMM2lAmZN2J+w=
	=
X-Received: by 2002:a05:6000:2081:b0:4f1:6f40:9603 with SMTP id ffacd0b85a97d-4f16f409714mr27501634f8f.6.1798900013400;
        Sat, 02 Jan 2027 06:26:53 -0800 (PST)
Received: from localhost.localdomain ([89.16.219.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm35523323f8f.22.2027.01.02.06.26.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 06:26:53 -0800 (PST)
From: Stefan Dej <meteyou@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Dej <meteyou@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Drop unused pwm-fan from BTT CB2 and Pi2
Date: Sat,  2 Jan 2027 15:26:47 +0100
Message-ID: <20270102142647.4250-1-meteyou@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_062655_639386_556122EA 
X-CRM114-Status: GOOD (  10.82  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pwm-fan node uses PWM7, but PWM7 is disabled, so the driver never
probes and the kernel prints this at every boot:

  platform pwm-fan: deferred probe pending: pwm-fan: Could not get PWM

Enabling PWM7 would be wrong. Its only pin is GPIO0_C6, which the
vendor device tree uses for headphone detection. The vendor device tree
has no fan.

Drop the node. Nothing refers to it.

Tested on a BIGTREETECH Pi 2 with Armbian kernels 7.3.11 and 7.4.0: the
message is gone. Not tested on a CB2.

The problem was found with the help of an AI coding assistant (Claude).
It also wrote the change and a draft of this changelog.

Fixes: bfbc663d2733 ("arm64: dts: rockchip: Add BigTreeTech CB2 and Pi2")
Signed-off-by: Stefan Dej <meteyou@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi b/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
index 04cf285e6..d094be4c9 100644
--- a/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
@@ -66,13 +66,6 @@ led-1 {
 		};
 	};
 
-	fan: pwm-fan {
-		compatible = "pwm-fan";
-		#cooling-cells = <2>;
-		cooling-levels = <0 50 100 150 200 255>;
-		pwms = <&pwm7 0 50000 0>;
-	};
-
 	rk809-sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,format = "i2s";

base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
