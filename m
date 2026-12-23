Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA515606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sdutJtKP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOcVUKkz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ULYZAP/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ld/bO5eBASXaT7el+jQ+TKktd2S+i70YOQhDAwuDSPc=; b=sdutJtKPqFhqOws18mBinRcOwg
	Cx3uMpoP5BVIf4ClYGOT8HQYVUACR471eFS3j4nt0+NI9fhaM1rmzAP2gYV45OJAj1G8Wwi6pYtIa
	RFtjrn0AWiL0diSCOt9NXYArsYJg7GCdTrbQjIJHmvB1uuCL59y7UclK4/j+sqX0Fj+2WuHbzLVzk
	Ji/V3qelzMq44WWY1PnEZvi1ZJ8UbZEaccjwg09VwpW/FTAhIdJy+FZvmQC8YZNwkW6udVRUD7nua
	y42c9a6B0jwYh27tIYal9PKBH69Yhvd4SKRXrEz+3C5ZkDhWbyMRpxnlLLb3nmlrCBifdbY4Pfxo2
	8L5KsK7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ2o-0000000DtoZ-2kM5;
	Wed, 23 Dec 2026 17:22:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ2m-0000000Dtn9-0dNk
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 17:22:29 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFqJhG2092459
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lJ9/+hlAN3Le6oMPCPOhMhYH
	Z7Fj2+WM3ZWBavVnAIA=; b=TOcVUKkzZw9/nrDj1Wq6BpNQ0IA4CDMVwDgGY8bt
	xxe+Jja3q8xT8VHwWzLfErXPEqSxk6GV+GEhR1ckgPNKG1YpyPWQ9TJOxbYxiCfU
	YQt1976DXBQ34s5oDbm6+RBJ7BWtk3aoiKZ1av+StPYhGA8EpeJTiHUYikOCKbD2
	kzdhhyB7zG8KvHlqmZoIsUR3pBzsJkr/d6KTLuGOYL88Hj3DaVuJrl1qWBZ14VBq
	nVTyDDS6h/YQTKNd6BkU9QayTiingnXK5xB0MRfhbKHV2/UsDrl8Os+Y+zK4YXRO
	i2xE8sHHum01X0UZwAT3oScJ7g3EB01GH6Rk3vlvhwTaLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1t5mt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:22:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-952cd9b0194so406356685a.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 09:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046546; x=1798651346; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=ULYZAP/m6PHnPybfJFhwGtDRUBcDrF7HChfXrBHxqj6CoraYvAGt+/39Dw4vsNk1fy
         G7HzjyoxKVos96GPMuVxDTuBqNzJh4adr3LBg6SM22OjRSwNIuPEmFz4NCq1uaqBkSQ0
         I2mE6DFc3L6wyzuLvuKmzv4dTeZiLT05USlhQR8gvKs0R24cRJbeLxQ7HZN7lqY66FkD
         JoBN7aHf9qhOaiyDWjerZpUJQxmjPt1CUwP5OzWR7eXLCMZ8vmdxEu9SDV+XInTSpM41
         A388x1fzGomjpLBiJpDvPS5ZDcptugIdlMjQDBkLH7u2UvLLOh6pZM7TnycGTCQOqQIM
         wLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046546; x=1798651346;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=UolxUnLA8EJVSph0wLpNyLhHiq1zZpmFaAQ7nLbGHahzgYCUOg3wMXvxxWhZLk8UxS
         12wxxoUXpFLHP5pyKv6oOKxA9F4cidsJJeCpx3eMcjghCcR439PD3prm6EF/6rx7GEV9
         V3K9Nsv9OiWII2Wsq08FMWEe2+DRlD8TjZuVIq34kZitFYoc8sXU3+ppJ62X4Ls1Hfnz
         S3wWlRCZPIcG11zjOZ9RsQqgXFiowNytFzwVefc9wWX8+HCaihBEUirqJafDkyfZHuKb
         tJYNax5ospkx0p7DWRAovWUUiMQ0ueirFory38Irx0yfNwLybbtchVSlO5E2mbiYsSnp
         1uIA==
X-Forwarded-Encrypted: i=1; AL+hErHlXpYrIWwkJBSafIPEcWT0i6WSupPSv/wjoqrazK+ToJzgZzlQ+8vDtR9vNS9A8CY9yen3eQXqUhZ+lIwI0g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmOerN8bAHJp8gbV8BGVbBN4fylN20k/Q5bkAZ/HlfhSPc5WDz
	RM2eqNWxlqelWLFNK8pI1fBDjtKBk7boSKN2V6UIRVjVUSHpCfE2aYMc4hwldR7sw7zYpcJ3y3s
	BALXKTwMZxLkCSE4tbSGcn9tAgKY9h3asUG+cfCUf7ECBqMJaSjEmPMruWcDlHVZg9s038Mzsxh
	8=
X-Gm-Gg: AZFdTZeOmmAHAsiEHaC7kppyTkXDwlrGr+getvrIwxNnLP6qTWtjtwBUWDf8Pgb0rj7
	Eifr1D/fv/ZQzl7DQ1COp4wpw8Td08biYrM2dXj2yLyc3QT29/iQtI5mP0SNc/MwU+b+lNL/vfJ
	rUDpxS33wSLxF/WMY/7JhtyXSBYjCgBxXtx2ce8F0E2BW82tYVCQTjwTpyQH9ulCqiN/RFIe1sS
	8gSDxP06TVZZWYAWpfhwdNFqsgzx7SyTZa/sz3Czv6p3ZH7dIzTZefXK4zfTPnWvkLCNfCxR3+j
	WAwUVFDjEAkktTJMHosuYVWZtCUsVEQbcurtHjgbpBafEVhZXhy5swaZ5sGGSC/FFHQ44VU6/Y+
	a9f0eOQ3KvGcJYV90pUaIc+OiyP6aihbLCyT3K00isfSjZHETWIEFNe+ijBSUZjrtspXWImuwss
	Y=
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1077003385a.47.1798046545903;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1076995285a.47.1798046545287;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm7271440f8f.43.2026.12.23.09.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:22:24 -0800 (PST)
Date: Wed, 23 Dec 2026 18:22:23 +0100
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
Subject: Re: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
Message-ID: <aywDTwRkzwSJcCsS@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: vC3txGNFzvGPXuUVANFZV2zfCtc5B0QN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfXzQqsK1EeUzCD
 Q/lk5v4OFOpQORxOfE+HpQLBsE3RLQedJJlkziEaaS9keLsUOekDw/VpVZ42NLaJ1H9KA6zuasm
 alGmij0ez0SeC8NNHXIUuCpFy9Vfqkw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX9HgNmHRDrKDm
 S59TvPWQ/0tpFmpMYP5GtpjSwkviTLYioB2k6p1ZV5OEPaFRwhfW4ZIsnTJ6Xi5fiIRZWsmUpgz
 ZYjW78fiGPwjt8qrdnpHWuwBhLJOpmMYkMxCi8w2vacxBaRg6nZ52KW2C2VnK4VnNvBG1vkUN+U
 YugFHfViTATPrpNZlXsb/5nAvZFQlXxMbiKwVwq3S+5shRErF11EShIjaI9m4z1ezKB/YIfiOlV
 GQ+KRPENmni6nHOJfb4CzSAlw96Pn2EbJVEHd9WMONhWZpunXrFtvPj02wzCXBR16XoLaYJRMtn
 1GYUoHhZN3XaxzoacS7vVT6eRkvoKkt0j82cZDUydvWTt8Wuykf/uc1DTTMb3VfHvklzyuC/YJJ
 ucu4wj6TxS1Rrs2HrJcNpdsNaTYGhd1qAeva1w/L2Yg5mh6q2vfOass4DCTCDF1hFCyoDNpglTJ
 KF/DxCwycOQdA67wAIg==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2c0352 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=jV6hWrzWnG3n0aLDe54A:9 a=CjuIK1q_8ugA:10 a=w9IuGzZL_JzChWB9GSEA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: vC3txGNFzvGPXuUVANFZV2zfCtc5B0QN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092228_298774_537E6A6D 
X-CRM114-Status: GOOD (  24.60  )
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
Content-Type: multipart/mixed; boundary="===============5740812856016515337=="
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5740812856016515337==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NieVKY1vO2kAtWpx"
Content-Disposition: inline

--NieVKY1vO2kAtWpx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Add support for an external XPCS, following the Intel stmmac glue
> driver.
>=20
> Resolve pcs-handle in the PCS initialization callback and create the
> XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
> callback and return the phylink PCS from select_pcs().
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

just a nit inline, fixing it

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Regards,
Lorenzo

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++=
++++++
>  1 file changed, 45 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7..a5f0be3dbfd1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -5,9 +5,11 @@
>  #include <linux/of.h>
>  #include <linux/of_net.h>
>  #include <linux/platform_device.h>
> +#include <linux/pcs/pcs-xpcs.h>
>  #include <linux/pm_domain.h>
>  #include <linux/phy.h>
>  #include <linux/phy/phy.h>
> +#include <linux/property.h>
> =20
>  #include "stmmac.h"
>  #include "stmmac_platform.h"
> @@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *eth=
qos,
>  	return 0;
>  }
> =20
> +static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
> +{
> +	struct fwnode_handle *pcsnode;
> +	struct dw_xpcs *xpcs;
> +
> +	pcsnode =3D fwnode_find_reference(dev_fwnode(priv->device),
> +					"pcs-handle", 0);
> +	if (IS_ERR(pcsnode))
> +		return PTR_ERR(pcsnode);

I do not think we need the check above, right?

> +
> +	xpcs =3D xpcs_create_fwnode(pcsnode);
> +	fwnode_handle_put(pcsnode);
> +	if (IS_ERR(xpcs))
> +		return PTR_ERR(xpcs);
> +
> +	priv->hw->xpcs =3D xpcs;
> +	return 0;
> +}
> +
> +static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
> +{
> +	if (!priv->hw->xpcs)
> +		return;
> +
> +	xpcs_destroy(priv->hw->xpcs);
> +	priv->hw->xpcs =3D NULL;
> +}
> +
> +static struct phylink_pcs *
> +qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interfa=
ce)
> +{
> +	if (!priv->hw->xpcs)
> +		return NULL;
> +
> +	return xpcs_to_phylink_pcs(priv->hw->xpcs);
> +}
> +
>  static int qcom_ethqos_probe(struct platform_device *pdev)
>  {
>  	struct device_node *np =3D pdev->dev.of_node;
> @@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>  		plat_dat->tx_queues_cfg[i].tbs_en =3D 1;
> =20
> +	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
> +		plat_dat->pcs_init =3D qcom_ethqos_pcs_init;
> +		plat_dat->pcs_exit =3D qcom_ethqos_pcs_exit;
> +		plat_dat->select_pcs =3D qcom_ethqos_select_pcs;
> +	}
> +
>  	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
>  }
> =20
>=20
> --=20
> 2.34.1
>=20

--NieVKY1vO2kAtWpx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywDTwAKCRA6cBh0uS2t
rP77AP9m5gjsd9Z1z2W0WfmUDhPqXCq5+fuH+YoIHOhS91U0VgEA5wukiZzSiYxP
9icBzmIAGwFz6ZVjD0oHhwL8bGcDuw4=
=3//p
-----END PGP SIGNATURE-----

--NieVKY1vO2kAtWpx--


--===============5740812856016515337==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip

--===============5740812856016515337==--

