Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF21F606A32E
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 00:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sNywPTJ/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=UpgaUQnh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VSElKwobvpdxc87SJvfXq/Eh85eUUNCWZlMOxAp1LRE=; b=sNywPTJ/9RzP9yLf3F+hqOLmBi
	mhSg7gCNwrHypcdKLiG41l+EXlR26KIwQrgG0KCNY5xedjpaN44jiTiFCQW6JkXXES0/Jd0FD/zdf
	8A4UYccaN2k/PU7Ev1EA+TlIgRBT4mYY6xEOXCaUyZ0VM86HkFUDcMmx7OkVCiUQUYIno0bZlhO7X
	Rg4YGKb9NbWbhH9rjueWvg4RuUZmHHZ+88qIfphekDjU7gjJBnJKmFFGR1IZDcptqh3hrCWFTEwiG
	Av+CGgSzrPF/4T77UX61bmCrCHQA8uV5a8fh+rmSMXIrJC98jMOAC9QivDXWwIifokDhQIFLZnE7N
	qhOKk3qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXMU-00000003mhq-2EPV;
	Sun, 13 Dec 2026 00:22:46 +0000
Received: from sender6-op-o14.zoho.com ([165.173.180.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXMN-00000003mc0-2bBr;
	Sun, 13 Dec 2026 00:22:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797121305; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YfdZg9iCx1yaFxxg5ByXX1mK0/Yj8/ADsJfPg9C5hO51KePuP45GcQshDdmvUbY8TxVwwJmktJoccYzhA6HFs2oLMrvCWjPXeuUcXRYljhYuKb8ky8xMqJO6pLdvL/kUK7eop9PnD6/D/Ox82+zhUWSL/t+pLjJZnXUCxeIUaXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121305; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4QWhmkoOYgAjdTGVK/FHJjLk6R2KGnOS8Mws6LDZIh0=; 
	b=m27lXVLrDjHU2UO7XpQSNRp3oMCznmzbBlVW9Vt8f57CsXTSv2ZB8vjUFinMHuViJVY6Pnj0qvszHjDRHCT3p6b0/nPdfh3pso3nVGpuHI18Pvu4oJcaXd7LuxuP39TYMVAp/il8aQ5vLPvDaxAYoCPCIz5k/5m95gcbb0l+Rms=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=UpgaUQnh/bWcNPyb24yVa530yvlpcjDyPhMudNdCvsaea3Gj/P+yczCqnRSsMFClkCXvQeL7k9EA5UGByz4aSsqVvZfbda4mViVgWTm1DjiKULdCG6FaOlMgIbTBfSzq7j9kTXhby7n68rFluxemigMdUZ8X8yRu6EUzoZT2rS8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=4QWhmkoOYgAjdTGVK/FHJjLk6R2KGnOS8Mws6LDZIh0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121302824626.3629551019602;
	Sat, 12 Dec 2026 16:21:42 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 181CADBA30E; Sun, 13 Dec 2026 01:14:55 +0100 (CET)
Date: Sun, 13 Dec 2026 01:14:55 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
Message-ID: <ax3iYr6409tLN7Eh@saturn>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>
 <20261212234612.GC1693850@killaraus.ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261212234612.GC1693850@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.98.2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_162239_752189_F7162144 
X-CRM114-Status: GOOD (  19.24  )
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
Cc: Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Andrzej Hajda <andrzej.hajda@intel.com>, kernel@collabora.com, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Jonas Karlman <jonas@kwiboo.se>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Alexey Charkov <alchark@flipper.net>, Damon Ding <damon.ding@rock-chips.com>, linux-arm-kernel@lists.infradead.org, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Ricardo Pardini <ricardo@pardini.net>, Sandy Huang <hjc@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: multipart/mixed; boundary="===============8871979511850068548=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8871979511850068548==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ah6rqut7pydvd3cz"
Content-Disposition: inline


--ah6rqut7pydvd3cz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
MIME-Version: 1.0

Hi Laurent,

On Sun, Dec 13, 2026 at 08:46:12AM +0900, Laurent Pinchart wrote:
> On Sat, Dec 12, 2026 at 07:26:03PM +0100, Sebastian Reichel wrote:
> > Explicitly suspend the DP controller when the system goes to sleep and
> > more importantly resume it properly after system sleep exit to recover
> > USB-C HPD register state, which is lost when the system goes to sleep.
> >=20
> > Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro=
 (RK3588)
> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>=20
> Did you miss my review of v12 ? Most of my comments on patch 14/23 seem
> to also have been ignored.

I replied to them directly before sending v13.

I see now that those replies were not send out as I recently
switched laptops and the mails are in my outgoing queue due to some
config issues. I suppose this mail will arrive together with the
other responses, sorry about that.

Greetings,

-- Sebastian

>=20
> > ---
> >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 1 +
> >  1 file changed, 1 insertion(+)
> >=20
> > diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/dr=
m/rockchip/dw_dp-rockchip.c
> > index 070d2a92e6c5..85f24128a614 100644
> > --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > @@ -280,6 +280,7 @@ static int dw_dp_rockchip_runtime_resume(struct dev=
ice *dev)
> > =20
> >  static const struct dev_pm_ops dw_dp_pm_ops =3D {
> >  	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime=
_resume, NULL)
> > +	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_r=
esume)
> >  };
> > =20
> >  static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data =3D {
>=20
> --=20
> Regards,
>=20
> Laurent Pinchart

--ah6rqut7pydvd3cz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsd43oACgkQ2O7X88g7
+ppX0w//WNXf+T2KBQ0njHygoo0LigYqQjXjOYTDQmLXAT6Kv6xg5ISaCezbKgGg
w+wfx+NnL7XKLU9TU9DUXVYFggIKTb1a7bS3BzxuoXvZVF7Kpz63J0uUFopN7KD0
ZIHr4bHknZHupEoixAlqa3agUrMWLAv3akNvL/Yx9Wv+McCr0TAtR8ijH1bCcL80
DMH0wgxoBnJHabD93AsYmuv368chLzLSGiGou28a2+xKpxO2wC7I/Q7XCR+gGhbE
L5j7S/5wKLQaQbDTtucaaChI+DuBtHbe2LwnzW6mGLKm/DS38r9exrIaJ1a6J56Q
8o7YmXfEzyfP649KYCLL/wDiUGg3LfnQi/WKsWVetfo2I/MutyRsQp/ZNSHZAAnQ
q89o4CkUsabknh0sJsmUxGndl5Cy59bGbWx4CECC5UG9M1uJabLikNjxILi/mwZr
ivCsnFfPdH33VFygIs65mEQg+J+1lNEVDcdgL3SEahIOzpzhchvrNDbsBbuxmmsC
XXir6GHO9S53Lswn9Sr5rR5f0BSS2KvqrvndWoRNLzuVaI0R5XChMSkzJXKLEuzq
vzAsyOMA9cjiPsIAQW0U3A+Qpkgp15xvQcvphNxISSRf/dM2cPc9XQZLXQdl1E0y
HM5JQxvUCJ8RsBfPtHIooM1ewr+zqwhb/OsfHe77WYAJE/m/x+M=
=UqfO
-----END PGP SIGNATURE-----

--ah6rqut7pydvd3cz--


--===============8871979511850068548==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============8871979511850068548==--

