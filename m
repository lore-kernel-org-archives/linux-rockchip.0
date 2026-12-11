Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E680F606A327
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 05:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Heho/7G+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=QLRXOJ/g;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BLRhUiRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:Subject:Cc
	:To:From:References:In-Reply-To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n5GHOuaMlWv8x4d4w+/++jd3rqYr4rNW0J21g/xjYJk=; b=Heho/7G+WwEGDZOOFFGB84FJnW
	ai1pJU07Jf/ji/fDRYo4GRTRq+CJcVlO5B3C//QNK3kpfBUff0MVc1VqFRyYKeRf17eFfoPtDk0no
	347gF5LvFVkm0vOyqsr80UC3PQh49amErttV4uSAkEXGMYBZUkxKrBiHqQjP3U5GRtTBYyWPqucT/
	D7SUV+Wxlm/xgdr/l+sKJFZJnCupvnq3ZxZ7sZT7xr+q6teMY5t9Cu0YHpq3YbzT3dlUvrEu7DBF7
	H4K+Lt9rvfNzOYU7IhmTbSic/jJuH9JqKVTMff7rIjto77Hq3+GCMV/VZzA+pYsn/vb8EgJ70vx6/
	ahglXrBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtM8-0000000HLRt-3MjB;
	Fri, 11 Dec 2026 05:39:44 +0000
Received: from a48-49.smtp-out.amazonses.com ([54.240.48.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtM6-0000000HLQt-0DMk;
	Fri, 11 Dec 2026 05:39:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967579;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=xvAi4ArKVRJLBIOJ1P5FLUQnY3t0RbNEdhqZj8xPzXQ=;
	b=QLRXOJ/gUnRUfAddCU3DXUOeiRgsPdWBFWpIlZeW70XV8PXPTWvEIJFUB1cSW59e
	QbCaFWhHDyNi5RAv1sTX+UCcI7p1MgdbKA7F4FzGT0dF0FvB2ozHQuzVrdxx/nj0lIy
	SHlAoz0pkMmr0ZvAEDGnuq+UeNQtDSGdYUwHLBuY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967579;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=xvAi4ArKVRJLBIOJ1P5FLUQnY3t0RbNEdhqZj8xPzXQ=;
	b=BLRhUiRS5UfExldN97KnhHhOzD2jqTnmLn8A4WGPd49XDpIELwqwyFPh/RiAwWc9
	GUb8wXT+CE2eRCXLvR5fpXvGNPL0DwA+1vDAi6Zei9FasRyIRZ0BN/xQib9nYfl+sax
	Ip7vZYk9w6bMwNb0OYRA/JOZXkwniIR21b1+FCV4=
In-Reply-To: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
References: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2639d3f60-47c7b7c3-5ea6-4f72-9c42-17811dd2e7c8-000000@email.amazonses.com>
Date: Fri, 11 Dec 2026 05:39:39 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.48.49
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_213942_145487_335713E2 
X-CRM114-Status: UNSURE (   3.98  )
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

Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Signed-off-by: Aethersailor <me@asailor.org>
---
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06..de58f84 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Nippon Ceramic Co., Ltd.
   "^nintendo,.*":
     description: Nintendo
+  "^nlnet,.*":
+    description: NLnet
   "^nlt,.*":
     description: NLT Technologies, Ltd.
   "^nokia,.*":

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
