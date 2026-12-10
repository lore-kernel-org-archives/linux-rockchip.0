Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C224606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 18:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k6rms2Km;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqJPnf1f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C+KT2ka3P7PPHhtAfUkm9iBXbnjBcJI9GGwAxR7aMXg=; b=k6rms2KmWiZnPsE+bX25CBil3g
	+HH+sUPZ3MPbBQ66tLP7Jlh6jrv6ZFgh+Mhs0CpqJ8SS7AR+e4u+a2r3u35HLbGp98BfwWJOJGEOo
	hw0ZX6qTw87Y3CAIi4n/HyODodc+h2BIOd1HIhci50l2dpE35BXhbJw0OmBEftMOQSRZbcXNt4yUC
	edWu2oMm1GcduUjnJhqo39rKrczrMvmc5mqj9qQLsO/i5wUZZnioHUu7/O8O6U/GEPRBKjD4a2wlA
	+swHdzLKTEcsXGeE2QeEwXMh4B+igd8HuuEDsiJq9D6btGF6E745Cprf8o2+lVZagaDqbjycMtCGT
	894K7+HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbj3z-0000000GJzE-2sTX;
	Thu, 10 Dec 2026 18:40:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbj3x-0000000GJyR-3zKz;
	Thu, 10 Dec 2026 18:40:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F9B545585;
	Thu, 10 Dec 2026 18:40:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809341F00A06;
	Thu, 10 Dec 2026 18:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928017;
	bh=AiOJVIUWWsZnTeb2bDQzw+d7mC3wdpu/Hv3Wu9KxyyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BqJPnf1fGZvaCdpG72pP/t0Gilmf8pgVS7Qba7VxGKjzlRoRDiNa72YeRbPo8pLSA
	 whZwdpz+mxE5Wpj+24PqOAbmjkWomNTmT+4IVwMzGlS/F2ZAVsp8teR++24q8x0pcR
	 03ugCvSml+HZPd4gAFWoIJvLLKzba/ua3rB14/UxsXSVtTwFMbPq9Q7aUkXlGOagi3
	 o2fp4XUse8XZN6nwfSiNawjpKMWbqupDYCYGObYugSiqKNYdhAMWnSbiRMiBJ53wVw
	 y3WYmrb2mdq6ZEdClFDYvy+HfWfHAISHDCTupd6+qbD6y/9FxHdLgJ4xcgpIOtL8Oc
	 Fjy1M7XoUfCAA==
Date: Thu, 10 Dec 2026 18:40:13 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Message-ID: <20261210-sherry-regroup-f5ae503d7e54@spud>
References: <20261210151123.1486581-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261210151123.1486581-1-weihong.guan@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7244402702905853071=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7244402702905853071==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Hq2j8osPSQHWXsZE"
Content-Disposition: inline

--Hq2j8osPSQHWXsZE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Hq2j8osPSQHWXsZE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxryDQAKCRB4tDGHoIJi
0sCeAP98WyWRjOeYlYaL6/tDWYTpGAp1cLvwpQzXyrWQg5PwFAD/eJUYLCBC2V+Z
Ik5ZacrCCT5tuTnay8LgthQM60oxcQQ=
=myic
-----END PGP SIGNATURE-----

--Hq2j8osPSQHWXsZE--


--===============7244402702905853071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============7244402702905853071==--

