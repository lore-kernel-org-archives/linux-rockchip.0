Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CA7606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 17:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zfil+iI5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OC5N1INy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S0z2z/cD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fkaWin6uBACC6r/SGcJSn0uPdRgLTvAujyVRYk6Y5fE=; b=zfil+iI5PU2lGOkYxAPrLaPxiH
	I+QI5ZLlsTutmhsTBuDGyQVpOLx9sd51w7Mxxcyf8eDevBXsosyeajUZ44WYiMw/lD4h/ZPGgj9pY
	dZZmqHtFKsO3TDja387OO3WaTljHbwfltYAtwz3k6htK9/gp7i0tEUIIC8D/jmiX8n6bnEhkOQQRb
	dCQ99sIXSdRZR72+EvM+N1SrVV6j3CP1N3KI60aGr2PGEfuoC5DfiuB2rMsUIreKGUz+XgAovLteG
	YAYpR8VUTw039hHv68hxgzp0WldEkWNRqIGHF/NYMXLcIOOvN/WxIWGtmxntBFR56wz1EYIMogm7f
	DrLh3W+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQEw-0000000DwKh-1Ipy;
	Wed, 23 Dec 2026 17:35:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQEs-0000000DwIz-0mkd
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 17:35:00 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpQun3232309
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=37m+T6AwKE0uZUkhMqHWAewE
	TjCCS72D6V7DKiWgKfk=; b=OC5N1INygtu0meQTzzrdkjb76x7EQTXJKRoT7O1Y
	POlQYe76/Dz7Y3bKisBCo4nVcjssSgmUKXjrwFqsbXWMAwkrbyBeVRU4Ddsk6GyS
	DERiVzREaprBNOmtngH7X4c4EYPG6GzoelYtd0Gz/EBTiLcpltGACQS9fiQj7UF6
	F/1OI5Eddw8cwTqz2RLaTcVZkNJI8NgxDLYx8UGeJXM3rlNsXIe2EIPoKnEi71/a
	ZDGjtr7PvhDQPaIvL01e2sUTGwktGbsG/5aTgFEXCGwUrmiaj41h3tmGoPXMZAe/
	9eXjU/cdVV3J0FpGtgDrApnyXPXxF+DdjDyPkPgsPw5ggQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9sta11k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:34:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so394131185a.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 09:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798047296; x=1798652096; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=37m+T6AwKE0uZUkhMqHWAewETjCCS72D6V7DKiWgKfk=;
        b=S0z2z/cDYOx8ZFH0mJA3Z2ViqlFeKJTMQpkR1m/YbBRU/hjqV2OY9t8xpoWd7xdosY
         SUH+IC/vU1vL/Z2NOazuI0kQsgExfGi+A9FaCAliKR9c4dSV/ugAlFCamXWxgKqzzSzu
         Loo/PRd7erQwtG6fYKolBdhjxF2r+gpoVoSQskbp88qa9dLirmRlrTtGYe89EWXHTh8Y
         PK7vsFZsqunPTbJoGNhhJlkOz0vnZyp4OQ1E0XV1eJIkGW1dTT7WsU+oBN9bXZ/W3txx
         +Uo6hh/0ztZl404PuzkllM8qxHIKSBkpynecglCS5INxFPcB/EB9xsvTbL+mioAtxQBJ
         Id8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047296; x=1798652096;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37m+T6AwKE0uZUkhMqHWAewETjCCS72D6V7DKiWgKfk=;
        b=iQQpeYbm+XvQcKglJq3eC5PYOyXDOo0inl1cFSR64XP7QjPQ+Wf0Dpa6zVQFcipiNC
         VOFxJzFQtfpXwcyyzdMfePjlPaDv77gBxhCjxBljp+iweR4dzC3abxpLspbWJNEVPEoW
         v9rGjTyXsDi+yF2mJ16x4uJqX+hq/Yi1wxVwjphtluRZ5WmeDFJgmjLSpTBkfGLQS7Ce
         aVcmhVJnaNV2UhpSLvTBUtu/pqOCQWecKp06CSGNGU4reOTQv3zccCSewcEwN6R35zGK
         ceTRW5rWLR7Vb/WYwJ1CQH8e4DLgvanCZHQ73z2ZP+jQIHaAQpMQVlADGLN4w/E3qtEc
         /VNw==
X-Forwarded-Encrypted: i=1; AL+hErFj5vO6LKbLAU4FMP3pWiSIv66Re0o5fGz+j/4Yv4gaZAnC33okkg2HYurGAFfq6Lbl2Rd+avrCmeJrFhL2SQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG3n1n4qQJizGCQxUEXt0k87wbD05XspstGb/Tk709HaA15TcPP
	6Co+DuJGbm2PO3nJoFhHvNTAUCN2lMmPk1d0RJghQO7hIdk6L4Tqt4QlecWN1JXZXhhy9+tsBqn
	0VUxtKoLTaJAfcX1ipFwi1sQMfF2g5dEhWRks1Myyem/3uzqNqkTzUjvi6yHNn3BNlxp1GB3wko
	E=
X-Gm-Gg: AZFdTZdMVKNLQkhzogIqDnXi4wxhNdGfi7oKd94Ua85VNBpkh2ukLsucGEakDUwzsyZ
	Gie12RTqqFdt/icMJN3PEot2GFdE/ALMR5CikWa2XGgCVdyI8CMhT3+m1nfvLAfCu4XYQ2/bUwZ
	6XV9L2MkC9/ME9rw4o7S8huF1CAm9sscmGH7g7jXR/yv+8reQGvcIPj7B7TK85qMFiddaF054+/
	lRc7VdW1kFi10B/9gEuqXCsMB7W2HVbFIIdD1Xn4XUCaZIzEzDELndTWxt/Cuk8fcLn62iOxl29
	JiCt/jj3BACWOfDVc/yjK6oE7oDx+sTeaW5Sjj2cdsdW8i06I5otqPRWxYYqjcwN6L1ro4zajk3
	0lAEuOR8+4r/aV/1fSspg+pWNzL6lgLbge2luV3mNAW6Z3MhUqOeucH4a17FjPV/BBmuwUo439a
	I=
X-Received: by 2002:a05:620a:44c9:b0:93f:3120:6c82 with SMTP id af79cd13be357-9562d74d2b7mr1057308885a.78.1798047296219;
        Wed, 23 Dec 2026 09:34:56 -0800 (PST)
X-Received: by 2002:a05:620a:44c9:b0:93f:3120:6c82 with SMTP id af79cd13be357-9562d74d2b7mr1057301385a.78.1798047295428;
        Wed, 23 Dec 2026 09:34:55 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm397391635e9.13.2026.12.23.09.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:34:54 -0800 (PST)
Date: Wed, 23 Dec 2026 18:34:53 +0100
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
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
Message-ID: <aywGPSfRthyBDVzs@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX0EyvzPnW81h1
 khI+Afy++C7TSiSIUiLZVpf/zWg2Bg1gEUW8CVgUXXIy3rODcSjfMMqq8Btv5mUpQow6FlwatNX
 IyANOphefL9xj71yiZxm/vmfXrjorHI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXzo2Xv3pWmxHI
 nW4i1o7OmOUACqddHtq/VOdXBT8VDuA8lhKRoD1+HOCmHhM7HxAVmbFs8Ur6wirc55rqzRZwHSD
 jvRFlbrol2qp3TaLoBFiieyoFiNLXJzkaHq3p0RcrGFT9nZu40mtfX2qFYnXZnjS4vKugR6pDLk
 nbmqVTrHlNmPWFCZ00+zwrojYxE3+jS/71pC8QU5dXRX95qBT21pxumMxk2CJAuS+8diUoNhJ6k
 ZxJPYt6ys018nxI2qh5YuytgWRvnrJG+d4HQ0CaOKHcdNku4yngqmuLPdDfkaAjyTMQOMU5bYp3
 GMVNIl7edtERXoGWy+mEiGh0HVYqKMJ7LR0MGa4GCubJ4l+se8KXDQ9D9LWPh7O+vdnPYUwWkvR
 Iejmx8bmxskWLzaJyhRNvual8aQr2LCZzArb2DzLXqIJtsJ73yyobQpINTA9xnT3k6EFu0S97q2
 4/4S+Is7kTDFWQjMntw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c0641 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EKleleW2qPxs09qVnT8A:9 a=CjuIK1q_8ugA:10 a=X_XEsEo1HjQtIMFiV-IA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: so3WuBbsHA_a1BVjHir5O414LdaeeepM
X-Proofpoint-GUID: so3WuBbsHA_a1BVjHir5O414LdaeeepM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_093458_345202_ED306315 
X-CRM114-Status: GOOD (  26.62  )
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
Content-Type: multipart/mixed; boundary="===============0751374006039185992=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0751374006039185992==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pBHzB30s507IBh3W"
Content-Disposition: inline

--pBHzB30s507IBh3W
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
>=20
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. Add the Nord platform data, describe its
> register layout and configure the wrapper for the negotiated USXGMII
> speed.
>=20
> Add the platform-specific loopback control needed while the MAC is being
> initialized, and configure the Ethernet SerDes for USXGMII.
>=20
> Disable EEE since it results in an unstable datapath with the AQR113C
> PHY on the Nord RRD platform.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 +++++++++++++++=
+++++-
>  1 file changed, 177 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd..11fe754de03b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -24,8 +24,14 @@
>  #define RGMII_IO_MACRO_CONFIG2		0x1C
>  #define RGMII_IO_MACRO_DEBUG1		0x20
>  #define EMAC_SYSTEM_LOW_POWER_DEBUG	0x28
> +#define RGMII_IO_MACRO_SCRATCH_2	0x44
>  #define EMAC_WRAPPER_SGMII_PHY_CNTRL1	0xf4
> =20
> +#define RGMII_IO_MACRO_BYPASS			0x16C
> +#define EMAC_WRAPPER_SGMII_PHY_CNTRL0		0x170
> +#define EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4	0x174
> +#define EMAC_WRAPPER_USXGMII_MUX_SEL		0x1D0
> +
>  /* RGMII_IO_MACRO_CONFIG fields */
>  #define RGMII_CONFIG_FUNC_CLK_EN		BIT(30)
>  #define RGMII_CONFIG_POS_NEG_DATA_SEL		BIT(23)
> @@ -33,6 +39,7 @@
>  #define RGMII_CONFIG_GPIO_CFG_TX_INT		GENMASK(19, 17)
>  #define RGMII_CONFIG_MAX_SPD_PRG_9		GENMASK(16, 8)
>  #define RGMII_CONFIG_MAX_SPD_PRG_2		GENMASK(7, 6)
> +#define RGMII_CONFIG_MAX_SPD_PRG_2_V4		GENMASK(9, 6)
>  #define RGMII_CONFIG_INTF_SEL			GENMASK(5, 4)
>  #define RGMII_CONFIG_BYPASS_TX_ID_EN		BIT(3)
>  #define RGMII_CONFIG_LOOPBACK_EN		BIT(2)
> @@ -78,6 +85,27 @@
>  #define RGMII_CONFIG2_RX_PROG_SWAP		BIT(7)
>  #define RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL	BIT(6)
>  #define RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN	BIT(5)
> +#define RGMII_CONFIG2_MODE_EN_VIA_GMII		BIT(21)
> +#define RGMII_CONFIG2_MAX_SPD_PRG_3		GENMASK(20, 17)
> +
> +/* RGMII_IO_MACRO_SCRATCH_2 fields */
> +#define RGMII_SCRATCH2_MAX_SPD_PRG_4		GENMASK(5, 2)
> +#define RGMII_SCRATCH2_MAX_SPD_PRG_5		GENMASK(9, 6)
> +#define RGMII_SCRATCH2_MAX_SPD_PRG_6		GENMASK(13, 10)
> +
> +/* EMAC_WRAPPER_SGMII_PHY_CNTRL0 fields */
> +#define SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL	GENMASK(6, 5)
> +
> +/* EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4 fields */
> +#define SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL	BIT(4)
> +#define SGMII_PHY_CNTRL1_RGMII_SGMII_CLK_MUX_SEL		BIT(0)
> +
> +/* RGMII_IO_MACRO_BYPASS fields */
> +#define RGMII_BYPASS_EN				BIT(0)
> +
> +/* EMAC_WRAPPER_USXGMII_MUX_SEL fields */
> +#define USXGMII_CLK_BLK_GMII_CLK_BLK_SEL	BIT(1)
> +#define USXGMII_CLK_BLK_CLK_EN			BIT(0)
> =20
>  /* EMAC_WRAPPER_SGMII_PHY_CNTRL1 bits */
>  #define SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN	BIT(3)
> @@ -97,14 +125,19 @@ struct ethqos_emac_driver_data {
>  	bool rgmii_config_loopback_en;
>  	bool has_emac_ge_3;
>  	u8 dma_addr_width;
> +	u32 flags;
>  	const char *link_clk_name;
> -	struct dwmac4_addrs dwmac4_addrs;
> +	union {
> +		struct dwmac4_addrs dwmac4_addrs;
> +		struct dwxgmac_addrs dwxgmac_addrs;
> +	};
>  	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
>  	/* Fixed PTP reference clock rate, used on SCMI platforms where
>  	 * firmware does not implement the clock protocol allowing linux to
>  	 * query it.
>  	 */
>  	unsigned long ptp_clk_rate;
> +	enum dwmac_core_type core_type;
>  	int (*setup)(struct qcom_ethqos *ethqos,
>  		     struct plat_stmmacenet_data *plat_dat);
>  };
> @@ -207,6 +240,18 @@ qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *e=
thqos, bool enable)
>  		      EMAC_WRAPPER_SGMII_PHY_CNTRL1);
>  }
> =20
> +static void
> +qcom_ethqos_set_sgmii_loopback_nord(struct qcom_ethqos *ethqos, bool ena=
ble)
> +{
> +	if (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_USXGMII)
> +		return;
> +
> +	rgmii_updatel(ethqos,
> +		      SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN,
> +		      enable ? SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN : 0,
> +		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
> +}
> +
>  static void ethqos_set_func_clk_en(struct qcom_ethqos *ethqos)
>  {
>  	rgmii_setmask(ethqos, RGMII_CONFIG_FUNC_CLK_EN, RGMII_IO_MACRO_CONFIG);
> @@ -231,6 +276,7 @@ static const struct ethqos_emac_driver_data emac_v2_3=
_0_data =3D {
>  	.num_rgmii_por =3D ARRAY_SIZE(emac_v2_3_0_por),
>  	.rgmii_config_loopback_en =3D true,
>  	.has_emac_ge_3 =3D false,
> +	.core_type =3D DWMAC_CORE_GMAC4,
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> @@ -248,6 +294,7 @@ static const struct ethqos_emac_driver_data emac_v2_1=
_0_data =3D {
>  	.num_rgmii_por =3D ARRAY_SIZE(emac_v2_1_0_por),
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D false,
> +	.core_type =3D DWMAC_CORE_GMAC4,
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> @@ -265,6 +312,7 @@ static const struct ethqos_emac_driver_data emac_v3_0=
_0_data =3D {
>  	.num_rgmii_por =3D ARRAY_SIZE(emac_v3_0_0_por),
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
> +	.core_type =3D DWMAC_CORE_GMAC4,
>  	.dwmac4_addrs =3D {
>  		.dma_chan =3D 0x00008100,
>  		.dma_chan_offset =3D 0x1000,
> @@ -299,6 +347,7 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
>  	.rgmii_config_loopback_en =3D false,
>  	.has_emac_ge_3 =3D true,
>  	.link_clk_name =3D "phyaux",
> +	.core_type =3D DWMAC_CORE_GMAC4,
>  	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dma_addr_width =3D 36,
>  	.dwmac4_addrs =3D {
> @@ -323,6 +372,7 @@ static const struct ethqos_emac_driver_data emac_v4_0=
_0_data =3D {
>  static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data =3D {
>  	.has_emac_ge_3 =3D true,
>  	.dma_addr_width =3D 36,
> +	.core_type =3D DWMAC_CORE_GMAC4,
>  	.ptp_clk_rate =3D 230400000,
>  	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback,
>  	.dwmac4_addrs =3D {
> @@ -344,6 +394,32 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const struct ethqos_emac_por emac_nord_por[] =3D {
> +	{ .offset =3D RGMII_IO_MACRO_CONFIG,    .value =3D 0x00C04D03 },
> +	{ .offset =3D SDCC_HC_REG_DLL_CONFIG,   .value =3D 0x2004642C },
> +	{ .offset =3D RGMII_IO_MACRO_CONFIG2,   .value =3D 0x00222060 },
> +	{ .offset =3D RGMII_IO_MACRO_SCRATCH_2, .value =3D 0x4c },
> +};
> +
> +static const struct ethqos_emac_driver_data emac_nord_data =3D {
> +	.rgmii_por =3D emac_nord_por,
> +	.num_rgmii_por =3D ARRAY_SIZE(emac_nord_por),
> +	.dma_addr_width =3D 40,
> +	.flags =3D STMMAC_FLAG_EEE_DISABLE,
> +	.link_clk_name =3D "phyaux",
> +	.core_type =3D DWMAC_CORE_XGMAC,
> +	.set_sgmii_loopback =3D qcom_ethqos_set_sgmii_loopback_nord,
> +	.setup =3D ethqos_hlos_setup,
> +	.dwxgmac_addrs =3D {
> +		.dma_even_chan_base =3D 0x00008500,
> +		.dma_odd_chan_base  =3D 0x00008580,
> +		.dma_chan_offset    =3D 0x00001000,
> +		.mtl_chan_base      =3D 0x00008000,
> +		.mtl_chan_offset    =3D 0x00001000,
> +		.timestamp_base     =3D 0x00007000,
> +	},
> +};
> +
>  static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
>  {
>  	struct device *dev =3D &ethqos->pdev->dev;
> @@ -524,6 +600,92 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqo=
s *ethqos, int speed)
>  	return 0;
>  }
> =20
> +static void
> +ethqos_fix_mac_speed_usxgmii(void *bsp_priv, phy_interface_t interface,
> +			     int speed, unsigned int mode)
> +{
> +	struct qcom_ethqos *ethqos =3D bsp_priv;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < ethqos->data->num_rgmii_por; i++)
> +		rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
> +			     ethqos->data->rgmii_por[i].offset);
> +
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	rgmii_updatel(ethqos, RGMII_BYPASS_EN, RGMII_BYPASS_EN,
> +		      RGMII_IO_MACRO_BYPASS);
> +	rgmii_updatel(ethqos, RGMII_CONFIG2_MODE_EN_VIA_GMII, 0,
> +		      RGMII_IO_MACRO_CONFIG2);
> +	rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL,
> +		      FIELD_PREP(SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 1),
> +		      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
> +	rgmii_updatel(ethqos, SGMII_PHY_CNTRL1_RGMII_SGMII_CLK_MUX_SEL, 0,
> +		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
> +	rgmii_updatel(ethqos, SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL,
> +		      SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL,
> +		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
> +
> +	rgmii_updatel(ethqos, USXGMII_CLK_BLK_GMII_CLK_BLK_SEL |
> +		      USXGMII_CLK_BLK_CLK_EN, 0,
> +		      EMAC_WRAPPER_USXGMII_MUX_SEL);
> +
> +	switch (speed) {
> +	case SPEED_10000:
> +		rgmii_updatel(ethqos, USXGMII_CLK_BLK_GMII_CLK_BLK_SEL,
> +			      USXGMII_CLK_BLK_GMII_CLK_BLK_SEL,
> +			      EMAC_WRAPPER_USXGMII_MUX_SEL);
> +		break;
> +	case SPEED_5000:
> +		rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 0,
> +			      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
> +		rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
> +			      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4, 3),
> +			      RGMII_IO_MACRO_CONFIG);
> +		rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
> +			      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 3),
> +			      RGMII_IO_MACRO_CONFIG2);
> +		break;
> +	case SPEED_2500:
> +		rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 0,
> +			      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
> +		rgmii_updatel(ethqos, RGMII_CONFIG_SGMII_CLK_DVDR,
> +			      FIELD_PREP(RGMII_CONFIG_SGMII_CLK_DVDR, 3),
> +			      RGMII_IO_MACRO_CONFIG);
> +		rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_4,
> +			      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_4, 3),
> +			      RGMII_IO_MACRO_SCRATCH_2);
> +		rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_5, 0,
> +			      RGMII_IO_MACRO_SCRATCH_2);
> +		break;
> +	case SPEED_1000:
> +	case SPEED_100:
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
> +			      RGMII_IO_MACRO_CONFIG2);
> +		if (speed =3D=3D SPEED_100) {
> +			rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
> +				      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4,
> +						 8),
> +				      RGMII_IO_MACRO_CONFIG);
> +			rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
> +				      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 8),
> +				      RGMII_IO_MACRO_CONFIG2);
> +			rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_6,
> +				      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_6, 1),
> +				      RGMII_IO_MACRO_SCRATCH_2);
> +		}
> +		break;
> +	case SPEED_10:
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
> +			      RGMII_IO_MACRO_CONFIG2);
> +		break;
> +	default:
> +		dev_err(&ethqos->pdev->dev,
> +			"unsupported USXGMII speed %d\n", speed);
> +		break;
> +	}
> +}
> +
>  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
>  				       phy_interface_t interface, int speed,
>  				       unsigned int mode)
> @@ -643,7 +805,8 @@ static int qcom_ethqos_serdes_powerup(struct net_devi=
ce *ndev, void *priv)
>  		return ret;
> =20
>  	if (ethqos->phy_mode =3D=3D PHY_INTERFACE_MODE_SGMII ||
> -	    ethqos->phy_mode =3D=3D PHY_INTERFACE_MODE_2500BASEX) {
> +	    ethqos->phy_mode =3D=3D PHY_INTERFACE_MODE_2500BASEX ||
> +	    ethqos->phy_mode =3D=3D PHY_INTERFACE_MODE_USXGMII) {
>  		ret =3D phy_set_mode_ext(ethqos->serdes_phy, PHY_MODE_ETHERNET,
>  				       ethqos->phy_mode);
>  		if (ret)
> @@ -686,7 +849,8 @@ static int ethqos_mac_finish_serdes(struct net_device=
 *ndev, void *priv,
>  	ethqos->phy_mode =3D interface;
> =20
>  	if (interface =3D=3D PHY_INTERFACE_MODE_SGMII ||
> -	    interface =3D=3D PHY_INTERFACE_MODE_2500BASEX)
> +	    interface =3D=3D PHY_INTERFACE_MODE_2500BASEX ||
> +	    interface =3D=3D PHY_INTERFACE_MODE_USXGMII)
>  		ret =3D phy_set_mode_ext(ethqos->serdes_phy, PHY_MODE_ETHERNET,
>  				       interface);
> =20
> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>  	case PHY_INTERFACE_MODE_SGMII:
>  		plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>  		break;
> +	case PHY_INTERFACE_MODE_USXGMII:
> +		plat_dat->fix_mac_speed =3D ethqos_fix_mac_speed_usxgmii;
> +		plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
> +		break;
>  	default:
>  		dev_err(dev, "Unsupported phy mode %s\n",
>  			phy_modes(ethqos->phy_mode));
> @@ -977,8 +1145,11 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>  	plat_dat->clk_csr =3D STMMAC_CSR_60_100M;
>  	plat_dat->bsp_priv =3D ethqos;
>  	plat_dat->ptp_clk_freq_config =3D ethqos_ptp_clk_freq_config;
> -	plat_dat->core_type =3D DWMAC_CORE_GMAC4;
> -	if (data->has_emac_ge_3)
> +	plat_dat->core_type =3D data->core_type;
> +	plat_dat->flags |=3D data->flags;
> +	if (data->core_type =3D=3D DWMAC_CORE_XGMAC)
> +		plat_dat->dwxgmac_addrs =3D &data->dwxgmac_addrs;
> +	else if (data->has_emac_ge_3)
>  		plat_dat->dwmac4_addrs =3D &data->dwmac4_addrs;
>  	plat_dat->pmt =3D true;
>  	if (of_property_read_bool(np, "snps,tso"))
> @@ -1007,6 +1178,7 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>  }
> =20
>  static const struct of_device_id qcom_ethqos_match[] =3D {
> +	{ .compatible =3D "qcom,nord-ethqos", .data =3D &emac_nord_data },
>  	{ .compatible =3D "qcom,qcs404-ethqos", .data =3D &emac_v2_3_0_data},
>  	{ .compatible =3D "qcom,sa8255p-ethqos", .data =3D &emac_v4_0_0_scmi_da=
ta},
>  	{ .compatible =3D "qcom,sa8775p-ethqos", .data =3D &emac_v4_0_0_data},
>=20
> --=20
> 2.34.1
>=20

--pBHzB30s507IBh3W
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywGPQAKCRA6cBh0uS2t
rGVOAQCvxJXX1yuX/CbguzfN9aneTott6Qggj4aT5s7y9Lw7QAEA3QZBqWONKhYZ
Fh2h42Dkn9VvPzR9SXsh4shTErFHMgc=
=oA9r
-----END PGP SIGNATURE-----

--pBHzB30s507IBh3W--


--===============0751374006039185992==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============0751374006039185992==--

