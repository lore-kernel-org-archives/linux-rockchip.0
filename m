Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAC2606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 12:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QH1hIBUs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TvlTdsax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:CC:To:Subject:Date:Message-ID:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=RE9wqlJlQsCKntdM6YeabTa6PTuVuPlBR1zTKHFjPCI=; b=QH1hIBUs1qVqB3Y1vkveB+2qfM
	NXXPieqGWgEjF7CoWimrTet90wUro1mUvs9TUjBN/mMhBB+14q5EsCVv/uwjqiOi+5GVStk09ra4m
	4Caa8G6PxQERQWOaqM4mEGtgBhFxJNXLx241ojzOoO5xcOioXEtcAf5LJqKEc5aaVlnCjOVlZ42tv
	XO/wF25CNj7xA9XUd6MyuUFvIapiZ+hukFdF0HkEle05ayX8nwFW3oyu6XJFQU8d1T5FSGOrwKKt6
	kiaRFLc+4wBI0IlfKFtt6hL8m90s4FWQ+Le8Vnxf23T+cX8tEBDAIALWwuwsIR0O5UpHZUEC/+pD3
	xA7blAmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNQK-00000007rDi-117e;
	Tue, 01 Dec 2026 12:57:32 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNQF-00000007rCi-0a2w
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 12:57:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796129847; x=1827665847;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+GKINxyjaqiuKik6uBbJyjZScS93C9UU7q1KUbpHcdQ=;
  b=TvlTdsaxcrvtgOx3+fgdJxgR1iQQTNcKdpkR+p7ejdNl1qLBtY7K/8kR
   QkKbm/K0x2eKXDJ1n9jYIgWdlX1cwVbOEje7zVY2mykr3oYI5U6Tye9w5
   ICT6E86TB5l70n/xP+nW95yqeBsoLBxBrv4zb5Gm/SBccDsFB6OnGysoQ
   P4DVzF+dGi0d60V/JNFQwBdROBhhJ5uka2y6RZdBIQ9qpd9dcG2XpISy7
   ZDM8hKpBaOCWEcvhGeyNiLgx+7ZBBgvxTyhbx2mDGYrA7M2w4atLsv4Ae
   2CHAjBxmoYr5bWf/G8J7YvX9+11cAU1+wsG+wAHkM9PmTKwSsLxexCGjK
   A==;
X-CSE-ConnectionGUID: NHr1+uqLQRaaSCaNk183Kw==
X-CSE-MsgGUID: 8IWkc5r+Sj6jJ8vSbUGstg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5007761"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5007761"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:57:25 -0800
X-CSE-ConnectionGUID: 3GQLmt2hST6bbYxoy/tUOQ==
X-CSE-MsgGUID: SxfR12ytS4CSPgU6SvS1sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13078895"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:57:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:57:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 04:57:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.4) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:57:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tGo5A04cJ/+OLGYzX2DnGIgAyx/QAzuLhi15edS41BnYsFcWeP0rDu9r0XYslUMamKzeTzL++nq7TKJEeotAPEMDeU1UPtzh3KCYnfzoPw8vJ5KV3gfPFNlWy8Rg8GouEub759YRR3jb88jer9VzifIjmxTd+Vgj3RbmocMqJ79BzZxogCeqoNBzvWkOQTOi3LeTCVrNsvG1hC0bUNmLltGF+3hB0/4k0NfMOqyBHMoclsMwcmOZ3zlU4GXyaa3wCd/bcM3bfuquxjb512M+LPKxFAVdiiyf66MUPk7G0YE2S2MmH616kzrZA7IPwrTybIBvruA65jNX3EldGELgVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+GKINxyjaqiuKik6uBbJyjZScS93C9UU7q1KUbpHcdQ=;
 b=g6SI7d2ZWwjqjFKB2Ee0N/HddW6xuxBNNKdtg6vvWXUPiINRD3KE2guq7d7b02QuLXMo72+pUEPgNHwjasdpOchiGLd/7/OGv9BaewyXG8EMj1BoACaUNv3AqBfFQwPWgOudMMBjjdkZGBnlsnyal5KOa3wIfYCTZAwtPL2cClFxHKdo+0iTw64K5yWS3CyrEkQXo3q5OA7L4bCyMe2BvZkn1+RJr50kTbDHEF4nIpTsHtBZwnOK2LoRBS5pAtKwHCu6LX76Knj4I+9d6rGytlvhE+PKs3VGIsOgBigdzcDdVVIVeBVKkUzmF0Xivv4dsTFcHmsTe8CyMbbHjTxO3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA1PR11MB6686.namprd11.prod.outlook.com (2603:10b6:806:259::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:57:20 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 12:57:18 +0000
Message-ID: <10875053-ab8a-4fbd-aa31-1b2c3d59e5f1@intel.com>
Date: Tue, 1 Dec 2026 14:57:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-of-dwcmshc: Prevent illegal clock reduction in
 HS200/HS400 mode
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>, Shawn Lin
	<shawn.lin@rock-chips.com>, Ulf Hansson <ulf.hansson@linaro.org>
CC: <linux-rockchip@lists.infradead.org>, <linux-mmc@vger.kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>, Yifeng Zhao
	<yifeng.zhao@rock-chips.com>
References: <1766387485-205480-1-git-send-email-shawn.lin@rock-chips.com>
 <717bb590-4069-4564-ab9f-03afd42da5d6@cherry.de>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <717bb590-4069-4564-ab9f-03afd42da5d6@cherry.de>
X-ClientProxiedBy: DUZPR01CA0191.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::20) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA1PR11MB6686:EE_
X-MS-Office365-Filtering-Correlation-Id: d4c7d03b-23e0-4e48-3fd0-08df4faaa19d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10067099003|5023799004|11063799006|56012099006|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: bjS2uzTDzBPZlijlTfDyoUl9/TN8XMz0ASLAv/vYdCCWRQBsssLN5iOMpV+c1wSMb8z1VQSQWkzvU2uSbzz6QNypRLMxZovKk1XfkvdNSrQ/eVyFpcCFxba/b8SLsGLXA+c+uF0tcmVC5rmWmKLx12/Clo4wMhY2rwp4J8KYDtfvADKtmz/WQnDCop+ljUVrXxKDNc0/OoknSbeYCZB1l9FpZ5m8egWILjiiCesuCgzgiYjnY9ueaSF97xfFPslbLhfAcktam5x9MgJ7DGBCMsnek4K8O9wEGR+Tyms3QaaZSL9OvDoc07jsYbJYr5UK9NUBYHayJL2KAOh4D+CJ/erYOx6sDj74Qn+DfNQxUs4/oowlwL6HG+ebraikqa8wUuTVVQ9Z/VcOp1An8PRMFUGtrV28lW3Uwn9LIdKhY4QsrYEiRqIG91Pf6YvTtZR7YL5qvk0fi+VMThv48r+L/ik7sQVpW7+kSoJesg0ayECk2VfPLcjgF3T7jEG2W8P7fRfXR4wZNrCVQdiFjGDZrjPmKj7Zgw9bE3ZcAboThS8SOURPFvbVZzOVdzXexP21E0ci9DMp2l6QmcE3/qbtemGkTDuvFhnA0Clll+uUfoh59uRQHitz3SexsVG46Bzb7F7pANW/xDWfyoNhZyLL9tjq0tJmiFHhUjA0Hw2MzwE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(5023799004)(11063799006)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGE1TWg0SjNmVWxjWCt1dkpvbzE2YTRpQXV6Yzk3bnR2L0FIOW8vMHo5MWNw?=
 =?utf-8?B?RVg1b1BsS3FGdmFDSkNRMnViTExNbWtJM05GYVBUdklvZVZ4cjZIUVFqemli?=
 =?utf-8?B?Z2s1cjlqUld5OThUQUtMa2YrUFFqejRQSDgzMGZhQTJ6UURONkp3ODE0S1ZF?=
 =?utf-8?B?RGVpVmYyc0tUSTlNV1lrNjRXeS9UQ24rS1pIcm5veC90bVZVV0pWVVpJZ2Vt?=
 =?utf-8?B?QlBPbmdSQWExRUpDZlU0REJaaW80eGJuTHVtVTJBcmVvVi83blk3dWUrVFdn?=
 =?utf-8?B?K3JxTHNwNFFBdW44Rnh1VldDaEZVUkNveEcrYjV4RDg0RDVyeTBCSGdjRnor?=
 =?utf-8?B?RTRuQ2RzSkx2TUhzeUtOTVZkbGhpZ3d2aG1MMEM3MGtyQU9rY3hHbHdxVCth?=
 =?utf-8?B?eVRacHlMZk9kbEhmc09NbTBHUmxkOTQvNEpmdmxMa0pqQjNVb1ArTHBOSkZy?=
 =?utf-8?B?R2YzSzdWTzNQN3N5VEgwdGFuTnNNQ2dTR0g3bElBSXFqQTVXRm5oVDNlUE5K?=
 =?utf-8?B?dStadGg3ajRpbWMrOFZ0bDBsajREOFNsaHpyTjg1VlJ1SzVLQTZJbURsaGtE?=
 =?utf-8?B?REVVMU1ROXp3SGh6M2FtVzM4Z1FyalFRM2JqWE5meGl3bjBGa01lMERvcndI?=
 =?utf-8?B?ekh3OEVaOVlZTHRFSkJsODU4NGlPSUtpZjJpZFhVejJhcFArMml3VUxJWlpS?=
 =?utf-8?B?RENYSWsxNkRmcFRtaVhlK1VPWTJMS25QUEt5TlFJZ1cyM1ZLS1lTalJLcHZV?=
 =?utf-8?B?TnRaeEdXRVh3NER0RThKcUJXamRzUFIzV2xEKzQ2ZDFrK2dKLzZrMFNZTW4z?=
 =?utf-8?B?OWt4VnNvWjYzUEtueDljNW0yK1pVTkt6UWdTSkNJY1c4ZUdMakZHZU1LOEhT?=
 =?utf-8?B?RzZBV21IczZ2d3hiVGlpR2ZhMFZNeWErSFE3Vkl4R3Q3WXhGQlUzaVJmcDkw?=
 =?utf-8?B?NGRPcmlPalpWU2RDUnNWd0xVN3NZV1JwUnJIVENOVjBVVVlNaENMQ0w0UDRL?=
 =?utf-8?B?aWtNNzlVdDdhT3hQUDRHbk9qdnlZMWJIU1ZuZnhxTkNybDFuOGtBQWt1eWV1?=
 =?utf-8?B?b2d0SjJlL2xxVkFGbmp3M2xRd0NidE5NU0VzY1BoVTcxN2trQkE5cmlTK09M?=
 =?utf-8?B?Q09CNkZuL2h2WjJObzI1VE9iMU5EYk96UDlwWU9yOU5wWVVZZGhmUTQ1Ryts?=
 =?utf-8?B?UDNLTUFyZXVBQkkvZVlDbDJNb0xiZEp2NTlzUTloTTRLdGw1bHlRSWQrdkJr?=
 =?utf-8?B?Yy9sT095S3htdkxzbjh5cG93OXh5RzhOeEFuUmNrRFFWQitDWXdWWnU5QzhP?=
 =?utf-8?B?VVE1K3pDdGJpdHpwWHFwUkI0Ri9Id1h1ZEcwMXVyOGNzbnJON0JCbHh1L25n?=
 =?utf-8?B?YlErY0FjRUxtWVExZisrRzdJbXJYS3hZVm9RWWFjdStxRXBhQ2tFRFNhZ3Zo?=
 =?utf-8?B?b3d5RUhPUzIyUjErSU5KUUduL2NibXFvOXlpWm9KZWl4LzEzdDJibVZmQlFm?=
 =?utf-8?B?RVZHMkdmdkg5VUwwWWpHZUNSUEszS3BWMEl3OTJYbVlZMzdLY0FxS2J5d2FN?=
 =?utf-8?B?bEhUZFRpajVLTG9OOEIvUktMYS8zNjRIRG9LcGZ2TTZoUm1JOVlVTjRJZTU4?=
 =?utf-8?B?aU82VkJkWEtoVWVGVVRSN1lqNUtISG5ERHZPeGZBeTB2c1BaSmNpMllSemk1?=
 =?utf-8?B?K25BeDhiUVg5d2FwSXlZd0t2Q1ZsKzRRT3Z4VGkxVHZNMVVwUk1vdFA4Szc1?=
 =?utf-8?B?OHRmT2tJcVlZMEFXYXpWdHhjNUxaTHk4QUs0QnlwZ1dlc2lVbjNkTGt0NzlR?=
 =?utf-8?B?VEhiWGFPM0ZscHZxbEVtYkcxdFV5dm1hTGFOeTdWZ3dYeUQ0QUVsYlZwVG92?=
 =?utf-8?B?SW8wWXR5ZUl1ejRrM1ErdHZGZmZJNU55MWVPeXdBaWVzNjB0bUJZYUYyaXdv?=
 =?utf-8?B?VHAvZ0U3ZDN1cVdiaUswdGVxNllyWEp1QmlkZzBsS2RWcWpaZDFPRmViaGd4?=
 =?utf-8?B?Qkxhci9xR1VqWDBZakR4OFQ0eTdqTGs2V0k1MWpUNkFjRk9UNlp3MUZ3ZkxS?=
 =?utf-8?B?QUZ2T2djZ3IzTG90R0dHVXdYNWRyZHJVQTZ2aEJ3dVZzWXFJS0dxL3lXRWN0?=
 =?utf-8?B?WkFoMVhWTS9Sa0szdnd2alcvZE5rMnkyYjdSUlBmZ2xKR0pyWWoyVEZHQ1Vp?=
 =?utf-8?B?SVkyWTA4R1hsLzdkRDZ5NWlYNGc0ZGNVa2s0ZjQvWlVSeXRJWXVNM2VMbVlX?=
 =?utf-8?B?TmY0ZmZkVktBY3pTdDdnNGZtQjJHZ0R1ckRVaVRMVElBWTNpLy9lSWZFUUpX?=
 =?utf-8?B?REdnbndHeWthUVpJN1Rua1RFbktURUxsVG9nSUxNeFp0ZlZ6SmlkNlRkMDZN?=
 =?utf-8?Q?6WQRRrPnVpmdp2wc=3D?=
X-Exchange-RoutingPolicyChecked: PBfAvgI6rxwufXSAgkRETvuxtX/pdX1K1l69emEkP8dj5EJL3rAD5al2FVdA/h9zTCHZygv1ZTd7XVyebEY7RUCoP46p48OkUwqVcquxGqNCKlCqsGJhMhaCnv916WAgm8vaiaQA1DnwdSrnuLBz/yxHuJt+mFmJ8rEv4f1a8TG8Tc7jnOoO7a7YovVb24DamtUSYIPVsZtAdzUh+Afd5tTO4WfuUX2gk4GoJHBV5jGFkjDRmUcIgvjz3zaosDKC3BBJxYg3w8elKiLng23/7ob6AaZoVfOLvmrDoQiyHnee/NHWtD+gB9W5DSUsoXET/f9X5zaMKuuMTawxOD23pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d4c7d03b-23e0-4e48-3fd0-08df4faaa19d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:57:18.7103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlc0EFzpRgpwJG5BNhs6Aq1g3k+6ZqVzxGueKj7kU7Z52Sg18pSp/aWIjZtDWk6D1ZoNBIvoOY8CjGi9bPLC1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6686
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_045727_218220_D2C36B23 
X-CRM114-Status: GOOD (  12.93  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTgvMTEvMjAyNiAxODoyOCwgSmFrb2IgVW50ZXJ3dXJ6YWNoZXIgd3JvdGU6Cj4gT24gMTIv
MjIvMjUgMDg6MTEsIFNoYXduIExpbiB3cm90ZToKPj4gV2hlbiBvcGVyYXRpbmcgaW4gSFMyMDAg
b3IgSFM0MDAgdGltaW5nIG1vZGVzLCByZWR1Y2luZyB0aGUgY2xvY2sgZnJlcXVlbmN5Cj4+IGJl
bG93IDUyTUh6IHdpbGwgbGVhZCB0byBsaW5rIGJyb2tlbiBhcyB0aGUgUm9ja2NoaXAgRFdDIE1T
SEMgY29udHJvbGxlcgo+PiByZXF1aXJlcyBtYWludGFpbmluZyBhIG1pbmltdW0gY2xvY2sgb2Yg
NTJNSHogaW4gdGhlc2UgbW9kZXMuCj4gWy4uLl0KPj4gwqAgwqDCoMKgwqDCoCBpZiAoY2xvY2sg
PD0gNTIwMDAwMDApIHsKPj4gK8KgwqDCoMKgwqDCoMKgIGlmIChob3N0LT5tbWMtPmlvcy50aW1p
bmcgPT0gTU1DX1RJTUlOR19NTUNfSFMyMDAgfHwKPj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
aG9zdC0+bW1jLT5pb3MudGltaW5nID09IE1NQ19USU1JTkdfTU1DX0hTNDAwKSB7Cj4+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIGRldl9lcnIobW1jX2Rldihob3N0LT5tbWMpLAo+PiArwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJDYW4ndCByZWR1Y2UgdGhlIGNsb2NrIGJlbG93IDUy
TUh6IGluIEhTMjAwL0hTNDAwIG1vZGUiKTsKPj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmV0
dXJuOwo+PiArwqDCoMKgwqDCoMKgwqAgfQo+IAo+IEhpLAo+IAo+IEJvb3RpbmcgdjcuNC1yYzMg
b24gUkszNTg4LVRpZ2VyLCB0aGlzIGVycm9yIG1lc3NhZ2UgdHJpZ2dlcnMgdGhyZWUgdGltZXMg
KEkgaGF2ZSBsb2NhbGx5IGFkZGVkICJjbGs9IiB0byB0aGUgbWVzc2FnZSBmb3IgZGVidWdnaW5n
KToKPiAKPj4gcm9vdEB0aWdlci1kZWJpYW4tZGVib3M6fiMgZG1lc2cgfCBncmVwICJyZWR1Y2Ug
dGhlIGNsb2NrIgo+PiBbwqDCoMKgIDAuNTg1NjA3XSBzZGhjaS1kd2Ntc2hjIGZlMmUwMDAwLm1t
YzogQ2FuJ3QgcmVkdWNlIHRoZSBjbG9jayBiZWxvdyA1Mk1IeiBpbiBIUzIwMC9IUzQwMCBtb2Rl
IChjbGs9NzMzMTM3KQo+PiBbwqDCoMKgIDAuNTg1NjI1XSBzZGhjaS1kd2Ntc2hjIGZlMmUwMDAw
Lm1tYzogQ2FuJ3QgcmVkdWNlIHRoZSBjbG9jayBiZWxvdyA1Mk1IeiBpbiBIUzIwMC9IUzQwMCBt
b2RlIChjbGs9NTIwMDAwMDApCj4+IFvCoMKgwqAgMC41ODU2MzZdIHNkaGNpLWR3Y21zaGMgZmUy
ZTAwMDAubW1jOiBDYW4ndCByZWR1Y2UgdGhlIGNsb2NrIGJlbG93IDUyTUh6IGluIEhTMjAwL0hT
NDAwIG1vZGUgKGNsaz01MjAwMDAwMCkKPiAKPiBTaG91bGQgdGhlIGVycm9yIG1lc3NhZ2UgdHJp
Z2dlciBvbmx5IGJlbG93IDUyMDAwMDAwLAo+IHRoYXQgaXMsICI8IiBpbnN0ZWFkIG9mICI8PSI/
CgpMb29rcyBsaWtlIGl0Cgo+IAo+IFRoaXMgd291bGQgZ2V0IHJpZCBvZiB0d28gb2YgdGhlIHRo
cmVlIG1lc3NhZ2VzLgoKSWYgdGhlIG1lc3NhZ2Ugb2NjdXJzIGR1cmluZyBub3JtYWwgb3BlcmF0
aW9uLCB0aGVuCnBlcmhhcHMgY2hhbmdlIGRldl9lcnIoKSB0byBkZXZfZGJnKCkKCllvdSBjb3Vs
ZCBzZW5kIGEgcGF0Y2ggYW5kIHNlZSBpZiBhbnlvbmUgb2JqZWN0cy4KCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5n
IGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
