Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46BF606A327
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 18:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=agL6M8zy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RllgQ1D4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eIeazyRriwfK0Tn0Q0jiEyNi1wudTHCRXhaTCeWC3C8=; b=agL6M8zyVmKsZKdrjQIUC1ymc4
	mlD89SycSkuoSWEzZqGBHPtrrb3IIuxLdzE6xc69vpISiZ7r0EWoJznqx5DrVe6BidFt5Vxfbuz84
	/8xqRw/1pcqDJyUQ4IU/XHgRTQiNsYpIkQOjvW9Nm4eJoKQICIf2SR9rOCePatEf7wMSS756KzIt2
	V9DbBQamlnvWhNtNVytI5W3QNfg4ynN+GJ5AYyAeh/Lh4rdTK9zHCUSKXGCxSdivpjmPsCy7b7jUR
	uDcTggpDqrafv4NLqnLa8DQvy30vo6uWmId+VXDc+ObPnfG15o9234FVLUUiC1EjsrDKZj8b/QgMG
	4MO4FaHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu9n-0000000Eon2-2vZ0;
	Wed, 16 Dec 2026 18:55:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu9m-0000000Eomc-2ql1;
	Wed, 16 Dec 2026 18:55:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7085F41637;
	Wed, 16 Dec 2026 18:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526FA1F01562;
	Wed, 16 Dec 2026 18:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447318;
	bh=Phfb4rb7XZYmrWCSk8E16I8Zk7pn/GfYBSD6+hkjOdE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RllgQ1D482HUqW6w/6dr2gPiY7QzJx31XueMPDykPIcjiCnRazm5uwziiSVKedhon
	 6gCxcxzTFoWwut4fRAlXW5hkoRokkdSc6LtuywHlNKaeOjvA3etYFdxPKOSzhM1U+U
	 C1z0TwkmvxIKm1HKX42wcdGxpD6Z2/nUVE4B7gIPqGIC+CJlIw7OFcBO8sVYsDE3JH
	 6xPksv67UrRIuFyEWY0n3jpU+pHApDBDUPAwyHE10NiwLBn78AeGahA62pmQ2G1YCU
	 rpBlxfnm6HhcuVP9wtY5Pal9SXOXToimSddfJWMK239511klwT5/CZwSx5UsMTL06E
	 zR3VFHGooVwng==
Date: Wed, 16 Dec 2026 18:55:13 +0000
From: Conor Dooley <conor@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
 RK3568
Message-ID: <20261216-prankster-citrus-f1612b98d4b7@spud>
References: <20261216095343.2504526-2-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261216095343.2504526-2-midgy971@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8286962943223193881=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8286962943223193881==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Hq4vCbKlErcLEA51"
Content-Disposition: inline

--Hq4vCbKlErcLEA51
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:53:31AM +0100, Midgy BALON wrote:
> The RK3568 carries a single core of the same NVDLA-derived NPU IP as
> the RK3588.  Add its compatible.
>=20
> The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
> only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
> bus-idle are already handled by the RK3568_PD_NPU power domain, so no
> rockchip,pmu phandle is added to the binding.
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

Please fix your threading.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
>  .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-c=
ore.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.=
yaml
> index caca2a490..e5d093dad 100644
> --- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> +++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> @@ -21,6 +21,7 @@ properties:
> =20
>    compatible:
>      enum:
> +      - rockchip,rk3568-rknn-core
>        - rockchip,rk3588-rknn-core
> =20
>    reg:
> @@ -75,7 +76,19 @@ required:
>    - resets
>    - reset-names
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      required:
> +        - sram-supply
> +    else:
> +      properties:
> +        sram-supply: false
> =20
>  additionalProperties: false
> =20
> --=20
> 2.39.5
>=20
>=20

--Hq4vCbKlErcLEA51
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLekQAKCRB4tDGHoIJi
0g7LAPoCGMKIWAuBDlZG2kUeP8lNOVS5DZo5sRhBU2gyB+QHLwEApr9OFKhViDqn
i3eOvzNFT69o3w7DInKoOT2MT2rKUww=
=PuBR
-----END PGP SIGNATURE-----

--Hq4vCbKlErcLEA51--


--===============8286962943223193881==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============8286962943223193881==--

