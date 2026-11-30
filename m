Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E29606A334
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 22:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxvPMeHW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=clfUv6gM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cWNcMm99TJ4OOhINj0P0LrXkAP7vxPGvjX3m0/hrBzQ=; b=oxvPMeHWA69EcIY8Q6K2EEomYR
	mtQnVBvga9cSYaTRuwduUHtj1TOmBv08Rt5r18t0/8sAMtZuvVRBtLiJyU2UhsXg7kTUKN3VHNh2+
	B9/d0NredoOfluY5P57hXKRJNOA31rIlXwQlsHx3IJVgbYOocwTqtf1ysmqcb8TYGlXZgG8WWmxFr
	NXDNmN1VjYa5SlshOueRFsDFWcxWl+xOmkFfsSIZhlFDB7/DKkKAunu4jFVaT38hGs56YPxTeD6rG
	JMypil+K7BIoCIVd7KpU0wYP9p9arm6N5iskzvP6AwvomIlvDpvDnYQmvWziqkXR9X3VUoZy1WqVf
	AqkW9tqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYA2L-00000005zPL-2rNo;
	Mon, 30 Nov 2026 22:39:53 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYA2I-00000005zOZ-1pH5
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 22:39:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796078387;
	bh=PnNiO1d1CeGqAEpMm62zk9l1Jde5qUct+VsHTukxzHo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=clfUv6gMJYQ3+x/7/wgYZkBZI+30eHAxoAxGiWL9geT4F27Buuz62SY7jkOK8h5Y1
	 7T9zkMD335qd0rFXfA6vc/9oEimHy1Q2N+Y+fOMTiZ/LSjUjXhk4CcsDvIKjAeJnoQ
	 SEB1xMXh3dtXet6vbG+B/CrsZBWjbdKCXQOAqH1n6GGyVx64fcQKpJCJIjjJ4u+DEr
	 pNzK4SjXmEd6aRfB/DMuZEwqz3vLXSNobXDY9jtEvzhr33o9r7Zb0rbvWJQjWkOqhq
	 mNHB2e7siherxpsUi+YFtGZiAaE1j/LgVngjiXMAEYCy6ZsBpADbbWLWh3TuJU9Flz
	 LIK6xC+nCQrXg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 781EA17E0048;
	Mon, 30 Nov 2026 23:39:45 +0100 (CET)
Message-ID: <5b0d87ab643bbff722b6dc4e02eca92479c4fecd.camel@collabora.com>
Subject: Re: [PATCH v3 1/5] media: verisilicon: Size the VP8 segment map for
 the largest frame
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: aiyengar1990@gmail.com, Benjamin Gaignard
 <benjamin.gaignard@collabora.com>,  Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Andrzej Pietrasiewicz	
 <andrzej.p@collabora.com>, Hans Verkuil <hverkuil@kernel.org>, Jernej
 Skrabec	 <jernej.skrabec@gmail.com>, Ezequiel Garcia
 <ezequiel@vanguardiasur.com.ar>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 30 Nov 2026 17:39:43 -0500
In-Reply-To: <20261130-hantro-fixes-v3-1-5324f239c22e@gmail.com>
References: <20261130-hantro-fixes-v3-0-5324f239c22e@gmail.com>
	 <20261130-hantro-fixes-v3-1-5324f239c22e@gmail.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_143950_664595_13FDA3E3 
X-CRM114-Status: GOOD (  14.80  )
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
Content-Type: multipart/mixed; boundary="===============6331463880634000133=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6331463880634000133==
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-11SgrO/uNkaZLNbqCpGB"

--=-11SgrO/uNkaZLNbqCpGB
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lundi 30 novembre 2026 =C3=A0 21:53 +0000, Arun Iyengar via B4 Relay a =
=C3=A9crit=C2=A0:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The segment map is sized at STREAMON, but the CAPTURE format can grow
> while streaming and overrun it. Size it for the largest frame, as VP9
> does.

Its shouldn't really grow while streaming, I wonder if some VP9 feature did=
n't
leak into VP8 and if we shouldn't simply protect VP8 against that, instead =
of
supported something that will break anyway, and just use more memory for no=
 good
reason.

Nicolas

>=20
> Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution=
 while streaming")
> Cc: stable@vger.kernel.org
> Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/media/platform/verisilicon/hantro_vp8.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/media/platform/verisilicon/hantro_vp8.c b/drivers/me=
dia/platform/verisilicon/hantro_vp8.c
> index 65648c017e76..19a89722bf05 100644
> --- a/drivers/media/platform/verisilicon/hantro_vp8.c
> +++ b/drivers/media/platform/verisilicon/hantro_vp8.c
> @@ -150,8 +150,8 @@ int hantro_vp8_dec_init(struct hantro_ctx *ctx)
>  =09int ret;
> =20
>  =09/* segment map table size calculation */
> -=09mb_width =3D DIV_ROUND_UP(ctx->dst_fmt.width, 16);
> -=09mb_height =3D DIV_ROUND_UP(ctx->dst_fmt.height, 16);
> +=09mb_width =3D DIV_ROUND_UP(ctx->vpu_src_fmt->frmsize.max_width, 16);
> +=09mb_height =3D DIV_ROUND_UP(ctx->vpu_src_fmt->frmsize.max_height, 16);
>  =09segment_map_size =3D round_up(DIV_ROUND_UP(mb_width * mb_height, 4), =
64);
> =20
>  =09/*

--=-11SgrO/uNkaZLNbqCpGB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaw37LwAKCRDZQZRRKWBy
9MmcAP9dFQ6Tv87ro6OLJ9ZuT1bjwBgqa3CICMwJOQzg4snm9wEAlZyKMdZUTs1x
yhk368Eu6ryU3Y2Z/QOyT4k/e64bugo=
=Off9
-----END PGP SIGNATURE-----

--=-11SgrO/uNkaZLNbqCpGB--


--===============6331463880634000133==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============6331463880634000133==--

