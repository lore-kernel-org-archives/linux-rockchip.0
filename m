Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D262606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 22:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ne2wZcRu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MjU2QOp+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Inw0cMGU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mp6GpPYQp0iBh4bxwplLCaRcvuM8pLGrirfAo9u8jIU=; b=ne2wZcRueBIe3DepdWbMze1LHA
	YAIvDA6WW7tsVm8jFVZbWZ3HIn//FButzBeQpCUm9rYpomG904ghhxQY4NojTf9yxC+pxEZGgYfok
	WA3Bi0utgdKPj8q53PDp8oaip3z79J2iNKxU+dmzkvZNsFtiv3B25TuMIXIe+WX7nwhbH79iq7ml4
	13roOVWTZlcigSgMOh2ZmTU19BCbWNrVi1utPIykThOZEVPtFRRG3/CyJ6mD+Ofs7CrOA6lRwASj3
	uNPyz+fmNGaBNIxpOE5kF8wTyXcJ48vp3NCLmmAugRtgSY5r/pTaUDL6mfWgcdonzvHVqqOWHxggu
	UhVJ5rqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagl1-00000007ZL7-2w1o;
	Mon, 07 Dec 2026 22:00:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagkx-00000007ZJp-1PXV
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 22:00:25 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3PWK2264158
	for <linux-rockchip@lists.infradead.org>; Mon, 7 Dec 2026 22:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=; b=MjU2QOp+Z1gO9IQw
	3Gd0DXGLywQyx9fpUQX+9su5Iv/+RqKYkf38vCJPecvd2UsvGOZTeg4QJfLWNwio
	glmcSAPuQ3PwQfOXfZP9dlqTT0YMRDhAsEaje8rdGNsMQCFig3kMMjixLFk7tE4X
	neTrxNREf2tYG5RGdqJbeTloJulDgMI4TI17jUv/4qNxOmYAzxdFaZwghCNKIXtp
	6pzMzWPu78/R8kYgeh/+06Q7RrC/nO8YQHHNwk2M010Ln4MQ6JZEPluGYUs+zUIs
	BMnnhVBp9nMJ/og3ntg3pE3o0jlJp7KA9oJY1fJ7rthkppBbq8G6lELF5iuNmsm5
	nvhX2A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j38nrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 22:00:19 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e93ada888so208195241.0
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 14:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680819; x=1797285619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=Inw0cMGUVbT9GohAXSrlvKF7hcIcE1kX5Z9FcQ3pAIPD/rPhhluU1/owrKj4HkQGe/
         /n3lGY25vpgZfxtljcjGFcpgHmBbAihV+SYC5osVNCFdm1DaDAB58ka9uCzEoucrpAzc
         Z5VX44Lh2X3OASLr/APHUa2cROG2jbbfp485lSwl4kAl0VCH0l50MM1ZKfT38sCGYluS
         DuAckFMCnc3PgNjUfTXl+vRpGSLeCRWgGSHSljNbokJpirPhw4w6nCufyUe9ywBmKTNH
         O5Al+pDMuoAn06qjqQO5pZWEimfizjHe06xGX4yqf/E3GU7TTvJzkqY3jdjZ9gq1Q+gv
         LR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680819; x=1797285619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=uwpVYkwoUSMx2pw7Yl2ERuVbIkYUfVisXzQAx4b4RX71vBPx9CFlFAVzvLk4JEgadO
         5qjrURqTa6EJBFuGzbKPRyPl5z1EU80kE6cyP3YPl25dlav5c0NeqzxJSpBnnufQxdIg
         Z+1Nf78+mXN5uue+w720lerFzim+C1+vKANqhYDWZvKVczmARlXbGj+lPMBZcIEsz/6M
         hunLyRCzWVBqOdJSxtDHQKIC57jSqJ0ITQkqtDlGrkBVmkVZfJaNMpXhcY/hx1niMaOK
         ZS/Xv9YJR0jeHe6v9ZLZyUHbsXCAy3zjTmaabge75YQ4rebgsGm/3d/qW4adXqdVwbhJ
         B2bA==
X-Forwarded-Encrypted: i=1; AL+hErGPuA+ir/VqbjWlh3e73xLPExEc0NvL6Z9M6CxSyRwxxItZozEtVvbA+9woR5Df5Abc0r/fREiJz6/15O2EXQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGgIDsaziSQ6E+7QFJqhB5k/m5/TeurTjYRFJGSv2Aq6aAz53/C
	zkuJRQiPp9QiiiHy9hktrbi5yhu1KLmZp0exrVZP/8zynwJ1/SXX1ysZ0Zrtk00xagPqab0oyJZ
	vWc1p0jLLbCY5e0/k0MpZaIbviws7tIJizO64LsMAiWddYhpJF8Mc1qVobyXQXli/3GHKDnUgtK
	s=
X-Gm-Gg: AZFdTZeTliLxDekjU0kt7FMsuWHZWENPWh4gXXWzx7XAlCJ4vBXMzoH5ZGpI+QjLnqk
	eDC4GroDMSyeSSUPQ929rUbD6aV5CKRZQ46LNiejr+KDZsQxVir3drm9W7fEYZDUoKyDe9eGhER
	znwxejHp6zwGQu7tgvbB7JgrgUoerbTuKKT+6cHyEEYIS5M/uTfRYWcY4tymkHqjK1qTy8aa2ZW
	FhOVow3FIq/UzJ3n02BFaiwH2/cIWNGXgWAfU3yp+mWuOd2b9tNGENO37eJmhJfm40OZzk3yDxt
	4j/QK3yphHkNrDIW82M45mkI2C9Op8mMaqFgzcX+uN7wBrRAdrgUYLkpwQmBF0nPvr34Qyx92m8
	0G3lja82EhUTcRt9QwCKqgX9b5j/MyWzsZB6TNsdHrcnGbOGbSFdFdmZRVtgaBoBR0xJHOeRzyo
	kouYBV3oFQ4mvfhQndae0AGHn65Otdd/EQDQ==
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648343137.41.1796680818982;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648298137.41.1796680818312;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm26579069f8f.24.2026.12.07.14.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:00:17 -0800 (PST)
Message-ID: <34a60033-cf65-4d7e-a21e-ac3a72129959@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:00:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] Add RK3308 TSADC support
To: Christopher Hoover <ch@murgatroid.com>, Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX5SaWTJm9m/U4
 wWg/ovF33F8/odbX3ESLBFDMIPMBn8PwpkdV0d4GAdKQczbCkgoVaFo63Y7aniQyY/UNnziUkxn
 Zo7sgT9aXLd1y2m1ubRdhMeKXfKmFh861S4JopLQMaL072diZwFb93yxSBXzahXrCl8B7DSMFee
 GzFbVggxfglpo/KFmx2S29YNv+yko19dL4GbUPHV6dRdWRdnXJQRdpQw6zSuGalc0SBNyh4ITxW
 pn5+/o8Yheix/3q7ynLXkN2g+5ZBvqOxWoAODjYBq0kXSJpclUbYn06mUaSrLQtkfktb40EIruu
 mCMdsEfKqVxvmbTevITVrnQqEHbetBXuvLizV/N7Pwmh/M0rIG+ANXxE841MPPpxAiy72jyl20J
 aFLYcsiUtNKmWqiqaHnrFyz2PjghuR7/JXBO7cBROEtwcKfK00djjvWc2+4jbWUbaFYWt5ZGNpr
 /GSJE1QMXHB4f45AgyQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b172c73 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=eIi_Q0kqzExiAt-39d0A:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: qbxxpDXZOjbxXvgHChlRW5mq_GqvTtb0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX7kyvuiS4XMnb
 65qCNIOmEuap3zWsize921lZ6IQ0gMejWIClrKYv8rpjpCnF6VpymPs632gE5MNXRtCqn1UDfGs
 3J5zY0ZrbYPArS5qjNjEaB23My5OAe8=
X-Proofpoint-GUID: qbxxpDXZOjbxXvgHChlRW5mq_GqvTtb0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_140024_425887_9C8F20DE 
X-CRM114-Status: GOOD (  20.34  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 07:01, Christopher Hoover wrote:
> The RK3308 TSADC is not supported upstream: there is no compatible, no
> driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
> with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
> vendor kernel.
> 
> Patch 1 adds the compatible to the binding, patch 2 the driver data,
> patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
> patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
> for the thermal tree, patches 3 and 4 for the Rockchip tree.
> 
> Tested on a Radxa ROCK Pi S V1.3 (RK3308) running 6.18 with patch 2 and
> an equivalent TSADC node and critical trips in a board DTS: both
> channels read, in daily use.  The passive trips and the cpu0 cooling
> map were not exercised.  The RK3308B variant is not covered.
> 
> dt_binding_check (rockchip-thermal.yaml) and dtbs_check (rk3308-evb,
> rk3308-rock-pi-s) report nothing for these changes; checkpatch --strict
> is clean.
> 
> Christopher Hoover (4):
>    dt-bindings: rockchip-thermal: Add RK3308 compatible
>    thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
>    arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
>    arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
> 
>   .../bindings/thermal/rockchip-thermal.yaml    |  1 +
>   .../boot/dts/rockchip/rk3308-rock-pi-s.dts    |  4 ++
>   arch/arm64/boot/dts/rockchip/rk3308.dtsi      | 70 +++++++++++++++++++
>   drivers/thermal/rockchip_thermal.c            | 26 +++++++
>   4 files changed, 101 insertions(+)
> 
Applied patch 1 & 2

Thanks !

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
