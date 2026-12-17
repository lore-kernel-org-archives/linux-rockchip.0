Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1773606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 04:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4YOMUH+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJRCOD0r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhauQ206
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wIEiqwR8s0pCvr6rqgPZ9O1pwz1tFVyLhXFdAjxYSjU=; b=D4YOMUH+uDsdg7kDnD9ad3aNr/
	B2h7Ye5XGbNWx7kjJZrYBKsr8lg6pvywj8c+z5pS1eVi+EX1pBEZsFeJrv8l2CqPJk+GgLlA428nr
	1sQ1CGSs2gjCR8ng2OFPOGkQZP7v1pwC1WLKVi5HH9iRcxNaLNRk+iCDAhp1tr5GiNo/AKbrbAItv
	lDGFvi0eAH8ka6sf5XGXzg91wbelplqbpAeY9vAeXZ4SZ5oFnoFYn9DoqG8bYHeT3SRmjFsakv/IK
	rB4Ks9PvnpVjeGGrkFyBXDlWgp/DgsVXBgwkY+Lb5DUuxRW/M7WRNJEhDjry1qWmXdk48ufxF14/c
	8lS/cg6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3YS-0000000FhqM-0yHr;
	Thu, 17 Dec 2026 04:57:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3YQ-0000000Fhq2-0SF9
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 04:57:23 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b3Gl1317937
	for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 04:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=; b=gJRCOD0rbWivvPOO
	k9UQ70BTXhw9opCzKO7C5aqjP/DFGWZUqtrBynzHxrysMZvo/jxDGMnrFGUqcsqS
	ACUh1HHn96be+lL4VhkvG/XXTNKFzMrZ5mrENb8Rie3iBrs1UdMX/VfLtdRVokPk
	6eCyD60Ic8Cm+zDzfR5zxA4ELdWsk1d1kr8dLNwJ1zxWRPOA79tR92PgwzVuibqG
	zL3nsL5hZIG5dQc6vGN9u8p/jMUj0qFeawk7hMew+ujufUkHjOiRjs2xeytp6kfX
	o9O5w2hXu/uGLBBQpC4b8+jmwyu0mvZExHecWXmpaVWFGnsDPEuTzaai0zyWKCn3
	2OAi5Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgx1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Thu, 17 Dec 2026 04:57:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so468380a91.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 20:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797483441; x=1798088241; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=;
        b=bhauQ206fV1gPnKvKroYadbldD+dMMUTlgB+8KQoR4Gyve0Eaq+wj6vA/T/AOcfT1t
         OEAqJ/2o+BjGoP8k+v6uz7x8pNZ36Ys8+TUJN8TCZ+4jDHD8J4gUYSqO+Dbz9cUYjvDY
         H20SX5xE7LDRhuK3BxhPmXX3DGtoRcUFLS9mevG766jhLz3yQfvG0T1aC5ExxWp6QufU
         ApNBd93MfPPztNNnMVQKJNBFr+LarT8e/RdKDl3tHYfrhvOsKNAcc0pSdLko5vD7Oe94
         SC5pLddw+6s1cRNKPryIdPkzc5pnpgE8GVSvGdL7uNv0Ee5oVDHh6fNX0hXMFE1+RCTr
         +fUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483441; x=1798088241;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgXT93svF5OPoA7czI1HgJtKfaIRc+lm9m0Be9pLRk4=;
        b=179kaEPvLHYbWXTe4djT57ZWNMVe1dYmMt+z553Od5geATkMeJ7t6hPG7/ecQEanlz
         TOU7neuPSBkTRCBUs2/yAMXRz8EU8GZiRZLN4VwbYCTwUOw5pAUX7pNPsppytNkni8V/
         GDFtFwBhJHHS6kfbs104t81ZhPR2wqwtcupYdyk+Ny5K5xM73+BQ+2CootjybtjdTAzx
         c+a33psKmy0GhFgcVz4KcXS/m37eXIOHX9V8CPYaqfIZrB4PLw17+bc7woYspbkJ20Zk
         8wR1kOr1fWdEbw6WWZnU2bpFe4zM9g0uRUPN/7yJHS1SAUraMW9mVMlbdWsBqM/cTMXq
         rFLw==
X-Forwarded-Encrypted: i=1; AL+hErFswHD266GlTKw/hSK+FvPQp7AlDCMvCXFufufzLxxdwNDaTn4vVtDEfNXoztrY+LtWOyJmUXC6uHYExLaR4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEyWGoaCBdUOfRYUFyoC7wo/dkFjufsWftqZ088DGXGcnDj5j4T
	uImB8qAaG6yOw2uYtYRVkupuXkWfX1A+bVUeAezTvWCvPeAvUIB7l0gS6WvPWlO1trfxeME7tYb
	VjOGbtgucoqLpZbxiCcB9g0IDTnOAftOXgr51QvYsj9nDT1MNjKgsU4FqMnMQu8qtMh4eg9b9Oi
	k=
X-Gm-Gg: AZFdTZd4X5WZdKCM+z9FzUIXynSvfJbrcrYlI9BKwlD9fFPaFvm71s3MrXtVPBPJWjb
	wzggCLb81YbdZMjohqrRw2i3YqxZVWJO3tKNoZq0kd23BBGtSU7n9xU934TEpZiGIjffgplAu6+
	7MFx80CcQhiFcdeTRTeFn5ro9fovuguLHGmirWRDYj8Mr7fcPpJitzeg6XT72fc2EBe5NV6zTcm
	tVQIFx7agJr447zlyFwNTncrb01LZMg2XsB41j0bfPvqupDsKHqh514tH63LYal1nBSTy2yiDqm
	98eNVQ8+z6Os6B//nnf0V9UoSZViciXs1rmFvyVqBsX4mm38khZI292nVSgnkh+4QLDD8TCzHZ9
	I0uk3Tz364H2GhKc6W+KzgissYmDqUKn45SZH9hRERGOApbzQCaEYvtnO/UW6T3mpICwGzKJOt2
	GmvxFmWiMWexahdrf6Ng==
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr524799a91.14.1797483440858;
        Wed, 16 Dec 2026 20:57:20 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr524780a91.14.1797483440243;
        Wed, 16 Dec 2026 20:57:20 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm7222540b3a.13.2026.12.16.20.57.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:57:19 -0800 (PST)
Message-ID: <b12e8475-026c-46ec-a26b-9f36d75ead07@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:27:16 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
To: Shawn Lin <shawn.lin@rock-chips.com>, Bjorn Helgaas
 <bhelgaas@google.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
        Niklas Cassel <cassel@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Ja Mozart <zhangtao.ma@rock-chips.com>
References: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX7/wyCup8lK2I
 uXiF11eihDIN1YWfVh19yIgS/q9SeNNqQXlB3HM7SBnSxC30W2YfgiVlKOd1aWFEMmwxQ5MVBU/
 MILoxjvHC6FSeJNs1to2Hpbx5H1Plx0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfXweQRfhk6cVP8
 jXQ2YlWeev2io1SH6ue6EOSH4mFDlxerOzj0hsWPVuDdEy/hxAAHBd0N3Wmnn4Ri//q0XxAn1/+
 xp3fyIICUNaDsK8bZeuQL6snixNAIvN4K42PGp+cbH4KVaeSx7qGSk90mNM/wdRkMAjxLv7qF8J
 57zSQuy/JRNKfAemU9vvj85Px0hZVP/rnf1Sjp/pCFpVwQmGFQE6kLpgvUoqf3BdvlZ5bsq0GBo
 lfAE3HnWsiacEKPsdo+K7C6z2Czq16Dm6pqNZi3imecedfQpNIHx/u6hQ4GkwMJQtcpGfv2vL4Q
 HB9V80H8vGTSkqjb4LfUlP+y3D0argCFQD6G94/7xGuPFx43LQk0OZfCuKGsGmy4s98/kzGjflD
 hLjCXch1QMSP+lk9vaOkVMb9EQ8DnmSw5TW+SZ3JjnYy4pKoXZF0Fg9kS6S5XpyE10l1xowBm1i
 MoZFUcmWyUKS2pnKOUg==
X-Proofpoint-ORIG-GUID: YrWcILZFhAQw_2mVmjeFoQhr72rgqtU9
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b236bb1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=s8YR1HE3AAAA:8 a=KvFZ-hQxJ7E35-X7OrcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-GUID: YrWcILZFhAQw_2mVmjeFoQhr72rgqtU9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_205722_214596_DE080D5C 
X-CRM114-Status: GOOD (  23.42  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 9:36 AM, Shawn Lin wrote:
> According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
> Device Number":
>
>   For Downstream Ports, you must configure the bus and device number
>   using the app_bus_num and app_dev_num input signals to set the bus
>   and device number respectively, in the Requester ID.  The
>   PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
>   device number configured by your application.
>
> The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
> and app_dev_num), which resets to bus 0 and device 0.  If the root bus
> is assigned a non-zero bus number, the port's Requester ID no longer
> matches the BDF of the root bus.
>
> Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
> DT bus-range resource and device number 0 before starting the link.
> The register's upper 16 bits are per-bit write enables, handled by
> FIELD_PREP_WM16().
>
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
>  drivers/pci/controller/dwc/pcie-dw-rockchip.c | 26 +++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index a5364c51a526..03501a70750a 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -81,6 +81,11 @@
>  #define PCIE_CLIENT_MSG_GEN		0x34
>  #define  PME_TURN_OFF			FIELD_PREP_WM16(BIT(4), 1)
>  
> +/* Port Requester ID (BDF) Register */
> +#define PCIE_CLIENT_PORT_BDF		0x0280
> +#define  PCIE_CLIENT_BDF_BUS_MASK	GENMASK(15, 8)
> +#define  PCIE_CLIENT_BDF_DEV_MASK	GENMASK(7, 3)
> +
>  /* RASDES TBA information */
>  #define PCIE_CLIENT_CDM_RASDES_TBA_INFO_CMN	0x154
>  #define  PCIE_CLIENT_CDM_RASDES_TBA_L1_1	BIT(4)
> @@ -149,6 +154,17 @@ static void rockchip_pcie_writel_apb(struct rockchip_pcie *rockchip, u32 val,
>  	writel_relaxed(val, rockchip->apb_base + reg);
>  }
>  
> +static void rockchip_pcie_set_port_bdf(struct rockchip_pcie *rockchip,
> +				       u8 bus, u8 dev)
> +{
> +	u32 val;
> +
> +	val = FIELD_PREP_WM16(PCIE_CLIENT_BDF_BUS_MASK, bus) |
> +	      FIELD_PREP_WM16(PCIE_CLIENT_BDF_DEV_MASK, dev);
As you are hard cording dev to 0x0 always no need to have FIELD_PREP here.

- Krishna Chaitanya.
> +
> +	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_PORT_BDF);
> +}
> +
>  static void rockchip_pcie_intx_handler(struct irq_desc *desc)
>  {
>  	struct irq_chip *chip = irq_desc_get_chip(desc);
> @@ -445,9 +461,19 @@ static void rockchip_pcie_stop_link(struct dw_pcie *pci)
>  static int rockchip_pcie_host_init(struct dw_pcie_rp *pp)
>  {
>  	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> +	struct rockchip_pcie *rockchip = to_rockchip_pcie(pci);
> +	struct resource_entry *bus;
> +	u8 bus_num = 0;
>  
>  	pci->dbi_base2 = pci->dbi_base + PCIE_TYPE0_HDR_DBI2_OFFSET;
>  
> +	/* Configure the RC port Requester ID from the root bus number */
> +	bus = resource_list_first_type(&pp->bridge->windows, IORESOURCE_BUS);
> +	if (bus)
> +		bus_num = (u8)bus->res->start;
> +
> +	rockchip_pcie_set_port_bdf(rockchip, bus_num, 0);
> +
>  	rockchip_pcie_configure_l1ss(pci);
>  	rockchip_pcie_enable_l0s(pci);
>  	pp->bridge->reset_root_port = rockchip_pcie_rc_reset_root_port;


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
