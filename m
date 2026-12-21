Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBD9606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 09:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=APLZZa33;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jGDXSeFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:CC:To:Subject:Date:Message-ID:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=qCP3X4UqygUyapMGr60o+1eurzs0ZTI/ahNT3sehZeY=; b=APLZZa335eC3lJRi88sZa5lxAw
	T9KUSEfl99rpiyTaSofqtuAggHoyUI5jgb3XMB5EyLi18QdBtXtA/VAhe4grNJOkCEiAWqdr53zgJ
	8XN6nnRA4xBynZ8yF9P4M3kMyWDgw6T6XydzxE+q38Pb+Kk/ypTE9xydUr//YB2mrUejufyRdmGOQ
	QA3PKZJsP3eLh4JiT9CJAeGhiH3gRjK1yv8HtO/3AjYbWE4DRmqmgrx1UCALgQw0opv4L7PWl9HX9
	RPnVcq12poaqAfWE+htL37ZjjrYCmLxrBxPVeU2rXuUnz5McgKOgsBQR/yazCWazQVTzhi3amvcSe
	/3ttLJnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa9F-00000007gFO-0iNt;
	Mon, 21 Dec 2026 09:57:41 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa99-00000007gEi-42hD
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 09:57:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797847056; x=1829383056;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ZZZWR9w8HIdgGqJzaBb+FFqBpjHpgl/KGvPC0hqt4ZY=;
  b=jGDXSeFQZONy2GvGpusCvqcpUgbLsgexP4nUZMU+ITjAHtTl3BTaXqtG
   JjNVmpqKFAoSJmonChokZf494E8HpqEIQhmep05VHDW3Sv7YTNZqSA5NI
   ElAyJx6oDQ2qXgptDpKNwWstwUEpBuhMbP4Dcj4Oafa7b+rqeq791cIdG
   fX9MwocFMhis+bDwpWemfLs6ZCnsrRqRKCdoNhsoMDQotFf0zKHCzVnIJ
   VsSMlgKnzfVBlLQ/YvSRAmsewbtKU95QDtlIgT0WSVQCnHOcOrR9T/8i8
   jd4NoaeZjjJstXYX/pFCHSVzSgmHHusMiQt+MZeoW65sfcaRFcNxa9Ptf
   w==;
X-CSE-ConnectionGUID: 9MIYaodjRwm5mau/uD2nPA==
X-CSE-MsgGUID: mx9oSNA6QduaxPspn+nLuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6851036"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6851036"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:57:35 -0800
X-CSE-ConnectionGUID: bllt/RvgS3aP+Dab65zlpA==
X-CSE-MsgGUID: NDeS/Nh3Sa2tD6rsRCOGrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18829799"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:57:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:57:33 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:57:33 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.53) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:57:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thqGLicyW11Di8Cp1eRDs5qKh61mPXd29O/R/yCSfShHprdesiqJKAETL+SM2smKbP9lrTBdfNSJsmy5n04SDI5LZNFFyfYYlAd1/0OxmgqWjFq3nr30YS0JMZEDxXszNdKYtKDhnhW1X8OoddDO1KCZ8al1jseaPkhUeZFv51yfonuTfX/Guh+jmzkIZnu/0EIWw3YyQ6v7k7df82VFdI9ZRanSgcsQMdDxzUFdUJRGKhFNfIPOooDDSSGTRvY4VA4Ka54Dl6P5Ul8t2Px7MMr6ZGQC1Eb8IXvrCkrAoCJ9iMY86+f14D6DUno8TBnp1PLVVC6JoZQS6IgakKmsTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZZZWR9w8HIdgGqJzaBb+FFqBpjHpgl/KGvPC0hqt4ZY=;
 b=jAqHbE/Fuob0SJFS/L5bpbvMHoYc5Hx9oHlyvW3Y59JFgZNvzBb9G3ZvR6StdWuMmZ99LSAPToJVskRGT4hEvefT/blHjKtc2dkNi6QOlQEnm2PXp6b4d2tE8HNil3DUE8ClKaZuqTt2P+nxeeq1jThxFK4N232KxlT0Z3T+3Emu9cOIZPKVHsliXZSIKeyb4X3W26a8dFsrqGocS1SDi7YGOx7gYJ0JBKgaNLxOXXVgM1OkU8QRVxUrMMXAZ+wnD4zFGL/TOqPVpeZnDmQHeV/zgMJhbfmfG0jF9+WYaQg6ORQI9Vs00dlAnDfIjZA2kfgdI8hzSUSkOa/Dq8guNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by PH7PR11MB8456.namprd11.prod.outlook.com (2603:10b6:510:2fe::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:57:25 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:57:25 +0000
Message-ID: <08fd626d-c02c-4bc4-8106-c7764407058a@intel.com>
Date: Mon, 21 Dec 2026 11:57:21 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: sdhci-of-dwcmshc: Move Rockchip CIT setup to
 CQHCI core
To: Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>
CC: linux-mmc <linux-mmc@vger.kernel.org>,
	<linux-rockchip@lists.infradead.org>
References: <20261221091029.3939905-1-shawn.lin@rock-chips.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261221091029.3939905-1-shawn.lin@rock-chips.com>
X-ClientProxiedBy: DUZP191CA0044.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::25) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|PH7PR11MB8456:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c798d3b-195f-4b8c-bb39-08df5f48d099
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|6133799003|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261026121527099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: Zni1tyWDDNSgDbl1a28Ed4rxZgp0RzJvNpZiFFdPmncpPoOoD7Iwm0G+A44lbVuDec5yEx3cT5tV4qYhSPMhaLCJXs4hLIcjL37/KbwIKLjvcSn5GR8KkR7vXA8axRuU2CX8BJYVDwY9ZwYd/M8s/roNCx4t20+vE/tR99eNLFAmWsw2rvkMhdJ47erudbElQkocqNmbMI8mUyAeHY9AkskGtS41STZICZa8noWNBTf07WJIkdjS87sWfHCofeQAnwC2fgKgS8ad71vtSGYZ4pFbjQ3ZiHXZwJ2toAouMrAsauCD9VqsFApmtKLVz0+3oGH7kZMWsED1V77RbRh/6LFfzOA3/PLWNlpRnmXvnLGF5TRv2Ck1leyVnJjJlMi7bTwbHOrdraClNHOth30yGpjObcuoEMZjnWnw1oLoXVRV9obfDor9Q6cFi14Fb5hQ6zywcZtoTrALE203AJTDXSuHqYm4tqw789O+MlulmfCV/wUEds4FSu791+GDKpfXifEabUwLbvEKd1S/CqhQjD1K8GvTrPVE65AK5TMcWcOQ1DESKQ30d5SZMQPKnO2hvejxxCZ09Tywiwf4VICF1V7+jtMhGCQ/IVE6eunT5W80eLtZHcEVA5coad9pHeNyCNL0Kws8eYcR5u4O2huLGtGKqSWN3g+9ANUjyoQLGpg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(6133799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261026121527099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WFlwYnJsSTlEaWZSOVNkbVU2UUNxa3ZVb00zUm9vNm9GbzFFcG5vaTNSQjJP?=
 =?utf-8?B?UGRKa1Rpdi9BanBYRFpTNldHNXlPSnNIcEtrNFZ0dVlCMXRtT2VIOWt2dmV1?=
 =?utf-8?B?dit0TnErTHdBVGVHU1Y1S2t6K2U1cmlIZ29NTS8xcTRZSlNvTWZBY1NoR0hk?=
 =?utf-8?B?b1ZtTGM2enc3QTUwYkx0YnhleEVEOHkySXRra2FjVVVrZDVPQXJqaUlsOFlV?=
 =?utf-8?B?VzBUWTZidk8xbWY2TWUrYmVzRlA1SkNrc0g4Q2VIcHZyRFZQdi9UVmdzczkx?=
 =?utf-8?B?UnB4YUMyN1g2ZGEwWE1yUWtkcGNrSmVJSElDWk82b3BuSkJWbVNqYWdTTWY5?=
 =?utf-8?B?RFcrM042VkxuTDBEclQ4ZkdTNUg4SWNqSzZ0YnZhUENUTTg0UzduVTdzNTRu?=
 =?utf-8?B?MytyWXU0c3JidytHODlBWFJ4VzlZMG93V2JaV0xXeDVadno1RnFGQjhXMFNV?=
 =?utf-8?B?aVd1amUxa016RmRsOCtvdC9laVFlNWttM0ZrZGxpT25qYmZ1VkhzNExYbXFu?=
 =?utf-8?B?MW9MVzc0TXNVMGp2ZG9vY09oWTg1ODZUbVcvWThPU05ra3YrYzErZWpqVGIv?=
 =?utf-8?B?MEt6Ymd3ZzhYUVlLb25qR2NUY2VxcGJZRGpkWlhMdUVpQk9XVElZSTM1YTFO?=
 =?utf-8?B?VXNIM2JpcWFpc2RyWFhIcmprd3VJNHY2Zjh5RVR2cjFOc3lpU3JZV2dwaTl1?=
 =?utf-8?B?TWY5djltQjRRUXBCK0RXT0NyQll4T2JWakFBVG5JU2JaUjBQQXEyTUUwSHpw?=
 =?utf-8?B?MWtNd0RCVWZkM2ZYbytTeXIyTFQ5NWNHTlFOZ1dXYUdiOXNJUnZZdk1ieTlH?=
 =?utf-8?B?Q0hhbzQ4RGxVQjROR2swYTVJUjlJd2dDN2xXd2R1UFZpZXVESkw0ckFDTmFv?=
 =?utf-8?B?Mi9NdWtwdXY4OEtybmwrRFhOSXZjQ2F2R1c3R0ZkaHMwMTBuY0JpYU1JdDNa?=
 =?utf-8?B?VGlHREk3YWZkaEN2M2hGQ214VCsyQUZlaXBabVBwWmNaek02ZUNtOTZkZWNW?=
 =?utf-8?B?d3dwTkZ3dzlhVzQ1VHp0ak5BR2FDK3V2TFA5eTNXdys0bGpyU2VuTWZYTjE3?=
 =?utf-8?B?bkt0RWhhM2kwV1EvdVpZSjN4QlBXVng3NTdOWHlGNjdGa2NXYjhwcnc3OEpr?=
 =?utf-8?B?ZmZ5V1l4WkRpSG0xeTBFQU0yZVA3NGE2SWJQY0Q2Uk84VzhYcUxQeHN1a2Nw?=
 =?utf-8?B?NWxwVVNvSXFXVGtDT0U4YjNLY2kzSUFjL0p2WXZJSUowRmQzZzR4dWtSWEh5?=
 =?utf-8?B?RU0xaVZjWWo1NFhCOEI5WVNTZURqa0EyM0RSK0N6Qy9MeTF5aUNlZkdJanBB?=
 =?utf-8?B?SnM0MGovZXk5VWU2WGhkeGNlRlJaTFdNWHF4ekc2aEJTQ3Fxbm9UTFl4ZmVr?=
 =?utf-8?B?ZktjUFBOek0yRjBTSWJZTXFFeVdSTDczREJScmJWcURVR2NYM0tnZ3ZCVjR5?=
 =?utf-8?B?NENjOFBlYktpblBBU1BOS3VWYnhTYmRoVi9lY0pqNzF5bi9Vd0YyWHJIZXV5?=
 =?utf-8?B?ZXRLOUdWQ1pnSVFJL3dOc2VuQVZUVENMbW9STVZRMzhMQytnZGlyU0hiK3lS?=
 =?utf-8?B?SlpIWkpTekFBTTN2bWkyZEg5b1oxbkNDOHFjTGRTeEgzcGl4YndPVS9ObmJ3?=
 =?utf-8?B?WFB1Q0ZMdE02b0JvSnhpU01ZbkdKQ0J6RnhrY3pjTFdiWExYcjBLc28xcWdJ?=
 =?utf-8?B?TUJRdjZHUlNndS8vL2QxVWlBR0VIb0NGY0hWZC9zVmJaZlU5ckNRaTBrZy8w?=
 =?utf-8?B?c1BkTU90eVB1U2prQ3lBdDFxQ1FxKzZRUEdJS3RsQ2FtbzE5ZmVkUk8zTFRq?=
 =?utf-8?B?S0JzcTAycGNZRVBONkN5YS8yUkF3di90cFhYRmY4RjJ0SWo0ajBzMVUxNXo3?=
 =?utf-8?B?MTdxcURkN3VkNnpyNElQR0cwd3UyWUJMMGFVdHRoYzVibk1LYWZNc0dldTBZ?=
 =?utf-8?B?bjFTZk1PNThhZkttR2RySHM1MEpNcFF0Nyt3OWNLVTMrWXNNbnplL0NSZFRs?=
 =?utf-8?B?SGloWWhQQ0tFeFZ6aGlmbE9TalBPd2pZdkZ4QkVrVUZ1MTRTdnk5Mldia2lM?=
 =?utf-8?B?VEZqRXNhUUJhSEM0L3Q1WC9VZjB0ZmNQM2VEMnhDaEZ5aEJ0L0lsaVZNYVdx?=
 =?utf-8?B?NFVKSktvbisyeTJlQkFYWVVvV1VqdERmTEFvbTN2K3JxcWZ5VFM1VlNubFJw?=
 =?utf-8?B?c3hGK0NqYkZ6RlBCUHZUVUg0YzZEL3pic2VUeFFrdms4eUpUMWxwT1RSZWNl?=
 =?utf-8?B?VmYzN3VpdXFjT1FYT29JNEM5eGxpV3F6Qi9jalpKYzQ2UHJMbTRnS1ptSmx4?=
 =?utf-8?B?cnI1TTA3L1hnZHM5REQ0VUFSMEdvRWF4dVphUk9wVU9FZzdveG9qelF4K25C?=
 =?utf-8?Q?loJCg3xSMBN+XQTA=3D?=
X-Exchange-RoutingPolicyChecked: htOG703BVvm8i1Jjte9xnU67YgA8Pp9OQTgcu0ycujNkyuEXgDDBCa0EkhiD6obhTaldqTTnUgVUBYrrGJj9Ks77k63mOb9/YahuJCxALYa63qNEf9aeBMm+bxWdCS3kPFqYMTxWqR6g2zMQVmY2IRNYeS1r5qQtXGnAzviN/08EU+J1scRijfAGLsUKxsK/1sBU5vHqP2oKPurACId9thHbCPmdae+pM5p/nTsbKvzgQ7kHEHQTOs96NL+QS7Eal9nOy1nqOo4EVlcjSR2noEzBAut4BeX/EsA3NBc01v42D7EeWE4bXHK4BwU19fZD+Y/rWbaE1wSRXrcvhB5/wA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c798d3b-195f-4b8c-bb39-08df5f48d099
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:57:25.3814
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 05vvAH7d3Wnq6kK3ykLOHKnJWWp59HuY7fEB0zoKarJKo3B5Ho3OVZ7FmIZ0Vg0Udf9LbSmUOyXXx7Y0v2f5YA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8456
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_015736_707953_2AD348E4 
X-CRM114-Status: GOOD (  22.20  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/2026 11:10, Shawn Lin wrote:
> The Rockchip CQE implementation programs CQHCI_SSC1.CIT in
> ->pre_enable(), but that callback is only invoked from cqhci_request()
> when !mmc->cqe_on.  It is not called when CQE is enabled during card
> initialization, on the first request after resume (after
> cqhci_deactivate()), or after SDHCI_RESET_ALL.  The reduced CIT is
> therefore only applied after the first cqe_off()/cqe_on() transition.
> 
> Use the generic cqhci_host::cit field instead, which the CQHCI core
> programs every time CQE is enabled in __cqhci_enable().  Provide the
> value in nanoseconds through cqhci_cit_ns in the Rockchip platform data
> (10666 ns is 256 timer cycles at 24 MHz), so cqhci_init() converts it
> to cit, and drop the SSC1 write from ->pre_enable().
> 
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> 
> Changes in v2:
> - Use cqhci_cit_ns directly(Adrian)
> 
>  drivers/mmc/host/sdhci-of-dwcmshc.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
> index 5ec02b250de5..022dd14a3e98 100644
> --- a/drivers/mmc/host/sdhci-of-dwcmshc.c
> +++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
> @@ -288,6 +288,9 @@
>  /* CIT_NS for the JHB100 SoC */
>  #define JHB100_CQHCI_CIT_NS		320
>  
> +/* CIT for Rockchip SoCs: 256 timer cycles at 24 MHz = ~10.66 us */
> +#define RK35XX_CQHCI_CIT_NS		10666
> +
>  struct rk35xx_priv {
>  	struct reset_control *reset;
>  	u8 txclk_tapnum;
> @@ -705,11 +708,6 @@ static void rk35xx_sdhci_cqe_pre_enable(struct mmc_host *mmc)
>  	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
>  	u32 reg;
>  
> -	/* Set Send Status Command Idle Timer to 10.66us (256 * 1 / 24) */
> -	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
> -	reg = (reg & ~CQHCI_SSC1_CIT_MASK) | 0x0100;
> -	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
> -
>  	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
>  	reg |= CQHCI_ENABLE;
>  	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
> @@ -2160,6 +2158,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3568_pdata = {
>  				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
>  		},
>  		.cqhci_host_ops = &rk35xx_cqhci_ops,
> +		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
>  		.init = dwcmshc_rk35xx_init,
>  		.postinit = dwcmshc_rk35xx_postinit,
>  	},
> @@ -2176,6 +2175,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3576_pdata = {
>  				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
>  		},
>  		.cqhci_host_ops = &rk35xx_cqhci_ops,
> +		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
>  		.init = dwcmshc_rk35xx_init,
>  		.postinit = dwcmshc_rk3576_postinit,
>  	},
> @@ -2192,6 +2192,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3588_pdata = {
>  				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
>  		},
>  		.cqhci_host_ops = &rk35xx_cqhci_ops,
> +		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
>  		.init = dwcmshc_rk35xx_init,
>  		.postinit = dwcmshc_rk35xx_postinit,
>  	},


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
