Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52EA606A69A
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L89GZ5a1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2CTWexo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tp3/mX5YoflGoVE0oueZSliMoJUelrWtrVmCAMzQ6eM=; b=L89GZ5a1aEc7AAl+a23Woiusy/
	aPfKR6vJWgIlG/N6dhqB/zwvsTKartDI6udK2QjyDXfaGqAR0Et61USEr5t3G0YCaV+ptkfiK5SQY
	B/9VLJm1lc9LrXZOIUCZPx/yrLUlIEW5SJC17+/sPTKD5Kl7AJGumXNN6nbGc6EIucD3ivLfeqg8z
	+IdocCp0D6zrzEtNypoG58rH7GfLdKOO9S+v7n+wZ/O/SgwyHWHEFUWgqC3fThq9mJmnUho0pVgRS
	4QI+iSsFUDhejJP34J/Qm4L/YZeNDVCqLYkS0I+nVMAaN/X0vsB5P8VoQjXlaiF5mpMfBXzF7x4hz
	5yHCj0yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBfO-00000002RiS-0pmd;
	Mon, 28 Dec 2026 14:25:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBfM-00000002Rgy-1lmn;
	Mon, 28 Dec 2026 14:25:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9236C612F6;
	Mon, 28 Dec 2026 14:25:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7271F000DA;
	Mon, 28 Dec 2026 14:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467935;
	bh=HBs9DBbk7rh6yZw4+90GZj8XAwKTi51mwQXYDZr1djY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h2CTWexo+M/pfOeDlGYQ6ZNvEHBJ4n1/TFEyqooud1gJz+KWczbmuzw45JQEPd1Gt
	 7qfjsQFFy3XTRqSxPdnYATRMlmJyEnX81ZML+IbFpoLs83L11CgNhzjcCdEHNUEB29
	 TphVXarvqrQkTng9cwsbb7LkYGEFw8VvmrC7h9OetoPklo1Ldq+LU8j2botHK2iINo
	 kBBEaJMzvZAsUhPpBCrv/6wpe9D18IEMVxneEEGR9QBMJ0tWDV5Yyfo5M7zWNUy2IZ
	 WOoyWF5wgyzY+Qkcmde6oX50CL+jGBUxoOQCtjInxuQP2bNRLyocqm9Bc5N+DmXacT
	 +qM450U8htevg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 466044279579; Mon, 28 Dec 2026 14:25:09 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:25:09 +0000
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM
 clock management
Message-ID: <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Cookie: Phasers locked on target, Captain.
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5848911366735067079=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============5848911366735067079==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="D6IBAADAV6JdBN8Y"
Content-Disposition: inline


--D6IBAADAV6JdBN8Y
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 06:14:23PM +0700, phucduc.bui@gmail.com wrote:

> Link v2:=20
> https://lore.kernel.org/all/20261223125105.4862-1-phucduc.bui@gmail.com/
> Changes since v2:=20
>  - Add Heiko Stuebner's Reviewed-by tag.
>  - Add a blank line between the two clk_prepare_enable() calls.

I already have v2 in my CI queue, please send an incremental change for
the blank line.

--D6IBAADAV6JdBN8Y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJxRAAKCRAv73Ows9A4
iSytAQDhSoLVQ1Tl3XjM3aYa6VjBueA/CIEk6UAzguLPoVTDzwEAh33w4tO+hdmf
ZSpndcUz9qszsip54yqy7y1QOZlxMQw=
=NM4e
-----END PGP SIGNATURE-----

--D6IBAADAV6JdBN8Y--


--===============5848911366735067079==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============5848911366735067079==--

