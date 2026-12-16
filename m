Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29195606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z33Tj3YD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K16UjctB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WwoFIVkG985Fo2+OmETuUtJ7zuYhA6oxlOI0McvchJQ=; b=z33Tj3YD6ymt4dewtsMuypKn6P
	+uTFeKFzHkKa2p1DCXWNoxbFsjT3XAvyyZg2qbY6nDvtPlOLyU8gdcLpZ/+pyaC31WFBc+0GObrxW
	nVRkvVM6kqb59fM1HOKLa6i5tGpRqkMl34FcYQxaHoW+FYE3uFRPaYuzPHEpn7Ty8QRnhQbOF7JEN
	jXXUIFqAFiTHDg3KYZUqwHFGEaTEqLyT3aQZdafL18EV+huMYook00W5FbqM8rVQFg8gbRxCJPPIB
	tfG5qQqi7TZg4dWeNQ1zWsDCxyDByYL9KnVqgW511xSvzDyA8u/QRwViEJ4C9aDabak3JcAgjBWXU
	8Xhs/aBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpX2-0000000DxBY-3iRB;
	Wed, 16 Dec 2026 13:59:00 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWX-0000000Dwqi-3CVA
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:43 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-33fb4680717so4930920eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 05:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429509; x=1798034309; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=K16UjctB8A8uHXWMgZQACKEToVTklgM25/t6aGq8peFoPRPmFjSfb3WCAZGsqxAEDq
         2+K9c9CiBPcIe642NKDxrGchiTfQDgoSz4lH3QHBxrAeBD4S/4189YzN5fFN9S7+wBlc
         FnqNqWHro027Jhwg4HWeSBUBefcDJNJDKVi00nlORRnGMIBQwN1qEiCJsrDTN8WoCgXb
         U0WCW8ea8ipEaTLfFlj5fP3xfGyESA0TIflAsuA2PfX3XMINbepH4KtQhHF4SrZNrdxX
         4WbagYzeUFb8pX8Udzhkl8YC/dOXWLcZVJ5uB/PmzwMWsvnFs/STUfiyTaNE+aX7nmJ1
         sTZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429509; x=1798034309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR99HK6DDi7Smb+uQVriXpELPvVNU+z019dBU0/6qTw=;
        b=vBtv40YgQIfPuWsq8VLezNiviuhrDvyevxsJskNPNZiGXEXAV9tsYmlY85m7a/m1x9
         cn7q3m2pj6XFZIxIrm0sZW3yX+j/avHpJd4zJY1S5egPnkHOHnj5Vh/F/y3eqWKx0b/3
         ATxB+L3Yn9GJ0SClel+qyKQidqjpgjLMROoekzi5XM0r+gb4ikrKx8YRngY6dwinauoB
         QlPWu8n2xUNS/cHK4tX5SArRo71+itpdGLKLzXhFu5SHTRxt2Or+ty/jIe2P6t4W2PL+
         /sM/6rhW0pPBBroSJP1yW56jl1uxTKaeujszold7MduOIqIbIl9jdCuX34iWJ1NL9bEa
         koMA==
X-Forwarded-Encrypted: i=1; AL+hErHzPvVE1iQqBMdGL+XhWjUPXOeKAgnbD+MuH6tCkIJPSOV0smewmMGr/l71PacyMkqniGbpOGjDr45wvW8Q8A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmcqv8GozSCcRu5J/adUM3hdKzVdfMnQsyteZE67D8/0Lsk+ki
	aRp7NCUz7r7XVQMpvowBlhsivGmVfl2K09LUgt9I4bUA8D5qW20Bhd2f
X-Gm-Gg: AZFdTZcjJnJE0aC3g3fLQ0Lw+BvCk62xhQftFah4qc2Qg394XbXfq/DuVHy5Ay+RTs6
	/m186xC1HgrKDTsLvBqA4W0izU0+YGWa1/0/7jUmbU9bKK8gLb51Qe/iWVibJ4sPRqRrpBZyF2j
	JO68f448IVl1foV2tTpAJzqQg7uoLBbLI+J/kj5uDjqlkqorehyHRAPZFGzMLRXrrn/sS0t0bZf
	GbZxDLhN7pjkVaQXUX14eldANHg/wvNc1pREZyu+0DaUR5Lb8z2KowfGJEvnIN8H6aXC/9jTmul
	1SAXVSwp41y8dnTUHfuz2vmDqs89JA935HD61kicWdN1nE2kCTR78OHSMJgVFsqzbi92IOcdsh0
	Ft5q+997wE2YP1+xnwim3Q/S9DfcNd6ylMqPucZPdoWJfxc7aSgMBbfdwA6qbL+2XZOhKwXmRJC
	Qo4+L10YQfDnyInyQ39L9b0vos8TzEll4x/5FdJ6T2ux+ACz18OpMGtD0dsVJz0U9TL+GNg1ToE
	dDl2gOPSV/1FtKHMERu/KNqdF/XvcTRZq/OdBOL1wGAA7/yrc0TMNxJxkjZhOZ7olTb5TofoimX
	6Xu9qY9JxqfG8VBuO/eKe41Vslz4phghBHZMpwX6vgG7TEJ4kpjqJGjaeX0I3hJ9q5R1P+En/h/
	Bh6i50gLKwxFzGQ0rdMOM
X-Received: by 2002:a05:7300:72cc:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a577d22c0mr2823034eec.24.1797429508963;
        Wed, 16 Dec 2026 05:58:28 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:27 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 3/4] Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
Date: Wed, 16 Dec 2026 13:57:56 +0000
Message-ID: <20261216135757.2179563-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055836_543269_07A07D73 
X-CRM114-Status: GOOD (  10.51  )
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

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 612d21123a..a0bcbad345 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
