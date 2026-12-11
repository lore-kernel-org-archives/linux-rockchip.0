Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A05606A330
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 19:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DKdl2PBg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AgOMR/qU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cNhSmM8AWX/OSQ8Z93EkkFdlUpQmB+x1bLQsrrusrXA=; b=DKdl2PBgXzSfI50I245HFXfsTs
	BOx/ED2n7TKZMP+axWH7ZAqSoqXIg7rICB5wSCGmxhvd4pcjpsJ8eIGWtgel3VzNNsZXYmIQF41Hk
	bXfcrQacxkMfCjSg3vOf5ar/3lHIG71LwbA8uT4NeYwDf/+qbCqXqn0cVC9ymiNCrS9VEDYF1adKa
	JdYfRfR2tdi0/GQ/jl+xozmGTEvELegy2D6+7mIjHg4DzoT23TKACoQSK1MQbndbCFqDsPZZLSbFO
	xeAGYop2QQRhJxYQDNlrlDBjfBYrVoZnpYNhMrvG/OBKVfIw5V+9npT2IBDF+mngLnZjSTVgDYe+K
	10WuuKew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc62p-00000001lM4-043V;
	Fri, 11 Dec 2026 19:12:39 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc62j-00000001lKT-2pLn
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 19:12:38 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce12248de51so561577a12.0
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 11:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016353; x=1797621153; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
        b=AgOMR/qUPRjTQFDFPwv9wz+fWtgoi3pmqyfQvs08+108hS0+MAqxJpT1gIt4N03Nq1
         0hCVSaNzvUcOlur6kwdh0bSVA0thwH1NO2xb+xV2HDPi5s7w0x+zLta9kuMgwB88XaGI
         thBT0DuHkPl6icQ4RHMMZQVTgpmkWVFi3w+25zXwFJ+w0IhcXRuQ+N0rdioXq4scoIzg
         TAN5AkdPuVKSsN4bLlKhj8SipDWj0Bad3QLjstTu/Px4F9S+PpAZwRCi7/g7lDVKsAE1
         DHzzkAb5u1ELlJB8JFCIaSFx3QH9o13cw1TgDwX85P0BX/uL0478mf1vt5ndJYLYyyDr
         67fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016353; x=1797621153;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
        b=rg1HBtiErrShpVSSqdOL6qR327A5U+h0qHlqbDx/uJ0gCreKWj+WvST4t6V6FeU5E3
         KF5xALigHQI57Yfi+oEej6ZNgFm/yUi4TmsgTbwBSqIr+fxAhj4SH+85ekZpsW7ahPXZ
         vrSYZumfqjvDyJVwSe3sBJOcFn6J2o0+x+vg6fXg/buFuu7+yD9PKMbeIHKqVrqMDRk0
         l7DbhI12uy1r+IltExoITpUCYV6+eNatSnEJb4lytqjaFK1dz6t1iQvXxIfSBBlhJZHj
         TSto/HsSI5+02a9zimtOmZz0qSYUswP3LP+Wi27nkyiw2c21jP/5OQXuvnypsxgc7ALz
         TaAg==
X-Forwarded-Encrypted: i=1; AL+hErEsipyOEZcGOualZ88VC/rEB2RGJVk5UMTOFPEEZkufG4baieT5YBH8PT1+s3pZUbLvWZoRRuNXbmbA11aLGA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/d4lUi2b+XBKL3zw2LiNmp0TDyZW+3VrnNlXQnzwo/SQlKtnnD
	T7MLCWnAPXR78FKyk1FGFcipl6x2bQsjdu+UErycW3HyGcUencIm8QEoFAYaxuMkpSBfkneqq7R
	7gVav
X-Gm-Gg: AZFdTZfO8nJEHgNJ1sqm5y9tDSGGt8cH9HiGg2JzY5NaEvisbfMSdbkH/GC+EdkRIZ6
	y/NWyfve1RMrljtoKPgPoKZp6tGuZs4cdcIbXTTZPsg1xWKb2kmGxju2du0adSIXQi57mEO7HUX
	2cTLBzjxHE0YcKbnF3YVXiw9rLqEuTtmm8CVrLQBqQAyPrmPLcTuX/YGgC+zfa8ejm5gVFdohmm
	cvYBNdJhRLvmhJ33YdBxfdo8MKJzswYPRIy+DcCzqfWTCvxEeYVX9awzC72nvGJmU1kg3Ag0BIj
	YbcNlziSA7tbeOmNv3NFreKYXsU/owAAqy/fdJMSCanv3pdPb2rcOZ94DckaNMYOIxaDnVhHSba
	ekZpYmGGNlF/qOXUZyZnxMjEVjtur9f+0jEx5DXzjSMNkFXkRhNLTB1r7Teqh+pM6mFHXXUacNi
	Zyl28kdbNqOFwLYCPG7bEEXKDAofCI/t6sqcTZzvEVwdjHAucbK0ji4v58QQhL6FvIdJ0aIBVj1
	KRDHupoO7w5XoDvru9vPW5l3t6a2YC/W9AwsvR2vYokHQAmbnd4+96dtOw2AQzK21+66v9RBo/X
	EXiCpnzUKiXgM2gfR2ZsNOMXxzjlQIlDZSV7qOxsr9trEy0=
X-Received: by 2002:a05:6a21:3b8d:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-41f31f871b1mr3867733637.35.1797016352534;
        Fri, 11 Dec 2026 11:12:32 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195c5bf22sm2175373a12.9.2026.12.11.11.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:12:32 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
Date: Fri, 11 Dec 2026 11:12:23 -0800
Subject: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage
 selector on rk3399-firefly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
X-B4-Tracking: v=1; b=H4sIABdLHGsC/yXMQQqDMBCF4avIrDuQSVrBXkW6aDJjHRWVpIoi3
 r1pu/zgvf+AJFElwb04IMqqSacxgy4FhPY5vgSVs8EaW5Ilwtg7V1XYaJRm2HFlxjAv6JGNZXP
 z5K5UQr7PeaDbL10//k6L7yS8vz04zw8nUFnnfAAAAA==
X-Change-ID: 20261211-rk3399-firefly-vdd-cpu-b-d02d05b13416
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Kever Yang <kever.yang@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1945; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=90RAaU3ulYoaPBWoRGj5lLatqnqKvBLIsl5z3nnYgxc=;
 b=kA0DAAgBWTcYmtP7xmUByyZiAGscSx/IX2oLo0IM6KBnqognyCKywwFygvGJCDtu/7Af4XWrI
 IkCMwQAAQgAHRYhBHuHRg4Wkn+p9b/xDFk3GJrT+8ZlBQJrHEsfAAoJEFk3GJrT+8ZlLmgP/3dI
 f21o0p9YA78Qsjz1FaeEy/0EnxxMN/7pdRPcdIefa/U6wDCpvISWl0APyzD3SqCqTwA6WkXyeaX
 wXiKsAPnnmy+REIYaQ2dHrz6EuNvN4alvcba1zf7tcmADlvA4UDssjogxV17eCzK+iLSv0VI5+0
 Yd+C43cKc9311mLomrSQyc3ad7SgQXWy8ITWBBJrDsOXlbJUqpjcI0TtP7u3H+Nucb7HZvI9x1d
 zAG5zds5QP4NtKC+2rGm9M1X/ZSFHKBOCBJVOqqlA+Fe6NMAvC6OmSqmKJE+nbvTgRHiHohjnIg
 8Hjk8dGByUZl0oBMY/F+UaZBjywElOVsRRW5cHAv2panKDW1wFfwuJ2Qs3Ma0lqrO5fycHe8JcO
 U4WRRCwBRGSKubAheuHvafpn/0teyDx2DF4zORCi/NPt2c+OXdAAjxto3Skps8ihS6WAQBe3egg
 SgXaXR2GfUdzmNPo9F950hlgJYnzvI8KXwltONNDZzPoDD0tVK/59o0IQVFKeej9Pw52RpERLrD
 IDp0QmnaYY6Zwutt+5ZMerQ/o8U5IcOkZgW7S0aFL9vJ/WknymyiDYD7/seHnKP2r0hMxn0kM2a
 VGmui/RAvQjUxG+IPGlxELKCdBsnH0o/xWULTxUzkM03kD3ur1IMzEWWw3e07dHhJIr7RMyq87l
 Jp5i0
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111234_144610_7A97AE88 
X-CRM114-Status: GOOD (  12.36  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SYR827 that supplies the big cluster (vdd_cpu_b) has two voltage
registers, VSEL0 and VSEL1, and its VSEL pin selects which one sets the
output.  On the Firefly-RK3399, that pin (GPIO1_C2, vsel1_pin) is low
while the board runs, so the output comes from VSEL0.

fcs,suspend-voltage-selector = <0> makes the fan53555 driver use VSEL0
for suspend and write the run-time voltage to VSEL1, which has no
effect.  vdd_cpu_b stays at its boot voltage while cpufreq raises the
A72 clock, and the board hangs right after the regulator probes:

  fan53555-regulator 0-0040: FAN53555 Option[8] Rev[1] Detected!

Use <1>, as vdd_gpu does on this board and vdd_cpu_b does on every
other RK3399 board with this regulator.  With it, vdd_cpu_b follows
cpufreq: 825 mV idle, and 1.2 V with the A72s at 1.8 GHz under load.

Tested on a Firefly-RK3399 with mainline U-Boot v2026.10 and Linux
v7.3.8.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64b234..54967d881cf7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -519,7 +519,7 @@ regulator-state-mem {
 	vdd_cpu_b: regulator@40 {
 		compatible = "silergy,syr827";
 		reg = <0x40>;
-		fcs,suspend-voltage-selector = <0>;
+		fcs,suspend-voltage-selector = <1>;
 		regulator-name = "vdd_cpu_b";
 		regulator-min-microvolt = <712500>;
 		regulator-max-microvolt = <1500000>;

---
base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
change-id: 20261211-rk3399-firefly-vdd-cpu-b-d02d05b13416

Best regards,
--  
Kevin Hilman <khilman@baylibre.com>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
