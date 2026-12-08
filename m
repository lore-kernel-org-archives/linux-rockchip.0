Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D606606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 08:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3aSNEO3B;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=g64fgznr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xDb6/1jpE5+CjaOtMBafRAEOyNM0YbN3Tg2OCn06rSY=; b=3aSNEO3Bvnh8QBoiOpbQVyQAxS
	K6FFPukkxkbSs9gg0iqsHkqskUgwNjkFl3bk4CRwsVQ+oI0Dkufc/FEVxvCsaPShRjPbNO80wlg8m
	u0F9yDqd7ibfmkHPGesl6+hWWn8XLQSKi/zwlQKo7shrT+4gRWu3uvLi+YbC4rhBRNF4sDpQGP8C3
	mjb7/IEvKbzGg0svMvSnVg7mYUh8ynptkr3oKyLGmsrl8XXzG8KNs8VfOuGvDRKWo1iFBl9toN0at
	2h6jFWIyuFQBOVjKJ/ZOpc2D7/mMpteYjEgKWw59qxy4hX+YHuy8+2AVXkEpmHgoUD/Fj4gEvrEiW
	z4fTy5BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqJ7-00000008SD9-1RBo;
	Tue, 08 Dec 2026 08:12:17 +0000
Received: from mail-koreacentralazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c40f::1] helo=SLXP216CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqJ2-00000008SCi-1fSP;
	Tue, 08 Dec 2026 08:12:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KHPyqEN7GZeGBflNvxWqUrFRuE+sp24fykkijuFvC4oY0f3T0I7/aGWQFDqx8qUTP3JkzIo0kB46XVqbMSdvzxF2qFBUVZrCqexKV8IiUxDvHw+1l/Z43b8eXt27Oa53KbAj3muxz2tyzNX5PHovzPLC9f0ltimeWXP9KH2sFBrVNXoxUF80e4BRNC2wGCMVJGcQW9xk1R8T19bu0wCIICNd9G9PL3dKtZKblXvPLXciNzrQHXs4jqHRoVWl1IdVRdtAoNzeR6G1/5v70tJhwJiCrpa9+BaYAQMpuGudZEmxzxD8Efa9FXoJxX0T1FqzWYIrg/508mNG/E/4CmkJwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IrdH+Tax+bnXGEO63h5WnlVsZgW+fFZ2MuIYwVyDeIw=;
 b=JDi3jbr2r9LjiZ/ZjXq0yXX0XTNjoOZ4hgBBRWrfKgcAKG42ILq209h0QG69umzyMR934SHR+h43N47xIHRKKKfdlo5np5QUdj0p++yNstSWEMg17P7fv6H5nyHLNWpU9BVrH1z/qRjYv0J9DRcP6fCqvOf717taYIYyciQNddMGessX8T+fh0to5Wm4h0bbSx+ACX/siaju8vqeHlN5rOvMF36v3T13Ccj202wYw48AnVSpN+QKwY99NpZRilxbJhI/DwLHlN4rAhEuNzidp94m1Pjdrc2YADUNcf6N/scWldWjrgreZpAItlzyfgHf1DQxgMcoMtp5LRmMpATD6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IrdH+Tax+bnXGEO63h5WnlVsZgW+fFZ2MuIYwVyDeIw=;
 b=g64fgznrRYG0aoqHoz9P9NdNFPZnH7kAeLjhXTpoB5hbZThEabrrGNoBIu1AleZvM0BQV0jh4gAsQC30KtO5DEKYcKTWZ+xmjbb5a6tSOz6DjO7xtR4QSiCguIbSIl51uxbqkeq97NHk3Un7f+Nr+/Ifw794YGFvy3w+HwV+ljgiQE482ZAIEFuVxj3ZmkArcUG+mWyJDgKq57y/kdnkMQCb9cJWaI8Qz9bav5fK3KvT/gmM8MDHgGHJ+JbTGeSoaPfRjzHHNFoiJ6SaYGWcXWX0Rgr27KUhPhJX4hJLHjo1JCqU6AdV14yprKNCptbUZutXnR8FdoH9dF1DEdyriw==
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SL2P216MB2868.KORP216.PROD.OUTLOOK.COM (2603:1096:101:287::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:12:02 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:12:00 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"kernel@collabora.com" <kernel@collabora.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Christopher Healy
	<healych@amazon.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Nicolas
 Dufresne <nicolas.dufresne@collabora.com>, Benjamin Gaignard
	<benjamin.gaignard@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, Heiko Stuebner
	<heiko@sntech.de>
Subject: RE: [PATCH v5 2/6] docs: media: add documentation for V4L2 driver
 usage metrics
Thread-Topic: [PATCH v5 2/6] docs: media: add documentation for V4L2 driver
 usage metrics
Thread-Index: AQHdhmD6f5fO5jVMZ0CNGOxd1Ap13bdSs7Wg
Date: Tue, 8 Dec 2026 08:12:00 +0000
Message-ID: <SL2P216MB24416FE1D8812D989B5D7870FB562@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
 <20261207-v4l2-add-fdinfo-v5-2-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-2-635dab3d0e5b@collabora.com>
Accept-Language: en-US, ko-KR
Content-Language: ko-KR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SL2P216MB2441:EE_|SL2P216MB2868:EE_
x-ms-office365-filtering-correlation-id: 71b14569-5629-4fbc-c963-08df5502ef49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261021135927099003|4143699003;
x-microsoft-antispam-message-info: EdCsW4FtfM1/QZ6itRmfUcSIcQHgRZIWZyLZOt0SjucyKTCk2dCJtcE8KPe5G+OnnJ5pHL7S9FgvjwPa6nAe+2tmfNnTfK3miT4fZUn/35zi6k0bKA5tAGxrXvlUeW7Y8wuYJoaOQII2AQ8bmpLot759zZ+wZiCsR1We1p1fuaBWFHGxdj02UfubLEK/pGG4wNq/o2V61qZg5hpMzdvCRwJuJfw5A4mymTsuDVLbAuLJRKiBuC+FdzXK3N54UMUYzB4NVcLYBPMBgKCRrQpSynutYy0Uqzz0qCCgi+ev3ThFludGNMljQ6mL1amRs98+6VgddTF+2Z4U4iY1LsC3XZg+r2xXTWPa/UU8kv5XIlg9h9Wc2knSIEf++lQ275l2373J861qvNUFewdd36zhdDxunOsYHeYe36bv/9d/lQF2rg6GgQWhn3kYBT8BBOTnnLxCwO2APXa0VimvJ2wken21/RiSGMbkTTqQCR13hxSaTUebYMUlUoHxNZqyLH+oIE2UMZEH2DGF0Q2SxBxNPgDWzip5OGAsDAohubGe2veD0zzRlfzHejjKRWTzRNDhpxZ7Wr90eIPAXqkjrOAcZatvr1ASmKcHbip8pa3yVcGyM5qRd2elkvqCyZCpDitgV1m2r+jljNPuiDcj0pYU1nR3PlThNDDhOp/OsOYCyHrevcRc51OwMIqDuwH+NqPjxc2+dB531751bQz6UxB6yAAG6nc3PrKsXFKDcj4a5Bk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ko;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TFRYdWNBVlBFOXp3bkpMa3RFZUlvbjdNZnJqbmU4R0VxSDhxSjdtZ0NQOVBS?=
 =?utf-8?B?aERHdnlBQmM5OFRLaUpiY3l5YlpGdWlRTmtqSDBBQ2hGOStuSEtyY1ExelFH?=
 =?utf-8?B?L1lyZUN4QkFjaDA3eU9DdnJkWUhDTDRLRG45SU1KaWk0aW10bXMzUzhBcHRJ?=
 =?utf-8?B?TVFqTG9uTWZZQVNib0dxWFN0cU1OSnFtR3ZhUEFIdnZmTkova1ZmdDh4MmI1?=
 =?utf-8?B?SnNXcFJwMU4wbmZJci9oanNzSVdjeS91dk90SUlML2RHMEZ2a2JJbStJd09u?=
 =?utf-8?B?VFZZNTdPVk8yNWcwb2RBZDU3aStFdUJTby9RbTMxMU1neXBuOG5jL01Rc3A1?=
 =?utf-8?B?MGRaSzZtc2E4MUFPUkhGVVNCSTVWVmZoUXF0R256Y28wUlRvNmR1WWw5eGND?=
 =?utf-8?B?ZVpMM1g3RDBtK0x2OU9VSVNNR0RrQXhiS2t0aEl1QTk5OWlLQWNCKzU5dklQ?=
 =?utf-8?B?SENBQllhWkNSSnRzN2tDQXJidzYyRE5qTUFPblcvRXpodXFDWHFjMHlGajVX?=
 =?utf-8?B?cTgzbCtPeHlRR0RCTUx1MjJORHd6Mkl6MnZQWVl6OVVLU3YyZnYrbkxYT084?=
 =?utf-8?B?SERKVFBlMVpkWm0xWGxCMUNsTDBXMzNKaHV0TW03ak43aWdNeENuL0wycjFm?=
 =?utf-8?B?L3BwYlBDU200eHY0cys2bnJobldFa3lLVFE0dWsxNXF0L2tOUU5Jc2RvdHE4?=
 =?utf-8?B?LzlQOWtRWGdFODkxSExTMlVXMTB6Ry9CRzZKQ21VZ3QrUDRYQkJEOWRIdEVu?=
 =?utf-8?B?cHJUMFhqUlRFZDhXSWZKdGZjSi9hNDVtSGFMNXhnUVRSdFlPQnpSZDkrL2hS?=
 =?utf-8?B?T0lGeS9hRDJDc1VoUEh0ZmJpV2E3Q05MOFRJMnc0bUhxOGM4blNPQlVLczUz?=
 =?utf-8?B?RnJtZEN3WG03eXR5TWxJcjN4WHJoeXFEZ0dHV0FWL2J4dFRuUGhLeXdEU3U4?=
 =?utf-8?B?bFM1TXhSRU9vN04yVE9wekVlMU5tSXluVjlqRXhiK3A3Nk9zc2s2QmVyN1Ns?=
 =?utf-8?B?Rm50bW1DSnl2Z3NPRXdJTmRzN3F3L1JmODRNK2RjaWxKLzBjMU0wMStWWjdY?=
 =?utf-8?B?bkxyUjJubFpzWjBUbGg1WUhTVEhRRjh1bmIvbTFqcVRQdktLVlBTcm90Wis0?=
 =?utf-8?B?L2xKTklOSWFSdU54ZE1ISUVEU2xoOGNLS013S1dvN1cwSCtrek1lS0wwUnpj?=
 =?utf-8?B?WkRxSjRNWURWcGtsSGpLN1NjbmJDVk9wVW5wOE4vVE81ZURqTy9iVkdRNTdx?=
 =?utf-8?B?bUZiNFBSRHlOVDVMaTkydk9RR0ZIdEdEVmc5RzFvVkpXYUdxVm8ybDE1ajho?=
 =?utf-8?B?QVZzdVd5b1ZjdG5iY0FNLzFZSnBlMldBcCtIbUR5TzFEOUlpTzQ2dnhPL1RK?=
 =?utf-8?B?K1FibE1rdkZwNUhBc2hEOHE0UVVLMlZGQUd1YjFmQUNKaSs0WFFoaWFPNHdR?=
 =?utf-8?B?bVl3WVRNR0xma0hWdEJHTmQwRmRXeXlHNGpKcnRzVGd3WHdFbzc5cWl2Q05M?=
 =?utf-8?B?VGpLdVNmWjBiV2xzNlAvSm1SZHVCMjExMnV2ckFtTnZKSFpaR29DQVQ5N2lz?=
 =?utf-8?B?Mjd6WWFqTVVlWEtSYmtwUlRvWXhOOGlmNkJTZGZEQlRMVFV1QXZvZEpLbTls?=
 =?utf-8?B?YTJ6Y0U1ajRDek5OeSt1S2lvQWJTWUdiY1NSbDhjakd0eEs4aHp1T0FSTDN0?=
 =?utf-8?B?azhMYXZBdm1vOGtkSDFOc0EzbnhYbTdQRGJPTTNpZUllZXl3VUdlOThmUFh2?=
 =?utf-8?B?TlQ3czQxWGRPbHFQZ2NYYXFKOWppTXJXV2U5b3BMVDFQb2p1UUJZdGVEOEhC?=
 =?utf-8?B?VHdsUjZ3cXZLNXJnbFh3bDAxV2ErR1IrL2xXMFFDYVVUL2NSaVQwTmN6Z0lZ?=
 =?utf-8?B?YzNaQW9LWmlOeUU4bURxbXlMem1HVFFKaGdYM0QxNm1NazFsT0JBbE1kOW83?=
 =?utf-8?B?dUoveThQVmVUWjZUUE0vY25jdEZhRmpIeUpZR1lUS1dFM1B4YWpueXdmVXBT?=
 =?utf-8?B?Nkx2cU5MTkhaNXlvMXZ5dVBZbHNuZnpaaGEzUm9LOWRadFJvZEFvMjZDK21i?=
 =?utf-8?B?UHcrQlBpOFB3ckR1Uk1jTWYwNytNd1JMMTJzaCtjUGhnN09RcFBKNWp3STc1?=
 =?utf-8?B?bEczdGFGK3NZZW5NRk13MkFEdjZ1SDNTbi8zb0RKcFNEeUtLcXUzek5yMTFV?=
 =?utf-8?B?cHJBK2loc3FEM040UWtiMVhlTHpnT3p5b0hES3c1UGNycyt3akZEa1VWNC9p?=
 =?utf-8?B?RjlPYnFPc0lXT0lFN3JzQmRrM3RQbE1nY0tJWXY5TjBGZDNLSUFhWFhEWHJZ?=
 =?utf-8?B?ZklZTUJ2SkhLZkgva21ZampJRjlsR3JTc2hZNWlHMHJIZWpoTzNrUT09?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 71b14569-5629-4fbc-c963-08df5502ef49
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:12:00.2156
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GYHLh18ip2T6XgIyq04YKeb5dQR3TCjhT2Dc5xCo7Vc/HgYEboXoQqfd3LJpIkJpo8Fluq8vaRMk37xo8SCjFUyFysuwGs5ZZYAlDO9m19I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SL2P216MB2868
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_001212_751898_82AF32E3 
X-CRM114-Status: UNSURE (   6.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Detlev.

>-----Original Message-----
>From: Detlev Casanova <detlev.casanova@collabora.com>
>Sent: Tuesday, December 8, 2026 12:38 AM
>To: Mauro Carvalho Chehab <mchehab@kernel.org>; Nicolas Dufresne
><nicolas.dufresne@collabora.com>; Benjamin Gaignard
><benjamin.gaignard@collabora.com>; Philipp Zabel <p.zabel@pengutronix.de>;
>Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>; Heiko Stuebner
><heiko@sntech.de>
>Cc: linux-media@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
>rockchip@lists.infradead.org; kernel@collabora.com; Detlev Casanova
><detlev.casanova@collabora.com>; linux-arm-kernel@lists.infradead.org;
>Christopher Healy <healych@amazon.com>
>Subject: [PATCH v5 2/6] docs: media: add documentation for V4L2 driver
>usage metrics
>

...

>+File format specification
>+=========================
>+
>+- File shall contain one key value pair per one line of text.
>+- Colon character (``:``) must be used to delimit keys and values.
>+- All standardised keys shall be prefixed with ``v4l2-``.
>+- Driver-specific keys shall be prefixed with ``driver_name-``.
>+
>+All counter values reported through this interface are cumulative since
>the
>+file descriptor was created, and are strictly monotonically increasing.

It is not clear which keys "counter values" refers to. How about
adding this to each of the usage-time and usage-cycles descriptions
below instead ? Also, driver-specific keys may report counts that are
meaningful per stream sequence and are reset when a new sequence
starts.

Thanks,
Nas

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
