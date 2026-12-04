Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77365606A336
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 18:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TnvowINq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=AmfLVlyC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=K9Wje3oA;
	dkim=neutral header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=LdEjANmA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XNi7fs4iiMZtRW0CYWQDShP+nT6eQbQNGIaKi+mFBZo=; b=TnvowINqVwtnA3tDR8gtrnRwcK
	5irQXY244W1BYIiEFAi+Ez+/Nyg3DKDnQsjPsnnuKvt9TtG61Zfv39FrdXL01SRrSz24WaTCNEdGx
	ZVWaquZxd7MjG1xOjcxT/B+lpSBePZXwBc8X6XPyUxjDDLSXNMuRt6t+qL6hHQpyqyQqPgNKgiNXy
	ZUb9luzNa1FBpQrr9lqbTswuGMHvwJEKb1iYlDeLw52D52gSv4vaJqjcW8sT9kVbZ8isFPhxjnjZf
	bx0Mtu2TVKll3kjW4Wcx2KSozABcSwtjBqxc/JHC8RiUHAIptn0uzO5PIHN6tZ5P33KUz+lUJM3Rc
	EzEY7PMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYPa-00000001DdU-2EjA;
	Fri, 04 Dec 2026 18:53:38 +0000
Received: from mx0a-00230701.pphosted.com ([148.163.156.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYPL-00000001DbL-3Tk4;
	Fri, 04 Dec 2026 18:53:33 +0000
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9JSn3411332;
	Fri, 4 Dec 2026 10:53:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=; b=
	AmfLVlyCgS/4lbw/aMcGRMMAQVtMAyoEDAmqT1IZAs7UrzCdQoTunPj8KQPIdj5+
	akudBtdcf/IwfZMkYU1pJG+fxBdk4egvIOHPt4n23B91dZU+MZjzIgIir6oIX1o4
	zBuRHULMOQgW08sdih9L2TPxqqFltIgxCWa6M5NumHSIpRogtdVNguryYp+0C6aA
	BVGzEHtCj/AvIBX+x9rEqUNsjXNmfH7ClI4cfv6LEPmSA7/Ub1XJtIMWmSI+a3+5
	nK/QRFVwgTYCgRFERCQuVjHLSz2jVB8hajYUyfPZzgA66DGrX0OMPODVei1Qx8cV
	jEnhdXewnh49rNcrLOwlvw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9ffnra-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796410394; bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=K9Wje3oA7uKYlnmGLRvPbZVEiXzMISeA1ifYe8K5cwBye1PoQPO1J5wbgdguD4O+2
	 6g6RYxRIHNQg5JhbDJ43PMWnhffSFtGBMsTcz0Kndq83aIoGX3b+VBN2DZZunVZd2/
	 HPah+ezZmsOW2m3bqE0DsMnI6NAHDf3pgC8tuSyoJQGaah56paChIfsGQ/Ck7bs0/C
	 QeM8XZluRIP4oEtv/ZEZ7Q6UvkVWfzTpu61R2p47tQOs4okCmGAxUD485spd7KUHTt
	 b3SKS2CvgxPc8Cw7BPJfH57ioMB7lnpT7z/qasa6/LN5KsDdf0OtLvGof9RRXzd7Fm
	 1Gjmdzr2RboLQ==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 3763E401A0;
	Fri,  4 Dec 2026 18:53:13 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4BF76A0385;
	Fri,  4 Dec 2026 18:53:11 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=LdEjANmA;
	dkim-atps=neutral
Received: from DS2PR08CU001.outbound.protection.outlook.com (mail-ds2pr08cu00100.outbound.protection.outlook.com [40.93.13.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 917AB4024D;
	Fri,  4 Dec 2026 18:53:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJcfQfw08sGS4lIWzq2Xu2YEp2e46uIN53u/he/HjY0psIkc+Gji634J2yONXvyVNFXSvJJ58+iHwgVEpVbGWwnOFaY9ebtYHzWoiAZi9NMDlRAxwJsD6VJqsRUe507cRA+rQ5OwMkTpOIX7e0ff9VnxH10aXXP4PLTCXp0LsV+Bh3hqtf/6ptC28HbNT/3GpchrNpaY6S+qronoqEKFIAWg/97MDretJ6qdPKNmIlU/zvuTSQCxtheBpNbgyPHgKM/pZny556/6eYehATBP45cHqDswx9sdkAYPO8qE4fKqYNi8XMTMCEmwqSFNhsfPa5HoVKa0kibna5RLAIL/ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
 b=gS3PzyasQTgG/ywplED/VkmtlfdA1fjeUPkPS8PmiIf4IInq8ty5wjv8He+pe5uts+fX+gG87gFx8IIT0pz0Agul3xtEn7N+EuFlti/n4rAsSWFo/h7ovZjZmkIhrCmZ2cuUaKzO+jbUrlde5mpPqYveoAWO+zkGNOaoNPS4Wh75+JAXZ8z++NsCq8vpeQnUd2IfnOlTGEbG4iTQQkutrqZ/uutATa/312xnHCSQLfIkEWvgQ2RAq+EECPsFfnukjeX/97AGIuTDVRWz1G42sIsMk1gSeizox/6drC4jOT9gwBukid7UHmA+8H5wO2/kK0TJ1I9CJ1D64hSrZqBYAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
 b=LdEjANmAoT+IPT2p/fGsrMSzGAFF8apTjhobSlEXPaEhhag5lbaT+oDdT+J8gXIuvQoKPk5mtRcbCQcR+KGPUyvB3cGv9+qx5QAa/2WkdD4JAtV52tfjeFEbtMpnpAltHPKkXXjEuQTXAqB2gOuwiUv5Nqssyzuonp3denWfNVo=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS4PR12MB390639.namprd12.prod.outlook.com (2603:10b6:8:50f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:52:57 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:52:57 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Heiko Stuebner <heiko@sntech.de>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        Igor Paunovic <royalnet026@gmail.com>,
        Alexey Charkov <alchark@flipper.net>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
        "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
        "kernel@collabora.com" <kernel@collabora.com>
Subject: Re: [PATCH v19 6/6] usb: dwc3: rockchip: add USBDP PHY reset quirk
Thread-Topic: [PATCH v19 6/6] usb: dwc3: rockchip: add USBDP PHY reset quirk
Thread-Index: AQHdc9Pp/5mbgrlcpEqBP9t7bXNLbrdNWXSA
Date: Fri, 4 Dec 2026 18:52:57 +0000
Message-ID: <axMHmj2a3X0lkRAs@vbox>
References: <20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com>
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-6-b79fb5f4b42a@collabora.com>
In-Reply-To: <20261114-b4-rockchip-dwc3-rockchip-glue-v19-6-b79fb5f4b42a@collabora.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS4PR12MB390639:EE_
x-ms-office365-filtering-correlation-id: cda2c916-f09a-4b6c-ee46-08df5237cff6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: rSlGdvREnegnEY8eSLBYDPx2zPClouf9T4XQ5UQGx6c5egMTNsZecaz/nz8LvSIJdejOxsW6WHktnuyNk/64UgMtUKRFVQhq/5ibDKcQqxUYrUlGGs8H4Crr28y805Qijt9fMC8rPWhe3e0xYU41pZHO4ukVM11a3Uf7P6m/uTRB0HGYBTc9TqP+9T3Pa8PaGV8qvBffs0S/JCAggItlPUu8isEVQGixgQ7Z3QWIrlAwv1XqQ2FU/jFn7121rqkAKGh5QGeSMSlChjAjQhTnew6sjexyGNsOsTLa9FGwAqgxuZ1bl6uEGuovvoehav4bsdDDiLHg9I5oBDrvZhoipcXldJuLAfEdqZ6poFneN+68P73Se/BIYZqNrXsmf5Jq2U65v9gaLArJoHtTrkLw6KJq47GjjH8JMbd8l+oR7rF9tZtBW+aG5hhArKeFX2EAAM8dlC1osfI/IuZgqZQp1BFO6yLBL7654n9cK7lNyZ9F+sgq9/ApzKXP6PRy+CfRvFXrC1gk7l6AKHolt69H4vMDHXQM0e5OukGSw9sA4/YJP6AOS7nXb+0GLcO1gRmdquZZKtk8nb5KE1JdMFk49W6g31vOfW0UIux8AZzzRoFssC9P2VlxkGMpNVL+3Y3NoZIYZHemrhd2/cpazMnAJjwoJ0EVnyePmjU86YWavNxm7SOizWPzs34LGwhmkjLalPJqWIM1v8U8GKUAxl+i1NvMqQ8lvwo8f3peLEPuuLw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dWt0dDJ0VllDOGR0V21rNEFmRlVGVDRIY1A5dUt3VXBDanFJTlQ1VkdFVHNH?=
 =?utf-8?B?QWV0REgvcDhveFRDaHZLV1Q0c2c2VTZuZUtrQWMwRHpTZUhQNGw2OTZ1K25j?=
 =?utf-8?B?NmkrWmJ2MG9HSW5oQ1NvZkMyY25DK3BwVWU5d3RyV0FHSXB3d1dSOEJJbHkv?=
 =?utf-8?B?OEVtY2dXRzF6V2NqSjlGK1gxdWNFMmlqMDB0dnlqMi85eHA4M0kyR2o2Rkdq?=
 =?utf-8?B?Y2R6cHQvSVFaR1dkUEl2cFJnWnVEZVFoZ1Q4VlRKR0FMMGRPaUFjY3J4SU9K?=
 =?utf-8?B?U2JPREdkTEYwbmErcDlCazR1eEphclFKMUJLQ3M4OHBRbGhLc2pDZW9zemkz?=
 =?utf-8?B?RUgySkxwbVhnUDd3bkdONmRROExZM3M1UGp5Syt1RUdXZkN0cGhhV2oxUUF3?=
 =?utf-8?B?U21xbUZkV1A3bDhMNDhxSjNGbFU0NVB0WXpQZU1YRnVVaXlvUXY4YlBQT0pN?=
 =?utf-8?B?dHdEMXRNbjNTOGE1a0NGSDVzSm5aOGZpcUI0VXNNOWZOZVlKUjQvUlc1VXF1?=
 =?utf-8?B?S0FTenVmVVZRdUtkSFpLQzdtS3pyL3VGT3p0cHpOT0tKSzArZ0xaRHV6RXNi?=
 =?utf-8?B?bXJtOWU2bTBVejRxdHE4N0ZYYnExOXhFazFEaTQ2SGlNUGwxRitoUm5iYWdE?=
 =?utf-8?B?cDZVdlFsR0ppQ0NGVms1VVJsRFFSNFQwb2YxQUtDVFdLTlJ3OWE1UjU1SXRW?=
 =?utf-8?B?SFZEakplOW1XN2NpTlg1RFZBbFRhZlVlc21ZMU92Y0lxdk53WkFZYmg3UWdD?=
 =?utf-8?B?UTRTOGZKMUo0bE0yNVZuWmx1UXpveTFqV20wakhSYVJEZjRxamhZL2NidkZU?=
 =?utf-8?B?UzAvQlJaZU00RVlCTEh3cXhVVzJCejNIa1d5VXVFdVppM0hGNVZOOHRQWUFK?=
 =?utf-8?B?NTJDQk1IZ3U5VjM2ZnZoYVBMWXkrb0NUZDY3NUMxR0JPb1lqWS83Mk40czdq?=
 =?utf-8?B?YTgzUjMxRW1oVitTVER6N2xlblNiMUp6N3BjVFN0YTdDamZMdjRjSmNTaExu?=
 =?utf-8?B?Qy90Q1MvMTFlb2RhbVMzUnpRZ3JFLzN5Y0QwVjVKaDBUbldDZWFSZ1FEUEha?=
 =?utf-8?B?M1IveERIdzY3Q0JwaFBXWWNHclhWWC9IYklJU04rYVFQZ1ZnQUM2aFVwWDNi?=
 =?utf-8?B?Z01PbUlBZWo5ZEVNbGl4cS9SMWd6RXZxbDFMeEdPUUY5cTQzc0MySkNuOHZB?=
 =?utf-8?B?eVpNZUtyNXFZdUNTdmhDMFBjalJRcXU3cGVuaWNpYjd6UmFXOXlxYlFiMW01?=
 =?utf-8?B?U01QeTJPKy85WW1yWlAvYUdwcXNaMHhLY1o5cDlmT2xYZU9VaUlNdkJzSVM1?=
 =?utf-8?B?NUovZGZBN0RFRW9VQldUVjdsSm9TbktGTW02QWRIVThWS2U3K3ZsdEozUGcx?=
 =?utf-8?B?Yk85OE9hdDl2SWJSOUhBRWhQMUVCVTlncGZMMFd3TlVKSFVDZE1JZktPTW0y?=
 =?utf-8?B?U2hPL2V1WWlnYWJiOW05dk5jcUxGN1BZMlN1VmNkbGFhbFNxNDJHRU80SFBD?=
 =?utf-8?B?NWFpTnNZc1o4YzlaNkY4bUhnaHBaNUdMNVB0dkU5cUl6NXdJT2gwNWlMS0ov?=
 =?utf-8?B?UWxnN1FJWmFjOUtmUlBBNlQrOFFqRzBYeVdEUms4WWxvWHJtdWpWbmtBeUky?=
 =?utf-8?B?Ujl0SmhrYlBiVlBJSURJS2RIWXJScWlsR2VXaGlVY1FjMks0b0dldUgyZTVy?=
 =?utf-8?B?YXhkNWoraEx4dXRmdTYxT3RVWU1KRktBSmZZR0xscHZvdnd1bGxIa2RoZVh3?=
 =?utf-8?B?Ti8xbkovSDBZUXdJbFhVdUU0KzViNVQySTJhTXA0Uk5TSFFQL0VoekNOdE5p?=
 =?utf-8?B?elBhNEg1eEtvaGdycnVXWVhnYk5mb1BRaDVaL0RnblY3QmE5dStRUUZQeVZ1?=
 =?utf-8?B?RitDbTYzT0h5cXEyN1U4VU9raEF1aW0rSUFGVG9SSGVOajdnMjAraDdObDRP?=
 =?utf-8?B?UVFjQ2Z1Q2NqRWErQ1ozbDRSODRGa1I1QTZDTEFKQTBub2F3aTA0dmRUK01w?=
 =?utf-8?B?QTk3eFh2cng2UHM4WUV4MEhmWkNWRllyMGg1bVBwVlFpQ1Bra1QrUDZxMVBQ?=
 =?utf-8?B?cFluOUhxZVpEalpKRGZpY2MvSDJ6S2xRaVdOMk4veWZsVjd6dktjSER0NmhK?=
 =?utf-8?B?T1Y3NWZ6YmRmZ1lCY29Sc1JCMFh4NDNiM0NoYXZLWjBOZkUwRzlFcDV3aW5W?=
 =?utf-8?B?bVArMjF2bFpZcGtNbHNBcDl6dm5sR09aZk1sa0taWjgwbzVERU5ZejFHZUl6?=
 =?utf-8?B?SVVibm9Hb1ZGZGNiemtaRGs2Vk01UlBRL3FWOTZlN1hTeXdob3QrVDNzSzNK?=
 =?utf-8?B?UmtxN0VtNTJyN0NCdnZQQktlOUEyZi90eFNYeGNsZmhRSnpVWGl6UT09?=
Content-ID: <B2365C2429DE08418FCB4768A3F8596A@namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eGfyJltjWAZCZfO/e8BuZnUzui9ZElM+AbtOeeiaz7lzswwK8VhsQKRqN4SPSuibOK4MeT955dwxMq8XiS0094dkKYFDf+iGl2IYxzJ9cjqxS8WEJHyrWkL4uJs95UyhK+6t4D9klL13gE/w5SsO7YwhcqSz9rKnt9f2uX5ziqwJjnyUynaQa+Ii5kVEhGKqI8Fsyo04ysENHN5qRoiQIfz4pX/KDYb4EoHHHw6wNDXgQRXcfQNPCnFMZDObx+sA8+7NGK4cyj/J4ghRFBHxhuPZToqzkpIw6oenmzWsg8kJcXeHJZoYlPkbHtya5lfmL+LrBuvgEtuB1gTDrBL/3A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: rWSrdKYq+6kvxKFSE4XFXi4uS3xD8tJ7WlWVvvEUZWI1rhOcF7QUIUe5ekScp4Nh/6v2Fu1BbOF8tXTAYtnAMdRfbMrJVo/FPSoeCakaCgSGhnntNxGcOvUyvVGN4yWhgI7XIzshtp0WsmaLFADIRDlqdKsK8kZVwAJabwJwFTC0U9K094ERKmtr6a7arpbtgkB6I9JF/vbj/Y2QcKmDC4vuO8T0pi39z0IesysWHmJUaCmytlBobAEGCU0N1+Pj9fisHOm5FRXMMB942bNLVhMVyAivhvPm9Ubq75vPZo+OS9kWhYkaZ+mLitLbfwQhCtZ51PeVS0pUZSLCK8tRiX0i1V0EWjc+BSzjoDPXbgZd67HZ3dR7UJfKsHd6jKLKsvIITZxa1oTqTz1CwMebg4j1qWZL+93IdPG7UmLGGvfmhZUUR7nHmvk9WdEyrZew6j4UCjWEzr0/arMbSmA+7pr1KCi9BMSQMkTmHWKljtnB9/G6lgrNj+IIT/3GvQcdtgHALkqCvNVv1eWoVJAe9xzfve5NOFRZGhfhn1vpM8k1GwPARw8zXzyk09bl1SHOZFtPIao69FScj1umCsvp/q9ZMYHmfQjUoO0KPNMIVwd5HPsm6IAw8ELc0Jju67jMc0bBXVy9IrzRrEoQ2jGRvg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cda2c916-f09a-4b6c-ee46-08df5237cff6
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:52:57.5455
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MxYGkln51Wz2TN4QrrQOXmEK+QVSLiv6gkwq6+ornYSKePa1Q6A1m4JvUJZhFjcg/SxkVFMWI5Eq1Cq9pS3M8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB390639
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NSBTYWx0ZWRfX7sRbffmeAuEN
 MfXewhtpOg5m9fNjzXo0NzZG5fHA4NSMop+RHfXw9MRdtB4xMYD7HJG+pRhiXATroLa/ix7at1E
 GRu3cQbenViKmKYaOCuhb20WaIr4psicnIakNkA8PgNpuuuV9ZCJIApmCvpnKasyoh4BYJIkDjp
 8jw9Kf/hVRiAD3uH/uoL0282oMoakFNtYpYvdadRZDCz01xPxKFGns0vgMih8Jk23XBEKvFRD7y
 PgXxhfW0VVNtEU68Jtc/nISW0tRZkJJkVhQgeFXMaeFVghS4ccnWll3ncOwVyHR6ronNXHrS+Y1
 Gh2HnMzkaDgGK7M3+wfAK2ZdyOQCuVS37UrDEagRAG++nYk8yj8H/TIbsJhq8AfV+1uICSHtHF9
 qkHU4vToEgkflpGPEfsKhHELjLId9dOr/S9NkIEAKQHzunvdUnnXegE03qhSL35kWB+foEDHbQz
 fpUzdI7utccHk5Ek3tA==
X-Authority-Analysis: v=2.4 cv=ErJHPicA c=1 sm=1 tr=0 ts=6b130c1a cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=QX4gbG5DAAAA:8 a=jIQo8A4GAAAA:8 a=P1QTfc0qGQmePpzoA-EA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: q_Uz4EjdNqmKvBJ2kVgD_fs0EWLCTAqC
X-Proofpoint-ORIG-GUID: q_Uz4EjdNqmKvBJ2kVgD_fs0EWLCTAqC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NSBTYWx0ZWRfX+FuTPeN6s+QG
 zc4fntX8CgVqRpnshjtHWbM4f9l8BefM4n4pDtVZ1a9GC5UeVHroBndz/+1B+X38pBaCBMmNh4C
 GvrcGX8RSxUMowqJ9IIhjzG8rArqess=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 bulkscore=0 phishscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105325_895097_41325A63 
X-CRM114-Status: UNSURE (   7.43  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026, Sebastian Reichel wrote:
> On recent Rockchip platforms (at least RK3588 & RK3576), DWC3 IP is used
> with a USBDP PHY providing USB3 and DP. This PHY needs to be reset when
> the mode changes, which may happen when plugging in different USB-C
> devices.
> 
> If the USBDP PHY resets with the DWC3 IP running, its internal state
> corrupts resulting in the USBDP PHY not being able to lock some PLL
> clocks, which effectively renders USB3 unusable.
> 
> To fix the issue this adds a Rockchip USBDP specific quirk, which will
> assert PHYSOFTRST before the actual PHY is disabled and will deassert it
> once the PHY returns.
> 
> The quirk is skipped while DWC3 is suspended, as its registers may be
> inaccessible and the device being suspended is a quirk in itself (the
> vendor BSP enables runtime PM with very short autosuspend as a
> workaround for this issue). Thus the code just ensures the PM state
> does not change while the PHY reset is going on.
> 
> Note, that the same platforms also use DWC3 with a different PHY
> (rockchip-naneng-combphy), so the PHY calls are protected by a
> driver name check.
> 
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> ---
>  drivers/usb/dwc3/Kconfig         |   1 +
>  drivers/usb/dwc3/dwc3-rockchip.c | 154 +++++++++++++++++++++++++++++++++++++--
>  drivers/usb/dwc3/trace.c         |   3 +
>  3 files changed, 153 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/usb/dwc3/Kconfig b/drivers/usb/dwc3/Kconfig
> index 3c120ea9746d..c86c1ac293bf 100644
> --- a/drivers/usb/dwc3/Kconfig
> +++ b/drivers/usb/dwc3/Kconfig
> @@ -193,6 +193,7 @@ config USB_DWC3_OCTEON
>  config USB_DWC3_ROCKCHIP
>  	tristate "Rockchip DWC3 Platform Driver"
>  	depends on ARCH_ROCKCHIP || COMPILE_TEST
> +	depends on PHY_ROCKCHIP_USBDP || !PHY_ROCKCHIP_USBDP
>  	depends on OF
>  	default USB_DWC3
>  	help
> diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
> index 4129aefd6a8b..25bf2794c1fc 100644
> --- a/drivers/usb/dwc3/dwc3-rockchip.c
> +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> @@ -2,11 +2,120 @@
>  /* Copyright (c) 2026, Collabora Ltd. */
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> +#include <linux/phy/rockchip-usbdp.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/wait.h>
>  #include "glue.h"
> +#include "io.h"
>  
>  struct dwc3_rockchip {
>  	struct dwc3		dwc;
> +	wait_queue_head_t	phy_reset_wq;
> +	u8			phy_reset_active;
> +	bool			pm_suspended;
> +};
> +
> +static inline struct dwc3_rockchip *to_dwc3_rockchip(struct dwc3 *dwc)
> +{
> +	return container_of(dwc, struct dwc3_rockchip, dwc);
> +}
> +
> +static void dwc3_rockchip_set_suspended(struct dwc3_rockchip *dwc_rk, bool suspended)
> +{
> +	struct dwc3 *dwc = &dwc_rk->dwc;
> +
> +	guard(spinlock_irq)(&dwc->lock);
> +
> +	wait_event_lock_irq(dwc_rk->phy_reset_wq, !dwc_rk->phy_reset_active, dwc->lock);
> +	dwc_rk->pm_suspended = suspended;
> +}
> +
> +static void dwc3_rockchip_phy_pre_reset(struct dwc3_rockchip *dwc_rk, int port)
> +{
> +	struct dwc3 *dwc = &dwc_rk->dwc;
> +	u32 reg;
> +
> +	guard(spinlock_irqsave)(&dwc->lock);
> +
> +	dwc_rk->phy_reset_active |= BIT(port);
> +
> +	/* DWC3 being suspended also works as a quirk */
> +	if (dwc_rk->pm_suspended)
> +		return;
> +
> +	/*
> +	 * Assert USB3 PHY soft reset within DWC3 before the external
> +	 * PHY resets. This disconnects the PIPE interface, preventing
> +	 * the DWC3 from interfering with PHY reinitialization and
> +	 * avoiding LCPLL lock failures.
> +	 */
> +	reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
> +	reg |= DWC3_GUSB3PIPECTL_PHYSOFTRST;
> +	dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> +}
> +
> +static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
> +{
> +	struct dwc3 *dwc = &dwc_rk->dwc;
> +	u32 reg;
> +
> +	scoped_guard(spinlock_irqsave, &dwc->lock) {
> +		dwc_rk->phy_reset_active &= ~BIT(port);
> +
> +		if (!dwc_rk->pm_suspended) {
> +			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
> +			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
> +			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> +		}
> +	}
> +
> +	wake_up(&dwc_rk->phy_reset_wq);
> +}
> +
> +static void dwc3_rockchip_phy_reset(void *data, int port, bool pre)
> +{
> +	struct dwc3_rockchip *dwc_rk = data;
> +
> +	if (pre)
> +		dwc3_rockchip_phy_pre_reset(dwc_rk, port);
> +	else
> +		dwc3_rockchip_phy_post_reset(dwc_rk, port);
> +}
> +
> +static void dwc3_rockchip_phy_unregister_reset_handler(void *data)
> +{
> +	struct dwc3_rockchip *dwc_rk = data;
> +	struct dwc3 *dwc = &dwc_rk->dwc;
> +	int i;
> +
> +	for (i = 0; i < dwc->num_usb3_ports; i++) {
> +		struct phy *phy = dwc->usb3_generic_phy[i];
> +
> +		if (phy && !strcmp(dev_driver_string(phy->dev.parent), "rockchip-usbdp-phy"))
> +			rk_udphy_unregister_reset_handler(phy);
> +	}
> +
> +	WARN_ON(dwc_rk->phy_reset_active);
> +}
> +
> +static int dwc3_rockchip_phy_register_reset_handler(struct dwc3 *dwc)
> +{
> +	struct dwc3_rockchip *dwc_rk = to_dwc3_rockchip(dwc);
> +	int i;
> +
> +	for (i = 0; i < dwc->num_usb3_ports; i++) {
> +		struct phy *phy = dwc->usb3_generic_phy[i];
> +
> +		if (phy && !strcmp(dev_driver_string(phy->dev.parent), "rockchip-usbdp-phy"))

Could the phy driver validate this in rk_udphy_register_reset_handler()
instead of having the glue match on the phy driver name? I'd avoid
baked-in knowledge of what phy to use in the glue code. But this can be
a follow-up change.

> +			rk_udphy_register_reset_handler(phy, dwc3_rockchip_phy_reset, dwc_rk, i);
> +	}
> +

Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

BR,
Thinh
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
