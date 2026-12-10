Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD2A606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1fIGHiNp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0OAWgqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ueD62W0TLyvkGezuiLs14x6ixrnc3nsYv6NsnvK9EGA=; b=1fIGHiNp0OS4hw/qkgWLBdqyvi
	dsHVmTTuvZNHhEzAfJgQVwHZJxhIxxPIW9dH2F/SqYZT65BHYmtz6bIUcwyXvGPQ5nMZKtcJE1awi
	ytZEtAG8bn3LV0sOzB4cWqDmlpPeUU09u9ZQ846LqDaofS2Hpn2lnPXgZ715Qd0OzmfaX35/qP+0J
	RIAkGuj9PfEwmn5AYvww5okEI+vd86nItEc2EZxMNY+ozg+KN+d4n8YI7l3gU+xWgYRNPt04RJHBY
	gtUgcapokffrrysgLXctLrMChttqQ27NSi4nwgpSuescjX+Vn5eY6Gt1Sx2jLqCqbwTAKrmnHi48D
	Atfeo1TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfnw-0000000FgrA-1gHC;
	Thu, 10 Dec 2026 15:11:32 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfns-0000000FgqI-2Z2N
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 15:11:31 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38190551625so3498742eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 07:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915488; x=1797520288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
        b=P0OAWgqXWZcI9J7ZoZost94Tw9wzLksyPN2vxht/bkEpFVXeDPXHBDDD7g/UcYK4ef
         arQRTqlKlm7YDJiYmttNYy7dPKxmMT6wL/CW2chfpAVnHjGePRAucUpLUXTEBWv9f38u
         uSo6+I2xyIWH33FXBX+9gqYR3KnNTnYCOU9td3pbgzDJ8c8UmC1rf2u3dDAZSDnL1IbZ
         TZux8LxTb8+Sqtxjf27JKB2auACG3Jg0FTwAauAK35rqaGM9IsaIlUZfPcYAR7qmdro7
         WnDF2OCE4lH3tWxOCPB1Ih1wTXyDvtuCzKU724vMfhOOtTdIFrRCZdYXAMyC/SBRloqO
         7ojw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915488; x=1797520288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
        b=1P04Ak1dUNbiQ2Otq2jkvVnochK59sgpS//yvDBzgCuntiidCK/C4rjZ2dSqcymF4f
         7CNqQwsCe6nDoz6m1WTXVTFWK1l+Todv0yOtZUXsYGljqpeW4I4FjxCBdzJBSdI91tE3
         MWlSna50TwbT2nZRxs2WkrOznFYfIwkunFSKr69r6r/qly0JdXJosNrxv73QXRi//G0s
         ISV20kACiw9AdXyXkyOaLOWtTSAgxQ+cyJKudGkOISWIVI6alhvMld15jTMA2svHaMYg
         DCrT0zIrTppDaVej/+ZcVXo5ZcTp7u+SHsnyMfuX7u1234ctbkOCdwQl8lbJ4IEq+PYm
         1Ljg==
X-Forwarded-Encrypted: i=1; AL+hErGxB8Jd8cTuroEKAM0o/j0mZRJB3tQwbBq/ewMu1roOyv39RpGQ0piCMMBUKjG6zOVv53BTwrRW+jKVSYjYnw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGX6zlACxDHx7Yv+yomCnOpY4FCJ8AHDEkPwBbntI7QVaCt5DdU
	fJpkfGAfnJ4E7giPpNJstxEOKjE3+AU7ESTwFgzsPqq1S+wHHyenUmCK
X-Gm-Gg: AZFdTZf49qt7c8M03Ryaisc+bdMqcnUK07KeUF/Zv0S20tZUZ2LL1R7+KChay3HDkTd
	490KH6KcHBSJTC85jGyqU2erIOwnTccSpDtQJ8Iz2Lpy3v6Jm87qKmYpbpKEmfiZ7JQFI2APvQm
	HBZ5+oyzvcJwk+7XCK+YwDX5xjvXnXKv53g6XFnb0ts0X4hYB6JRI1hKXFwg59rUi7A6IFgo/oy
	57dDn1cH6qgWSm20Czvbd1RIqmmn+inaAHywI4kJBiYLrTlGXXdpFhKu8+sBvULTFJ/g/MjnL5P
	oRKY7UZ0G6QucwcvKIYOR3hkCko3ihtTnXxI2xXa5YZbGUbPmpwNlBPWo4M0WX5GcYgJ8VdbIc0
	PHDIhFtYKEdGJ8kY99mciTsCM0n5pQnsG1RrskCQpkm85I2gPSeXSUVV7heEl89UDaGANXgujfo
	gTORQfDeWw2EaJwBaVJQXTHwOi/wAD+EreJApmGHgPcZf9Tr6YKn8knH/OD4eN2IzIvdS0njgvA
	w08exW2CTTSLvj4ShMWB5CTJPwRy0kCIKTRPObQGWAxwmHIUi7AaHYo0ihbEOSlRpB2LVa6hlFB
	ppqQK3MsfRyHLykflfS7S3TieOCuX0bF3r/ltdrIAyUZdRqzaA7uTV0QPPQkcSfuLfRK+EA2zls
	=
X-Received: by 2002:a05:7301:7a06:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389bc5628e5mr5568260eec.10.1796915487493;
        Thu, 10 Dec 2026 07:11:27 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm20433686eec.6.2026.12.10.07.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Date: Thu, 10 Dec 2026 15:11:20 +0000
Message-ID: <20261210151123.1486581-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_071128_648784_A8B72FBA 
X-CRM114-Status: GOOD (  12.43  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RV1106 OTP controller works like the RK3528's: 0x80 bytes, read as
16-bit words. Its CRU has the same OTP clocks: user, SBPI and APB clocks
for the non-secure and the secure controller, an arbiter, a mask and a
PMC clock. Like the RK3528, it needs only the non-secure controller's
user, APB and SBPI clocks, each with its soft reset in the CRU.
Rockchip's own RV1106 device tree also lists the arbiter, mask and PMC
clocks; the OTP reads correctly with them gated. The RV1103 has the same
block.

Add the compatible with rockchip,rk3528-otp as its fallback, which
brings the RK3528's clocks and resets.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

Notes:
    Changes in v2:
    - rockchip,rk3528-otp as the fallback, with its three clocks and resets,
      in place of a six-clock entry of its own; the driver patch is dropped,
      the RK3528's data drives it. Prompted by Sashiko's review of v1 [1],
      which asked whether the clock named "phy" really was an OTP PHY clock.
    - Krzysztof's Reviewed-by on v1 not carried over: the binding changed.
    - Tested on a Luckfox Pico Plus (RV1103, the RV1106's smaller sibling),
      7.3.7 with an out-of-tree RV1103 device tree carrying this node
      ("rockchip,rv1106-otp", "rockchip,rk3528-otp"), after a reboot and
      after a cold power-on: the driver binds by the fallback, the 0x80 bytes
      read the same as with v1's six clocks while the arbiter, mask and PMC
      clocks are gated, and the Ethernet glue takes its PHY trim from the OTP
      as before. Not run on an RV1106 board.
    - The node can come with the RV1106/RV1103 dtsi under review (Simon
      Glass's series). Applies to nvmem's for-next as well.
    - v1: https://lore.kernel.org/r/20261203122416.682071-1-weihong.guan@gmail.com
    
    [1] https://sashiko.dev/#/patchset/20261203122416.682071-1-weihong.guan@gmail.com

 .../bindings/nvmem/rockchip,otp.yaml          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4c..100aaffd8f 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -11,14 +11,18 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - rockchip,px30-otp
-      - rockchip,rk3308-otp
-      - rockchip,rk3528-otp
-      - rockchip,rk3562-otp
-      - rockchip,rk3568-otp
-      - rockchip,rk3576-otp
-      - rockchip,rk3588-otp
+    oneOf:
+      - enum:
+          - rockchip,px30-otp
+          - rockchip,rk3308-otp
+          - rockchip,rk3528-otp
+          - rockchip,rk3562-otp
+          - rockchip,rk3568-otp
+          - rockchip,rk3576-otp
+          - rockchip,rk3588-otp
+      - items:
+          - const: rockchip,rv1106-otp
+          - const: rockchip,rk3528-otp
 
   reg:
     maxItems: 1

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
