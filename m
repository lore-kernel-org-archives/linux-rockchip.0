Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F374C606A689
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 20:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3Fi08Nl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OSAbQFzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vpIrCweq3yvO3sILxUF8dxEzEor8Mh2UHhVvhM/jcTI=; b=t3Fi08NlszSKhQ7trp65TkRxD7
	XyWdQc7UkFWH/FFdatvvd6tQNXO33KWXo0jEpJ4eR/tTPFGoCUB+wEImgpR79efuuz7p5VRzRPEL1
	7cvA75MRh4Y5SO4aLVsctbRy2Swe66ZA71NVtGya/+xYlt77dgfZ3sOnfUgiv3bNzBsmXPDdxEWn7
	SH5EE6KliSh9YB8R3S3QA6+rAfbFc+QlM+9WvKP87+MDmjRb1/XVi3Dm3u+rxDU8C6hfRzhhlbjnO
	3R1a3q1K1otEPH4/gARUK8NXQE6i6HULHgWu0iESZeyb/9TNWgvzKhZjs3eRfX66tHlqwqKNOmOXj
	OwFexNpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6oj-0000000BXhb-1ngE;
	Tue, 22 Dec 2026 20:50:41 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6og-0000000BXex-1kR8
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 20:50:39 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso681105f8f.3
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=OSAbQFzxX9HGIXpiCg4vA40ke0B6TZNYUCrNzmAozi54N3LNndenFdv8EDIrNl3FGq
         f9XjWbjPKalAcKSnwbVuLph0NuaVx80flx3L1TBJY6mSHENOheayaJn0h/XGyOEcpD4/
         7NXpQ02I9NP/HaoA9xeeW+ul/LJUL07lGvS+xUDBt8HPrsFTiXQSBnrG7cE8daZ/RO2h
         ePimf2tRbkpptg9AMUe0MUhEAwZP0urqpymT99hT78fcEyUcC+a2sCgZSr0XJvYN09+C
         KsryR39H4ue+xtS8pGGlKqczY2oSR0rb7HV6KRVWR9jkORjV0MQk0tvOey27WlPzBRgh
         owfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=wJim6q2m30VJ5uTz7d5AIFUK7anEnoB9JfM28tj+1c7FjEVqmlGML9KQTM/ZTEHAjT
         AXXGDuj07J++c6BqYSwJe8iwEo3RR+9S7d1/eFrf21EKrNrQVtDnqRZsEhao0OrOAVRl
         YbRI1Wer9x2hivC75cvgdN56V2HxdSrRfBtwb2Lr62vGI+lTXnpP9TTbQ+0egJo+hwkn
         rn1J8Vnn7VkoU3wAnPz3poffRSJ0UKq6CWxplqU3ZoKX5znva/l4pQwxYp57apyVlZ8k
         N1xq7wfddDK+FdTX2HYCfhdT0nTyKzCkbccmShIjcT4z16Oxcpk5qfL5r6KmfONB9B6R
         wWyQ==
X-Forwarded-Encrypted: i=1; AL+hErFvRkk4SCdyiEwphahMs7uRrs5Lwir5jt4DIuCLmlVtnA81mZ16cNMgUbY7oKL1ouWf5n52oYdK+vdBOpWn9Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFlO9CaLWaWdjiiMloobuPOHBiPo8hJqvpxLQVqK4TYOISWfVpp
	OdhUibQcqpbLuFBYCQfPdwz7BptH8W4W3ftlmxMPtqbokLEYgcu6TNIiluV5wV4tuE8=
X-Gm-Gg: AZFdTZfEML1GV8EZfprxMTZDHtpp7d7ys2SUplP+KzGVKwl5REreM/5hwSIURYbHe9y
	PWf9TxvjmrH1RzGiiq28C3DbZbS8jOtaxXcSKjAwmVQKwp+7zpGk8aFSI0nWbcDgSprDxPmNDyf
	g/szIcx2tT5a7ZMxGKNNkTD61Q9JDqFlXr1PP+TdFkayDH6OsfqWpJj+N8KfiwTPNOfh9+KD02G
	sn2Wr5HP342wf72CiccjXwtQ1TPzf2UgL+K2dvHsE4USmH2iaSh9rFG1zu+FGq8kBVZb4TpedW2
	KlJYKiWfJyludskF5Eaz4H5WEoxeMkICrVRofyFH3mRfG2wAHXGOH5dcUGA0/9UTpXx1Jj8HGjO
	l2bSoA3Z2cVGH0+rkjWJNKQillDsTJs6z/HVH1oZxCItmwrCEjVdSbK+C+h1YjIIptOyETQApk8
	OtD8pZ3vNUfUXJPkwA2+2imJkQCAk6fn9CkqInRAmQqqoxJm7TV1uOc6SZcS0EnE1PWENLrTfYU
	LutXc8C0j6JpCza/8Y7lwxqoQlSij8s/zmoyVjPEeyDuw+FEIdmD2TC5NGkfqnT7tdP1w+FluJT
	U91B/QhTgnDAk0FVd1wlX/jvx4ijohSKKDQN9tRHECXOqfb6Ad2VlDw=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_125038_472084_8D07D1AF 
X-CRM114-Status: GOOD (  14.83  )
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
Content-Type: multipart/mixed; boundary="===============5773855149874844281=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============5773855149874844281==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--


--===============5773855149874844281==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============5773855149874844281==--

