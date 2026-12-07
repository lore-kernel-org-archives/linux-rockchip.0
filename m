Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CE2606A32D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 22:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uq8IFtTb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvY6194z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JZNp3u5l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9EtCkJFnMb4lXI3UnBZ7nU1MrrMOmMjACVJMgbl0k0Q=; b=uq8IFtTbXihmiiqgaqb1TPhqJP
	53wV0RSIK3gWq2W6gP1W34bcDgJ3oLWjgp747U2ALy9rhP5bt/eOtEyCbRWvCKdKub8hDZMFJKSbl
	80WJbJyGi/B2AtdXGzLKKHk7ClgrvvObXmvqagEQhokHW81aQiR/j8lhNKR0qy27bBeibN1kb8WAo
	/9bo2FHOeTXb6gKKIfWauNtCi4DzYxAezAGpmn2mEyJo7fcYrE9mTuGSPOkvBMsrraQ97B92kMX/+
	JtfY7K8JVrg+49jV2nWJVtQACfj72DjTDUAZqMOy5BG3Op3wEzIKYzqNAbEYPEgSk7WjUo29jZZp9
	F1nBogSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagmu-00000007ZhK-36uh;
	Mon, 07 Dec 2026 22:02:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagmr-00000007Zg8-1oW8
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 22:02:23 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3Ljm280545
	for <linux-rockchip@lists.infradead.org>; Mon, 7 Dec 2026 22:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=; b=QvY6194zDOAG6vWC
	fWe4syZHrfVPKR0xQsV5COS2iH31gmMDIxkrbMparH2XjDxr/BkETRUZxpuO7+P/
	WnQuOHE+bRnzaVlOAsLJor9tg33cGu6wghMFmbcz3a3JQ/pveV3SLFhOVtSL25zs
	disfMuTjkMJhag6E7Ds/707fYLfYvnAJTM1U0edOZRb8nEudWOTCz8rbxWu4Nc6u
	rvpwomgfJul3s7wkINNx1onJ+N4zoDkF6UczUbB9C83p1AFCI6kGcgGwg9GHs9qs
	lUJZsj/UI+j2Q06Y9nXy00m+rG1e9mYOKnpFtJpKqu1eLBMQmEd8WK46iWdki29o
	qFoGlA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjuqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 22:02:20 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so690322241.0
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 14:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680940; x=1797285740; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
        b=JZNp3u5lw7TSvhllex3kUANijll5I7g44TkNgk+mtjvJTdKj64+ROzpKnvmpEXUexq
         V8lWVwj0AShqj7ulWc92ohybBJBoNdvsmeZX4FDXP0SB2XnkymOk2nGGzNXN4mXmfNX1
         MK/+ST9tUUvuT9Z8CJuYFy+ozs2xIc7PKj+ky+D0vASYS7V5tLHJdFlLZQO2E8hCXNRQ
         9ZIJn+jJzCpQ/fulw1ycEeGCOM87MvYYL9enGWXMHuesGiOAcHm1LasDCx4iJ29apryC
         07aGJDLBnLm7W2Ayde0u7t02M/JImAfm1asEi1xgax5v4RfoYfdvQs/fyYQ/TckylxBk
         bAWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680940; x=1797285740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
        b=jrgQPEG8XNWCSdsNUHPyoEGZTGM+QmkvKO5Lrzapy+d8BXBbrL2I/ehQ1SMYrY76yP
         WvAoMhQGasUwm9rB+TlK6jRaPXunsLEnazORoP4t+nlJp7UoFVy9+MsH/e1/c6jHrvCP
         IHl1rhA706OK6rdazXu66Sxip9BZhY2s6/qA9ZcU8w3EniopOe6E+IKDGRcr4wCohTZ6
         MGeMEiFfsUsU07aZWogY3P22881D2pX50EKMoSuYX+TsTNWt7GV3MOrpGLe7QLeJ6cvC
         I2E70YkG4J2rKWicRv8pbR1jop5RVc+pelqqHencCUJbtctNpuZSdLdS5YzKKG7s3v23
         MC6A==
X-Forwarded-Encrypted: i=1; AL+hErEGsP1o61cieU1X/lIUQAh6Itvxt23GgbwW62bb4J0LBkTyyhsAXz7BgnXSymCq6OpmAs6Dgbrerazs30PaRg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHqkjgEdWn+g0XT8/Ke8AiKVIT4U155clhdQq6pYwbOQo26uNje
	xwESgaiHqzRswnemCD2ZDM/WfxHm9OmFi60iymHn6i6AHgmynFjI7ptYEJRtL2HLa4akvXpCf9p
	9LnCPC7Vl8CHBHPAnNdpDKVspY+qBfj1oKH4d6DSh27vK8WoRk66Zcg3Re1LGqOtGPdKQeccwrA
	w=
X-Gm-Gg: AZFdTZcERzgg4yJFl1njZ77LcT0Ea1AkSEeks6TNAl3spLLm5AijW34yefdxp8P/MGQ
	TTUyu87KJl7iz/fvdT8P7DzOhuueeKaHGzWHmF1ne7QYEhQLJBHTMRD0/U94C6R3/bmsZVq81Kl
	yKkUGY/65/vuyGeocZ9cVnBq7Bnzycxo09TT1hjFv/kBzCvEumCk24edpIggn41eYUjDc6kcNfB
	bckuq/z1GSei9LRRCNtmzSvjtQVKrHMZAjPUSqJa8rjVhiiYEPqwFK4uh2rEB//c986WI0QVhSZ
	5aLZaSzKQxn9h3FPdA+2ACP9LWtUlHPCsFpo9MEy1u9bYH8OjfCt1TOdoqm2i0vxbLQiWfQ2uxZ
	JiYwaW4XkfPcWpjLy5836Sx/clzo7RJU5wyFMAVu3t6BpxybE+k/v6a5KDLw8sAQWnJbgJzek4Z
	J+/tdQgrSUBcFflodwR/4Cf/W2Q+cO3ElyYA==
X-Received: by 2002:a05:6102:4194:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db2009ef9emr3364435137.9.1796680939638;
        Mon, 07 Dec 2026 14:02:19 -0800 (PST)
X-Received: by 2002:a05:6102:4194:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db2009ef9emr3364414137.9.1796680939206;
        Mon, 07 Dec 2026 14:02:19 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm27478600f8f.3.2026.12.07.14.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:02:18 -0800 (PST)
Message-ID: <bbd46f5a-35f6-4d53-8e62-7352639f68ad@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:02:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] thermal: rockchip: Add RK3572 support
To: 1579567540@qq.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX79hdwl30xM+2
 fnS7Sig27RfG4KaZQWCpXfWF5vokITsoKWNpEWVqgx2VfOYV+SszuNRkODezFQQJxZ+C2sT981w
 4ym1hr09tb1auYW1+IFqvRstb74aa/Q2dKFIkvXV/uuxkVfNRoVNBxcBj70Ah8uYxPbs2ETXuVw
 86+PqqBuZWQQyvMG+PztkqccjwWDJNU55F+bMSt2bZDehLtl8uHtnMgAz3bornQDrpjcAwkBA6d
 gBPIAXoO9lC5bkJwBhOhz1/JHe1ZIpAyRgaR2k1nYlL6x3Hw81rZE9UvzCQfbDF1bWfrShuehE4
 EArkwq2WbtDmqJx+7mcQD5xFyKl6dptqvbNZtiPac5JhmpVSBHcWK7wZEh8ITZWmc8J7kGa2k7p
 F10Zvk7djsWVvI5pe4qltWJve94B2PTa1GnqnNmFi5sEV9Lsv2s8wBewm1eios39LgMJOuBV5/A
 iFP4Eog74FlkO+XZpoA==
X-Proofpoint-GUID: otHIH6lFN_AjQEXvxKGb3KRkP95S6Wjq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX7xDUBErhUbdF
 0s4LgDtMWIdl6tVqJijP9P1Pbg+CeozQPfzkqJGbo5ZazMvHcawtJmnN9Smio19djykgRaXXgoJ
 tNW/rK+1mH9Oh9yIgeBVtDsAShEHr/0=
X-Proofpoint-ORIG-GUID: otHIH6lFN_AjQEXvxKGb3KRkP95S6Wjq
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b172cec cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=7CQSdrXTAAAA:8 a=JfrnYn6hAAAA:8 a=dZbOZ2KzAAAA:8
 a=yN63g6Q-IRW1ODs2ZiMA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_140221_582340_3FE6A4BC 
X-CRM114-Status: GOOD (  15.58  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 08:10, Cunhao Lu via B4 Relay wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series documents the RK3572 TSADC compatible and enables temperature
> monitoring for its five sensor channels.
> 
> The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
> Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
> The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
> ports, a Type-C dual-role port, eMMC, microSD, and UART.
> 
> Testing was performed with Debian 13 minimal and Linux 7.3 on the
> OK3572-C with the FET3572-C module.
> 
> Some files in this series are derived from the Forlinx OK3572-C BSP
> Alpha1. Thanks to Forlinx for their support.
> Thanks also to Rockchip's David Wu, Elaine Zhang, Finley Xiao, Frank
> Wang, William Wu, and Ye Zhang for providing the driver source files.
> 
> Raw dmesg: see the v1 cover letter.
> 
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Daniel Lezcano <daniel.lezcano@kernel.org>
> To: Zhang Rui <rui.zhang@intel.com>
> To: Lukasz Luba <lukasz.luba@arm.com>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Heiko Stuebner <heiko@sntech.de>
> Cc: linux-pm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-rockchip@lists.infradead.org
> 
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> ---
Applied, thanks !

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
