Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC2F606A321
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 19:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mCfmkqqh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll0wvWCi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AdiunXQId/Gc/OUPa7lxiQNpsKLYMkj8k4K5c2r0oA4=; b=mCfmkqqh9BnRN5aDDeA/djCERS
	p4W5GCU1kBGQIU6RyXO2ReUDr0gIrVn9aZIVhxMcQ7A1sgMDzzHWwBmSsYabxyvIxD9kL2B0e6kwW
	ObLNxJvS8unaRwpy+y6PoQpuPGVWEiDLpdW5qbWu49GDsHtGG7pC8urJ9y+CDMUqU9aUp9Jo8+ER2
	m6z7OQ7Sw3veZbbaclj+tfJrDVSbAY6xVMxoUiEh52cWDwm6Hesopc1+AngOPRsTZuTYgVQBYm5Ox
	Qlq5lvNXM6bIAsDzN8fZ3VFtlp14ycZUzEOp6AA40B1YmpRQYTW4CjXU9oq/9gqds+6GA0mLKAeYn
	gEMfOe2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduJI-0000000Er0c-2Ass;
	Wed, 16 Dec 2026 19:05:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduJG-0000000Er04-2p7T;
	Wed, 16 Dec 2026 19:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA1B360D48;
	Wed, 16 Dec 2026 19:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EEF01F00936;
	Wed, 16 Dec 2026 19:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447905;
	bh=FWax8aXWZuC6u5BEjmF2fggnrv5ANtiNOUE6Y78b0M0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ll0wvWCi8QnRg/T/Mhgb3jKWR3WH5YqtciyuoZ40icoTRkI2GfLW5GwUU7KkiSJ6N
	 UQxOvE90rDPkQb1a/B5N9A1WKlKYM1sRShrf63USh18GgtPZkGTzbIw3/L485M1HVe
	 STDHS8P2rLdqxe0OPrQfj65D0C7MT+xcM79PJNA6UUy/2gQgFwdW4WTXbLH5AjmZIr
	 kD/n7OxfF25dICNzsctU2a7se4ITJQ/41OG6dNkJ/KVCJI99/1nGKPkkVD0BlcYhRa
	 XdZu4RELrbhml+WxeRezTX7rEtoG3D0OHVsSJaElOqivh2gsZYCRbkGrHb/9f6S8gz
	 aM6f/7OEt8tZw==
Date: Wed, 16 Dec 2026 19:05:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261216-unusual-revisit-2c76647bf789@spud>
References: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
 <010001a27e0efdd3-0af7a4ce-fcf9-4c1d-b38b-863add0dfdd3-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <010001a27e0efdd3-0af7a4ce-fcf9-4c1d-b38b-863add0dfdd3-000000@email.amazonses.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2167649384675499630=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2167649384675499630==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="oPPE2MfjhZYFdalE"
Content-Disposition: inline

--oPPE2MfjhZYFdalE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 08:54:01AM +0000, Arthur Saylor wrote:
> Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Where does "NLnet" come from?

Gemini came up with "Shenzhen Nuli Wuxian Technology Co., Ltd" as the
name of the vendor, but that is not verifiable cos the citation is
chinese and I don't speak that at all, and googling it gave nothing
useful.

>=20
> Signed-off-by: Arthur Saylor <me@asailor.org>
> ---
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06..de58f84 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1214,6 +1214,8 @@ patternProperties:
>      description: Nippon Ceramic Co., Ltd.
>    "^nintendo,.*":
>      description: Nintendo
> +  "^nlnet,.*":
> +    description: NLnet
>    "^nlt,.*":
>      description: NLT Technologies, Ltd.
>    "^nokia,.*":

--oPPE2MfjhZYFdalE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLg3QAKCRB4tDGHoIJi
0kphAP4gmetNLAvYBhpN2gxQcTL55SgdmWVzvEro19pgBs3i+AEA9qo8MN6q/Gis
G3jfFpd2cI7Af8TXr1U+fhftqSHx5w0=
=0XYX
-----END PGP SIGNATURE-----

--oPPE2MfjhZYFdalE--


--===============2167649384675499630==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============2167649384675499630==--

