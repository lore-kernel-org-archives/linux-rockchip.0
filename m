Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B61C606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 19:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s1SMMDI2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFxBJ+Yf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZS7Kw3mblaPOX8AFG07TitcC890cV4wKWM1uhVfyZ3E=; b=s1SMMDI2aA1AaGcHQ5nWq8t+Gy
	/mPXYVbeCCR2lRGLg0Nguk5jgH+OQfi3Xg3MbnA1kPW6LjHQhMDbye/DPLx3k7RTliGo24S281oJ7
	KpzNb5OsSAZeySlgyLhSlfj36KICw3iLCEQWFU53lHO4hJtTnAHEkM0WGoh3mD4fP8CaeWjaAjyIl
	/zRz/YuhhsSKOVKg7s8CvAH1iiHaofr4EDBYQRTYjz4i4/Zfs/RXJ5XjnWLl78DXhjUtqbo4EJ/NU
	9YXqwzOqYLTsbgpZ49m0LhcdAyilJkl9ImmWhoiamEqn+hintzbbi03LeEzRGqVbrqaeHGtsWJTR2
	w0xDdzNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb154-0000000ABBS-3vw7;
	Tue, 08 Dec 2026 19:42:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb152-0000000ABBC-34UV;
	Tue, 08 Dec 2026 19:42:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3F036023A;
	Tue,  8 Dec 2026 19:42:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BDA1F0092B;
	Tue,  8 Dec 2026 19:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758947;
	bh=ceYSInIqMmV6Vn4W1j7g9bWKBmNHyveAeY7QWKr8t3c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fFxBJ+YfhLSbDEtI6I8aAOU52wqp6c0BumxYTD4tCZgcwGv/KVUyt0hQn+wZoPlxf
	 CFs4dxrdpstfShnpBujiCAuBP4CZEZDrbDN9iYgwWk8+9SgHpeEbfSwSOjaxaiyx1f
	 Pdgp5AKXycFdSnmSpSltbgx98pb11O17k32npPEI+CNkGIGGhk1R6LsXQM+jWha/AS
	 4yISrv/wbHams9y6er7E05HvMJlVbTi5QG/RWfR2CWgZviwG6W/wDROMCdlY87Lmuy
	 Gvn9KFlqYJtmgXncJUQfkWmSMhpWx19mUdtVWR6X13H8GrKUUM9X9NR/e9WRjjeFeL
	 LT+Ym0aQK/clw==
Date: Tue, 8 Dec 2026 19:42:21 +0000
From: Conor Dooley <conor@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Message-ID: <20261208-friction-crabbing-cd2dc56b2358@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, linux-iio@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>, Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>, Rob Herring <robh@kernel.org>, Lee Jones <lee@kernel.org>, Sebastian Reichel <sebastian.reichel@collabora.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Detlev Casanova <detlev.casanova@collabora.com>, mfd@lists.linux.dev, Amin Gattout <amin.gattout@gmail.com>, Alexey Charkov <alchark@flipper.net>, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Michael Riesch <michael.riesch@collabora.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, William Breathitt Gray <wbg@kernel.org>
Content-Type: multipart/mixed; boundary="===============5204684072485069727=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5204684072485069727==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4y0kIrOKq3c3FEp4"
Content-Disposition: inline

--4y0kIrOKq3c3FEp4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 02:54:37PM +0800, Damon Ding wrote:

> > > +
> > > +  interrupts:
> > > +    maxItems: 1
> > > +    description: Used by the individual functions to signal events.
> > > +
> > > +  "#address-cells":
> > > +    const: 0
> > > +
> > > +  "#size-cells":
> > > +    const: 0
> > > +
> > > +  pwm:
> > > +    type: object
> > > +    allOf:
> > > +      - $ref: /schemas/pwm/pwm.yaml#
> > > +    additionalProperties: false
> > > +    description: PWM generation function.
> > > +
> > > +    properties:
> > > +      compatible:
> > > +        const: rockchip,rk3576-pwm-output
> > > +
> > > +      "#pwm-cells":
> > > +        const: 3
> > > +
> > > +    required:
> > > +      - compatible
> > > +      - "#pwm-cells"
> >=20
> > Why is this not just part of the parent node?
> > There's no conflict of resources, it looks like a convince to probe a
> > driver rather than some actual property of the hardware.
> >=20
> > > +  capture:
> > > +    type: object
> > > +    additionalProperties: false
> > > +    description: PWM capture function, exposed through the counter f=
ramework.
> > > +
> > > +    properties:
> > > +      compatible:
> > > +        const: rockchip,rk3576-pwm-capture
> > > +
> > > +    required:
> > > +      - compatible
> >=20
> > Same here, no properties at all so this looks like it exists just to
> > probe a driver conveniently.
> >=20
> > Why can't you drop the child nodes entirely and do your pwm v
> > tach/counter decision based on whether or not there is a #pwm-cells
> > property in the node?
>=20
> Agreed. Will follow your suggestion in v7.
>=20
> I think the boards can use /delete-property/ to make that choice, since
> there are only two functions now.
>=20
> For the future: when we add more functions (say an A/B phase counter or
> IR transmit), would a "rockchip,pwm-mode" property selecting the
> function be acceptable, similar to "atmel,usart-mode" in
> drivers/mfd/at91-usart.c and "atmel,flexcom-mode" in
> drivers/mfd/atmel-flexcom.c, where the MFD core probes the matching
> function driver based on the mode?

It's going to be hard to add this after the fact though, because what is
the default that no property represents? The current binding brings in
two modes - counter and PWM.

This kind of thing is why we like having bindings complete from their
addition, even if the drivers don't make use of the features.

A/B phase counter sounds more like a counter mode than a PWM mode. IR
transmit on the other hand does seem like a PWM-ish thing, but how does
it actually work? Seems like something that would require more
properties than just a mode in order to use properly, like a carrier
frequency or similar?

--4y0kIrOKq3c3FEp4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhdnQAKCRB4tDGHoIJi
0vBmAP9fJkjTmbJcCum4TZoS3IWNRz6D2Pr+psSEeWLd0iFVUQD+Me0yQ3gDYIi8
qp+kSIH9X2rEbhkiJgHycwLHRPg7zQU=
=PyLf
-----END PGP SIGNATURE-----

--4y0kIrOKq3c3FEp4--


--===============5204684072485069727==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============5204684072485069727==--

