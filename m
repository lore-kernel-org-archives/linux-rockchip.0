Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4337F606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 17:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rcR47uVM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=IX3UDdF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lOTeKH1xjf8ZhlxNrwa+aaaKIi9Bljaj1EqUYx4cMhk=; b=rcR47uVMHyLzEbsbceGEJV3Phn
	6WNP1nfOgDJ2t/lL8yQSLy4Bsr4aI0UsorulcsGJyWzf1nLxjSVNVMj11GVO8UC48IY9kQFeJcLBR
	pBryM+hO5h4CxeFJtqZtoZ+OI2sMASQKfBf1lRQah8oSITP1Q+TWBwJ84DZIn7xfV9d5yD3kZQX+i
	ojb7UDlxE1/NCgvJgpAazKAjQnvljHMHEnyLe++IK6x+4Xa/Q4KI8s1IOEbf0twBva0cYElSGmp6Z
	yusGRkLen+5LsATv5zlD8XME+QL9+pSrwo/LQzwo7Zpw4FOf6ufI162jirT7qqacQ+3rrIoGyq8eh
	vm7zSxdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRJS-00000008qNq-45Kl;
	Tue, 01 Dec 2026 17:06:42 +0000
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRJQ-00000008qMV-15QO
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 17:06:41 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796144747; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=M2K1U6ILz+A+RLUALSeoDWsBQHHahBbDvLteVBfmvhUx2VOddvIqKzzDUeVb2yKGvC1kPj/xkopYleBV5Z782bwpkd0s3fxX7mjAqTeAWxNAlFNaVuMcF7zsD/gVp8gNd8fl6tZtlrBUAhCf8CRtyqk/mZ046WnzkrwviQiZR18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796144747; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vTfgbRWqkt8hJ6iqraEuUzSI/21JhKFdwVWAknRgC0s=; 
	b=igj8rxKsm07t+oz/rxlm+ygxlejmN2zB3w7r5Wz4SYWvwpqUw6gmj1PFK+VIpkofZeB6gXS5QRujPdYK3eGKNT7STf07En2BRJJgXUN4RhNiPu9WDLWYHQgSWBSyhGM8KiBL1EKGGT1l32QQur6bhfSpNtFMDY7Kp8Ds4eCaL1U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=IX3UDdF1V0pmmUtkC1H5Xz1MLh5r3DOuW62rGc1nT+3nW79ptryOOUFj+qdfegfrmE2lcOkqzy3rIlsx7/XLXOQXPWDrPJXGEnFin10srsJTsP+R9gUGEFzVISy58tZO33S63/U4ju9LvPk1Y8WZbS1DgDOlkCt1fADFuAQ+thI=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=vTfgbRWqkt8hJ6iqraEuUzSI/21JhKFdwVWAknRgC0s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796144745128436.71351516719756;
	Tue, 1 Dec 2026 09:05:45 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 69568180A29; Tue, 01 Dec 2026 18:05:38 +0100 (CET)
Date: Tue, 1 Dec 2026 18:05:38 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Sandy Huang <hjc@rock-chips.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Andy Yan <andyshrk@163.com>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, kernel test robot <lkp@intel.com>, 
	Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant plat_data
 NULL checks
Message-ID: <aw7-PobITQMuKLPw@venus>
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.118.59
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_090640_354601_CE925255 
X-CRM114-Status: GOOD (  18.98  )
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
Content-Type: multipart/mixed; boundary="===============8822403340971968128=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8822403340971968128==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cgvrkrilvousveck"
Content-Disposition: inline


--cgvrkrilvousveck
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant plat_data
 NULL checks
MIME-Version: 1.0

Hi,

On Mon, Nov 30, 2026 at 05:43:46PM +0800, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.
>=20
> Reported-by: kernel test robot <lkp@intel.com>
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  .../gpu/drm/bridge/analogix/analogix_dp_reg.c  | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c b/drivers/=
gpu/drm/bridge/analogix/analogix_dp_reg.c
> index c1344a3f013a..ea74c37ddd88 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> @@ -71,7 +71,7 @@ void analogix_dp_init_analog_param(struct analogix_dp_d=
evice *dp)
>  	reg =3D SEL_24M | TX_DVDD_BIT_1_0625V;
>  	writel(reg, dp->reg_base + ANALOGIX_DP_ANALOG_CTL_2);
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
>  		reg =3D REF_CLK_24M;
>  		if (dp->plat_data->dev_type =3D=3D RK3288_DP)
>  			reg ^=3D REF_CLK_MASK;
> @@ -122,7 +122,7 @@ void analogix_dp_reset(struct analogix_dp_device *dp)
>  	analogix_dp_stop_video(dp);
>  	analogix_dp_enable_video_mute(dp, 0);
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  		reg =3D RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N |
>  			SW_FUNC_EN_N;
>  	else
> @@ -232,7 +232,7 @@ void analogix_dp_set_pll_power_down(struct analogix_d=
p_device *dp, bool enable)
>  	u32 mask =3D DP_PLL_PD;
>  	u32 pd_addr =3D ANALOGIX_DP_PLL_CTL;
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
>  		pd_addr =3D ANALOGIX_DP_PD;
>  		mask =3D RK_PLL_PD;
>  	}
> @@ -253,12 +253,12 @@ void analogix_dp_set_analog_power_down(struct analo=
gix_dp_device *dp,
>  	u32 phy_pd_addr =3D ANALOGIX_DP_PHY_PD;
>  	u32 mask;
> =20
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  		phy_pd_addr =3D ANALOGIX_DP_PD;
> =20
>  	switch (block) {
>  	case AUX_BLOCK:
> -		if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  			mask =3D RK_AUX_PD;
>  		else
>  			mask =3D AUX_PD;
> @@ -316,7 +316,7 @@ void analogix_dp_set_analog_power_down(struct analogi=
x_dp_device *dp,
>  		 * to power off everything instead of DP_PHY_PD in
>  		 * Rockchip
>  		 */
> -		if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  			mask =3D DP_INC_BG;
>  		else
>  			mask =3D DP_PHY_PD;
> @@ -328,7 +328,7 @@ void analogix_dp_set_analog_power_down(struct analogi=
x_dp_device *dp,
>  			reg &=3D ~mask;
> =20
>  		writel(reg, dp->reg_base + phy_pd_addr);
> -		if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  			usleep_range(10, 15);
>  		break;
>  	case POWER_ALL:
> @@ -464,7 +464,7 @@ void analogix_dp_init_aux(struct analogix_dp_device *=
dp)
>  	analogix_dp_reset_aux(dp);
> =20
>  	/* AUX_BIT_PERIOD_EXPECTED_DELAY doesn't apply to Rockchip IP */
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type))
>  		reg =3D 0;
>  	else
>  		reg =3D AUX_BIT_PERIOD_EXPECTED_DELAY(3);
> @@ -836,7 +836,7 @@ void analogix_dp_config_video_slave_mode(struct analo=
gix_dp_device *dp)
>  	u32 reg;
> =20
>  	reg =3D readl(dp->reg_base + ANALOGIX_DP_FUNC_EN_1);
> -	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
>  		reg &=3D ~(RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N);
>  	} else {
>  		reg &=3D ~(MASTER_VID_FUNC_EN_N | SLAVE_VID_FUNC_EN_N);
> --=20
> 2.34.1
>=20

--cgvrkrilvousveck
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsO/loACgkQ2O7X88g7
+po59g/7BdcwyVELGA+z/mhXKEDAj0cZ8EE/qLwHpSC0p0082YXDwSKJslq7SDZg
9kouN9JYV0eK7qcawTHhqG0SxhW+md9LieOPwTnmxkZ2IRGnQjRlUkMFnumpUCvH
6FPeGoSTYTdmREilBvhtWga7+S1kyPV83ycKMGebmCXylB5B7NIUFlyNIsyi0sPY
85nxh7NbWVzXpouh8OdBmAqoulZJ0FosbrawJnkbu1XpiJgF+soIRD3j8cGnjJtI
e8f925n2HZD8a8LHvXKiFE2OE1LDRHg8iEmORTaGJHK6mWmM0AZVJIf8I0JTt4+A
QouMqSBeydOU0F69G8Hfkc+cY7Mzr1qxo0yg1d4a67ACBabb3WE0WC8M/pIBBFNs
iB0s8F2MELGjnpo1H7WuJ514VIRMv871eoiuqRRXk3ZEIpRmpOPNn5AoYhyYajJa
mceEPSzNsxFSQOOTTA6ZRkgsDnNHIPW4wzJrcuwEPQXqSJQIDmSI3696x/UPpE2N
W4rFdn4qI2r8aBLgbIrl5Q/f7V3c0//g0ovbHIzgNfRNRj1I8ciwfQpsTuWozr2K
47eKcNK7lwGrovy5R/jvJzTNBVMIgj5l+47J6Q0qovI5Hy7YsuKW99q6ImDaiDUw
5/qop7/rZXdQ/+9pUJxmjWU5D254O7YRE7kJzUV/J4tYJAF+TR8=
=KYjl
-----END PGP SIGNATURE-----

--cgvrkrilvousveck--


--===============8822403340971968128==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============8822403340971968128==--

