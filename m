Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042B0606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 02:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tl7Uzfap;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=kpbLy0bX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=CSZWZVwa;
	dkim=neutral header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sjgCcP1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KK6LHQ2hqeCkGzqs/43EPkysgHIAidpwaQAFm9nFFx8=; b=tl7Uzfap8BRLVBjxb1eFZUGiuO
	HwQuAlOKsA94xWVdQkDwPd0Il3NnCLz/n01fGFBrBtPtkrp0j6NjYsPRNHYKjTHBL6d8gD95CQBJV
	dpgyyyiyG3qcXYZzEnYhqjMeEjGB+a6JX++GBpi7ufqqQZHBygOjElb4nMczDT7uEO/S6nqLzXYb0
	Lj8WiaV72cgnMzf6pFWAMEg5Lj9eOAUStMbnfnvEt2peylIpf9Aa8vzOKciWB15nURqVoGeurNKd0
	O6NbNAEMUaHsaNHmoYf8kxoMMhHgiNxaDKznbcWfvJHzCBI6n3d27ayB/MerW7bQCLMkt7/1K/8ml
	U2SdLf7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpBZ-00000009SBP-13Zj;
	Tue, 22 Dec 2026 02:01:05 +0000
Received: from mx0b-00230701.pphosted.com ([148.163.158.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpBW-00000009SB0-2rzn;
	Tue, 22 Dec 2026 02:01:04 +0000
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0nPT91330241;
	Mon, 21 Dec 2026 18:00:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=; b=
	kpbLy0bXz/3V4/RzJoAm9gUa0fWI7p+sYOAt/OFRFZRoYocT3gVAKfKn35v4exks
	qf9FePzlULMcsccyMTgaRvetfAuxPba7LuNaEXqZy2uPCGTxU9Gq+K4rss3Wxy41
	vNOENPYgx0TYw3ld5h9jCWaT8qQFnGMQNJHEYFO1r9XPn+zgdWfcNY/2bahjmV50
	AqkqhittMYYbHJEoaafqGXy+fNRfidvlGOy503Brb7IgN+hvEYkYoG4msyV4N6mF
	GGx31W1VRHMaKZN/b9k7oxktaBNrFgpwVWXHC0ECwjwGfh45EyQLrzQA+fhyEXSe
	q3vwJR9Irosxh6vSpmGVgA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jq7qytxse-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 18:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797904857; bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=CSZWZVwapIpKMzQXsNwN0QLRIH3NreE4vGRk0xI/pfWIS42siQdaAhZvj+Zo0qpnS
	 IXBMj8QdH2JE3EY3sgCKtb+C+4JkLJHlgPvfHjVm5Trys3ImPQNiOxphjW9eu2R9pa
	 iUCkv2IcrbjtdkY3ndJiucL4kX8bCfSLb68sZ6BuXQlydvImFa/0NUA6kRZqlquqoU
	 ZbzwmHhzjB7jJ4R36BmkCiIpDQsLw3L+Z/DenYXdF02wlvztyVr6zqzuW0/SvXaL/+
	 XOt29LGicRPmH0bLiKSYcRhn2TbRscULr3GR+KUiQb3yrl64mSnQIPNFgQsicuua/9
	 rH9nfflm5eLFQ==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 95592401B0;
	Tue, 22 Dec 2026 02:00:56 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 04D6BA0073;
	Tue, 22 Dec 2026 02:00:55 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sjgCcP1t;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00106.outbound.protection.outlook.com [40.93.4.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 9526740122;
	Tue, 22 Dec 2026 02:00:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yv4dzW5y9Wo8E5y97+xiIjtBWy/doBvLTsuLf4YeRjiQvbSdJ1hYaWl09AYJ10+VHTtrIHm0D9gmucO+WM/YuNu2QDNVTEAiC1FEpdlwveW/tW81ISKI/gI+VAVpk2VEbPXSFdSTDW5pzHn8mFR2kg8eyWIqytJNFHvWDSVr/2Y6LKWZPtND0n2sSt+2Se8MohMhJN0FEgn6dCs0Zydb8SHOJE3545WRSX4uV6wiPrdE6Dznox57A/IN3O8w//BAqHSqJV9RHoTQ7C6FODx2sOivUrJv+lXOmDQDs6z5C0zlxjJ1zQtT/mM1++PqF+DUV4SnNT+L1ImASTPe7gvJqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
 b=dDoyjCNZ4T12TrU1FqyJ3K6hZ/eQQar0ln3zubgIpzAJSCoxkkc1erRn7sIEbIIxKdo5KIJSNdUCM/5E7qSFHYCBSa/S+FXOP08HuYlC30qdf8AXVqlEq/bGBatH2U+y+soi0CU6a2Bw3DDn2POr+HUrZwyWg1Fnt2S1sVT/OANHXWnKNm9rvycHqZ9HhKiYOygnG2ezijvJJey/+QWa3+Pgf6udVKf0U6OhgH3J4LeMrDjCUh58le7ubccyAc3mhG1/wfP1nr2m2iEPmmUVT3EnFPY1BmuBHb4a9trszMxqNVbixBIakXIbrbHK5LTbbUaTgZ0FeFHz4I9RPP7/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuQWnlDuV41cS/dFfGPckD/LjheCHxLlITFj7g3sqRQ=;
 b=sjgCcP1t8BNjSDdM7Ej2ApS6EPpAH2Fpn3PF1veJrJlvj4DhQuT32YfURA/u9zT3fhGQsdVStYcMmRlhrIfWsLr7RhHcbKFQvLzADHzYU2gz6cB7/dcChff/IlTIkkJj3BtK/hoZbUnwWSSvsorwxzFQEXtcRdjltozIIA3ut8k=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB6654.namprd12.prod.outlook.com (2603:10b6:8:d1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 02:00:47 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 02:00:47 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Heiko Stuebner <heiko@sntech.de>, Alexey Charkov <alchark@flipper.net>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
        "kernel@collabora.com" <kernel@collabora.com>
Subject: Re: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Thread-Topic: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Thread-Index: AQHdjl+DMSFvwiskJEOSfUqXiAxJgLdoU8UA
Date: Tue, 22 Dec 2026 02:00:47 +0000
Message-ID: <aynUmXnMipAkncqC@vbox>
References: <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
In-Reply-To: <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB6654:EE_
x-ms-office365-filtering-correlation-id: 99414481-9a5f-47b3-d83e-08df5fcf656f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|6133799003|38070700021|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261102130727099003|261102123227099003|261022075727099003|261022113327099003|261022105027099003|261022115727099003|56012099006|261021123027099003|261021130227099003|261021133027099003|261021121427099003|261021135927099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|5023799004|11063799006;
x-microsoft-antispam-message-info: ZrV9JjshuWihUqRNeLa1OYj2RYOwo0ZGWksgxm1xEkh/KzDd0RwaFLJ8IC4pZhK4Z3spE3dOM8hY0D8ZqQM2e6FwElyIUy2LOfuIGuhiRogGYYEwVH9H4tppslTR6iTPPAJ5uy2/o0iLm5iBd0mR+C4Ey8B8fCTB3Nt3iYn4h60DinLcGjFAsf65VlZ2HtDquoxgbxAKFjTIubU9rtRq48go0dr2goB8nPuW4j18d5YGQBrzoSPhRSVPfBcAMZ8eSZKTO9IFk2EObFq1IcyP87wNnXgtTbWwcWSmXAdKYm6JiYI3tZWr+xdBANJNbA5jFghILc4B9KekvsQe60vxIXsLCNK8glTinTAqSIQg4HLaRHGemEz6QHETSBwtMvi3izXadDCO1KZaSRATLNG5g6KmkBR+UH94PIG02s/iNq+01DqiBr18Xuvzb6SV9+UKlk2g6PFzhFU1L6pGE6Y+HKaWcHQN6TB4s/pp3opFSUSRWew2JELJLvgBt2LdHPXPREajOpAbOrcHBkSfbXemg4OLPKhOEdAwoVluNUC87s8EEV4NNLaRCrlvKpih1021or+tHgaZL9J9dEAui9Pwjl5j1yM232gRm3ndpPaawygKW6HHvSuqq0Xql5/UbNYNiHpiDEK2LUnF4Cx7eXbrIJbzd45im6Jctf7t1+vfQMwqrEpq9K3KjlV+rzMZH6GJ
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(6133799003)(38070700021)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261102130727099003)(261102123227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261022115727099003)(56012099006)(261021123027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021135927099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTFYdkVFYTUyOE5BOGs1NFR6Nng3d2N6eDBKaFl1WEtNTFJTOTNIaHlIb1lw?=
 =?utf-8?B?VG9aUFRzMEtvNjZXdVEyR3FMKzQ0SXd2OXVSMEkrRXErQ2VBTWRWN1QwaWt5?=
 =?utf-8?B?K210a0xWRE9qaCtwNFl6cWNJa3VVWGFvODIycWJnMkExTDdrZTYycEVoZGM0?=
 =?utf-8?B?RWxaTzgyckFyZHk1dHhLSUZCTE9aTitYOUNOSktCRktoWVRLdUE1RnJLMDJW?=
 =?utf-8?B?amlmdmhMQXJNUENOVHJDWnZiNEdtUzJCZGpXZHVwbTlYQ3N0cmlhODNVTlMw?=
 =?utf-8?B?QVpjRDFLSlI5dDg0YjJnYUI3SWdQbFdRZllEUEozM3k5a04rTEx6U040ZGVn?=
 =?utf-8?B?MGk0QWppaTVXMkpaT1c4UnFIbVc1WVBrSit1TkttM0t4WUplL2RHc1BSWFp3?=
 =?utf-8?B?ajgrNXpOQzR3aG5zclc1Z0pLcVhwYXpUNmdIWDZlcFY4TzVSblFpTjlYYmRs?=
 =?utf-8?B?OHdpaTVOaTN4Umhra25uYjFVKzhhUXkyRnliN2FOeUxUVU1TU1gzcFpDT3NP?=
 =?utf-8?B?RzJtSmdxR2VGWHY3MS9Ua1M5TkcvUlJJbHoyRmhSNFRlYW1DcmMyMUhpUHF1?=
 =?utf-8?B?U00zdGNqVmJlRXNHdFRjUW9SQjFMdWFvWXdiOU9sWFdQek1UTmxvdVZrNTM4?=
 =?utf-8?B?WGJTNE12ZHZlMHB6K0M4OGswYzcwWVJrWmI3N2dpOWlBVFhLWHIvdDBaNFc5?=
 =?utf-8?B?N2NnbVZhNzVFT0JyL1hrL3JBNkN5SDI0N2V4MjQxUnJlYlh4c0pyV3hRQitY?=
 =?utf-8?B?Z1ZDS2JYbEdxbG9iRVpXRG1CZ1dheWxpUGhVc0FPSWY4cWdQK29Zc2srWWN0?=
 =?utf-8?B?Y0RleXNSbUpBTEVrb0hkcjdVN3FKQ1B3cjZXSDlURGd0T29aK3VvYmRZY2M2?=
 =?utf-8?B?SXBZeW0rWktMOUNybWNxNEdRcGdsUGhTTW9kZTNjWnQrUzVMMTV2NXkxOG1q?=
 =?utf-8?B?RlBzMDIrQmNYekJiMWs4TStBUkhlL1JSZFp0VDNHRkRJelFuS1daQzBJN3VB?=
 =?utf-8?B?VklnWXVtSkxPUDVzTEFZVjJsZVlQaVF3bk5DcGtwbXBkM1ZkOW1IcE1RbDly?=
 =?utf-8?B?SGJoUThXcDhiS3dmVHRUZ2ZsMUhVQmh2cmRiTnRvb3phOVFsakp4Q0V6Rlht?=
 =?utf-8?B?bHlLTDJYRENkbWl0dllhbjVOVkVKbmN1Z1FtZnJoVUh5MEdrS21ENzdTTmZp?=
 =?utf-8?B?TWRuSGtqZzBFYU9saVpYcWZxK2ZpV09jTERVTCs1eThpZHhDRGNjUmJtazFL?=
 =?utf-8?B?aGdSTkY4Qzh5cXIyRldlOXBjZTBWWXN3T01GVnFQNm1PbE9aWm4weGNmU2NU?=
 =?utf-8?B?aXBySWVmQnJpTGlNbGtkQkpxcUk3L1lrY3RWMW5sWldUZEdJZlZHa1B2a2dz?=
 =?utf-8?B?bldRbEdVRlgzS0pVMThFK094MDlaZGRMazBUVkJkeDhlbXFhaWZUTFZkZjRC?=
 =?utf-8?B?MWlwYkJab2tpRElHdk9OMFk4NU9QTWlMbUZrOWE4ZmFwMDNEUStONDcwcWhz?=
 =?utf-8?B?ejFuQS9xaTlQTUp6SFIwWGVuWUNLSVV5NEswZDgvaHdNNkdPVzBML08yMUVp?=
 =?utf-8?B?V2FNaWxyN0VVd2R6K2dwYkkxNGlWaFJsYlBOMTJrNDg5cCtqbUhWYlIyV2Vt?=
 =?utf-8?B?d2JpaTM0UkN6N0hBcWE0SGMxRGhZaXIxb1VZaEtKbmdtK0QzcWFmL1doN0JR?=
 =?utf-8?B?empUQjRRRDBxMitZcndiOXk3TjJvWWVzckpwOXlZZ1VLM0FCR0pLVWJhUGxP?=
 =?utf-8?B?QUg3TGdwb1IwUVYrWXVpbFZObWhkaUtLQ1VPTW5DYytrSkNEMUdSTVJXUG8w?=
 =?utf-8?B?Rm5KVzhQakFtZGpnVW5PYVFLb3d2YXhtblFxUDFIUDl0TjdzQ2VnQlV0a3Jw?=
 =?utf-8?B?Nk1jRnNOclZkN2xJVUVDWWtnc1NBV0xEUDFleXpwS0RZbmtMTkNkTXdWeHFY?=
 =?utf-8?B?RkR4bUYxYzUxdHRlZnFkQ3FnQjJxTWw2WE05Z3BjWkNYUk1PRFpydmR1K1F1?=
 =?utf-8?B?UnVwNjFUSldEb29QMlZROXRyQzl2TVd6c3NyZ3B6blhERkxwMEsxSWtpaG5s?=
 =?utf-8?B?R2hCZXZnRWtFRjR4a01CbTNmSkswS0Y3aG92NUdxcmdpcjNJU2N0aVhxQlVm?=
 =?utf-8?B?UGxhWTVSSk01TVk5ZzR0TkZBazJvSWpKZDNUZzZwTk9jdHZrcUxNbVorVFFx?=
 =?utf-8?B?eHdMcC9wbE9NbmJsUVBQM0RncGg5dTBHSzNjNlFCZHI0Y1VOb1VQdVBTRnhF?=
 =?utf-8?B?YldQNWlXbDA5QzEzWmgremorbUFwWmJNbjB6WklLWnA4M3J2Rnh0ZlplaTl1?=
 =?utf-8?B?NFF4dGIxYzdTdVFRMnBGbG45M2d6ektra281eVZmQmdwZGlwb3BLdz09?=
Content-ID: <3D356949F4E6DB4CABF361E3A0787200@namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SQJydi8EJgR0IXN4Ozm7wyea9DamPLNmCCqB7Y8U0lNJWs0uAGIkqCATv7LsF9boR69qSidGZTPaCxudhzgGReqSA8tGLYwLiImf5mTnF6uKOiHtB6ltkS5VT0sXbItw+J0jqFomBw+JaTTotulmGpadxxLVF6o/yuZewwyCIphQyVKl5JGY5qUeeF0l7cvIXvcbGm0qrN19iGV37pKEP9AI/PlTDvFDZeh1N5ssyhr/lOEWLYIJaaT+e9oLR4dudyhiL9l6e29KADc87vc3X6X09HvZFCXEhMYzy+qV87TkXgEZX75BVy1HVJHn1CKBxBEVJQElIHSJzJo1gftyIw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0YF53jZE9L1W9k14zPiVJ9R6uwK0Qe4na5VA28MZv9xiOn2nfuTAcdOpw51i+lBcyiTCvyTipAAbrTOp/+h1dYODq9FIILDcJpj12PXmaPdoaiKfjUlj+AU1LqGUN0rwHQm1BOemJ+m/d8DROto9iQ7MXFwh9Yy5rIEIzgKYMWeXrdhsX/MM+MYIRPciYX/8J77EibH9BgIFxE+Q8aPPWC6ZJAbcWOxj+di/3QiaYk6OJD7b36oZt4YIbeVJtd1I0nyJABDXEm2mTj8tsrcGYVBwHyjQ16SEP+X+qzugX/1BURN9DyhfnewnOc6vv75wcTB3/mX6WK9uQ98u6lNvCN+Yarn2894G50I7RadoOUL060kpNE07IfdOyGVl0xYMmqor5wutMAkCyI2sX0qg1vL2E5c94rHnxyV45g8PW0eGPnF8IXvCMTI25+cNbM+i5XXXI3Gk9TXtQLMmMESA7M0Z/JqNZEC1Lo//KovbS6Iu0ox8NR26X/MX/Xu+75hTPP7nGsqC+vyjR4xPYvwiTuPRNJBO10VZ4i0riGrivexzmx1ec+IBH8T/PhkNyEWb4edmNuk56w3+30mSxhy8dV8GQ4OkjvtlqiZwIkAbgHivzt1NHKWkkcfBo45RK9Pczf+cJJqpL3UkJvEnQIvb4A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99414481-9a5f-47b3-d83e-08df5fcf656f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:00:47.3707
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rB/0Ppgm+5bJIBl2Z8eNAlT6iVDdUAqatJa8FfVSs+g3Z4MojJOn/ciEd65tIA5GMASblrHskLUmxYk/aWlq5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6654
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfXx6PJmNK8yfHP
 Zkf8V6D5lr0RHCPhZUePXOHZAZ2INMJ0KZPSQ1Ju2mT7duE8sZxznzMfP1ybROXv1aqMKRPnnHS
 dz3SIXYV5xjz2UDlwattUSrKIpL4Q4KGyrz+k3LxOviZUZLuUwsHud3qKimGztC96CBwVDFe/tX
 lbjXoMRpGlBrLvXSrAaN3NZgrkIm2eAmOh1btpge6Dh+J2mAzBMi1gfLuPXvK3GqBB/DjqjC+UX
 G+ajkR0TnuEas/hSAGnVH3uQAcAvIIlUG9Q8o2EdG+hD+G2s9sw+h+gpMDJwZdJ4TqrVbTwOkFA
 R2VhDxhW8xdJmwq6GAEL0KpKc8FHk4CBHDS31MEbFC831BqNGtRZqHUjzmpKqEmOfodJ+cJAXt1
 dZMnDLDrENBxl7/6FJhk+kQyuhO+hcT4M5uGNvfDPfLfOIUoYgmcyDcbC7Jrj/rZwTNS9KmTCOo
 gIKJD0PorkENjkG3VRQ==
X-Proofpoint-GUID: AcCDzN3iFvVZJEZV_tOXXvv4_e3JTfeE
X-Proofpoint-ORIG-GUID: AcCDzN3iFvVZJEZV_tOXXvv4_e3JTfeE
X-Authority-Analysis: v=2.4 cv=bYT+w+PB c=1 sm=1 tr=0 ts=6b29d9da cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=QX4gbG5DAAAA:8 a=bC-a23v3AAAA:8 a=jlBtnrY7jg6A4fLNnAIA:9
 a=QEXdDO2ut3YA:10 a=AbAUZ8qAyYyZVLSsDulk:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX2gutQZFNajAe
 qyK93RvwDqVXrjKoiXcXD5bXpcH1Z0x2V0PS0+GVKl04OWU7V3EmpT0Zb4PKW50qMCnADt/E5p2
 lGItp60Dvrz7RE7Y1jjMHn2Rhnxb1Pw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 priorityscore=1501
 bulkscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 malwarescore=0 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612220006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_180102_867718_D9C1B1DF 
X-CRM114-Status: UNSURE (   8.19  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 17, 2026, Sebastian Reichel wrote:
> Gadget mode does not come back automatically when replugging the USB-C
> cable in swapped orientation due to the involved PHY reset.
> 
> The problem is that the port ends up in SS.Disabled during the reset and
> does not recover from that. A falling VBUS edge generates a disconnect
> event and dwc3's disconnect handler then moves it back to Rx.Detect.
> Such an edge can for example be generated by forcing the software
> controlled PHY VBUS signal.
> 
> But having to force VBUS on, then off and then back on again makes no
> sense when we can just bring the state machine into a good state
> manually. This also avoids the necessary wait times for the VBUS
> changes.

This description sounds like an optimization to avoid VBUS toggle delay
rather than a fix, but the first part sounds like real bug.

So what actually fails? No enumeration at all? Speed fallback?

Why doesn't the Rx.Detect request from the disconnect handler take care
of this on unplug? Does the phy reset happen after the disconnect was
already handled (ie. when replug)?

> 
> Add a new helper function to the dwc3 core for this, so that the glue
> code does not need to poke into dwc3 gadget internals and the
> requirements are documented.
> 
> Fixes: 23223c5c41b0 ("usb: dwc3: rockchip: add USBDP PHY reset quirk")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> ---
> In v19 of the Rockchip glue driver I've dropped the gadget mode fix to
> speed up processing of the main problem fix. The gadget mode fix
> contained in [v18] was completely different from this fix, as I figured
> out the actual root cause in the meantime (see patch description).
> 
> [v18] https://urldefense.com/v3/__https://lore.kernel.org/all/20261021-b4-rockchip-dwc3-rockchip-glue-v18-7-60000d03fca2@collabora.com/__;!!A4F2R9G_pg!cc24jNhTQZm706O6wuIPNsl7FOIM4Rk_DGNWX7jn6LCaMPUOMYorJE_tnDFiaR6z9ah6SQ8bpdSw_c_xs7foFppqRCEcu0APEA$ 
> 
> Considering the patch is different I started at PATCHv1 again. IMHO it
> is something for the 7.5 cycle (i.e. fixes branch)
> 
> I will work on the other comments on v19 post-work separately, as these
> are fine for the normal (for-next branch) and independent of this fix.
> But the Sashiko feedback nicely shows it would be good to have the
> __must_hold annotations for some better locking analysis :)
> 
> Testing was done on ArmSom Sige 5 with USB gadget network exposed. I've
> tried USB3 cable in both directions, USB2 cables in both directions,
> back to USB3 and all work at the expected speed. I also tested adding
> with 'maximum-speed = "high-speed";' added in DT and that also works.
> 
> Changes in v3:
> - Link to v2: https://urldefense.com/v3/__https://patch.msgid.link/20261216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com__;!!A4F2R9G_pg!cc24jNhTQZm706O6wuIPNsl7FOIM4Rk_DGNWX7jn6LCaMPUOMYorJE_tnDFiaR6z9ah6SQ8bpdSw_c_xs7foFppqRCHzr14bqw$ 
> - Check DCFG for SuperSpeed, as link state 4 means Disconnected in
>   HS/FS (Sashiko)
> - Return set_link_state() error and warn in the glue driver (Sashiko)
> - Move glue.h declaration out of the skip_core_init_mode section
>   (Sashiko)
> - For the Sashiko race condition, see last point from v2 changes
> 
> Changes in v2:
> - Link to v1: https://urldefense.com/v3/__https://patch.msgid.link/20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com__;!!A4F2R9G_pg!cc24jNhTQZm706O6wuIPNsl7FOIM4Rk_DGNWX7jn6LCaMPUOMYorJE_tnDFiaR6z9ah6SQ8bpdSw_c_xs7foFppqRCGUQ9VMsA$ 
> - Check DWC3_GSTS register instead of current_dr_role (Sashiko)
> - Check that state is DWC3_LINK_STATE_SS_DIS (Sashiko)
> - Create a dwc3 helper function for the state recovery (Sashiko)
> - No special handling for disabled/failed PHY (Sashiko), as the
>   SS.Disabled check limits this to links that are already stuck
> - Do not fix race condition reported by Sashiko, this is a pre-existing
>   issue in dwc3_gadget_run_stop(), that should be fixed separately
> ---
>  drivers/usb/dwc3/core.h          |  3 +++
>  drivers/usb/dwc3/dwc3-rockchip.c |  5 +++++
>  drivers/usb/dwc3/gadget.c        | 24 ++++++++++++++++++++++++
>  drivers/usb/dwc3/glue.h          | 17 +++++++++++++++++
>  4 files changed, 49 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index 75715b7e85cc..c600e27024e3 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h
> @@ -1715,6 +1715,7 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
>  int dwc3_gadget_set_test_mode(struct dwc3 *dwc, int mode);
>  int dwc3_gadget_get_link_state(struct dwc3 *dwc);
>  int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state);
> +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc);

This is also in glue.h. Can we remove this duplicate?

>  int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
>  		struct dwc3_gadget_ep_cmd_params *params);
>  int dwc3_send_gadget_generic_command(struct dwc3 *dwc, unsigned int cmd,
> @@ -1734,6 +1735,8 @@ static inline int dwc3_gadget_get_link_state(struct dwc3 *dwc)
>  static inline int dwc3_gadget_set_link_state(struct dwc3 *dwc,
>  		enum dwc3_link_state state)
>  { return 0; }
> +static inline int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
> +{ return 0; }
>  
>  static inline int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
>  		struct dwc3_gadget_ep_cmd_params *params)
> diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
> index 25bf2794c1fc..e7776dfedebd 100644
> --- a/drivers/usb/dwc3/dwc3-rockchip.c
> +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> @@ -58,6 +58,7 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
>  {
>  	struct dwc3 *dwc = &dwc_rk->dwc;
>  	u32 reg;
> +	int ret;
>  
>  	scoped_guard(spinlock_irqsave, &dwc->lock) {
>  		dwc_rk->phy_reset_active &= ~BIT(port);
> @@ -66,6 +67,10 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
>  			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
>  			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
>  			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> +
> +			ret = dwc3_gadget_recover_ss_link(dwc);
> +			if (ret)
> +				dev_warn(dwc->dev, "failed to recover SS link: %d\n", ret);
>  		}
>  	}
>  
> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a8..88188f4d29ff 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -140,6 +140,30 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state)
>  	return -ETIMEDOUT;
>  }
>  
> +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
> +{
> +	u32 reg;
> +
> +	lockdep_assert_held(&dwc->lock);
> +
> +	if (!dwc->pullups_connected)
> +		return 0;
> +
> +	reg = dwc3_readl(dwc, DWC3_GSTS);
> +	if (DWC3_GSTS_CURMOD(reg) != DWC3_GSTS_CURMOD_DEVICE)
> +		return 0;
> +
> +	reg = dwc3_readl(dwc, DWC3_DCFG);
> +	if ((reg & DWC3_DCFG_SPEED_MASK) < DWC3_DCFG_SUPERSPEED)
> +		return 0;
> +
> +	if (dwc3_gadget_get_link_state(dwc) != DWC3_LINK_STATE_SS_DIS)
> +		return 0;

Can you address Sashiko's comment regarding this:

"rk_udphy_power_on() runs rk_udphy_run_reset_handler(udphy, false) both
on rk_udphy_setup()/rk_udphy_init() error unwinds (with PHY resets
asserted) and on 4-lane DisplayPort reinits where the U3 port stays
disabled because rk_udphy_run_reset_handler() checks udphy->sw_mode
instead of udphy->mode."

ie. SS.Disabled is also the expected state when the phy isn't in usb
mode.

> +
> +	return dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
> +}
> +EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);
> +
>  static void dwc3_ep0_reset_state(struct dwc3 *dwc)
>  {
>  	unsigned int	dir;
> diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
> index 6c27cedadf66..c7767a73d8c7 100644
> --- a/drivers/usb/dwc3/glue.h
> +++ b/drivers/usb/dwc3/glue.h
> @@ -69,6 +69,23 @@ int dwc3_pm_resume(struct dwc3 *dwc);
>  void dwc3_pm_complete(struct dwc3 *dwc);
>  int dwc3_pm_prepare(struct dwc3 *dwc);
>  
> +/**
> + * dwc3_gadget_recover_ss_link - Restart SuperSpeed link detection
> + * @dwc: Pointer to DWC3 controller context
> + *
> + * Moves the link from SS.Disabled back to Rx.Detect, if the controller
> + * operates in device mode configured for SuperSpeed (or faster) with the
> + * pull-ups connected. Otherwise this is a no-op. Glue drivers can use this
> + * to recover the link after the USB3 PHY has been reset externally, which
> + * may leave the link in SS.Disabled without the controller ever leaving
> + * that state on its own.
> + *
> + * Must be called with dwc->lock held.
> + *
> + * Return: 0 on success or if nothing had to be done, -ETIMEDOUT if the
> + * controller did not become ready for the link state change request.
> + */
> +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc);

Please rename this to something like dwc3_gadget_request_rxdetect(). We
have Recovery link state request, and we don't want to mix the 2 up.

Thanks,
Thinh
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
