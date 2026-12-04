Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A59606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 19:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=guP2VoTw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=J+ravTnO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=fIVV+q12;
	dkim=neutral header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=PkIfrst9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mdjr7spbhsqwcEg3uUch8TEQGs5x6lz8M65fbWYPwMU=; b=guP2VoTwTRMk5dHLyXy3sSq51J
	df00mr2mNyQGckEmdbtTt0meuz1ZGP7FWvs1AXDxtt0GbzOJXmC/0qLrDyFYjkRjTug1nD0dHLauU
	OCpu9Kb1DPEEEX//sDTWpva8fDKQ6k5JYevrZRhxbmkpeWRPUwlZqYiHv50baFAgGfTO0Fv43bMxb
	et3d9wExDuX7KXjIFZVovlHfth1zNGfkAg/00cRzfnncaHQkVjvAa4vOe8cqfEy4w7yPbrDcwBlEr
	q4yJBgvkz6PN4UnmUCVITK9+5ty5PNz34SnufUkqxnboEhbb8DIclWoAgeOu2pfwUNdnmsYDVdLef
	yUUnBIvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYaR-00000001FBw-0RIq;
	Fri, 04 Dec 2026 19:04:51 +0000
Received: from mx0a-00230701.pphosted.com ([148.163.156.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYaJ-00000001FAz-3IY4;
	Fri, 04 Dec 2026 19:04:47 +0000
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9R6O3084357;
	Fri, 4 Dec 2026 11:04:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=M7URqz/e9mh/F5RF57R2JT4tcXImrUsUgyMdlkRL2zo=; b=
	J+ravTnOW7tRBd1DTM66YX4QsraSjZZw0BBEEPC6tfPKolfv3kpUb1678sne7KuU
	gKlkDEO4JSRM9xZ7fU1L+3xxh7UPNrVuJpgO4PhuHpcToAwlv9wsbyBhXgBND/LF
	1tWiqy1owjnbHYg4ox3oxqQgTXlPO2nGqklG2wZCv34Pvmnu36RftxWIOVo8K3+a
	oO9sEeJD5JXPJxgWuw1cUKOmsKnrnqm8huOmWs1SS7KtBS3alhiRez6JPJvuB09V
	DYb0sVmNQljLG7OQboukNZoXD3JrH5eX9W1ptthG0DB1QOJPH+oNsULOqLthLkYY
	gHYC04v+PCXP4jlJ3j2L6w==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9cqqde-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796411075; bh=M7URqz/e9mh/F5RF57R2JT4tcXImrUsUgyMdlkRL2zo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=fIVV+q12qZdgeo7swiddmXmaREHdRf21RptndUxFt9PCAOZgJ3VoYi66VayUmxpaM
	 5uMiBjl5pcnZlHmieWAOxD2K6LYPfdCvQLkJMGFb9d/NDFaV2bO+ckvYjtjoleRCml
	 DtZncLAWFYfwq/dWqufiEvQcXihKXINoMKmLkiBHqdmIabOj6bSs3iS627XLqmylTs
	 wC4lgcLx9GzAkJRlDfRj+H8J4SVxBTvjpP8443N2pP7yxMtaBs5xOQ6dzQ4ENi6ZEz
	 5P05rZaM0vNfU2ErC/OO4+DtZk4M6nGKbZXWe3/KE0E/zix45M9CVYczmIwCjPGRWM
	 vV4pY0DCDoE3w==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 086634019C;
	Fri,  4 Dec 2026 19:04:35 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 7744FA0068;
	Fri,  4 Dec 2026 19:04:33 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=PkIfrst9;
	dkim-atps=neutral
Received: from SJ0PR08CU001.outbound.protection.outlook.com (mail-sj0pr08cu00101.outbound.protection.outlook.com [40.93.1.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id BA6082205B5;
	Fri,  4 Dec 2026 19:04:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OMqMe5OlJTLXnX5u8Rs4i++08+HKsgcO3BKWqOdLSY1rEEXIxRUSLNOuUR515PXEGCY+QfrZOt2OHh4S/v41fQOkCBFOcOLGR7+aFMJsiI2ZkqhWO8Er1XCYoCc8mnhKWGq8m7eNObFlt2C5sbtWXyVp/TRcC6JZI8cUn+LDEoSztkcP1rkpRgsvh/XnZr35y7C2Q3nx07E7GR93R6NLKFDjBTO9FwjdpRGWU2zJDkphXKCrSRFLl47OOfcnmTb7n8udxMoiWI1pSofXGGjmowcWjQoK8ZSA9tAvQftqjpxwcDgo38NLCE9y83fK2Uy0r8zp6BIYcQ+bKhd3/MW9Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M7URqz/e9mh/F5RF57R2JT4tcXImrUsUgyMdlkRL2zo=;
 b=TykHvCc0+aThQ5E7ZPTOaxp+UTLXHHk5CSdSpEEitNf/ZlGaNXuRozLk3I9jw2t3+H+ogoK7T0ny6ABV7bo5xORBAGpprGZkvYZFVgtCsixCYAh2sgIFgfyiTdgboIw3yYiMiobpZcvujAmQ9GihtcqJfAxRjqZkph4/+gsjsRHKQd/jxLNDAMy0fcIho3+zfdLtP/up3FvGk2Ji9K98WISYfKZYUsqtPQT89vC0Wc3gvxRb7bsZa85Dn1q/tyxKYBFguF4hJNU6KU7yW9HbJNXHg3N382AX5tc8HEF5cw8gvUeC4Acc6LHvhlwEytHK0iNU6e7NUWgxGzAO2UOazw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M7URqz/e9mh/F5RF57R2JT4tcXImrUsUgyMdlkRL2zo=;
 b=PkIfrst95g/SutZBqDLRX3p1DI2Mg0nmokAqO65lcR0bfQtC8GaxXkawQttID8p5jY2+KdIMLAjdo9dizeoOKtIpb9s950VpDuIKXQW0D+w2hluBel8eUUNP7EF/829AmTwseCTp75RZXyWFi9fpYHqU4a8pbv98fEmkkX+2hss=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CH3PR12MB9344.namprd12.prod.outlook.com (2603:10b6:610:1c8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:04:24 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:04:24 +0000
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
Thread-Index: AQHdc9Pk32LkdelSTkinviTE+u26cbdLpLOAgAGVNwCAACK+gA==
Date: Fri, 4 Dec 2026 19:04:23 +0000
Message-ID: <axMMyT5G4TPrGvO5@vbox>
References: <20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com>
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-5-b79fb5f4b42a@collabora.com>
 <2026120340-designing-playroom-0d07@gregkh> <axLsanr0m83u7uEd@venus>
In-Reply-To: <axLsanr0m83u7uEd@venus>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CH3PR12MB9344:EE_
x-ms-office365-filtering-correlation-id: d5fc2134-2f8c-4083-7cf1-08df5239691e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|7416014|1800799024|38070700021|56012099006|11063799006|10067099003|261021123027099003|261102130727099003|261022075727099003|261021135927099003|261102123227099003|261026121527099003|261021121427099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info: DFUMhCAxKVUImL7Plk5XiAtEAPfl7t4531D2G9hSYVFZZL7NT+j/75xs7zjJkWLAIT5KNh74LfxDrcEKVmjk8u84Dg+6ypBhMN6Q3MOHf8hMTviy3/XvsN/Af/qBAToK5rGLcZw9GUz3sk0eDRB0ENCgV6P90ai7q9tJGNXVc9DFd7PBxE4yZlTUwBu9BstUOQhynYzqJCGY7Nz+JGn4bkdrGuNuPgxvqhsFKbFMvRIyxOyte0TJyDnp6i8h+c1TsZR5jtcLGPLFNwZw7WzakGA8wMiV/KNjBKPEhVdIPgPUGy6vdqm+dzZ7G3NOxnwiEYG78JwOPhV68HWRgiNwQAB2SNN9VBDMGoz7+RZgrEVN25sXTgpsejJbWK+IT0rWeBAm23rgnuNXo2w7F1i17LeV/L/eLumgBdvn3VwmVrBVaZ2SDDIOSXdvdXCHvb9Q937Ohz4Cq9NGi//NAQ2yhyrKMYexfpy0xLQ9YefEw2cx+/778X/MjM0ves+XIXxYM83HM8sBWZ/i48JfCmGRv0FvHgdSMijzB8MMyatCmF9+IcA06tBo+pJBVWd24tiLhRFfhNxETd//d1EdKcZBc49wvnA8ugykJJfcme3vjOjK60NmHiqEy2WuNyGZJwiTXBYCtK7ahjyUonUwgPA+GRuhivz5gszeaA3n8i259UUTGDAe5O0kSpbkakz/08BYnWwbm4FVahFlSD0xaZOG5o19BP4DGOKYu1fvtP5kpmE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(7416014)(1800799024)(38070700021)(56012099006)(11063799006)(10067099003)(261021123027099003)(261102130727099003)(261022075727099003)(261021135927099003)(261102123227099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L0lMa1RJakZJdCtmdmJYRms4bXFXRHRtbXpqYWJjS3JpbWFoYllBKzRGVFUx?=
 =?utf-8?B?bjFPaHUxallEVGVtZ1BuaHNTR1QyYjFzUHlLRGFJbEdhOUprdm9SUkowOUEx?=
 =?utf-8?B?aHpqS0ZzWDJlNFU3emFpeEFXcnpYWmZ5MnVtZklUNHlkUmcyTVpDejN2WW1I?=
 =?utf-8?B?WFlEYktneDVPTmRyMlJkSlg0UUttVXFXK3pST0dzanlRNTlQWlhLenZCcXZ0?=
 =?utf-8?B?cVZ1YkpNeTBmcmNJM0ZocUZTVVhyZlNVaGRLTG04ZzF2cTRWQ2NhL29seVc3?=
 =?utf-8?B?RmVRY3dqZko2VndXQXRXNHNJU24ydnp6TmVzeFBMZHVDaVd4TXNJK3dSd2xu?=
 =?utf-8?B?ZThiN3VRakwwU2pHYXdBb0QwTEpHZm1mUHJnUy9qRnRPa3VKZjdoWEFvUVV1?=
 =?utf-8?B?d056N0FIS1pvUnYwSVNveU9SaXdMNnN0T1h0YXoxTjJuYStOMG5idkZ1bGQy?=
 =?utf-8?B?MUNoWWZYV2twR2RJc1RuYmIyNWJQQ01ldTJ5bDVST2wzVlZwYkwrWnBLdXpr?=
 =?utf-8?B?djdGVE8zMVk4c2hwamovcm92SWxHQXhEd09ILzliY1FmZkFTR1MvT2Ivc1Vl?=
 =?utf-8?B?N3hKcFZBaGZUNDg0aEJHREtiL0hxYUlsVDVuM0h4MzZKaGkwaE5sTkJWejF4?=
 =?utf-8?B?SWJXTmx5M2J0R1JsalBKMHdCTTk2V2RIVDg5SGRLNmlOOE8rRzdRZkZHSnpX?=
 =?utf-8?B?RE5Pd3RPSG1mbitubGorZzJZZU1PTmh1WVRpOUxQdDRjdmptTEJhdXpDQWp4?=
 =?utf-8?B?YlM0TzhJZ0tzUnF1R3M3WVFrSXF5bGdzTVdPL29mb3FBM1BhaEZxVEwvL0Yv?=
 =?utf-8?B?azNqMGs4bXpld0lXS0c5a01WZnFQZ1hCUjA5aklTbE5Ka1g2WVFxeVJCSm1P?=
 =?utf-8?B?MVNqUW1zV1dqSGVqSWJuMDJQVGRYeVEvTnVpTGxzNTE4dWx6OG91R295a1oz?=
 =?utf-8?B?UUwvRnF3YVZKYlU0ZldwaGJOcnl2Zmtkclc0cVZ1bzgzeG5YRlJvby9EQ3Ns?=
 =?utf-8?B?V3l0alVoQi8wTVhVVnRwb0lKTmJzMm9WQkZtNWxUdHh4SGxiTjFxdnhGVzRk?=
 =?utf-8?B?ODlPbVNFTmpDaHNjV24xNTBQWUp1dWx3Wk13dXNUN0dMZnUrbmprb2NhbEJ6?=
 =?utf-8?B?UzlVa2JIZ0dSVFJjcFhnRHJVYitXamlHYnJqQk5HZlJJVnpUUURRUUtJV3J4?=
 =?utf-8?B?ajFjOWJHTWl1NXdmU21aa2tqWnllc01xRkorNjZYNHhVa3l5ZnJiQ1dlUGQw?=
 =?utf-8?B?bTNvZzVpVURCZzQvczdsL0tTdjlqUnA1SW11aFpJU0doQ1NSd29zSWJ6WGZD?=
 =?utf-8?B?dFdEKzRUVCtXN1BCZFZqNnRZZHUxdEJ5Qk90b1RMREdmVWhUSEJOVy9BUHp3?=
 =?utf-8?B?YjdxQVlTOFZPdmlZYVpSMC9ma2ZxKzcrS3Eya0tSeWlGeTF0cXNUbkdTSmZK?=
 =?utf-8?B?Vjh2N1JNQlhOVjZmSlkrZGZRdUZOaHgvY0xNK0liRDNqLzM0UGhjRnZsZzU3?=
 =?utf-8?B?UW5tanVPL2pxQXhMaGtmVENBekZIZ3ZwVk1IU3ZWZlJHblFCOGlnS3poc2pI?=
 =?utf-8?B?RHZ3OTdkOVBuRWZSVjZlaldTRXpFRGw4di9KYW5UcUdrS2JlNHpTaVpIL2lk?=
 =?utf-8?B?b0ROcWJhU2JGVXNtNmwvN0ltTHRkc0FOaXR5bGx1bldiMEdmK2pzdnZkT3N4?=
 =?utf-8?B?VEhnUnBWQ255TGZOc0RiMTMzY2tNMkJ5YklManJWMmh0ZCtHd3Vud3RvSWsx?=
 =?utf-8?B?OFFSL3E1MWVHMEE2UVVYZ0xYT0ZFMTBRd0ZPRFUxVzk3OHcvcjFYalZiNlYy?=
 =?utf-8?B?MkRRRS9FdEFJNnBDMnJzN08vZlJ0NkZ0cVA4cS9SZTFPN3pUdFhncHBXVHln?=
 =?utf-8?B?eEhKQ2c4WHZJNUk1ejFZMU9LZ3A2WGVMUDc2bGZvdjJMRHNQOGMvblAzSVRG?=
 =?utf-8?B?Q3VFMEQvSHU1MENNRGN4UEFRaVNWK1YrVlBOTmczYVhCN0tnS2IyYWlVWWF6?=
 =?utf-8?B?RTFPaUNUa2YyQVIxZTFzenY4bnFGZmJWM0VuV3NxZnp4WnVtVEV0aHJEMHh2?=
 =?utf-8?B?QzhGd2t4R3BzVXB6Y1NpOUwxK1FKSFVGU2wrWDBUT0RaOUhmbnM5Y240MGVW?=
 =?utf-8?B?dDQvRXROa0NHaFBrek4yeFZyODdTMFlpbDloT2oxYlFwR0x0QWJJKzkyTjgv?=
 =?utf-8?B?UURtcElxV3hKdnlQWGtrLy83S3lHTGZ1UnRCMmpvNG9JOGJXdzVXUnZaNExU?=
 =?utf-8?B?YjRzS3FnY3Z5S0VybWlHWHA3anhoelQ5TUcxdWdvWTBKRWduNWZEdUE3dmRJ?=
 =?utf-8?B?NE11RHlTU1J6cEI4T2NkZ242Sm5zUDVrL0F4ODcyMzVRYlZ1eU8wQT09?=
Content-ID: <A04276ED89857242B10C73D174DD4218@namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jrXR+O5HvIlKULCy5pwf/moCvEKJVJPViFQ6WQG6pfOfCVqsOrpY15hw0nrWFf4ia7jK+pGsEuC8Np/7HkT/oSBPniW1gFfClZGsZQ+lVng7crR2N/i/Msw2DU7xM4Y6DBpFLrtfoeg8/nYc2yVWn66r8ApXsVwIWAPlsST4GrPx/Xc0IG/5gGAPS85iOpDm/Q4t+iwHQhaKzVGInUsxwPuVSsv+Sf4gHrsgjdS7e6J/knlNFceB3UwBhu8dzZ2zunVsVG9OgSiqIutF+GxR8VpGDl8s6s6aTLJFP+y+355D5fhRqj9BQWWm5B1wOIqlNzGEA7mYDmPygcyxrMemaA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: pgpdsgOia/9Yrv11O1I2NSVBJFAfK+rXtyKTes1KevQr7ljj0fQa4YJu6m3bttifoDlG+6avObZn47tW5T/WI3pG0ngA0T0zIatigB4wFVtJmqlDLj+LEd5pQyMpavAto2O7pupktr1eXwKkirfnn/O9+KxerCxEo8Jq0+adji2Kv9ykB7/boo5KejdXXA2wax3pfqFaIECuakMX3pT1eriImNUOA30WX5KahLobjhKc6Q+8i0LwlpqOyCkchku2mzoObZjP1DOzenl4HbV+wkPiODjP2M0VQDw7ImNDEsAsJf1KM47lBZyADWieFXhe358H1RsI31JY6ItSKjMbvuhMYBoNsAyUnRvgeMKQM1TvRRNGg864ShSbvTC11xPj4WSu6alrHPYieCqXkAoPuf529z0F0cf1LZOu1pTMxL9tTdHZnM2/3Zb/Flytzj4C4Ud2fSmEacjp7QbPrWVkWRMvr5IIzBVf+dLwodyyfNKyqswRmwWqNBkEKh2JWBY0ZY+TiGgkgrHE7EKWUXtdspOSXhfW2CJAQZXbOrrLOHjnpYjvnBX2mZE6vcUnluib27E6UBCN/YhBII/4P6RxaP2++qCHitHVgW0dzk3rwgcR1f9dIfRdyo2+PIt5Zc7biQc+vb1tgdKNjxmHnvxuHw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5fc2134-2f8c-4083-7cf1-08df5239691e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:04:23.9073
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G/q/INpWRvCBTHJN0w9ew6wZyvKi1BCaGuZBTp9zeeEil/ZEJYb9AIlAsBFZZnC1KA2PdFfCUV464Fl0Kc/A6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9344
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX9YA6GgaDfVhB
 IpNZr3u3kZowIFWrAhFUzYYyWqP4XGpYjxWqcoTP1G+YJP+50S42ZNDbCB5xE0+r8xjt1oT1myu
 ZoLC6C0W72Wtdp1wWp7Z42I0l7GP01g=
X-Proofpoint-ORIG-GUID: dpCIPO62d5zOskaQVRqjON0nUGK3mEIO
X-Authority-Analysis: v=2.4 cv=Ss8Fe/O0 c=1 sm=1 tr=0 ts=6b130ec3 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=QX4gbG5DAAAA:8 a=jIQo8A4GAAAA:8 a=t23VP6WfUQTYk2W2sQMA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: dpCIPO62d5zOskaQVRqjON0nUGK3mEIO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX8CcGBp9DWLHC
 1ziXz29gtjJMRbYc0VyId3oqax3ANigVKrfd3An69qtfdtR2OKa4ZUAdsm0UK3PDz9bUBvTlViU
 MBFXViAbQ1jxN038DNRGuQ0D2IQ6sXafv8CvK6pnHsVEYyFszbNYRCRM9AH4Z+Y6iW+Pi5jTveL
 28/+hvWI9dXOVxY/KgUgD8H74SNJg25pTQaVP8evfc8ZiszSGkVbo3IzUstx8tyZeeYT6XLTmhw
 fHxHJagpjMM6Qs4bp6GLtb0dpkpnwrCvCzhHwjv56m+ffKM67m8prloX9qgmqqDeKZ2/MaFeV4q
 tAknrUFVd1BKz1gpJ+z9ABRsaaXgnJVzp4HP1zhO1jGJQAKkHU1COu2zhstThE4g/HTD2Y53V/i
 o0DCwCLuYiILXho4mJaQi1QQfQR5uYXnU6/QGTYE4s953ZPAmvr+0gKAm7e2kiLLjfEsLsrTp4+
 0CB5rXLz+Q3VTZAz73A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 spamscore=0 bulkscore=0
 phishscore=0 adultscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040076
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_110443_989546_72197876 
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

On Fri, Dec 04, 2026, Sebastian Reichel wrote:
> Hello Greg,
> 
> On Thu, Dec 03, 2026 at 05:48:53PM +0100, Greg Kroah-Hartman wrote:
> > On Sat, Nov 14, 2026 at 02:02:04AM +0100, Sebastian Reichel wrote:
> > > Update dwc3_enable_susphy() to take dwc->lock while updating
> > > GUSB3PIPECTL to protect the read-modify-write cycle from other users
> > > accessing the same register, which is soon introduced.
> > > 
> > > Note: technically there is already dwc3_ss_phy_setup() as a second user,
> > > but it runs and finishes before any call to dwc3_enable_susphy() should
> > > happen.
> > > 
> > > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > > ---
> > >  drivers/usb/dwc3/core.c | 19 +++++++++++++++----
> > >  drivers/usb/dwc3/glue.h |  2 +-
> > >  2 files changed, 16 insertions(+), 5 deletions(-)
> > > 
> > > diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> > > index daf5aec07fbf..0cb1b33a7c98 100644
> > > --- a/drivers/usb/dwc3/core.c
> > > +++ b/drivers/usb/dwc3/core.c
> > > @@ -108,11 +108,13 @@ static int dwc3_get_dr_mode(struct dwc3 *dwc)
> > >  	return 0;
> > >  }
> > >  
> > > -void dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
> > > +static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
> > >  {
> > >  	u32 reg;
> > >  	int i;
> > >  
> > > +	lockdep_assert_held(&dwc->lock);
> > 
> > Can't you also use __must_hold()?
> 
> That sure works and looks quite sensible to me. As this is the only
> feedback for the v19, would it be okay to send that as follow-up?

I don't think __must_hold() is needed here. dwc3 doesn't use it
anywhere, and dwc3_set_prtcap() only needs the lock when ignore_susphy
is false, so lockdep_assert_held() fits better.

What's missing is a doc update for dwc3_set_prtcap(). It's exported to
glue drivers and now requires dwc->lock when ignore_susphy is false.
That can be a follow-up.

Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

Thanks,
Thinh
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
