Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E4A606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 22:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qdgya/QM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=udmQPXqw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=AgU3slKH;
	dkim=neutral header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sTPkrpyU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xC1cks1UNugK1qJXToCEmaViIHnu+8uL02BrUuAE1is=; b=Qdgya/QMZwPca4Xec7tObO4J3E
	KXW59ACIS/UZy5o0e2ikijLchVEKcLMaXFsRaiZOHcsFI/rtbtvmejpegZhEKjSqsJeg/dkiBnlzc
	2Xokm3/YFV7VSq5curOtbCSXQBGJRolyoOwJCPj2/uClllD+rWsY4If5v4Kux8w8PG3E4T64KZ7BN
	PWrcTCR9wGQ9rKN7e4sRT3gLqilBqEGlFyLsMvHJTSnYE7lz81MFN+erlkZdB76rfiR2HHlVf+pTd
	NXmlYnqL2ji+kizVlB1/l5BFNAjJsmNhpelUrYY7gzobefRb6rnnFwz3Fi9FUUwJI9m2XDzi1vkfA
	5PwjYiFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZc2u-00000001hHy-3smw;
	Fri, 04 Dec 2026 22:46:28 +0000
Received: from mx0a-00230701.pphosted.com ([148.163.156.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZc2c-00000001hEd-1jXT;
	Fri, 04 Dec 2026 22:46:21 +0000
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LdOMp3818989;
	Fri, 4 Dec 2026 14:46:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=; b=
	udmQPXqw9g6AEW8lOCf0erPmLs9qAoJoB/oVUvg27K5pwJKopujrWCGE7ZNppi2w
	lEux3PYhwrmWoGs5Ls6QdDUW0a6zJqkxuIw9BJXKgEyI70d8y2y9lRYXMyjlXmlo
	g+3P21k59Tvf87moIdlbxAeB8r3TBBj6qUrEPNtWb7RLXHHmkAAPUSMxj3NV8eQc
	tF0l6JEfMzyQXDiTfAkjJrem8HG2dIDGsXIDekU03PSKKr/5uazBX3TBQ6wem1Lm
	tj/zxyYdrhKHeM71AG9xFzg6OyQ85pQKSHcncJWCC44uV0fQ7kvYKvKX6tStQSRY
	B3McpzNPyN5rmh5HyKBrRA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg0xka-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796424361; bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=AgU3slKHl4bQjxIH6fTLF6K+7Cv45UsvzABZO9lIVJcsgB3Mby+FjU7QCJ+aNVLD/
	 q8UnX1s8quJqhaE8SotsV3Dxu/wpkDkrBfbiUTdv+osjMgMbis3qPqQxDUDTKTf0qZ
	 V3eVwWz8F0SMI2ZDZXFh6hZ2KnnF/d+gaSCBkCqBl2Ud5anbV7+ppITftbR4biBTGA
	 0KSU3CGnOQL4goa+KKTxpcbzoMQcUsEqEqmvbyZgWRhz2QjoGZDalMnJIXD1vmgM5Y
	 Txw1aQKgbRluxweH/K+OAL2DiQTSBSVtLypzL0uWNQbxFw2OaIyuPnTu3AqkcYeWSr
	 poQZbqopy9XKw==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 1404F4019C;
	Fri,  4 Dec 2026 22:46:00 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4DED6A0076;
	Fri,  4 Dec 2026 22:45:59 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sTPkrpyU;
	dkim-atps=neutral
Received: from SN1PR07CU001.outbound.protection.outlook.com (mail-sn1pr07cu00103.outbound.protection.outlook.com [40.93.14.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id CDE1B401C5;
	Fri,  4 Dec 2026 22:45:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UAEEyjTJi3kOWkuZzaWYXTgGq4lGQurV4T4Nn2O5aJlY3BZPiUUzAr5NHwR+imdaaDwUXcfFN77P7kRsF3odoJPgxgSO1ApJTfN393esLCJtEaS/9S9hdqVvwKPBQ05P3fPIK/syU4csc2ZP5v88HMzXBHOAkhzkFqNvmVpOiDGxhbKqR/yDxB0Lg3S5MjNiwTAN2YZznofBYIrKcJ3KamY99C1xuYG8KAwlTl/ip+3+Nysnub1o68ZdJCtUsBLAxNC0OnQLkW/XcoIAwslU2n6zQtX1hMQ9jj44c59l0lG1Ucbg5qbKcMXv/SO7tPm7uFmGNOXrFZ5lgp9iSGDObA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
 b=r5sYKHFwYkexpzUPhwQyMCN/XceLlMT+f6A/qfeMyhRK4Mu4IoxzaXH5r4bWLD4zmJRvx7HwIaVTz0kwG/vacQ1JUVgIi6UtAz9YR6qgBZmIwmfdX2KYGQseg72BtXwiJwm6Rq/qN+zZmjsoodM4wMyWrbH08Jz3KPoScpDNSpGUcSmjUipOTf46H7u/Dszh57XCwRf9eFQblG16ed/3eFFnNqjTu9nCF3czaFIwsyqKSjN7b694obCqOFkm8cQro70qwIRJsSIJc71oTmTjbZiG/GjTMMWEtySEA0C5rEyCkw87y59gUAA/Qnwp4P0HX6tmPZJgWIUG79cgYsHUzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
 b=sTPkrpyUEHPRdtRhiEvrPKOYsazAI9xVb5jvsVnFa3T5kw6n+st0F4HldcfyrEnfAnOXgSZED32UJVI0G+n28NOSZCFScXiyW3jJ7jFDXKZYmlkYNG6u8jOV4D+sKyTxZskaHysNLfhp2kjVYsz4VmNq8E1iPlhJJtzPCeztzbs=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB6653.namprd12.prod.outlook.com (2603:10b6:8:cf::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 22:45:46 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 22:45:45 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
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
Subject: Re: [PATCH v19 5/6] usb: dwc3: core: only access GUSB3PIPECTL under
 lock
Thread-Topic: [PATCH v19 5/6] usb: dwc3: core: only access GUSB3PIPECTL under
 lock
Thread-Index: AQHdc9Pk32LkdelSTkinviTE+u26cbdLpLOAgAGVNwCAACK+gIAAPeiA
Date: Fri, 4 Dec 2026 22:45:44 +0000
Message-ID: <axM_nFg9Ob8hmrXA@vbox>
References: <20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com>
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-5-b79fb5f4b42a@collabora.com>
 <2026120340-designing-playroom-0d07@gregkh> <axLsanr0m83u7uEd@venus>
 <axMMyT5G4TPrGvO5@vbox>
In-Reply-To: <axMMyT5G4TPrGvO5@vbox>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB6653:EE_
x-ms-office365-filtering-correlation-id: 9a92a7c4-4e3a-45a3-8198-08df52585538
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|18002099003|22082099003|11063799006|56012099006|10067099003|261026121527099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: eRjx2ND7sbpynXywc9cl00is4tt603KxKDfpsrcxeY51qx7KGaL3IQE0YiN0rw4mq0+FTH/cmI+etqUSK/WMisdiE3d1Nzi8Oxw1Ow+cmgrmU0HJaQippGIuhrLSHeEL+pR71K44SIfV9TgWSvpgoHM4yyxSO0cIm5n5CGAIg0u/n/pWkxVhv/aqvJowCeG43SjN/mT54kIf710zT0X2oZnz9/xeTBy5GOxqT7LWQqELyrzP1bc6I8/Wu/FHi7/G+C2M64tLP7hZKxAP5j4wNSyM2mL6NeqamrtRYtYZqaIoUGEh0bEhSUriJNGrO+9Al0iCXJjVRLD48u3yLPHQzAXx05rSbIyfJVU3fYeUpYrpk4wOKSb9tBJA7+vaOyDiGa74lzvxSNWNO8ehI45puR6yeBkgWhEXOW98Z5rj94raiZ5YheyHxMF8Ioe8sKAh8mMtL6R6SdASQPd45jKoFA2to17nmmqgE2ZC8kpocdiMu1oJWn1aBDo6y35J/xo/PzWGTMZQVBVHtD6IEWBYG/8EBPkHKFjkzTnQqPWHs5/ikUqRGN2lOFVigEOObqoRHlvQa2eZj4Osi04IbtSxVuQmvUJHF+DrBwB+gYMENM7uZgVHwJzlk6vzqixCqVX49q93V63DVfUCkOiM3o35P5/1sPPH44UIQ3neRpzP76x+j2rqaxiQL4UwOcz75Xc36dXsZOeiaIS3JliRG/9t74FCTMX3RzRC7MHUFI7R94k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(18002099003)(22082099003)(11063799006)(56012099006)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eHh4ZE9OTXpqNUJvMDFpSjVvbmp6YXo3cmNacHRkaFVjelVEb1g2dlFKMHgr?=
 =?utf-8?B?d0hpYUxzMncwQ1NrWm1QMDZoSzN0V0tmL291VExRNzVhL1piUHhoekRoVkJT?=
 =?utf-8?B?OE41bUsrUXVqNmQvRHUyOUtqYTZXZXZBSkV4UWJ2NStQNUUxYld5aFVJNmxq?=
 =?utf-8?B?NVBxaDdCT28rUERMUVJJditCL0tYclhVZzBIV1dvRmZlV2ZVYUNGNllPMGtW?=
 =?utf-8?B?N2Q1SitGaHVCZ280QUdFMFE2cWRqWU8yZWk0MW9EaFE0bkpZMTRnUXcxWjdE?=
 =?utf-8?B?KzgzRWZ5V1lrc0JvKzhGdFhlVE1RUlZHUHhlemFEOWVmMXNIOS9lZ1RyRnpB?=
 =?utf-8?B?UmZtcGJFUkp4NkJPT3Z4ZzNSRXlOa2lVM2VQSUlDajh1WUJpN3pyd1N4elpI?=
 =?utf-8?B?ZEpHcXpNTkNCRWNvSCtPcEVIQ2Zsd2VybjEvRHZ1N3RTZnVweWs2WmJBQ21J?=
 =?utf-8?B?YVc5cXB6ckRRWnIvS29pbG8zZ082L1hlQ2tlaXh1N2FoeTZrLzJqWksrOTNF?=
 =?utf-8?B?Zlp2dkZpTHRlZkZOL0k1VHZnTE1FV29qZEJiaTBsMW0zY0wzWXNHNHo5U0Ew?=
 =?utf-8?B?aldtaWpUcm1XY2RHc0ZHVTUrb3hUU2dLUFNabkNCWmh6cjFYZWVZckFnSk9k?=
 =?utf-8?B?MkdONWF3eDQxSVpUcGZpcVorcUEyQ1ZNZmhZa0U4N0Y5bFlqeHpkMFd6RDFL?=
 =?utf-8?B?QUJ6TVpKVEo2QUtPZUZjbTRLTmZrS3NFUlpwVVBWalByYllub0RnMkZ2MzNh?=
 =?utf-8?B?bHpzSGRNZk1XVlM3Q3hUVlU5RmtZWnA3SGlvOUozeU1EdlpWZmVQWU5QS1ox?=
 =?utf-8?B?NndrbjY0aUxuN1Flc3B2YUZyOGJEem93Qm82M3oySERIQkdmYlorNHBLckRO?=
 =?utf-8?B?aXpZU3pDQ0pOc21MT3A4bmFrYWEvbGVRODVlYVc0ajdSczhoaGQ4am96MXpW?=
 =?utf-8?B?QzNnREJOemx5Ris2blVkb3AydGVqT1ZFRGR1eDFicHdmcTM4MU93U281emZC?=
 =?utf-8?B?OGJ3Q3JrQlpsWE5rMlphREx1Q0QraFphanExYTQyaEtTbEN1WXpIbnhva0ho?=
 =?utf-8?B?UjExaHpXa0NROTJYZnNzRDdxcXhSWkNscVh2SFlkZi8zSzdJNzg4Z08rMk9L?=
 =?utf-8?B?MzhSOFp0ODF0TlhwdEsyMXdSUkhLdVNqQXVyWGVDaDFXT1NpMVF2cHlkUitE?=
 =?utf-8?B?VWtLRGhwZHU2NW5wQW8zeHphYXhCejU5N0p2ZTVpWkFubTh3ZW1hS0ZtZFln?=
 =?utf-8?B?V3ZyTmY0cE5xZ05DZ0orMEJxaHd1KzhwRXdCSUowdUFmN2NoT1dGT1Q4ejBI?=
 =?utf-8?B?MFlVTUJneC9peEh2S01WNUcyZUltN1YySTdFSVFSWkNLeE01V252WFRCL3Nx?=
 =?utf-8?B?cDBlcmxvdUY2MGF1R21xWEJ6TXZIa2R2bENZRmVjV3hqVkt5TENyMjFISlFN?=
 =?utf-8?B?TFA3VE43Vmt1Q3B1N2ZmVW8zVDA2TTlJOWtYT2M0M2thcFNvd0hIcDJBdmtR?=
 =?utf-8?B?Skx4dkwwYWxDMDY5NzBmS011SXhFaUt4NGV0SFpCb0JWV3pYay91WCtZa3V3?=
 =?utf-8?B?b2xaOFJiM0p3UUxjMml2NFcySStSRmtuN3N5RVZnc25CZm8ybVJXUnRVQmll?=
 =?utf-8?B?b21PM2NuRGRPVWZuVTF5TE9XUXRhcnlyaldReUhPSXN6WVFQMzZlS1ZqNW9Z?=
 =?utf-8?B?ZE1Vb2ZMZnJqL0dIeWdEcjJJZkVXTnNJVzUzK0RBRXAvckhtY2xjM20wQk1K?=
 =?utf-8?B?YWROSGp4Rjhvd0hEclB0Vk5CemlYTXNibHFMU0xSVWV6OURmSkVpVEFxakVL?=
 =?utf-8?B?SFhtVEZHM1FYZ05oTW91QnJjUDVDWGVHd25qdDloTWM2NEdlMlRuMkk3dnI1?=
 =?utf-8?B?ZkNIZE1HQ2VKK2hycTl4TzV5QUIydFhFRlNFdjM4U0lLcXpnVm9TeUZjYkR2?=
 =?utf-8?B?MDJCbHhPczMxcDU1RXBobTVGZE9NNU9vamRVK094QVREdGZDZW9KQk1OUjNU?=
 =?utf-8?B?aFR0MkM1bFhmR2Z0SWQ0T3NQcFJUSHlyUzI4akZJblFocTNuL0wwbTVQZFFZ?=
 =?utf-8?B?N00vS3lIYkRnbHpQS0ozYkZvYkFMZEx6N0haSFMyMlJBVGxiNVVxY3hTWGlE?=
 =?utf-8?B?ckpZcklhVGlrbXVSam9IL21oeXB2RXNHUExnanNsYzF4NXhjVGN1ckFnZkRa?=
 =?utf-8?B?VzNDZ0QxQ2FkM3NzcjNPemp1d0NJRllBQ2xPaUc0TnRjQWF0YlJiYjh4WlFP?=
 =?utf-8?B?eU1aZXdBQmF4eVVpVnltcnRoY3lkUmlEbFd4VllldWkyZEdWRHJVVzBIUDRK?=
 =?utf-8?B?cnIxTnl4dXhJelRVLzlGcllwZVJkRUpFSHYvTlY1cGtxOU4rWlRkdz09?=
Content-ID: <646F2350F5F0FF4182886C3DCBE26182@namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EqcGvkYScuK+MqQLxOqbvUnodjip3DjGBA18H7rVxA58W1JtExDWO6S4USL6YeuXSwywihIeVEktmw4/VE1aBJLxzJODF8DSlqfYt+8Kdeb/6FskqKvRFvcvdQJkhTWDGDowzkEvHH2ft7oPN6uvxauKAC7dp064FF7ZTOBlMReFIEZjvkaSIckOVT9q9xphCSZS6cTBrmZt2+JYcieQ/gMbzRfh6BO14S6wE/iOZQkXslWQ8IMze/+Eesnnuk1t19NWn8znHGnRKQdrs6k80f8AFb623t3oBnJYLtdZ5FI30ozUbgsUggtClz/xpk0Kag8a6UOviVEm6qwIDn0Cdg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: eFYqrPAemhSGxxxrv36gG7s8G14ZsgsboCPwf90Fb42TLtXbqfcJTl7kFbQXpyJZ5+D5u4iZSlM5nUHJQt/eNphJJ+10oygpbee1m62WOIc83ir/77G6HaLPjIrnRcaFdtU4zND1RJR2cd1819Fbr2XX/zCn/eFXAGQLcBTDDDRuNyFMl7RtTogOzg1pU4c6xWM6mivlJYSUCAxWfgFrpJdJ6HXDc0GRvC0hgW4v3p0FHcC68XL2kTszYD3ZcnbngXf1WRWyVF7gS/nfaz4E+cIB0CJ6xrsZfWpnQR1UYGVgderLoPW/z2QBBfeuF9vOmdkI+e3vg95HXW6BOpaSSeK9FEI3MMo1bcOSYi+MUP7BbC3Ee1So9QzHdMO1ToeH4hGXXsoomQBDzGLGYiaPyZ58WsTni/dCJjNZQdYsIe0/NtwQh24C2JULZf+joIPn1QalQB5H8SOupPDOAHr2JO6taKbRhqIxIBgZlchJ+lUkvaSLEwFTsMfykapnhK+duM+3Ym+qd3mQ1Cma9kVjZ2idbEP2vGY+iTG/yq5ZS4RdQ/C2GJXUETdrt2D+IOCNVN3/gDBqcWwzkhYDQy8C4zkFOZfuWL+OygzweUH+iLFVX5EuJ37tcFS5n2EuLnocquM0QBO0fZaNOGKPH4jo2A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a92a7c4-4e3a-45a3-8198-08df52585538
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 22:45:44.9796
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kB/dppxoe240pZZJ+xudmquVk581hoboDIfcmRwJfoBLaB032YHjmsQ0WRg/lxFUxlPSnRszyIrae6BC7lwPvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6653
X-Authority-Analysis: v=2.4 cv=KaRHIgYD c=1 sm=1 tr=0 ts=6b1342aa cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=QX4gbG5DAAAA:8 a=jIQo8A4GAAAA:8 a=W79rZ8JsdvZQ-bIloNUA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5MCBTYWx0ZWRfX0jQqkNbSIsbk
 iDBP/9jCdFVH+4hdoSIplQSMjFa6sM5d/cHusBfzMopoPbjwixY69H8ImLorpkkNwqmCySUpyuh
 VJy/2mzFSbdPv7MPCtU0/6AcSaMPzcWK6MKtsQZ+hx0BAeEx2A3cA4c0WHikLl8v+LQkwaGsEwq
 D0gmRDWDtfFgcjYw2ziFKnR74iv1bkly/NEwIbJ9yUjiEj2rUgM2kgGIXlrgSDyNoLWNCbpe4LE
 eBEVZFvX2amImGXASKohWnLI0DMKrkU/9KP8U26hpS+avhBenFp3gcL98O9E7GM7A5Y1A29zJ8f
 XeP14x4WG8+NytUtp+Ez/xailHtDjBB+KbonejJm10GkLXUkKE7iGiOi9G1wz/rF6tj6YksoaPl
 cnmgTuGQ8zgnd+juqUicJ50xk/wgXMQVV7MPuWsYxVNGFafPnlVP2EkyIjG/j2dBG8iy1B5T5QM
 XolRIKGp2JrRYLb2b+g==
X-Proofpoint-ORIG-GUID: lQ8jM48sfSCZqALgxEh20U8ry2nU6wGG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5MCBTYWx0ZWRfXwMF/sEGfGM+S
 PbJFR23oFuuSDjPr1neDVTSeZbAsne72kAVBvSFasS99FJJD2QChRtqi+Wq1c7gRWCNFeuHKzZK
 WBZq/rYjGh1fCXrItnTsDpx9HS5hSqE=
X-Proofpoint-GUID: lQ8jM48sfSCZqALgxEh20U8ry2nU6wGG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 adultscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612040090
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_144619_437458_112DD180 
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

On Fri, Dec 04, 2026, Thinh Nguyen wrote:
> On Fri, Dec 04, 2026, Sebastian Reichel wrote:
> > Hello Greg,
> > 
> > On Thu, Dec 03, 2026 at 05:48:53PM +0100, Greg Kroah-Hartman wrote:
> > > On Sat, Nov 14, 2026 at 02:02:04AM +0100, Sebastian Reichel wrote:
> > > > Update dwc3_enable_susphy() to take dwc->lock while updating
> > > > GUSB3PIPECTL to protect the read-modify-write cycle from other users
> > > > accessing the same register, which is soon introduced.
> > > > 
> > > > Note: technically there is already dwc3_ss_phy_setup() as a second user,
> > > > but it runs and finishes before any call to dwc3_enable_susphy() should
> > > > happen.
> > > > 
> > > > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > > > ---
> > > >  drivers/usb/dwc3/core.c | 19 +++++++++++++++----
> > > >  drivers/usb/dwc3/glue.h |  2 +-
> > > >  2 files changed, 16 insertions(+), 5 deletions(-)
> > > > 
> > > > diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> > > > index daf5aec07fbf..0cb1b33a7c98 100644
> > > > --- a/drivers/usb/dwc3/core.c
> > > > +++ b/drivers/usb/dwc3/core.c
> > > > @@ -108,11 +108,13 @@ static int dwc3_get_dr_mode(struct dwc3 *dwc)
> > > >  	return 0;
> > > >  }
> > > >  
> > > > -void dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
> > > > +static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
> > > >  {
> > > >  	u32 reg;
> > > >  	int i;
> > > >  
> > > > +	lockdep_assert_held(&dwc->lock);
> > > 
> > > Can't you also use __must_hold()?
> > 
> > That sure works and looks quite sensible to me. As this is the only
> > feedback for the v19, would it be okay to send that as follow-up?
> 
> I don't think __must_hold() is needed here. dwc3 doesn't use it
> anywhere, and dwc3_set_prtcap() only needs the lock when ignore_susphy
> is false, so lockdep_assert_held() fits better.

On second thought, a lock that dwc3_set_prtcap() needs only for some
ignore_susphy values is a bad interface, and the GCTL read-modify-write
needs the lock anyway.

As a follow-up, please make it unconditional. Add
__must_hold(&dwc->lock) to dwc3_set_prtcap() and __dwc3_enable_susphy(),
and take the lock in the callers that pass ignore_susphy == true.

Document that dwc3_set_prtcap() must be called with the lock held.

> 
> Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> 

The ack on this patch stands.

Thanks,
Thinh
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
