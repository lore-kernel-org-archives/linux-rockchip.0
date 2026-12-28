Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50369606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 08:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2L6tWtb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxkF0vY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6SEWkzNtD9wo9Kef/9xsWlcBOCLB20GR1qxBU1iKGQM=; b=l2L6tWtbz3e1pGaPavbk0xt1T0
	78W/40PTPS1MEC4CvTPO3vNdTjTyQMssuG6YY0xUfrqA2vgig6aLY4syDpMJ2b5TafGRuyVWMSEdn
	OWiOgI5IOJbJUGwUF9I/Pp5jJDfKIHxjUpYvlbI0Ug2ElWX6QfK6VzSIlZrSbNCJUJV5DykJHby71
	iv1XCz3iGMYgPHTHzJd07tAW56mt/v82okVcIsvihSzc07dUBK1KQ3bhke4HTU9ULs/TRJkAQ78+b
	GJT9eiJlyv0kqbXRdA/4v1OFQkA36rWBc1eXIJQHN83gbrzgKppZUODvIuhoan+qDv1x73Mw4kxdV
	Z4SdXVWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6Wk-00000001q9M-3JHP;
	Mon, 28 Dec 2026 08:56:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6Wh-00000001q8Y-0ZA7
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 08:56:21 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p2433495489
	for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 08:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=EZMJiE3iEO1Z8QWT
	RaLUcr0S+Kv+qLGmnckar5lai7bq8KPq0rqFnqhMB28RLk0DskTKnJN6qbjJeeiP
	nFMbsIIZjXpbF8FDvDp3Oa45AhilkGnAmPPIIWxZSXEvdegG00qGi8sSO6Odbmin
	pOqkyz6ljks1YZAefFcGmNuOZcmI1zFkvXLvDWqouVbpZeFu+7iikVGfCnfElH/t
	QEPCFI2nTmRIoklwuUd6HbRb74OiffpMyyAd0ffVO99ltU9pHRwfEzC7JNQgqnyQ
	cAWTNzy+9HC1BtFGYioSdSwaTf3t5s+Tel9QcTJKNYwWaU2Phzkwy4WY9n8mTcem
	N1R9IA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fcrg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 08:56:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so4998064a91.0
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 00:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448178; cv=none;
        d=google.com; s=arc-20260327;
        b=ADS87QGbNTCdEnNQ2umOCNv2K3v9mmFvVekX7BLq/1lZkly/kM7Xb3lMFOwWSQAlDg
         6sfIdv6CQPojkUxqQ80U6KvbC5FvQvxxrMgPnR0F4cRDvtXoj2gZSVCUHXLjvgAyBNxs
         +KAGorMpFv00+Wfq/OQTCqOB60gu773rSLeDb2JMuLtptwRn9CVYB8nPNQYRZaEQfCW6
         Wxp1l8PcS19eb1UpWEyrqx4nA9ZDZIV+rRm8CkFD+J/TiEbCy9j3+F4rtG67eBX2RFS9
         31VVjjYbntqTlQPq/dqHqCfAYzWnKMz8EESVQbh85uFj/IZkrSZsbas0waeI65BDASWH
         2TaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        fh=mixk0AFSsW50KrvUxHA/SiL3YmKUKEQGC1xSHos3gt4=;
        b=O7jhjD7ZQfEmrnK2qVlAxIQ/FsMuHyGtVH3lnCKP7A/UdwdMOg/msU7mGK++d+7lI3
         upunhjMsd+p5LwA3/YAP+ienznMhjmc9EDqXfWEecOxrT+NUFx9Ans+4A5Xwu6ehRI3x
         AvaUNTqLtPgu6i5AHYFkEdsKOoxJwLzxEjDkEW0QWYV12vyYIE9SzyQ3Q6SuzD6kLNqI
         VftpOQa2Az+vJwtEtaQTvDh/y7SnoiNvuL1ixLpVlGk1gYHgDrsok9c+o0RVeq8DsUY/
         KmiZydc8TJTs/HRa4sV63n70+4VcJKldf3VFTVb8S6F7OhpVO7CopG2R30/RXI8taKru
         q+Ew==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798448178; x=1799052978; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=bxkF0vY263UUuGSxMivXvlaxQAn0jRjwHQ2kQ8S1cyYODkIkRSZRf9//iR09ZBP0pt
         LBbbvN1GUdjhAXm4uSgzeO9JXr8rn/Oy2+4roh13bD9hoWPHFB+myhMmcvSNj0Vo0BVr
         5IZXzvGzFmdVx9LmczVvuDElVfGkvLRqYUJBOgGV7BGKulxHqBqDs+JgEM47ifTr+rW4
         vVdIb2lIqwcP7xMQlYPNeje405HF4NgdhMoHg0CKQWpJvZCc4Qrxa/2JYzGNPdYgvjqY
         uX8Bz5xBAAfguvZwxm3QAl7WPbo5RkEnqBKA/8A+vJg9/HibS+83jrmza5lM87jNuj/g
         l3FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448178; x=1799052978;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=bl/uRDdiOQy8YNewdR0id9vpgjyp5kYf7tRqCNFjohFBCSRQ4KrLN8XlrDVY0dcDTL
         BgHXFjnZf8nSZLcd71EA+BOTfyCkACJ5Wvrj/3tRUKFv4N6zTSUITWCOFYfRpaJGzlLk
         utruNA8onChR8URlo0LgunhURNW7ByOLxS35jL7RuYwSNER+rjmW4FBKmTIiiaoLUGEk
         smqwX0w9XV6ybFaSuCOxNfhpHKdI2+67uS0rI1UllxZ1P+XNwTt5Wgsk+IGUEkzoiMBv
         405xYWNlrpZJQVdMj2CP6xdFkDaAS8W7xbwmQ/1NLUJ6J0c/DCbXKfnVIvXb1NJXsbeF
         j7OA==
X-Forwarded-Encrypted: i=1; AL+hErGNvlV+4ROnm2M+OnHOTuTG9+jhph0QgZheOxX7eyNQJEiPe4yp/6Um5fBOogemvVrJSNl2ERtfr7/ZjwCTfw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEay8PMwB79iCmRkke2rsLSIddOKni+6JkouceSk1hp8SWzrEli
	mQFo4sFILoaK4/DE99zI42bSsICgJxX/Ax7MSPlP3r3cpCnWS54X1jH3KZ3wSizItO+LnHoA2r8
	kL3lXSWyR/BTZJ7BU6xXHdxZlWNFMZtdMWoq33SogydAa0xs4G6ltpfG/seRJ1hgs62ybJ9wY1v
	LdStyuP76NG6asmXrrIfdoQj8l4TKCzvtV0o7LxRpaHKO5hIzySw==
X-Gm-Gg: AZFdTZdELtHRPbz9ixd5hLVug/iVqZxsGIZcc1Xz5xcbZgJ87Zona8pI+/hfUeSUKfW
	lixaiEndOuUeXdGX/GJSX5XNvF74z2vKYXg2PK6HWBi47PuR3okZG+SiVKrjl6iXI3obXlBq6g0
	+MM/JmjSBW0VvAWJ/ZDvi+ZyEOd3e24IutFNBK+RxXZQWaa+OYpri3PfSO45JWbm4PeguV
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr14626656a91.38.1798448177506;
        Mon, 28 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr14626624a91.38.1798448177030; Mon, 28 Dec 2026
 00:56:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com> <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:56:05 +0800
X-Gm-Features: Aa3M54olIrouEaMbNjVMhLWYArHHaqXT1E35apTXOl21XwxxkPjxqXOsbT_2p2E
Message-ID: <CAFkd8hssezaAwAaV8EpObRsPYKhL+Rs++WjZJOhc4b+T_Jqc5A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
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
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
X-Proofpoint-GUID: gLFpeF6PoZoueTTyFyZY2ER8lO4OWoZa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX60X7odLXZ++e
 PPRAAYhD4Ztn8ONcEtxGL4wVBZgoQSLWpeHjzkKgmgZhtOnsw0jOOYScA5Sz6O/BqGGdu4xXUPs
 pR+FjWpA8akyoMUMmPn5pQO+yqS6ov5oDB6Ddk+aIphB+zdn/HoSGH8lS4iow6lQ9D8jRTBciH5
 yCtlIqxaIQiUjbouyf9QobJfY/zSctTmd2BATRMb1AlP2E+xWnhlL4e3KL9lE66/IQYxYGIua38
 eDoNyl/2aZYEE0OXHE22qY0gfdv5pYNfWtZJVGEwhDc/6Lp1P9JDBakSTK28Ju3bkoE8Cfftbhv
 DmC4IWLKUjB4GM7whtpkTVMTJ5wc0fTFxDWK0Kxf1rc9vJFCNKizTdhyAWoeFjSqHBe1v7HL/gv
 fN+PC+7+ud6Veu9SHSDue5g5PYZsaEHOE8oP/c3O0UpUoJeFV4JxWtJPHwdMTM3lHFWI+rO+ImV
 qsrFX+lhkHB8TCY+QYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX8mEvkghT+nDd
 cGsz3pvwBVDNj06qEjWOroHYkA8EvhZk8XXVsnmmEvZ1w305jdQVnbP9Ev17qt7GFTrov1Ka2e+
 i9ffM3GUsCV4267DU+dobfPesr1cQqk=
X-Proofpoint-ORIG-GUID: gLFpeF6PoZoueTTyFyZY2ER8lO4OWoZa
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b322432 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=JN-hf5tXmoubMetvxQEA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005619_184040_FC4CAC0F 
X-CRM114-Status: GOOD (  18.09  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMToyMuKAr0FNIE1vaGQgQXlhYW4gQW53YXIKPG1vaGQu
YW53YXJAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBRdWFsY29tbSBOb3JkIHByb3ZpZGVz
IHR3byBFVEhRT1MgY29udHJvbGxlcnMgYmFzZWQgb24gdGhlIFN5bm9wc3lzCj4gRGVzaWduV2Fy
ZSAyNUdNQUMgSVAuCj4KPiBUaGUgTm9yZCBpbnRlZ3JhdGlvbiB1c2VzIHBsYXRmb3JtLXNwZWNp
ZmljIE1UTCBxdWV1ZSwgRE1BIGNoYW5uZWwgYW5kCj4gdGltZXN0YW1wIHJlZ2lzdGVyIGFkZHJl
c3Nlcy4gQWRkIHRoZSBOb3JkIHBsYXRmb3JtIGRhdGEsIGRlc2NyaWJlIGl0cwo+IHJlZ2lzdGVy
IGxheW91dCBhbmQgY29uZmlndXJlIHRoZSB3cmFwcGVyIGZvciB0aGUgbmVnb3RpYXRlZCBVU1hH
TUlJCj4gc3BlZWQuCj4KPiBBZGQgdGhlIHBsYXRmb3JtLXNwZWNpZmljIGxvb3BiYWNrIGNvbnRy
b2wgbmVlZGVkIHdoaWxlIHRoZSBNQUMgaXMgYmVpbmcKPiBpbml0aWFsaXplZCwgYW5kIGNvbmZp
Z3VyZSB0aGUgRXRoZXJuZXQgU2VyRGVzIGZvciBVU1hHTUlJLgo+Cj4gRGlzYWJsZSBFRUUgc2lu
Y2UgaXQgcmVzdWx0cyBpbiBhbiB1bnN0YWJsZSBkYXRhcGF0aCB3aXRoIHRoZSBBUVIxMTNDCj4g
UEhZIG9uIHRoZSBOb3JkIFJSRCBwbGF0Zm9ybS4KPgo+IFNpZ25lZC1vZmYtYnk6IE1vaGQgQXlh
YW4gQW53YXIgPG1vaGQuYW53YXJAb3NzLnF1YWxjb21tLmNvbT4KPiAtLS0KPiAgLi4uL2V0aGVy
bmV0L3N0bWljcm8vc3RtbWFjL2R3bWFjLXFjb20tZXRocW9zLmMgICAgfCAxODIgKysrKysrKysr
KysrKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNzcgaW5zZXJ0aW9ucygrKSwgNSBkZWxl
dGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1pY3JvL3N0
bW1hYy9kd21hYy1xY29tLWV0aHFvcy5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvc3RtaWNyby9z
dG1tYWMvZHdtYWMtcWNvbS1ldGhxb3MuYwo+IGluZGV4IDhhZTFmZTNiZWZmZC4uMTFmZTc1NGRl
MDNiIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3N0bWljcm8vc3RtbWFjL2R3
bWFjLXFjb20tZXRocW9zLmMKPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1pY3JvL3N0
bW1hYy9kd21hYy1xY29tLWV0aHFvcy5jCgo+IEBAIC05NDcsNiArMTExMSwxMCBAQCBzdGF0aWMg
aW50IHFjb21fZXRocW9zX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gICAg
ICAgICBjYXNlIFBIWV9JTlRFUkZBQ0VfTU9ERV9TR01JSToKPiAgICAgICAgICAgICAgICAgcGxh
dF9kYXQtPm1hY19maW5pc2ggPSBldGhxb3NfbWFjX2ZpbmlzaF9zZXJkZXM7Cj4gICAgICAgICAg
ICAgICAgIGJyZWFrOwo+ICsgICAgICAgY2FzZSBQSFlfSU5URVJGQUNFX01PREVfVVNYR01JSToK
CgogVVNYR01JSSBuZWVkcyB0byBkZWZhdWx0IHRvIHBoeWxpbmsgaW4tYmFuZCBtb2RlIG9uIFF1
YWxjb21tIE5vcmQuCgogIFdpdGhvdXQgZGVmYXVsdF9hbl9pbmJhbmQsIHBoeWxpbmsgc2VsZWN0
cyBNTE9fQU5fUEhZIGFuZCBkaXNhYmxlcwogIFVTWF9BTiBvbiB0aGUgQVFSMTEzQy4gVGhlIFBI
WSBzdGlsbCByZXBvcnRzIGxpbmsgdXAsIGJ1dCBwaW5nIGRvZXMgbm90CiAgd29yayBiZWNhdXNl
IG5vIHBhY2tldHMgYXJlIHJlY2VpdmVkIChSWCByZW1haW5zIHplcm8pLgoKICBTZXR0aW5nIGRl
ZmF1bHRfYW5faW5iYW5kIG1ha2VzIHBoeWxpbmsgc2VsZWN0IE1MT19BTl9JTkJBTkQgYW5kIGtl
ZXBzCiAgVVNYX0FOIGVuYWJsZWQuIFJYIGFuZCBwaW5nIHRoZW4gd29yayBjb3JyZWN0bHkuCgpz
bwogICAgICAgICAgY2FzZSBQSFlfSU5URVJGQUNFX01PREVfVVNYR01JSToKICAgICAgICAgICAg
ICAgICAgcGxhdF9kYXQtPmRlZmF1bHRfYW5faW5iYW5kID0gdHJ1ZTsKICAgICAgICAgICAgICAg
ICAgZmFsbHRocm91Z2g7CiAgICAgICAgICBjYXNlIFBIWV9JTlRFUkZBQ0VfTU9ERV8xMEdCQVNF
UjoKICAgICAgICAgICAgICAgICAgcGxhdF9kYXQtPmZpeF9tYWNfc3BlZWQgPQogICAgICAgICAg
ICAgICAgICAgICAgICAgIGV0aHFvc19maXhfbWFjX3NwZWVkX3VzeGdtaWk7CiAgICAgICAgICAg
ICAgICAgIHBsYXRfZGF0LT5tYWNfZmluaXNoID0gZXRocW9zX21hY19maW5pc2hfc2VyZGVzOwog
ICAgICAgICAgICAgICAgICBicmVhazsKClRoYW5rcwoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4
LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
