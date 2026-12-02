Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E304606A322
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 17:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RIZBip+i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Lo9YYnHH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QQL302Zz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jDOMJDqUNRzyHKV88YbGtbeqAziydY4lOsDD1sCNcUA=; b=RIZBip+iB1qizFff7YX/kNTzMY
	kft+MreNPRFLUnbjYAS6mOgqqCTL/hGPA7YjjaFaP3AMn73qBpJVVwovcbyHEbb1vB+aFj+oS8kJ0
	EyQZzmNqAXYL0F+ej2NloVuPkKEn+udVj3wa6+JNPutVnhFFqf1WmSM7v/GeqEo/zKeDJuKbuF8HP
	9GLQ68yFK9LZxJCDjUu1/TM2NYIzqicb+82655dL7js6N49RUB8cLLJyB1CtVN4Ry+YBeeUTZ0EQU
	IjQsh1sqFIs06ci44AgtXN5XGghvbr/mLRl8yKzoJ6hWdSKXphnlWwJ7BhK7z0VJLFrLIW92hqQR9
	wirxcHDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoMp-0000000CPx5-3IoE;
	Wed, 02 Dec 2026 17:43:43 +0000
Received: from mx0a-001ae601.pphosted.com ([67.231.149.25] helo=mx0b-001ae601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoMm-0000000CPwA-2y4y;
	Wed, 02 Dec 2026 17:43:42 +0000
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FqNsc1658583;
	Wed, 2 Dec 2026 11:43:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=b6T6f6FZzQsBCtNEa8
	hptq3pLWJc8RFH/zl61IAfvgE=; b=Lo9YYnHH7ZVNP37CJJqSwocc5WIj2Q2ep2
	qSvY1DCcqTuUjJeZAcEKrcYwkDLul1qO36ut4leEJHUWevMoC0LtwhwhEfiEXNtc
	bmR62c48yC/w7J5hPCQxNA1f9/p0G+sbyJWPQ4ShXiJQLPkto55/obQ6oZNHB2h0
	JsqUgol56Xuz2GMDRadw6DeB158tXNAXlD6xl18XMEpYHZfE3vfskmcfeiwCx3sC
	KbcFODxtT/xiolVPYlbrIsnXrR5Oa/QbCKZPmdMshXPHKt64aVSdmUu9e+fBwkdf
	77sZbC5uI4YvuS0AV6RUDbfxAeMJUuaTIKPALGliRzuyrH19St3Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020087.outbound.protection.outlook.com [52.101.201.87])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vh922-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:43:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l5h6K7rANVYujdkUD+uZUs3NohoPIDiDcBYaJAwqpRqmV7vbptq7tEfwP7EKDyOQ+dq0fQQl6O+ac/nJb6yZj5vwSKWiQ46DZrESVrn9aPeceFZTBmj0iMrMpHfvN5DcisnRCQXuytAkaO8zeV1jR+ZzLANjH9MpySaeFQvGbuTglgxZwCGWiEg1R03qIWPGemwUAeQVBGbytRCZbTsTnXSWT5cqGJ6s6gok9kes0xWHBjZtVhbA8jesCXZ+T1A4ewBoZrjVsy/0fw8BYtf5pMrSOZzqMCdBKy2KaFkvQN24daAPh1C9an+J2IDZKaXSjrACk0EPcrZeiC1bzdiT5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b6T6f6FZzQsBCtNEa8hptq3pLWJc8RFH/zl61IAfvgE=;
 b=DjAtphYRuykSFoF+Kgzys0kxsDSZWh/Qon1XSvXp4uiwlakVx5vC7GuHiwFqfMErV35ui1VYUoBbiuRJECDRa61sR1nTYXks9g6aegIqAis0PRwxufGTiBw/YaT0pjT1THXApJM9sIU0fKt21CnlbbNirFQb0lGmjlCAjLR/mLb/IiZ36F7+y92itgudQ1ibU+/2kY8HWeL6bKJ3FmS+KQDE0qVWXnOVvXBEhd0ruCB8VdXK6iFYRP8WS519Cjo9s9xLPsfSo6FH6CNp+0fV0HAcQSvPxdKqNl+CSPlXn3Ztbd4rEsNfGVAy0GXMGYN73c98qbhaIG1FTrglHw5ong==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b6T6f6FZzQsBCtNEa8hptq3pLWJc8RFH/zl61IAfvgE=;
 b=QQL302ZzZPaxWgzmOuti7KK8CX/avP5CPQRKWIFBRnXGQBS/3n8FKGg/+l4Er7pN9hLkS64Ke88K4ADVHdAqU80EzBYtS09iwJN9S5EHRCU3olvhlOL1UUJhTdMWcpGsZz9CCNpOchkPN3f5LxLS0qorU3Qd31E9JG+1K3x9mIs=
Received: from BY3PR03CA0009.namprd03.prod.outlook.com (2603:10b6:a03:39a::14)
 by PH3PPF733409DC8.namprd19.prod.outlook.com (2603:10b6:518:1::c2d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:42:44 +0000
Received: from EA8PEPF0000000A.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::2) by BY3PR03CA0009.outlook.office365.com
 (2603:10b6:a03:39a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Wed, 2
 Dec 2026 17:42:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 EA8PEPF0000000A.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:42:43 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id A573D406540;
	Wed,  2 Dec 2026 17:42:41 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 8C2F2822552;
	Wed,  2 Dec 2026 17:42:41 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:42:40 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
        Heiko Stuebner <heiko@sntech.de>,
        Sugar Zhang <sugar.zhang@rock-chips.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Sameer Pujar <spujar@nvidia.com>, Liam Girdwood <lgirdwood@gmail.com>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org,
        Wentao Liang <vulab@iscas.ac.cn>
Subject: Re: [PATCH 2/6] ASoC: wm8903: Use devm_gpiochip_add_data() to add
 the GPIO chip
Message-ID: <axBYkG/jMvMqYeXu@opensource.cirrus.com>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
 <20261201-s2p-asoc-misc-v1-2-eda774714731@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201-s2p-asoc-misc-v1-2-eda774714731@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000A:EE_|PH3PPF733409DC8:EE_
X-MS-Office365-Filtering-Correlation-Id: 279fd916-a1b3-4aad-32ef-08df509bab4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|61400799027|36860700016|376014|7416014|11063799006|4143699003|6133799003|16102099003|261022075727099003|10067099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 8iLWdhyAcS3aiNnBnrrVo+eeW6b98ih69EUNrAb2At3UyitHP2NVonjarUa7f9PFflJvi1x/i81oa8B26Ghm2onQna+BiFR9y4L8wTTzhovDYvjW71668GxWAEc9GOb1E7YIu60I/mRLo9Z2t8x0Ppv3L/L49MAlg1GtEfhWiQlJZ79OQddlIbJ1nSXSYzbRWzcO4wxVU+z7OqiHq1sC3vwjC1NPw27tZsSZhXq426gM3mMS6wMUM2SiOGoWhS3mr6/4//Hx4MGwRT/auf942kRaQtW/EHzjdYkpPd3RLyJzGq9WJkqxv1cLJchi6SkVv58c4rPXIpi1gyattoYte3c3XKphKUVV+73NbcPStkKN1hHi2LXI4uc6QLuDDld+6pO7vVvVB2EmINWkFVZr2ManoD83CjyIP2w3Ziu83wHi0DeH4SybH1Q1/+TIJxoLuyWLCO19TNKIp1xid0q4JBv4fck2kgYRrTm134S0i86R9eCeLqLl0ar3dGShxZM9k7O4q+FtWIss2ouoODD7U/QdGOAGoE5w8dytLK7JT0bSqDWoq3m9OcCnthfm+zwkQmwhWhj509s4Z6Y8HE6NIsDF+sjQBWjvoGncvXksPTIoxiS/cqc5ppRW6aCsqzYkAwroSfnHQvnmKhJ0WTTs7HQewZT5ijqFJ52RRFPKzy2SdlbB548E74Eg3vfDkkPeNcfRPjIZx6w5nD4EEfolew==
X-Forefront-Antispam-Report: CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(61400799027)(36860700016)(376014)(7416014)(11063799006)(4143699003)(6133799003)(16102099003)(261022075727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4JtShhNAADmxzTMhN3TvFc0WfmTW+D4l+dx2oKkUq4UN2F83pqrflgtsVw8YxddncXfnVMQcHcxbLOW5dynY0CP2LLtJI64ZfnNa2gYvqhtuvzBcki3epFjkFBRyJRg1UGvkMI/fwXmUvLJC2JKos0ozD+Sq5psk2LHn+EXLSqcuSzbWzOemxPNiX0GQYV2cJH8E5X3dsfKRrYNsOf+45RhiLyDJnRgzZnWsck8VSLp0Z1crr+raV4UZ4xIh9/upE5w5VpP7lwx0ynlbfS4u5GPYYDtj7Sy0GVUsv5hXLXu/6U6f/G660Ce7NNNr4DGecUdM7VREi+g7kS8SpttVhbvdqudW5eVpLktCuR8XZqOgcuOnRYxNtldrBabY3dV4f1aHCynC2cjQ8lNZfrwheLNNG3ZaflWRu6SydVDZg6qG3d0DVgkafMYuqv+YfxI3
X-Exchange-RoutingPolicyChecked: ac+7UypemaqIj8WNpsSfYthhIaRMEZhb1aPorEuqR8o53Ui+yjzdB5tMa63BXa4Fls5bF+YcIUOo6CFtpk3Kf/NZ0uWB0pjS0WLZMDZ0qoe5Ty4dfuBxjlornStYe5uThxaWcBSLM8xsdUcGXO45LtxD6jNzdu2OxVV7n5LdMNgElpRdxIuh8SXYQJjxb9zyj6uD2R6wYWCs2pFXYI7jB7mr1QdakKS2fpEv3I44gUoWFB+c6WVPh5MwC33ic1uAKYlAIU1+OY9tNgwf3EdsqLZhlZf3mNYy1DxQFoiUxfnE7GH+P+TKwEVx6FDlykxbivcn43Khj03xkZvq6PImkQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:42:43.0616
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 279fd916-a1b3-4aad-32ef-08df509bab4b
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-EA8PEPF0000000A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF733409DC8
X-Proofpoint-GUID: xPh_4Rb_FoNpq-Bts8zdcj1cq-nbUNUN
X-Proofpoint-ORIG-GUID: xPh_4Rb_FoNpq-Bts8zdcj1cq-nbUNUN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX888Yl6s6cZiP
 M3tkHnHkJcsYmjQX51VCUANcFXgig7efl7YX6kPB3+X8reOMW8yI+kdcwbFRuG65gIItKkwc2UA
 C0XO6SPQoVnfkKIHlSE/mGj/OirEbak=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b1058c4 cx=c_pps
 a=M3VJd0sitle1370pw5NXFA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=g9XvrG7qlq7TYN72p5gA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX0MBPDuedsKeE
 3CoOzUEDTcVG2isA8c0vvYS0DV98dZVusdnUWGOUws3iyuO+fFzHHkcXJtjPB8YAAwGRT5+RO/W
 0Nj/xiXU6uKfBlFOtFm965d2+noxkDSffFvpPOvu99slVnY2LcLy5dmwf+PubZLvLd3Y84bSpf8
 UsZCUXpSrHU+82yKiG9kBMy6+64ba+iKLOW8+ppUputMVGnFomUTRBMpfNsiHMQ4Yc7p1lPbqL/
 Xwl65OfiUXIu4r+T6yLprYDGAdgtPd0OzhUpDD63xi63ur/NDu+Xp0YFaEtRMDUqFEtpET+vjFi
 nu1gCjN0dEwqZGYetmwAtkGq2yvts2pYGqpGZ3aSPuUxRclDTiDl8pCp1AWdYxvqpzEW3UokUfi
 qTbjPoZDVhOYh9MI/A3iRFJHFFPdnwXXoXADyQ7WkVQlR760WrwvT9MVyNlXWCrySmx5vBlOwtj
 7npFq+g0Rf1Yj2gAqYA==
X-Proofpoint-Spam-Reason: safe
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_094340_752423_BE224569 
X-CRM114-Status: GOOD (  15.49  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:23:33PM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wm8903_i2c_probe() adds the GPIO chip and can still fail after that,
> when the interrupt cannot be requested or the component cannot be
> registered. The error path only disables the regulators, so the chip
> stays registered while devres frees the wm8903_priv structure that
> contains it.
> 
> wm8903_init_gpio() also only logs a failure of gpiochip_add_data(), and
> wm8903_i2c_remove() calls gpiochip_remove() regardless.
> 
> Add the chip with devm_gpiochip_add_data(). It is then removed on probe
> failure and on unbind, before the regmap and the driver data are
> released, and only if it was added.
> 
> Fixes: 0bf79ef2c303 ("ASoC: wm8903: init GPIOs during I2C probe not codec probe")
> Fixes: 7cfe56172ac1 ("ASoC: wm8903: Expose GPIOs through gpiolib")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
