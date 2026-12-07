Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5AF606A322
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+YzYDkS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyVGC0rt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF0mPPFG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TFS8gzHEQQgw0pcqfAPg+OpLfSsDd35djnv58ZiSrSE=; b=v+YzYDkSbvEHSrFEYC/T48pVsw
	D1fwJFp/IP6/SUczV7uJ1AAoKOxTA6Jy9zuPOjcsLXmw0s6qQsNt+yUC4x9eY3jR8jwoQIvbtDRik
	+P622C8NaLKxp/omwGmJCvDdTXWZ/xwo0/3dy4si4CMfCd0MHDZ1S40hQrmg5EnRUqKcaw4Yv8OH2
	H7hmTXlXTq95vGQIM0zLI+Iedxynpk41dzp9xus4kaV7uoiWRKE6euDmguoMP/yjaD3w7lVjV41yw
	NcMcvQTbiCg6D10z/uI5V/61IpqWyslhz5exFfu/jhBvHQBFkMyPGWdZrZf+xQuRLNgW5e4dIbTDx
	gz5faDWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVnv-00000005DNe-32s8;
	Mon, 07 Dec 2026 10:18:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVnt-00000005DKw-1Kcc
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 10:18:42 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kR8P333847
	for <linux-rockchip@lists.infradead.org>; Mon, 7 Dec 2026 10:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=; b=YyVGC0rtBxi40uVh
	g47GDLuvVt/MBDaJ9DTQsnySK7/ZS1YYFH3gxKeYCFb8RkJeslvQ7C2EkI49VHU2
	mu1DqW3h3e6itbSR+mEbRBNI+56fBaQJbgbvsJAHFQfgLdCbh7x0RdibjNF5GcgF
	NpxXXNsZv/YOh9iYQheyRZAAcb3gYkT3gGEnX7GcUAyKpET2tcMlwrD1wLTcP3QL
	wmaP8Zxp/WUVpSrPVrPPKzUVprh0RPcosBMpVku9HThgRHxPTLowYxIFYLWuQ4j9
	r0jBbKI9hXS2G+QPFNNoCcHbyAH8hDkwxz8GtOwsF+aKUAwG1aqGoUTHM6BMqLVA
	7lPa7A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h0g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 10:18:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a75bc3ba8so489538185a.0
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 02:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638719; x=1797243519; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=TF0mPPFGkJTzEsGTEcFbtFT42jh6uj/80S8EIqWGyFjcTuMOkv4IVWrwNKte2MY77o
         fuArN+YLnKap0qZInXBmLWWC8bI7hoUyX8jMFfScRU7FQRny8ywsuwUtfV/eyTCTwqWQ
         NAnuTsXaJiGeRerEoviiokjcFHups1jcZVh67w2RLzzjPk6WkXDqvRewHahITg72SScQ
         gA1x775TscWFWhXT6Cx+AepG6LDyPcTOe7wkdeFCaZoJryOiauOWn+zeWLz/uX9xRS/A
         ZJp9u1fyurQTCSZ0ftarJkH5oKfbVesU+4yieJhilmROoN3BE3QUAPYfGyDOhqoAxCuX
         ZUEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638719; x=1797243519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=GseJr8oeVQHWfYWHNLjN4t7vAauUMH/zgm4su4bmWw5DXR9DaK2kFOH5+d4nBFjVy4
         CgYznuRJV1RJ6M8gT2hC8B2FOWsypDs+2HkRcRNrteG0kxS8h2rpFiK5JLawRQl5E3dm
         y3CN0COIGIX1zvm7Q1ZhQ8pgfnECfjuYgoTczWuPgBFbNe9joPyCFxM4Ge9p9v3/eoUT
         UbI2U+koEs54m6Wqg/s+8a2Pt1huErYIvRw6t0l1OpQu0M6MxHcfp8MT8/uXrJOjLpYc
         LRddC+7v2GSDVdo/BHpWpi976Q84VzJ7inKEbudyNVE4gj3bUS5qqvb2MBWySsKFqsBt
         dTwA==
X-Forwarded-Encrypted: i=1; AL+hErFp5J8FBgcE+EAsgU5ofqkt8XRfsmRuTwUN+eWQvJElbOaNheIaCAI7kaf+9DvVCVOdul/x/NWITKj+yJG0RA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+L1SGRfNkywAkjoOCvXgJN53vO92nmNUJiVksLALR6B2iA8M3X
	0BsvJLAAuukYLin5fM7Hbhm3INTtVFam1HBB/hA1hRr41W2zpZkeCtoUhxQWIkul983sNh9SK9K
	87ZbQ7etJ/KZNYUMnnLAy7sgnHrjSRQDmBINfT3HylhDC2gUnp7vO16rWsBWnq6SYozDwGIxmdi
	A=
X-Gm-Gg: AZFdTZeSmC/FRwkLQW8XYcOD3kaH1x7gKoGIutQ6AC1R5XIYHSnzTMII6FJvC724yqt
	Qb3KBiT8NnK5qoKIFHmGnyxru97+2QRiRnbZzXKz5CpVHUM6EJBTPptd6ttUP0iXPOEqbUye+dF
	2/HPkQpL6D9ieZyBJZVdGoRG2PXsVUJYyDlFvuVc2iJWAjOmk8g7UaX3cYzG8ABIWNDhgovbQmt
	HQEZHvgbO9COE/VwtSgENNNQlBJHw++Gui/M7j4007hKZ93tiPlKJG+YQBhqeMo8+u5lsOTX3Zo
	aOjwrSxRWEhMBMelnBnZcIlFC8vJ1BVZ8zbw7BK3+jZdWwgeT/lePg7dxfAStE2Q3Jnk+qSqkOm
	By4Fbl5NI336yO8ptSwG/c1R+anAcyE6GEKDo6Vvlxe1A6wkFqTbRgxjpqsNP8hy7Xq5Z4nlSb/
	0GMsXu27CDWySp1GDAuUylns5q0iSn5ek1LEdB//TrefBNSspS3PN7f70fPkMWbg==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523229585a.45.1796638719570;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523226585a.45.1796638719123;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm263304645e9.0.2026.12.07.02.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:18:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Cunhao Lu <1579567540@qq.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
Date: Mon,  7 Dec 2026 11:18:36 +0100
Message-ID: <179663871345.34589.5703432060919868148.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
References: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXxHSWyR1cmL3/
 4grZYPEN4EEXCyaYSmmONZx7xU3/r4vkAFwXNwJ0t0zb7HD81S9BD6GflWhLDErAbI+bQLm/9bD
 NFv1j3d2zcsdShz2JnT6/A5PfqgeQBR0S3PTm2Jo6fOtPvQJ/fZZeeesfTYOkdw4rzM6aILmxeG
 y2bUyEEJPKYLTZaPl8Ruz7Dsmaotge7Aro8A0PcT22vsakXGtGkguEazZy6o5lJ1gjsF1Ao+T2q
 AkUPcbfqQzPxFSSO9uBlQZWWkk+JsHHKRzu0yJMfy22bhp6liLSYGVLA2ZCk/mM868rCSQwmIOf
 +bF8LDtZ0+V130b4uQtk2np7AI1ChM1jPJ8AT0BexsqysxYIyXP8AfKB9ddtecdBbXXfTQCtE7f
 z3jdTVShUxMQukWoW3S/g7QXK+h8Jso1AM0T70msYHpPm0gSQqrJZg7iNheSo8CzTL+zBdWYWkE
 EBP6HtCbdMoqhE+Co3Q==
X-Proofpoint-ORIG-GUID: M6ZRaV8lygavrAqyIEmVpLa1u6AUW18v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX1HktJjYbuVKA
 g50LF+3eb6a9/gmHjH/KQN1MAEqd2g+eubtf36JlhjAqynBARuXOp7pZOWJXN4X0XIbeHBzN1XO
 /8zagOH4OErVxUawNMNjqqdO3gEC3Ps=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168800 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=niySDSfwo0SJVJIX-o8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: M6ZRaV8lygavrAqyIEmVpLa1u6AUW18v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_021841_474279_B5CFCA09 
X-CRM114-Status: UNSURE (   9.83  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 10:32:48 +0800, Cunhao Lu wrote:
> RK3572 GPIO banks have four parent interrupts and a separate debounce
> clock.
> 
> 

Applied, thanks!

[1/1] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
      https://git.kernel.org/brgl/c/65a35454e527d065579a56dea1dc625a1916fd9a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
