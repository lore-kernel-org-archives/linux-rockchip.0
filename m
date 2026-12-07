Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A554606A339
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 19:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IFGY4/oH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqgst3KY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VtW2aNSitTm7K+wjHcABQkQzFXe/9As3iRLILtn03a4=; b=IFGY4/oH00o/FXkPtzHHKQ4i6V
	S6StLFM9dNVYKM4jv5Xoi+T6I9qo2oZYYz8zH4BZSr1b1yiywImCDoHkCG1P2+yMJY+6Dmjw66wF+
	CKfV4H26qCrB8MkZq6DYAju0CiOsiD7TrInJaWGDQvehVK4QlcK7LUzOreG8pQR8m6Yq5CbeIKd82
	8qha2D8NfHTw7k1qsWSwJVR7u20bj6AHKZmHFFmsXVTLReeytZx0HI5PGIo+LZf/BXMnddM5A19ZU
	NZ7rdSI1EL+LKVuFScTWKKrdvLl/LjdXxP29y6KWrS4gosbu4wDhTkMnAsM2wJ0lp5ad1EtJIdYAb
	KAg1Dtxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeh2-000000076oA-0kCw;
	Mon, 07 Dec 2026 19:48:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeh0-000000076nv-3tqr;
	Mon, 07 Dec 2026 19:48:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E9DB43F22;
	Mon,  7 Dec 2026 19:48:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78DF1F00936;
	Mon,  7 Dec 2026 19:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672890;
	bh=RBas2kIUyl6zM/Y8YJpNu4eMoTG7PEZXj1c9jUgpZRg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Aqgst3KYN5hXIEz/FtRdIeoIImPNe07V6SpaVC96uQyEdBk+5bN40sEbUnyG7gSKk
	 nhjbt2s88XRe8e2ETCnmCMgncql+4O4J0WJDvNlGJzqztFX6H2UR7PJHFaoYrZ1sUD
	 MXj5Z0wOKw6E26QYUdpdFEJN85qFHvogX2zXu3pGEb+ZlX6HAcDZYzY+jfGsAmDFHX
	 +Z8rM2/E68wyAt4tbjd9lR8Mq9UrgKBkDqZOugCnwcZkszdkeDEdHsqhF58ag4DhRk
	 B5PvSpgAS7uv7O219gK/6Az7iO0SqhutVWyPkrN6bHfGKmqHRSsbTwvEn29W6FnfMh
	 ANG2pH1wdFVVA==
Date: Mon, 7 Dec 2026 19:48:03 +0000
From: Conor Dooley <conor@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Message-ID: <20261207-reenter-headwear-dfdcc44f6ab3@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207123026.2491912-2-damon.ding@rock-chips.com>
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
Content-Type: multipart/mixed; boundary="===============2909943701022985726=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2909943701022985726==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fuiqDNEz5bePADVt"
Content-Disposition: inline

--fuiqDNEz5bePADVt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 08:30:22PM +0800, Damon Ding wrote:
> From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>=20
> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
> several new features, and consequently differs in its bindings.
>=20
> Instead of expanding the ever-growing rockchip-pwm binding that already
> has an if-condition, add an entirely new binding to handle this.
>=20
> The PWMv4 hardware is a multi-function block: PWM generation, capture
> and other functions share the same register range, clocks and
> interrupt. Model the shared resources in the controller node and
> describe the individual functions as child nodes, whose drivers live in
> their respective subsystems. Only one function may be enabled per
> channel at a time, so the function is selected statically by enabling
> the matching child node.
>=20
> The controller can use the "pwm", "osc" or "rc" clock as its working
> clock. And the interrupt is used to signal events of the individual
> functions, such as the end of a capture.
>=20
> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>=20
> ---
>=20
> Changes in v6:
> - Model the PWMv4 block as a multi-function controller node with
>   function child nodes instead of a single PWM controller node.
> - Add child bindings for the PWM generation and capture functions.
> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>   "ROCKCHIP PWM".
> - Describe the clocks as controller working clocks, and select the
>   source statically via "rockchip,clk-src".
> - Drop the Reviewed-by tags, as the binding was substantially reworked.
> ---
>  .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++++++++
>  MAINTAINERS                                   |  13 ++
>  2 files changed, 153 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576=
-pwm.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.ya=
ml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> new file mode 100644
> index 000000000000..b9ab894c9485
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> @@ -0,0 +1,140 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Rockchip PWMv4 controller
> +
> +maintainers:
> +  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> +  - Damon Ding <damon.ding@rock-chips.com>
> +
> +description: |
> +  The Rockchip PWMv4 controller is a multi-function hardware block found=
 on
> +  several Rockchip SoCs, such as the RK3576. It supports generating PWM
> +  signals, capturing PWM signals and several other functions that share =
the
> +  same register range, clocks and interrupt.

> +  The node describes the shared resources of a single channel. The indiv=
idual
> +  functions are described by child nodes, whose drivers live in their
> +  respective subsystems. Only one function may be enabled per channel at=
 a

Driver subsystems have nothing to do with a binding.

> +  time, as they share the mode bits in the control register; the functio=
n is
> +  selected statically by enabling the matching child node.
> +
> +  The controller can use the "pwm", "osc" or "rc" clock as its working c=
lock.
> +  And the interrupt is used to signal events of the individual functions=
, such
> +  as the end of a capture.
> +
> +properties:
> +  compatible:
> +    const: rockchip,rk3576-pwm
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Working clock of the controller, from a configurabl=
e PLL.
> +      - description: APB bus clock used for register accesses.
> +      - description: 24 MHz crystal oscillator clock, fixed alternative =
source.
> +      - description: 400 kHz RC oscillator clock, fixed alternative sour=
ce.
> +
> +  clock-names:
> +    items:
> +      - const: pwm
> +      - const: pclk
> +      - const: osc
> +      - const: rc
> +
> +  rockchip,clk-src:
> +    description: |
> +      Select the clock source of the PWM controller. The "pwm" clock com=
es
> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the inte=
rnal
> +      RC oscillator.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [pwm, osc, rc]
> +    default: pwm

Why is this a fixed property of the hardware?

Should this not be a runtime decision, selecting that which best matches
the current request?

> +
> +  interrupts:
> +    maxItems: 1
> +    description: Used by the individual functions to signal events.
> +
> +  "#address-cells":
> +    const: 0
> +
> +  "#size-cells":
> +    const: 0
> +
> +  pwm:
> +    type: object
> +    allOf:
> +      - $ref: /schemas/pwm/pwm.yaml#
> +    additionalProperties: false
> +    description: PWM generation function.
> +
> +    properties:
> +      compatible:
> +        const: rockchip,rk3576-pwm-output
> +
> +      "#pwm-cells":
> +        const: 3
> +
> +    required:
> +      - compatible
> +      - "#pwm-cells"

Why is this not just part of the parent node?
There's no conflict of resources, it looks like a convince to probe a
driver rather than some actual property of the hardware.

> +  capture:
> +    type: object
> +    additionalProperties: false
> +    description: PWM capture function, exposed through the counter frame=
work.
> +
> +    properties:
> +      compatible:
> +        const: rockchip,rk3576-pwm-capture
> +
> +    required:
> +      - compatible

Same here, no properties at all so this looks like it exists just to
probe a driver conveniently.

Why can't you drop the child nodes entirely and do your pwm v
tach/counter decision based on whether or not there is a #pwm-cells
property in the node?

Thanks,
Conor.

> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        pwm@2add0000 {
> +            compatible =3D "rockchip,rk3576-pwm";
> +            reg =3D <0x0 0x2add0000 0x0 0x1000>;
> +            clocks =3D <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_=
PWM1>,
> +                     <&cru CLK_RC_PWM1>;
> +            clock-names =3D "pwm", "pclk", "osc", "rc";
> +            interrupts =3D <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
> +            #address-cells =3D <0>;
> +            #size-cells =3D <0>;
> +
> +            pwm {
> +                compatible =3D "rockchip,rk3576-pwm-output";
> +                #pwm-cells =3D <3>;
> +            };
> +
> +            capture {
> +                compatible =3D "rockchip,rk3576-pwm-capture";
> +                status =3D "disabled";
> +            };
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4c49..e98092b8eafe 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24349,6 +24349,19 @@ F:	Documentation/userspace-api/media/v4l/metafmt=
-rkisp1.rst
>  F:	drivers/media/platform/rockchip/rkisp1
>  F:	include/uapi/linux/rkisp1-config.h
> =20
> +ROCKCHIP PWM
> +M:	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> +M:	Damon Ding <damon.ding@rock-chips.com>
> +L:	linux-rockchip@lists.infradead.org
> +L:	linux-pwm@vger.kernel.org
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> +F:	drivers/counter/rockchip-pwm-capture.c
> +F:	drivers/mfd/rockchip-pwm-v4.c
> +F:	drivers/pwm/pwm-rockchip.c
> +F:	include/linux/mfd/rockchip-pwm-v4.h
> +
>  ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
>  M:	Daniel Golle <daniel@makrotopia.org>
>  M:	Aurelien Jarno <aurelien@aurel32.net>
> --=20
> 2.34.1
>=20
>=20

--fuiqDNEz5bePADVt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcNcwAKCRB4tDGHoIJi
0rSUAQDXTFy4WOP14BBx+tA3B1as3udEDcHiFhPrzQ6VmX+wnQEAxHIRnhsLLoYl
Tgiz0K8thEUWqMA/oD5BeKXkm6KCcQk=
=USga
-----END PGP SIGNATURE-----

--fuiqDNEz5bePADVt--


--===============2909943701022985726==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============2909943701022985726==--

