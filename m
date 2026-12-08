Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461AD606A33F
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3libMYeE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fE0aK4lC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x880dPtMxUxAnqOY4DKJxIprzmjY3iiMClNYFQMo00I=; b=3libMYeEQqJYtSglpVf1B8srai
	DQcSY7xkTu2IWBRdpUr+1G4pcVGmqL3MsBMaKfqa1MtUnsO/e7VZc3tpQ9vOD/T2n64bxz/uUmS7q
	syDL56BRxubrTuU9tIYwL4ctWVA+N89L3+btct2z84MfZIBuNL+NxNJ2jTPVViw067u/+EHd/uJgN
	zdhmHIMXxeYuD6poWwdIlzD+TAbcTbSKbE2711l0bElWcktiTqxiUvBGaKRw7DLB6Ym7fl/fvMX+R
	AJDxWUIjnCQ8XmsZS20KESPrTDe3XYFsvaVtiZA3wdinI/+fxg47RJMaIACnK+jUoWkyc908Q5wM8
	a7lwpVVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxPB-00000009TkV-3Z0D;
	Tue, 08 Dec 2026 15:47:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxOy-00000009TZo-408a;
	Tue, 08 Dec 2026 15:46:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 61EB06191A;
	Tue,  8 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744808;
	b=V+wONql0+NUmJZYrrTWhj+iAA0mjFhJ/FaWHU4US6I1FK1r7f6jxekm1Z6U/oTi+w+ae
	 Q3yO/PhGBtD3i1kfYoZBehG5Oz+NPHSyUPuC3aM9O1n3mGG+BJDm0Hp9OY15cS0xE/OMT
	 k4k1ora2zTaZwoXqxHWikmw4gbkshRust2ytUxik0tFa0xUxEyOteM910x2TZinF4KIHM
	 P6wLr70vg9yfejpOrNUsGvntlkuq1qM6GF1CArALCxIskcZ4bk+V6IUOwJaiZ8yP3we3f
	 HDtTwO4x3mZv8Ql8Ilyh2Zm6glTLlaKC6oQQvUG6skWsMM6DjeCaFT44DlDMauBhRzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744808;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wuc2DHtCCiDC83Rq33R95MN8nV8RRNijm2wCpvl0dPA=;
	b=YXqKWa8hQD/Gy27snLJrknqpwIUSbVbdWivuhMeHLbVx4eu87cVT3hvWelOYcM1OiJnZ
	 0+iYxAziOenIbhu+a5f2GOrv/DdGwTTRcAsAlnm9nCkkO7CoIS3XZCIP+SIEyCnYX76nx
	 Li37pJl5DSV1DbIwh8aEtMgs8wLWIv22VA/J+nC88s5FozstL7/aTVM5xCsCcwXDwR5Qn
	 vJ2SROvTnsntZzbYzZ69FJ68NmGZNa+r8y+F3cNq0sVNrq8ORmulkjsJ6EE4h6WjKlhMm
	 yDTHoHwRRjLp8Yue+osTvGC1/EIU2BYZxfnb98Fd4Yk5V75S386k778T5odJ5c1JPQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4BEB51F00936;
	Tue,  8 Dec 2026 15:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744808;
	bh=Wuc2DHtCCiDC83Rq33R95MN8nV8RRNijm2wCpvl0dPA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fE0aK4lCbzJcvp3HurPbr26ptq6hIkr+MSd5VWWyL000cYUoZL0gWxpj2jSO/EAaI
	 8CCEKt6vDI9Bz/Kwy+hEYI/EiN6VMu8CE+lnbEAcmltjSWdY6u+c1eN54LlxWhqB2a
	 z3TFviugHaNSKIgAK7hsRIxPbrE8JrSAAIDthHZ5iSTwFJ/y1ClA5mpytJ0iMdoQlV
	 Zi+ydX/NI1M3Z6Zb+LNdrgkX6v6319bqAyPssDlywsZfFcDVP8mBrAqbO0g5+JOVzN
	 lL5hV6tfVrtKVkH0HTrxb7ak8yCedpTbAIaRuwMX5AmEC97TRFH317I4EfL9KdgziX
	 X7Aac5QWPthLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D44DF513E1;
	Tue,  8 Dec 2026 15:46:46 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:46:16 +0100
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add Mekotronics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-rk3588-mekotronics-r58x-pro-v4-1-47ef3654f8be@pardini.net>
References: <20261208-rk3588-mekotronics-r58x-pro-v4-0-47ef3654f8be@pardini.net>
In-Reply-To: <20261208-rk3588-mekotronics-r58x-pro-v4-0-47ef3654f8be@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=963; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=BU/2I7a37Kfne+jc/o8TrLFkXgedxj9FJnYFYAeR890=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCZkX7X5jEIZho+UEjNx4s2o3AHXKhFCzJ/9X
 bsW/73a8jGJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmZAAKCRA7Xj/jnsft
 6eatB/9EpZJ4ByGTYcIFnIxyhKT+BN8t5IZ5sZ5FhO/qhLmIB8BYde/fLhQwmI/6ZDTH3UueGAS
 E+TIeWwdqxI7mvyyBVrZ2CyvIWa4uRvwJoGBhGlaSCUj0oJo/8OXV8jmmyXjqT+1LcEV4ijT/vY
 5oNjAeerLEYdFwL1an6MoCSOwhjN+aLtlF39vlB7fNOEJmNUeDmhRRZWPt7K12ku5Yl6GGG1DIn
 0T+LNhpo+FmqNvbPp/yxhB7x1651goqOHrY4rj27GpxaDqHNC3DeaYoIaF3v/jL8AKm2Kd6XLe7
 J/ARx1AR6HYUha2mMxNo1whjBLbuAOERvADElCpVYaIrUhM8
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: ricardo@pardini.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Mekotronics is a Chinese manufacturer of industrial mini PCs and
single board computers based on Rockchip SoCs.

Link: https://www.mekotronics.com
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..ddf06858856d 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1067,6 +1067,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^mekotronics,.*":
+    description: Mekotronics Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

-- 
2.47.3



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
