Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F320606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 17:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WsyR1c3P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1TQj8jD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLwJ+PCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Skg+pz/BKCuFrY/sYDgqT7S+/RHMw7c0SdKvjWUwZlg=; b=WsyR1c3PiZ2RJ1z4efNE2qFnsR
	h3sCMeCFXWQJmCIxNzUYsK2Z7igCMkONsiFsAifvTTdArVyyHzrAqBibEVPMm8/4Jl2S5odgQ3hLf
	WokuArumoz+Dbgl71E3I6ys1PhF91Oee/FkA8cazwQ10Iwrc/f7JpsqJLZ9b8rrYEQOpOlrn8r/JI
	yvww9iLcWV74j2dpRuZyUC95RDKU4Szd0nacHuwZrqKZo15/ViUNMDG+s+xzrR5VsAxgrRi+BpIUd
	mURAZ6MhH+nDAg5FWpjLg62hcgaMmw01mvm+rTGGiFo7CQ41EFSKypYoMBUQ6BzuIPVhsuzxqwf5R
	VUPcLFmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ6d-0000000DuMo-1cf9;
	Wed, 23 Dec 2026 17:26:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ6S-0000000DuKk-0azF
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 17:26:17 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpL7X3232261
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oDeibHHXV/taU+36E3mDOduZ
	ANHvmozwCJx5RdhyWbc=; b=i1TQj8jDH2omGTZm+z0iK+zykImZtCfNdjKvdlHW
	MESDfZpeDfFde1PACwLY99v0/Yr1/dqZmKTES1Up+ccexIa1d9P7dCpJyPxIbsEj
	vORDmmYNvi5bXSq82eJWkJi1VyAXxQewy/ob7nXfHrHXixjuAvpVLxBe8uLIXe8F
	rhxT+p3oPzmXNEClXLGmILjI3KFcfmwpJ5ut2gqimlgb71694qMFGKceuTsgCyNw
	Yc7sLa5WsATbfbOP2jldkkwT8l7XBt5QMjkQz7q8m4j/ZGZQzcKOdXnRBftUqbsl
	WZ2XHVhf6055zQTt8HTLPB1XchQYxotVxVE19fWeqhWz5Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9sta069-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:26:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9523d235933so280653285a.2
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 09:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046774; x=1798651574; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=YLwJ+PCD/Gg240QYreHjwADgLp7Yy5L36e0+s75q2w210TlK2917SWb9PKVTm/Afua
         eC/kYBU9Vxbuy3cfCuiTBl9NfeCgBm8Oko1pxC8ynr4KiE+0saamfwXXjK1n6Ca227z/
         xTh3pIwLWJC6lvhp+piRKm3MB7tLZynZvlYgZYW2S+SsSwX5a764CDuMn8VJC3FTs7Xy
         3iRHghq9bxShFyUnIMr845A2N9WkYXZdWjkqBD+1gciCCw62b+f13CsT+HUaaD4xsrcA
         ABJ6qfw6x8UCTBsu1DJdTqe5Np0SwaUx5MqO7RYTVl6VSw5oRhy1aStUojoAlb65WwpV
         Xs6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046774; x=1798651574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDeibHHXV/taU+36E3mDOduZANHvmozwCJx5RdhyWbc=;
        b=QibJdgpSb3UoMDgmIfBtQm8MNaYy4vYz6/bV5j8MhfqKZ8gxjrYakEnsybAToBnFw0
         tpRFNtkRJTJK4aWWUfObuCpM4V/PhBSSoc3mWe8L6i5sLXFDVs9FpmMl5zq7omdeuw9i
         yVAGRFAp9X1OOh2Jc1JUKK1poKdzh0cu6dPWftJ8P2MuOFjnddSLLevyepUsqVdLyeGj
         D0GwpxhGNRMo4T9TYXWKPGL5V1C6rPIkk5kgdvuH2LlLWdunR1XY+j7i6HPr4NiOxNqZ
         9SzCLzrNrbmW2C5dZlIAIWCCbpv+WRin0watNQtam+mPu/Gj8cR9So/FfD8kv6t1BtWh
         4Gbg==
X-Forwarded-Encrypted: i=1; AL+hErG5gJQfkmp8ehi6u6geGTp0Js2MiLfqW0OGZzNB+AVVSXc5yh2RHFp2EZwa1KqJrwqO29dCYqjDIcr98y5/4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGNlkusjjgZMkDAJis6IqP7v/hXd5MilacCZQBT/7Pl2L+TxoXE
	oG42D63Rgx7hWInIGU+vEEDKW7ksPwMCNQmywWVLxG2VG8DlP9W/m8iwIzNaQtBgmtWmgktE15g
	IyDguATnvokbaD0S9T6kpsSu84JBfHkaTTnbVWdAkKPuxaMy01OuBrFgGlsCKfPpxtswiChq0+F
	Q=
X-Gm-Gg: AZFdTZe7NqWLM4GCjQas9e+Vq+YBkc920tce334HkHKgzpEJ+6RvSpwdHBz75Gy1lZG
	P5u2bvww7/fmo1V4kmkWEaSVrxnJ5+TYk3RZuhkpzqX+c487JUB8PxwHgVJyVU84X97ReYboCry
	6R1QAXK2PW5pB0/1jf7PNpD5//4QSteUSZBg6UuaKQUBH+Qnv1NY2CnoQ5lzMPed4YQKQ8ekh0n
	DcArXD01KRYZHJtIFqHsFPejgx5mGjJXLcyFodyESQ5WSaB7N9d1fp+IC0BxOZUA/CthN4EI0Y5
	JXo4BiRpDY84C41Hgg52kMav0yikDodi3pMQlUnX2xP3gFDOdULSn/rks9hgQgoaHeGL4HWcDUy
	kSfFWEYSySezHfc6O1MuCwJ1IA1usOqUIazAIEVkC2OCxA+xYwjk3ubpDRWt6/WjaprngiojQa+
	A=
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128064485a.11.1798046774129;
        Wed, 23 Dec 2026 09:26:14 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94b:4841:66c4 with SMTP id af79cd13be357-95629a30f06mr1128056685a.11.1798046773545;
        Wed, 23 Dec 2026 09:26:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm422246f8f.3.2026.12.23.09.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:26:12 -0800 (PST)
Date: Wed, 23 Dec 2026 18:26:12 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
Message-ID: <aywENLUN3RHplx-V@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX81HkIq1mlEB/
 dAtmVibiltl8rD9Kh+2za+XcCQzjiPmmj91qoCmC6ITK10slvmdh/0305lKpU8hOBKpAPczb/yR
 ybj6tuifyef8KykMO/q7ByzwrC/ECwA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX8I2m406WCaZA
 QdSkxnylYijDEJFCU35XrqyGVvlkEvoE7KxxO4fSML3wiLuIivhRAwkaX0VzumEEPiGAIgCMP4G
 ozmLm0FXE9ko8UpcBJSm7ep4MAUXgMuiNorukmgoREV+R8M/1K+hInGiGrx+oaYZUexXAConj14
 YJg3mKdbaqP0+4p9DseZpqNUyGUhKLagtc041Ga9PoahRZ8AgBiCI75nZn3f/sUR+J5xMtYESeC
 Y0iOfb9cLPKLmCrRBAjztDN8ZsPJXoep9v+nJLzli9hs8KdITtqaVYTKqHVhxWqKTQAy4ZoP0GZ
 YP1QtoxZEUYP0xhcXAq9IUeePK/VQQwHpOsUhn2nwrWHku0tX8DKpUKHzqTTlQ6MgEmAvZoluwk
 kSg2mtYl6a6yqsccx9KJCwEq4PXx+jUms7zKWSfacAFIlB/IbA/gNSaZaFbLp9ivJvXyxPl13SJ
 iE+Cg9m1u1yt38Wr9XA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c0437 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=TdbIROT6VkbxzaNTYCEA:9 a=CjuIK1q_8ugA:10 a=u95c8BTIuMmpn3_AzfIA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: xJjfM0_i2Si4TU8WB7QuRK2tvmz_pOdm
X-Proofpoint-GUID: xJjfM0_i2Si4TU8WB7QuRK2tvmz_pOdm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092616_317793_8403070D 
X-CRM114-Status: GOOD (  27.28  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============6599723593949394691=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6599723593949394691==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="AnQsy1u6z7XE8Yzm"
Content-Disposition: inline

--AnQsy1u6z7XE8Yzm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Replace needs_sgmii_loopback with a match-data callback. Point the two
> existing v4 users at the current SGMII implementation, preserving the
> same SGMII and 2500BASE-X filtering and call order.
>=20
> This lets integrations select a different wrapper register while keeping
> the clock and reset paths free of compatible checks.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----=
------
>  1 file changed, 12 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index a5f0be3dbfd1..8ae1fe3beffd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
>  	u8 dma_addr_width;
>  	const char *link_clk_name;
>  	struct dwmac4_addrs dwmac4_addrs;
> -	bool needs_sgmii_loopback;
> +	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
>  	 * query it.
> @@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, str=
uct clk *clk_tx_i,
>  static void
>  qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
>  {
> -	if (!ethqos->data->needs_sgmii_loopback ||
> -	    (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> -	     ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
> +	if (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
> +	    ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII)
>  		return;
> =20
>  	rgmii_updatel(ethqos,
> @@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
>  	.link_clk_name =3D "phyaux",
> -	.needs_sgmii_loopback =3D true,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dma_addr_width =3D 36,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
> @@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
> =20
>  static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data =3D {
>  	.has_emac_ge_3 =3D true,
> -	.needs_sgmii_loopback =3D true,
>  	.dma_addr_width =3D 36,
>  	.ptp_clk_rate =3D 230400000,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
>  		.dma_chan_offset =3D 0x1000,
> @@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_devi=
ce *ndev, void *priv,
>  	struct qcom_ethqos *ethqos =3D priv;
>  	int ret =3D 0;
> =20
> -	qcom_ethqos_set_sgmii_loopback(ethqos, false);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, false);
> =20
>  	/* The interface mode is only known once phylink has resolved it and
>  	 * may change at runtime, so keep it in sync for later
> -	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
> +	 * serdes_powerup() and set_sgmii_loopback() calls.
>  	 */
>  	ethqos->phy_mode =3D interface;
> =20
> @@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enable=
d)
>  		 * cycled. The actual configuration will be adjusted once
>  		 * ethqos' fix_mac_speed() method is invoked.
>  		 */
> -		qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +		if (ethqos->data->set_sgmii_loopback)
> +			ethqos->data->set_sgmii_loopback(ethqos, true);
>  		ethqos_set_func_clk_en(ethqos);
>  	} else {
>  		clk_disable_unprepare(ethqos->link_clk);
> @@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethq=
os,
>  		return ret;
> =20
>  	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_100=
0);
> -	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	if (ethqos->data->set_sgmii_loopback)
> +		ethqos->data->set_sgmii_loopback(ethqos, true);
>  	ethqos_set_func_clk_en(ethqos);
> =20
>  	switch (ethqos->phy_mode) {
>=20
> --=20
> 2.34.1
>=20

--AnQsy1u6z7XE8Yzm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywENAAKCRA6cBh0uS2t
rM6sAP4uL2G09vHSS5tZXsDcNqgld4ITvZRAPT7ddbDUJ6WlhQD7BAN6tdz7Y6lG
k4fzXXqqX+YICFcozikbPL0egtcIlAM=
=NV2M
-----END PGP SIGNATURE-----

--AnQsy1u6z7XE8Yzm--


--===============6599723593949394691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============6599723593949394691==--

