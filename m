Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0903D606A336
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09xFH/vE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlcSvSlH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dWXciPS8mM88Kt5IL7bRBtffgj7uNYtYbrS+p0OyE+Y=; b=09xFH/vEwMzyWkWpAp0R1R3RxX
	qQrGo8aAT9cIZAfzhzNgNIMwjcRvk2EGmnewqC67U0PbjDMlTbrBKRFAZNWEI87ZEzV2kidlFLWnI
	h9CxupClKQDJsVjM5on/RLHbIfw046ia3u0kqG/CuvwAuvN7qkFvfn1PQB5FADw9wjcHnKAyEP6Dc
	SUlFHC4wkJcNH4hVa9tSv7wmQuqohWhEfsxPP+QotMdDKK965Mm5bImdXHxdDuBZKt3IEw4MQpRLT
	69wHlBGgilcuk2v5/DQYOXBLTapjZYaYuOkn2olGT3jOkwk16ppWYGlgpV0aGwKO5yLezi+pU0n7t
	zAvXLwug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYdp-00000002kAg-0rFB;
	Fri, 18 Dec 2026 14:09:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYdm-00000002k9c-0D61
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 14:08:59 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfjB73727253
	for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 14:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=; b=SwPuMxGPRkB5OXZX
	NDul2gQM7nCDcZIjXY2kYo3hupGFzn12283Bw1NVfL1UxRsuX8hBRLG55WDEUNiK
	VYpnSZSrdAkXrbZ6RQUH2YjALBVL28YIpV8ZefuSsARXdDgm0l+6RV6uPUIkGmMb
	SFAvoiaWAls29ger5ovN6sXY/R5gwkVKmF/0xn91UuSR0EooAk4FfhQQavJMjw7d
	ok9KztDQfcynR0N3LGBpQB7Bo1LFhLefNcoG+xrOn4etlUjawVXOX4FvYsLqpFym
	RBY9OoRpwUK56vcbpZREXu047VNvWl1pBAkcu6tkj7GX+xcaFaUVUMemU0BkY/5E
	dnW4bw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9t3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1d4045c27so840e0c.1
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602937; x=1798207737; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=GlcSvSlHz5S1N7bWDbogvlQveTCBLZ7g2Hnr0vIatGALAiq6UClZBED8CrKBJJO/16
         gh3CG08I7JKbm8P6sgPQjjWcYyc8o2Yv2OX4Lnqw9qIk4I68WFcXWgnG+9oax+kt9by1
         MB7Hh6D5KcQJVyDKBoK3Jk4VrFA81ETDL46xIbS2/JFjLwworreJXZghGIraiQW/I8TD
         M8EgTDm81b76RjwyJwsrvoWqXkchTmOxKif7wfNQrYbDSIcpopL1ydJvRjMsyZHr8civ
         HUmWuLLNyhltHrRlh04GaYOSE55mFaNBSkhe9KHKOFfxMi7FDf2bdRm6G5xYUl8LTIyv
         u0XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602937; x=1798207737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=n5fQe7UJ1ygJwxIcUtD/0+BZL6QAs0tXBcmbezeiLHFiHDpf16EPwZFBQ8cTn70Hrr
         GKg8GptSFrgbE0lrO5o5DK0TVIR6GDENmzcwyZu7iqAe6vzFrSSE76sstw6xXYZkCRTy
         ocqeRDr9B2C5SQkHm3HY6ERXvEh9CdwxBv36jIkt6E7AfOw44D6Ve+W/VJQlE37LE1Og
         yYnkdCwqswLWIWgRBjpXQIodGo2nM2lSimgn1RIVx8YW7MmxCGydGhsBPxqyB4BhfXE6
         LwcKWosgLUy8ejORKQDoWSecoH1SgbBaqUH3yRU2pGH3b8Cbkv6bh5uYW9HTy7dfqkKL
         Kz7g==
X-Forwarded-Encrypted: i=1; AL+hErEAJtAJ9iA7i+VNRm6nnIOluJs5bz4Vti6moEYafFHqLmAFQwK0qanTmJaRqpRgl/HBOFepcaxZuIer1hfxyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhbvGDbO+8848wliqwndvj0sy2KVH40IA3urXGkhytvu7A2igC
	f1b4V6kM/aKmqIVN0GAbDKqyjR+SvVKbhU/2uen3uIrQGvBYCfUZhP+D47ZJX5jI0ITpchlwL6n
	z/ZKRskculYJ31c+AlgXADen9Q4GyvuhRMB4xJs8/e+1HafLPpIALf6AdPKedvVA+VTg3q7V7rF
	I=
X-Gm-Gg: AZFdTZdb/U7g361ldh1hHxTB92uRjLQKrHmjzQ/dVUKVqUxAa/xe7cjoytWDPAQKjwQ
	ttoELt1wZD021ANRTOZ4B2dsHkIPYQUxPRyEiqUQgjL4kUQRObj8iCVSnCCRei5MG31us+0V7j9
	XnxvaQrmQE+1lGdV/eWEX2yHZ4QWUNXHvHnoKdxxnxoCEkEyn8eRLdQw/ZxF48HADyYws+/E4UG
	XYjBYNh8t8lb4W1txqQKT0fQb2llqpyxtcIV4hvSFwoEHFbj2MAFsmUN3Kx8so3T/n1NEujqCMo
	QKbj8q9rzjkbELJ2LsByT3NIUOP+oEA4kYTSr6RNyJmyshBR0RN4YzLzOaYV/7vlblkb6VhAw2/
	QSu7xlYmEIG8E0bppSY5v/dTBK/v+IUJxIs1uGgAUtpvplnaycKbHvCxhAUqwQvwizgYO8uvWgM
	cp7V9uVQ==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936508e0c.0.1797602936558;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936432e0c.0.1797602936006;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm18159766b.37.2026.12.18.06.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:55 -0800 (PST)
Message-ID: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXzGmGVrFPGeN9
 DGzarEqR/2C6SWGqUR/+kkUXsfYwDDITKSfazU8NfgHjk38P8ZSKN0yCkJP/Z6HcEoOftsgTEUt
 uShm3q6fF3+dQni6gdh/ZL/TBOPjn1SikmQvrleL5uc0Bhv2hpfGUJG2nL2HxSOJyHwa+jken48
 lE4pRPN+fcXHHsdb0I3+ALxqo7DDNgoQF3YZgTTKydCc9/xmal5ME6AD7ovWqnSTBK0kxRHxXiH
 x0Xlzq2/gq62mrK9svOKD3+cLmIKphGFzyOwnp58MdLRxU6yhkLvHG6gIDFzU4DC0Zf1XlYMTym
 DNTmD60dEO8mpPx57A9NNMtKXnzIJ2IIQ6U61tJbxYsoM6ujrx/GKe6LiaYWRUvduQ5+5yEcM8+
 5pXWWX2AXIXKkIqCJv6cda2u9k2LmHXYFq7zpSs1XO8sp2k8bgmiYH2NaYxYi0Ml8qmSazmKtfm
 5TlEn0LOguySDrVasyw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253e79 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=e5mUnYsNAAAA:8 a=e54U24X_J-Gu5ZCBGYAA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: P0mI6ALgbh82egmiS_L9YNBQK02nWajU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX4pCxzQjd4TDV
 mBGOhv6MWqT9pJm612iGa31jOi/Jh11r0lZrOUKKUTcnrMD8JYy+hbMH6MyB01Zeh3wMGZ8bYwc
 NvxE6l4X9LHokCHv6Jk/LJ7tSBYMNVA=
X-Proofpoint-GUID: P0mI6ALgbh82egmiS_L9YNBQK02nWajU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1011 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060858_124164_E824F9F8 
X-CRM114-Status: GOOD (  15.12  )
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> V4L2 M2M decoder drivers have no automated testing on real hardware, so
> their regressions are found by hand, if at all. DRM has been running IGT
> on boards in the freedesktop.org farms for a while through
> drivers/gpu/drm/ci. This series does the same for the media decoders: it
> adds drivers/media/ci, which builds the kernel, boots it on boards in the
> Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> suites through GStreamer and FFmpeg, with deqp-runner comparing the
> results against expectations kept in the tree.
> 
> Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> Both fail the pipeline on an unexpected result, a firmware crash or an
> IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> firmware crashes at random or too many results still change from run to
> run. Stateless decoders only run through GStreamer.

This is amazing, thanks for pursuing it!

Konrad

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
