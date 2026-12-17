Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E9B606A336
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 19:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Co//bb3N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWWoTngM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9PEWqd7cZjg4q2KLwa0rw+hiQ4TK7t8MCPKgwIql9NI=; b=Co//bb3NGTGQmcT+Ql+2kpemtG
	2z45jWVCYQPQNcO+Men1sFVVnu0yPNoKLU4BcEfsOCa1yrEObFsugQVjuvLsR3y7SyuRwIl49h9yT
	MtlP6H5sGpCbKUAX9R6bFdBh37hJ1xMQhNlQcjylx/trQCgQHbVP+qDqrmaaJ1tinO16kE+GjKsB3
	2nAOf9gFy7jIidUycBVPb8WO3COjo1nonkxXybizZ0qZPC96f1sRv091mkGB36cJXvvC6TM62CZ/J
	pR4O2dsahbIiAJDr556YLP2PuxPAeOi5F6/gG8kFoPrZVddnIvj/fPV/FybNIBVFtvzuUrpoahmKX
	0jUaeYpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHbQ-00000000JgE-44Xy;
	Thu, 17 Dec 2026 19:57:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHbP-00000000Jfx-2zv0
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 19:57:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0151260628;
	Thu, 17 Dec 2026 19:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FE61F000D9;
	Thu, 17 Dec 2026 19:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537442;
	bh=aUaK8ogZ1V51q0Ptx1YDarsSpOcZaV8J455WqiH/L00=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CWWoTngMO/fbSB7iPotvte5krFf16MtrMk4WmyD/dADQzySVkAIYwsO5uB6r4+1qn
	 pTWuyh81s+ZpSLnt27iNSU3Zf8koysQqwMbogEw+BTLL6NxzLVAYQTch2WldBCJ3p4
	 wKBVzrbkRzGuYIQ8gm7LxOaGiA+BWlGOgkOUL5Krz16aSO4UeusAJ3qIWcG8Gv7DLA
	 UzCJiGvdOSgusa589iaoxBw1zRtGz0T2DQIf+Ky/XqL9dx+BvDk7v4OZxjuGjcR4hj
	 5myROhInJDEa4U8dxUN6AOOlA2ntvkkPaDka1rPW+7Y/QPXXMr7c2njhLXF0MoakGw
	 de659sOLqZQjw==
Date: Thu, 17 Dec 2026 19:57:18 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: bluetooth: brcm: Add BCM43752
Message-ID: <20261217-rebuild-refund-e950bc20a146@spud>
References: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1408566300219898011=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1408566300219898011==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="A8Jqp3Hx2GaL+Rgp"
Content-Disposition: inline

--A8Jqp3Hx2GaL+Rgp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--A8Jqp3Hx2GaL+Rgp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ+ngAKCRB4tDGHoIJi
0n1LAP9PnE0t3tF8ZcyjrxlEzpvlXSnHXO7WWimXorgeXYU9mgD9FRCkiV68dG07
XQ/OhK/v2HclQnt5L4j8iRUSNHlJyg8=
=O2NU
-----END PGP SIGNATURE-----

--A8Jqp3Hx2GaL+Rgp--


--===============1408566300219898011==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============1408566300219898011==--

