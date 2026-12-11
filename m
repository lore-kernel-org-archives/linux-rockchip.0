Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3479E606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 05:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5VLIZuR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=Qh7BJzY2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=iTnQMLsL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:Subject:Cc
	:To:From:References:In-Reply-To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mHx+H/gUfNI1leIdF1PN/AbVFm1STWffR3MO+b1JIyA=; b=x5VLIZuRifsZ+mWGuKT2K+LDs1
	pC0FRWfqgnl7Slg+13Fq1s7BbxvaTEPtOU7Y5HkWeMO9ypgoxErxlmQwyZkOuQUSD7aewz2XIKzlo
	SBxm7Q4OIAw3KZKmmWUh+WmAoTPVkVo1eX0kiSUd93ANjra3yogpzZtaRMjqzz07ReTgUqWkdKZEE
	d52ZNblNzL1b3yr8sbJKL4ySulwdDyBpjGbC3NN83wcEPnhamhYCVZSEbnnoKlnbe0iBfqHyKvJjN
	vrNKfdBqKPkzK8vvCTJDwR026/jhIHpdRWz/UHW+J6zIf6NRBnPlE5rTChtRQfuY/QI5nDFpa9aoj
	ZaiCj0VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtME-0000000HLV2-0Lqj;
	Fri, 11 Dec 2026 05:39:50 +0000
Received: from a11-135.smtp-out.amazonses.com ([54.240.11.135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtMB-0000000HLTH-36VW;
	Fri, 11 Dec 2026 05:39:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967585;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=C3onEou5sUv+c+aytwhvGc9w09IPECKqXdS47dvPMgg=;
	b=Qh7BJzY2KfqYp1tYC43t6szbws7NU9j9bOWak2VA/wNhtiq5uYNu5JI6K9wtDcha
	ayyfFj4WKe2V/UIVjhpEp7O3xZKEQI0a8AHbLC/fz+zAB2cT6Rle/mGW4Np2v7sWp6D
	bf5E59QhNBEYgvQD1Nxa7/WXnN1DLPn7yDAVnumc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967585;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=C3onEou5sUv+c+aytwhvGc9w09IPECKqXdS47dvPMgg=;
	b=iTnQMLsLjkept1yQ93hShe8xlMX1sZi2sBGBmFSow21ouTgek9pg4klixcM8J/y6
	xx+vafaY5LvA6N6EUOTyROh1osDgM4Urg/77DzcqQX8ShUs+nrg1uZjeFBSToE9pVZc
	emOIpNRIjNfPTzxXt14xcTzhHL7mj1dSWDG93Ays=
In-Reply-To: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
References: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2639d55da-beafecde-d3f5-43d7-a125-5fc4778cf7a1-000000@email.amazonses.com>
Date: Fri, 11 Dec 2026 05:39:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.11.135
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_213947_839419_B4DA5FD1 
X-CRM114-Status: UNSURE (   4.55  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the compatible for the NLnet XiGuaPi V3, a board based on
the Rockchip RK3568.

Signed-off-by: Aethersailor <me@asailor.org>
---
diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b..623c821 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -879,6 +879,11 @@ properties:
           - const: netxeon,r89
           - const: rockchip,rk3288
 
+      - description: NLnet XiGuaPi V3
+        items:
+          - const: nlnet,xiguapi-v3
+          - const: rockchip,rk3568
+
       - description: Onion Omega4 Evaluation board
         items:
           - const: onion,omega4-evb

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
