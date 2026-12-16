Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A345606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IpbaRV22;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehKtv3EB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/cXf0Exngl3OFNdfHbq4espWD7WHelP48FtbjXKymM4=; b=IpbaRV22WmVaB8Qixyt16NBCa8
	HyIiOMXmkGpoxTOXQx1+FRvQL1upnBmPnzNJKOUDLarSzKelNI6Cl7SmcTrTApyTWbOtYbOQ/IYG8
	zKIabv3BLdWKy0r2X1MvFcBZSKERchOVh1RSeis1iPqBY+tjGQAhl55LFkLhqFlIt+GpSwTQp09m0
	DbQJRN5Iqy32u7wDbYQ3SXD7OnB/nBDHtAqQXXK0fXlqzOZtbwrRR7R2TjBR9DHmif+VtF49vDzV3
	eog+u3YVTnlZREzLa/nMbPAC/RVgOVLz/5SqV8lFcFXCgl4o6v+sXxB4lz8XwLoRYn89KoqzB4KY1
	4VkcpfGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWt-0000000Dx4w-1Lmj;
	Wed, 16 Dec 2026 13:58:51 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWU-0000000Dwol-2lM7
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:39 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3874cf7625cso2782224eec.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429506; x=1798034306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=ehKtv3EBSm//D24n/Eghf4peQ5gbYMsbVzWpx28rbKK8zlHXMhjlUM8qPka9qjAhqz
         E5q/dzWdg22+ZjGs+UiypwvtSNBK8MM8NmutrpJlvJ/TuH00de4y3sbt+oU+IUzswga2
         nhfP2Mh5LDdPObHBDjhDcgsOBmux7gAikCr1wn6Zm/F0qrDfy+Lwkx3C/Ym3+AvDuL2i
         BjCIbT/RQ9HUZHyk9VBBrt4iPVHDKhjUR1B5JrY7wkgSpyEge2ry/H8W6Ru0VxrPOgMh
         Wjh36AkYxcwkkGr9dMPNQCO5psiZ/Weumb9v4UmJdcm6aPdIS+Dmza8eguo2DOUeQTnA
         Ck9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429506; x=1798034306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=sBl4BP8PrnqRH2kC/AN6aBX48D8cqVvF6xU5YrA9QvJZ7+iH73LgYKp86Q/K4Y+0TW
         5MSdribc1PNkhJLKaf3ZuQwU4VOObD0EZVt2CZpEYu6c0Dz/hLQEBf7Dva+cMFL2HKPV
         lyhRL7YLjG2jGvE78cPxS34+MBvR4dmM9xEmOoejcqJ+Z2+3u64jrrGJMNntlLSTQyti
         dQNV0Fl8heLTSfbGywbhKiF1iV4O2uJBgVXB28FeVn8gnDYApJewL9tN3qwuPpBbjXQW
         f2gi8qQStvUbmcD3ui4lv4j3/Ur2c/E0WViP0rUNsCLl1/VoInPV2DSBTPCQwTt7rUC3
         A1nQ==
X-Forwarded-Encrypted: i=1; AL+hErFx5CgQ2z5vPv48icvkb6CiifvedTkSe6xfZdhedNYh5kC7qiNfvgY7HHV4qmYWjAHkIqSPIG1XhGcByBmA3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGhZcIbjiYD5I4vfLZpFr7WNNWXokVgjUqzYTItX3yP5h+3Qein
	1Bm+wp3zA7mpICByjyN8n34kiKnniH3SZjKDPV29RvtPYVPyBS4jD42r
X-Gm-Gg: AZFdTZdG8JVoVDulyA86nk4pQovubBygfi4qvObAKFrqlBmV637Sc2/0jfCbPI2G9Vy
	I4Dz0ksylbljk/nilCasNbIz+6zazuxa0L/G19yY9myhHCJr0aQIdIZYYfYVi/GupdP2f+UR04B
	/W61oecQKbyvXFIWYP0JY0esZef0XX4pTMXh2yT7xm+7r5aV7z+jbesra3Ox/Sgd/UIPdgH5o67
	yIYpLdO26ErPId0Len8Hm7mK+JgObwPeKkOf9yKzpn9AyN+K9TNYuQkBzH4ODz+thtkq2la8VE0
	6mLX924kIVxAWaT41taX0itRCq+NtUlMNKeqgQ2Mu/b3RN5z0kVwOtyHEg31H3QTVW2KU+m4H7H
	bb5RNJyhAPM4QWTuvkWtdP09c0bZ5Mqiw1oeAMt4FdfraE/ZkxWnusmz65s9BIpere//C//QYdJ
	6PzpqWuB+3oCP0iU33whwowhGqzDjwghwX5C9wZ0rZd51k2YQil4IMZn2Qz+ZVWc+UnIs/dsPPq
	kg6DUcbkKJ4dbLicCLw4Zlv3P5rs1fH487iFGsc3gLQfuZR0t3NPQMpXl6beOtZ8orKUFWsTUHK
	mlxlDLb52PtCBfiH47kIHhwlRIRFnHmedi+9gaAROHPHV6SZlBsd35/cyEkJNzYyb7T/STKAuaz
	e6svSNCwhEwKu802Vdg0K
X-Received: by 2002:a05:7301:fa06:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a5734c272mr2805557eec.1.1797429505635;
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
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
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Wed, 16 Dec 2026 13:57:54 +0000
Message-ID: <20261216135757.2179563-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055826_734738_AA2BAF95 
X-CRM114-Status: UNSURE (   8.31  )
X-CRM114-Notice: Please train this message.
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

GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
brand.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..aacef48553 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1981,6 +1981,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^yourland,.*":
+    description: GEDU Tech (YourLand)
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
