Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4FD606A691
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 20:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhYRdfu3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGKplxIj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B3P52BeewN0w0DLxvfr5X3/FOUY8kuZzmpxOoghuyMg=; b=mhYRdfu3SmdRMsPtWNGNP6lABK
	r1O7t5c8fLC2orHewEmo22jP26UVJBaP2cRAcq/LhWZ1Do7RvCA6iJDzO7kdWjZeaZz9CoeX4GbiF
	3o1jeToYtDca8WXT1Yyb2AvAG/iFbA5cwtRRA7o0iImUY4+t3nQzfaabjvFzi0pf6LrGYC5ZRFDYH
	dvzcDEf5fyN078y1vuW+dsDfZ7aYYNPqJNRNN5XoGwZjRLiBnVjDxt95NNjQed1HmZxa7nrJHacOL
	OOCA9uFgRzaWz1rhBCYULQJHG53BK5D2RAljVvWz2R8RRKYoyprc9qzdU9IbHy38TwGa0geb14rER
	yaCwSzIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlq-0000000FxRh-2rrm;
	Thu, 03 Dec 2026 20:51:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlh-0000000FxLR-0LgQ;
	Thu, 03 Dec 2026 20:51:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C328E4570D;
	Thu,  3 Dec 2026 20:51:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331064;
	b=tZeuaWZbWbVKOp4niA264i669qHnZBlXG5PBZLcUx9WZioymXT0A9hHkxB1mZ7N+rG/s
	 xNpAWh8u5rr+f6XN86djHlOlF/i2i7/NEm1oaI5zDkEryZoIXpNbuhyAsdQcPxPy/19gs
	 yW3As7OLmKMILWiglFCWDbqrQb35uNIOvZrCnB+HXTMuwDv28aU93g9ags1Gj+Qe+CCZN
	 M+VsFjHspl2LP7TiPPDGGw4ja76PxbZsezKoMij77xlwz8ot2m7cvcZcnXV/dAzdRo102
	 GjO9K/DGxiHB2pHl0naTf3zIR4u5eXRk9U3GgA7Ibw79kv+xuGwx7YR4gD9dZB3B4DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d067gZipK2ojGv1CixV+BGisnLpwhfCdeH/2pTtLnEs=;
	b=sTX6dK0CkUZx5jX3+CvxmfsdhcnrRA49rBN86GSpJhHBk7fItyQRaioB2RmQz2yRq+La
	 XNpRLH00IbRYO4uzJLMNWZ1tqVTcQawsZMAG/9eiYzzdAoS4Wa7UU8r7VC5UC2lQqLjO9
	 Afb1VXdUuRwF8CQKjz6aOUp6dH0WtDNK/HJHoIZZhTQUIcEqX36sW7QGmopLd0xxw09qI
	 MxkngdA/yo3ZFFYToUnbrkHpdHN5B6DDxoCS306P9JCeycTGSHVswV/yBUGxkolTqHK89
	 qY82d1sCHrpjh4LWBXAXd5sS2jJ/cHPOJKYkky2VOfMdorInbQxX2vQCXJ9kf62eReQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85B341F00931;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331064;
	bh=d067gZipK2ojGv1CixV+BGisnLpwhfCdeH/2pTtLnEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PGKplxIj0yWekWgxRkZktZu3/v1eRlGcki+i5Ue2hMJSxPhFXKDTilEkQmFJp8JhV
	 N5wyOGrGOnviju4XWG24uRZbl584ZgA15ppn/k4P+CxKKJnXfFpQD2BIe4z4nbATq8
	 fKILQGhXNLiZytEouqMDB/nRFv2Po0zc0RhKuHf3372r7Q2wH7M+35Pj+5lZipCUoC
	 7azEAFjcs/tr3FFlXF5UqvqaTjurZSUAKBgjr4J3oYTuqz12g1FClpIQTHImdJe+cN
	 xZYFJ67KsY0xN5LmqwjIcdX1MNVksBYGCAWeJX4su4Djc7GMoC2E1gFc7Bf2nU7zY7
	 uMVSRArkuWMQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15BC34FB02;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 20:51:01 +0000
Subject: [PATCH 3/4] arm64: dts: rockchip: Fix the USB hub description on
 Kobol Helios64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-h64-usb-fault-leds-v1-3-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5176; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=xpFTE9i3987yQZU+lhovyrY1MG6gzD8JFlTmFqVbSzQ=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC10xUWyf5NZS8tandv+FHdvffPaElX8t1ov4onHxbq
 7NN75dGRykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZgIVzAjw4yLRZcu7mVl2+Ll
 sm7HjC+831bu33qtxv7mHiUetrhdYj2MDB83syaH8Jw/emA6W4xOa7vs8hMLHq7n2s7WGfdcJSc
 vjx8A
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The xHCI controller has one USB 2.0 and one SuperSpeed root port,
numbered 1 and 2. The VL815 hub shows up as a USB 2.0 hub (2109:2815)
on the first and as a SuperSpeed hub (2109:0815) on the second. hub@1
matches the USB 2.0 hub, but carries the SuperSpeed ID with a leading
zero. The RTL8156 Ethernet adapter, wired to port 4 of both hubs,
connects at SuperSpeed, so its node under hub@1 stays unused.

hub@1 also has child nodes for ports 1 to 3. Since commit 82e82130a78b
("usb: core: Set connect_type of ports based on DT node") the USB core
takes such a node for a hard-wired device and reports USB 2.0 devices
plugged into these connectors as fixed.

Fix the ID of hub@1, add hub@2 for the SuperSpeed hub and describe the
adapter under both hubs. Replace the port child nodes with an OF graph
that links ports 1 to 3 of both hubs to the USB-A connectors J13 top,
J13 bottom and J1. The hubs and the connectors take power from
vcc5v0_usb.

Fixes: e92df2c61c10 ("arm64: dts: rockchip: define usb hub and 2.5GbE nic on helios64")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    | 171 +++++++++++++++++++--
 1 file changed, 160 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
index 862df552a631..64b7a3ed7c75 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
@@ -382,6 +382,87 @@ vdd_log: regulator-vdd-log {
 		regulator-min-microvolt = <830000>;
 		regulator-max-microvolt = <1400000>;
 	};
+
+	usb_a_j13_top: usb-a-connector-0 {
+		compatible = "usb-a-connector";
+		label = "J13 top";
+		vbus-supply = <&vcc5v0_usb>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_a_j13_top_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port1>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_a_j13_top_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port1>;
+				};
+			};
+		};
+	};
+
+	usb_a_j13_bottom: usb-a-connector-1 {
+		compatible = "usb-a-connector";
+		label = "J13 bottom";
+		vbus-supply = <&vcc5v0_usb>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_a_j13_bottom_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port2>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_a_j13_bottom_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port2>;
+				};
+			};
+		};
+	};
+
+	usb_a_j1: usb-a-connector-2 {
+		compatible = "usb-a-connector";
+		label = "J1";
+		vbus-supply = <&vcc5v0_usb>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb_a_j1_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port3>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb_a_j1_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port3>;
+				};
+			};
+		};
+	};
 };
 
 &cpu_b0 {
@@ -976,25 +1057,93 @@ usb@fe900000 {
 		#address-cells = <1>;
 		#size-cells = <0>;
 
-		hub@1 {
-			compatible = "usb2109,0815";
+		/* USB 2.0 half of the VL815 hub */
+		hub_2_0: hub@1 {
+			compatible = "usb2109,2815";
 			reg = <1>;
+			peer-hub = <&hub_3_0>;
+			vdd-supply = <&vcc5v0_usb>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 
-			port@1 {
-				reg = <1>;
-				#trigger-source-cells = <0>;
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					hub_2_0_port1: endpoint {
+						remote-endpoint = <&usb_a_j13_top_hs>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					hub_2_0_port2: endpoint {
+						remote-endpoint = <&usb_a_j13_bottom_hs>;
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+
+					hub_2_0_port3: endpoint {
+						remote-endpoint = <&usb_a_j1_hs>;
+					};
+				};
 			};
 
-			port@2 {
-				reg = <2>;
-				#trigger-source-cells = <0>;
+			device@4 {
+				compatible = "usbbda,8156";
+				reg = <4>;
+				#address-cells = <2>;
+				#size-cells = <0>;
+
+				interface@0 {	/* interface 0 of configuration 1 */
+					compatible = "usbifbda,8156.config1.0";
+					reg = <0 1>;
+				};
 			};
+		};
+
+		/* SuperSpeed half of the VL815 hub */
+		hub_3_0: hub@2 {
+			compatible = "usb2109,815";
+			reg = <2>;
+			peer-hub = <&hub_2_0>;
+			vdd-supply = <&vcc5v0_usb>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 
-			port@3 {
-				reg = <3>;
-				#trigger-source-cells = <0>;
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					hub_3_0_port1: endpoint {
+						remote-endpoint = <&usb_a_j13_top_ss>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					hub_3_0_port2: endpoint {
+						remote-endpoint = <&usb_a_j13_bottom_ss>;
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+
+					hub_3_0_port3: endpoint {
+						remote-endpoint = <&usb_a_j1_ss>;
+					};
+				};
 			};
 
 			device@4 {

-- 
2.43.0



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
