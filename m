Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDBD606A32F
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 08:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4sMI9Kjd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WlG+HZJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0wxVbxfieJvrKhcS4z6cc9jw6mpN29HYVaPLYHRDUQc=; b=4sMI9KjdS1QXJ429ZwyZc47pB/
	ZgqISbVKEVJkrL30FhAU7hwuuNk2V51Lboetl1rA23sddE717qBZFvUbvKLMK5Yd3M4kVAfbL5CAR
	LJ7WAccwAn9b+gGn7ST/jAcoaM0y8Q/d/Z+HiSJ/t3lk6385FkVXx0N3Yqh8YI91TDgQKJ5Sz2gx4
	rX0Npwvgr0l+fo8KVcMcF2NQ1aspH3n/YgpuDYRthNl9e0V0GLKZd/mype1txypGv46qlHic0tDQy
	S/wVLWufFuOfkV1SiiBhNo8WO4AyJo9MsXdmQl+u7/2PPNjBMMorqRoqMyh0unfFnTpJCxDspv3MB
	6jZEBPXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2M3-0000000Dsxd-0ozI;
	Thu, 03 Dec 2026 08:39:51 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Ly-0000000DswQ-2EsZ
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 08:39:49 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3308084f8f.3
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287184; x=1796891984; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=WlG+HZJR4pZgwECebjkreDEcdnmY2wu5Ks3dEKgwIo5/jDCq/8QzwyjKXDFxfVJRIv
         PaPn20AHKD0apWokqoDGUFRLPfOHlLLImmLytNiULlGC1Qj5rTBGnBwUat2UEBlXf0U7
         vXFX4DwS9Da6JYn0wQOnD6j5xQ5ezoI1b4wjYyIdt7zxMjFXJXAGlheMA5DcYAEEt7Wi
         Wb6Q8gMZ37S9gJ9T4o5hUaDrLbte5aZWCNWG3xTL4/RLgJg5an329CdY6kZ6piWyqIES
         kG04AX7x99EDyyEFfJOaNQfdJEOdWQ3XJelTZxW0sf3le29g/XLerQMACcWGCCIR16Vf
         rsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287184; x=1796891984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=IAuMlXSWnL+Lu8NvrSCo34fgxn2kdqz+PXfnfnSnLS7AgAxJn/OPZD+BKIv7fkrHAc
         z+B3Yzeb0HZRU8/n59Jz6Z2co8Nmen8/23HV563xoL60uu/4UchOIBj2O03FivorMYwp
         4dDke9hi7ilKa8g0oeQtg0w0aRVA5PwnKq4L8TitobGfVxNBcxN3UGFSjC+LhsXBX1hc
         5mzsIYfSvQBcxryFg/r9eFJ2fY34+hm7Q3rq8N/5DHXx59Z0+8cvxoEqN5V3PayYQHjh
         DtoI1IIStHl38ipCFHwKGUOAKl7Hzw6IkRL4iUlccmKOnluOcb0hjIEQ5axC0iS7o9op
         DN/w==
X-Forwarded-Encrypted: i=1; AL+hErFdbtY/DgUOXEG+LQr+O1hi8lbhNo/LWFWrPJALNr5JLa58KKSHF49tUiHbhlZJqQA0243t/gWm6IfBDo6IPw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/fll3hzJqMBXc3sBVeb6qsRdR8kjximCZ6djrSx7Hz8L+jTct3
	uvNucW0h0DstcZk/NDFZJD6V/AeYkyPW4z8kw4fctSXLm0aaejFJYxKUUsJH4J9LO80=
X-Gm-Gg: AZFdTZfyhrgqOySa81eBOQbycR2M0l3jn91EfEx55HwFqbV/414US4aKTHQLzh9dh2P
	+7G1C4RpnhyJBjqv4GiU8xrrUAA8iewbpQTIo8DY8o3GdBGTw6hhlsKLFSgUx6KYcKLZxurLV4t
	0YKvKNUkeVYb0M78EJ1WmDmSvvxAWb/8QVO8zgdYmy4MPkhfLkGA2HZl9C/np16WlW0MOdlXJMQ
	U9LrOcDCuPifqiMEON5f44cuT1Xh4nMAVSs8N0s9hIumZP45U7UWZ39LzeB4vbPZoCP5MPKqp2O
	UtuC9Fh+xgvTH+YOYKucyBJXV/7wRsvs26an0piI1ixTKw1LROzCkpHu0i2AcjWFjf9fDROlgro
	HR+wrz0/oNxsfB0iJOJ4fKfO+dtJG6sTFqURvJewz+i1DWdGHDAKdoRo7jCG+dwb90lazgbkLLo
	yRdSnLxiZH5AkaO1kradj29aMhpBOE5G/U201gQ2J0qWjlK11axw9ojAS1/kV/0h7o3yqjoVvYE
	ViX2+wWBbcjg5TfGTAgKupJ9sHBpc7o9EOWlyYttZ6Gclxh5nks6fk3uUsXdzndvMeplwbU24pF
	FWJrUEHDuWk8xR7YsS+A1I9CxhubhhkQiiIyDXjEn2BtJLZs4r3znZf5u4XGf4NW0m3Dlpw2iOl
	ZwDGmr9ggT9+yI3ijW8TT+C1RMRj5UdzM0+0=
X-Received: by 2002:a05:6000:60a:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4cec7f28e9bmr3290029f8f.46.1796287184324;
        Thu, 03 Dec 2026 00:39:44 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4b70c05b9desm58932608f8f.54.2026.12.03.00.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:39:43 -0800 (PST)
Date: Thu, 3 Dec 2026 09:39:42 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Message-ID: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_003946_592226_AAE2ABD5 
X-CRM114-Status: UNSURE (   9.94  )
X-CRM114-Notice: Please train this message.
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
Content-Type: multipart/mixed; boundary="===============3874030667278379071=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============3874030667278379071==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ij7wcdqvnuenaoqc"
Content-Disposition: inline


--ij7wcdqvnuenaoqc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id and does
that more effectively than <linux/mod_devicetable.h> which ships all
*_device_id structs and thus introduces a bunch of unneeded build
dependencies.

Please drop the latter, also because I work on removing that header.

Best regards
Uwe

--ij7wcdqvnuenaoqc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRKsoACgkQj4D7WH0S
/k4h9gf+IlIsuGdyjRYqoEKc+uXCCpEn5llQw3qqecOFV5KmHh07FhkoIZkhwBK8
aMidWIiTEulis6aaOeXTMha2MhNvAFfZoKTJIODpX2Zo/Q9EgZt+7jgjJucTe/qN
iqU7EPXwg12misgANLejFbflGqruqnEr6dBMjNmd8/fGgzH36EZfNYvkxO4kW3yH
ch+23kKULc1lEkY1Js/bZlakvkduTvL15fFt6vf3sNNnzz+VuYHUwIZIL+o5WpsB
lSYqhti1uHtir9JzyYASk1B1DSgw2sgYHABhGwzzdt2ZPMYQrUkT33ys6PKuUGQN
zvgfXuahWmktk86KWL5KSfiXBfjghg==
=RUU7
-----END PGP SIGNATURE-----

--ij7wcdqvnuenaoqc--


--===============3874030667278379071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============3874030667278379071==--

