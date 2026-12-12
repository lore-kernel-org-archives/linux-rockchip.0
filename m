Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725AA606A32D
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 00:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oMJclvwH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AjqyhNYI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PLlrjCzflFCB+srYfK8U13KGTTi7HUFz9QmWTnwgMhA=; b=oMJclvwHSyWBzoME4Kp/t3c5gK
	BLxUGDChxJF92ywZlTEecOKiElwmG8J2wDOj2FDNKQjAiB2EdK2vV4jQmBdpcC9r2XOOifpaClUtJ
	axlEMxeaEnZ4ge1vzzwii+YcO5iCuaUNbiJ78TAQWSzhG2zJK9RR+230g6BiNxvsGrNaAHLnuoBVJ
	NfQ8M0ahnLpBvvZzHnRNKMnpLWlM/ZMls5LIJbXOV5bSBjUlOHlUjBA604BzQO8snwwad264TeTU6
	h+ZK98CMDsIX0NicreZa82hyNDz/P/swjVu1JYbliNwlAi52Yz2lo1gHq1xYLtndkNHaYnUEQbFZA
	AkrnNrtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXMU-00000003mgc-0K7U;
	Sun, 13 Dec 2026 00:22:46 +0000
Received: from sender6-op-o14.zoho.com ([165.173.180.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXMO-00000003mcW-0fm8;
	Sun, 13 Dec 2026 00:22:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797121311; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=g9vnI3O0AbGC8qdUKC+ExrVJeQ1NPb32fXk61wRv4wZyofPZCRL0Xr0xjgeZtLepuHTaWl53CuoY8WK5hyclZVfrtvg63ZZB45Jjcv8bFb4zV/18rWoE3SEApmA9hB3emjBWZkglpMNiI+KGRVbRYIsKwe+3l8tf48eYw1+sbaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121311; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gLlLKY0lctnNPe8JnN2ZcNv15lipRSJETZh6cjAeQoI=; 
	b=iWpZzld7YbBwfOf97S2LYATKGR+txR3qCRCVFQxL3mnXGi/lyzpd33y+HowbDkyiDbzRU49tLmZmABbjiIuKMopHNvk0P7T1iO6BUywV7vLE1EA2RYQmfOZMpGDnb0VSC8HOSks7inOfvy2nYAVknDvf1fCcQO5OoQYlM3/03Zc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AjqyhNYILQNi2jh9j61ZPgqpfOt6fntgGQtIcBlapxnlJu3wcRo4gxxstfTjiVIw9buytGc15Azb5yJ6I8jwwMTfcFXzbr24EOLl70F9ICNxvlN1TOs/qiT4HKwdxu5g6xF6vUBJdpjIxSffjHcwsqKc9SYktltM5aiuIiKNeWw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=gLlLKY0lctnNPe8JnN2ZcNv15lipRSJETZh6cjAeQoI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121309269457.8409863969191;
	Sat, 12 Dec 2026 16:21:49 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 08C5DDBA308; Sat, 12 Dec 2026 19:17:45 +0100 (CET)
Date: Sat, 12 Dec 2026 19:17:45 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH v12 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
Message-ID: <ax2PbRnvYodoIVPL@saturn>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-6-d42d3dc5bdd4@collabora.com>
 <20261122150948.GA2881876@killaraus.ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261122150948.GA2881876@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/295.760.39
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_162240_272522_FD5557A6 
X-CRM114-Status: GOOD (  30.69  )
X-Spam-Score: -0.6 (/)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Sashiko <sashiko-bot@kernel.org>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Andrzej Hajda <andrzej.hajda@intel.com>, kernel@collabora.com, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>, Igor Paunovic <royalnet026@gmail.com>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Jonas Karlman <jonas@kwiboo.se>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Alexey Charkov <alchark@flipper.net>, Damon Ding <damon.ding@rock-chips.com>, linux-arm-kernel@lists.infradead.org, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: multipart/mixed; boundary="===============4700459889426740325=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============4700459889426740325==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ubtekdfs443ub2au"
Content-Disposition: inline


--ubtekdfs443ub2au
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 05:09:48PM +0200, Laurent Pinchart wrote:
> On Sat, Nov 14, 2026 at 06:00:39AM +0100, Sebastian Reichel wrote:
> > The DP AUX transfer method uses a completion triggered by an interrupt,
> > which can timeout. If the function runs into the timeout and the
> > interrupt fires afterwards, the following DP aux transfer completion
> > would trigger immediately without waiting for the interrupt. This in
> > turn means the next one would also be broken and so on.
> >=20
> > Fix this potential issue by re-initializing the completion directly
> > before sending the AUX command.
> >=20
> > As this is racy (the interrupt might arrive between the completion
> > re-init and the new command being programmed), also reset the AUX
> > controller on timeouts and synchronize pending interrupts to guarantee
> > that there are no pending AUX transfers when the dw_dp_aux_transfer()
> > returns.
> >=20
> > Due to lack of a sink, which generates AUX timeouts, this change is
> > effectively untested.
> >=20
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller supp=
ort library")
> > Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-dp.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/=
bridge/synopsys/dw-dp.c
> > index 7351b70bdac9..df0b98cbbaab 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > @@ -1465,6 +1465,8 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_a=
ux *aux,
> >  	if (WARN_ON(msg->size > 16))
> >  		return -E2BIG;
> > =20
> > +	reinit_completion(&dp->complete);
> > +
> >  	switch (msg->request & ~DP_AUX_I2C_MOT) {
> >  	case DP_AUX_NATIVE_WRITE:
> >  	case DP_AUX_I2C_WRITE:
> > @@ -1491,6 +1493,12 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_=
aux *aux,
> >  	status =3D wait_for_completion_timeout(&dp->complete, timeout);
> >  	if (!status) {
> >  		dev_err(dp->dev, "timeout waiting for AUX reply\n");
> > +		regmap_update_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL,
> > +				   AUX_RESET, FIELD_PREP(AUX_RESET, 1));
>=20
> As this is just one bit, I'd find
>=20
> 		regmap_update_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL,
> 				   AUX_RESET, AUX_RESET);
>=20
> more readable. Same below with s/AUX_RESET);/);0/. Up to you.
>=20
> > +		usleep_range(10, 20);
>=20
> fsleep() uses udelay() for delays up to 10=B5s included. Is there a
> particular reason to sleep ?
>=20
> Please also document somewhere (the commit message is fine) where the
> value of the delay comes from.
>=20
> > +		regmap_update_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL,
> > +				   AUX_RESET, FIELD_PREP(AUX_RESET, 0));
> > +		synchronize_irq(dp->irq);
> >  		return -ETIMEDOUT;
> >  	}

Thanks, I will take these comments over in v13. FWIW the sleep time
is taken over from the existing full-reset function.

Greetings,

-- Sebastian

--ubtekdfs443ub2au
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdj8gACgkQ2O7X88g7
+ppW5g/9Hdo3Wty2FsSxSDtn3TFaFbIqvPQ/b6ZOC6qd/Q162j33yiRj4LhMkejK
6LTfqJwtkLIBqhYK7gTeEi0UQIXNwTObGC+ESUxU+7lpkkxsGH0Yfbv83HbS/FGD
+oFrWJEtARD07ph+gHzb/iXlYZSRS0o9vzE5gaNeNUuvdbqA6ju+rczg7gIvkmy1
QfM+64PuBkqVVHIlL+i/C+HsMQgDyZLGNRpVElqDuQkfGr+JkFsG5kDsCsLuWOG4
MaE4wPy96JnQA80uocYfZZn8USsho9fhrB9e9l240YGbY8zrfVBqwVd749Cpr4DY
5XE+BWcAKX2WweSiF6O4HPIbuW36iLs9fjGd50axZZLdHIfCW/5VemCgH2xk/hiT
dljScegjNjKTBfRWvHCJokHZsADE4rZw231nhoGrum3zQQ3aOGL9B8WoKoqr4WEv
WAyFw6jnccEU9sSr+lCxbjarq2tMpwaITTDKChRHuHKafGfWwqYGiij0WUxLdQJZ
hv2/ZBQsLjEB5cRP+eY2pT3HRejCelMWyKBgOUVKE8tmaqsLHLnpxTjfnQhLKyoe
RqK8iYEK6WSCHdwz7CrychcSfgtOhHHCBOvtbuvo8Qtdk3OIQMG+y9bj6Y2tOjj6
8QSCLDlfbfxBUR1STfo6fWqIdiF32DUoI8/zVYxcqWVp9dSQfpA=
=CKBc
-----END PGP SIGNATURE-----

--ubtekdfs443ub2au--


--===============4700459889426740325==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============4700459889426740325==--

