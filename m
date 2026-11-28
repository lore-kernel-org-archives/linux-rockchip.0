Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A545C606A31C
	for <linux-rockchip@archiver.kernel.org>; Sat, 28 Nov 2026 22:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jQ8R92nU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=RfB5i1Zf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=G9AKBgbC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vV/ISInavgJzojwUDqKDOL8ULyEA5rFNv0l9fDVurYY=; b=jQ8R92nUm4xQ/BMoNhKsnOeo7y
	NfkkHW8wjYa04tOldhPndva1HKlkl7+tRvrz6+YusZ+JPt0lMFpFZS8kXcQJZ2tweYN/10zIgNzJy
	O6HCCFv5mOFOIfsWjAZj8jDj065ftjFt6GatPPvruLbeOQEXQBGh0ccp5U9ImZ74lk40VdwRAJPXW
	8zlKn06IyYf3dTr/MQsBo+SDAQUEu7P+HkUhy0Eu0F4OAfXIKQIaGbFDlgNiWy5QFLyL5OOr8E3D/
	3qrtMPEaC2OhDWhq2C+AO4TPMwJ/YCFyLVYoratHivQeG0tDK+f27pxsu/fDHX2hkTJkwT/jAUqp4
	YuQ+xylg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQji-00000001Git-3j4z;
	Sat, 28 Nov 2026 22:17:38 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjX-00000001GdQ-1u5B
	for linux-rockchip@lists.infradead.org;
	Sat, 28 Nov 2026 22:17:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904246;
 bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
 b=RfB5i1Zf/UK121fPu+8eSPkUGwk4/+T+IQZl3i5QFJK4TMrlDrfPlWHvN8SY+qHXqi0HrTCwu
 ayYNF9xySQH6n3EnVc4VK0EgSmtkJCwNRRn5Q4pwD6rQEOuss9oxsBY4eHT++Ay/Q+CCMBEtCs3
 MrsDMUi8D1Q1KBhvLbWM7o1to90k96kmywKYcGA0S2DqB2GxtTCQJict0rXBrrgIJRhqNImmS0n
 mCYEQmO6ETby8Mven0uaKwBZyfNs9yjBvEJhLJ1jXGteV7IJKCLNqAC3BISoLR9XOXC1iF1rkJ5
 Az4Nb3nuQIpDQTq+4HWmKnIjiGXpeBu134pMn+FQHjpA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904246;
 bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
 b=G9AKBgbCVcZT75Fm57F4jDELn81fJystc8BUGgmmKDxkeZuF22Gcr4bJTIACHyhgoPuv4INXx
 eZzGUZbr79iOGV4bc9YWZBiXHPTQhO6yqChf1uPe7m2mDT6I7Fy3VV0fOhz+DRupR/REcY8dlR1
 3R7Z9KTkCGBNEbI1VtPCJq8=
CFBL-Feedback-ID: 6b0b52ef265b4cf8ece3f81c:c9708f9057531e14bb39eec7a8e59edb
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52ef265b4cf8ece3f81c
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 1/3] dt-bindings: nvmem: rockchip,otp: Add compatible for RK3506
Date: Sat, 28 Nov 2026 22:17:10 +0000
Message-ID: <20261128221713.47445-2-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_141727_536091_13C908F2 
X-CRM114-Status: UNSURE (   7.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for the OTP controller in RK3506. Similar to the
RK3528 the OTP in RK3506 does not have a phy clock or reset.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4ced..52f2290a8a50 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -14,6 +14,7 @@ properties:
     enum:
       - rockchip,px30-otp
       - rockchip,rk3308-otp
+      - rockchip,rk3506-otp
       - rockchip,rk3528-otp
       - rockchip,rk3562-otp
       - rockchip,rk3568-otp
@@ -78,6 +79,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - rockchip,rk3506-otp
               - rockchip,rk3528-otp
     then:
       properties:
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
