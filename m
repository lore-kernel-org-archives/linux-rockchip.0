Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A89606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 21:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vNHFrB+W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SW7KujOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZzyWvO2GmKAhxs5UL1YuhMsby42j49VrPKHFCa5LIVM=; b=vNHFrB+WMCTSeH31xgYkN+OcKS
	zwgpd6B6X4bs0k5027ofFTksTd2N9Zh7NVw7lVf/Z3Si8u2BHi/FV1dhakCH4VtxKNTsqARVhQq2q
	8Wn5ZfyN7kzwcE/bHj905g+u9WMjQp36jtk2azMrIg7SVIbPuzuJ1sY7iL8Xgdeng9tjeFRaZSP7f
	N+2/5TnRSCqU4fiK3PqrDleIsW/EpqWxtFZZHn3YHQRwBe2LhGGZnzKINd+9aAogNs6h9lBilV5s8
	Mgm/p5lpnzUx15fLId2E605LGSQRM0t6YJy290wdIKOqbgEtBmaN+wZo5X/QiAXLWh5X6v7wHRMFI
	m07ZneHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvPw-00000001Ioa-49Xu;
	Sun, 27 Dec 2026 21:04:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvPv-00000001Inq-0gLS
	for linux-rockchip@lists.infradead.org;
	Sun, 27 Dec 2026 21:04:36 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK0rET1977296
	for <linux-rockchip@lists.infradead.org>; Sun, 27 Dec 2026 21:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ztLyjtT6SpHzxTA1/+v3R3Md
	07Foay4psMCfWWUQ4r4=; b=m6q9Bl1QX97DV1BlOFy/6fqS9LflJpoaLbIzTYJk
	zWy9H5QhjxYDaXMebKjyRgC45nurk8Vvco8m3APpyLUuIa6QcvSHyod1u3CoT7F1
	micw3XtByf8r5pG1ajNloynMfPUStkibros2COslxXQI9h+CJ8rwif+qsm4c1Fax
	2MEdlmVQIaxmDKgXY5C+glKlgRP+cIqM4Vp8e45jpDsjXfxs1s7vCI6kqlnLNnCR
	sOtiq9jDPItRM7IAWuE9YIBKe/lXk7PHIhOhhyDr2xspdOy9iFJce895nE/AagO8
	qCFm5x5cAkNRnNo4Un3MLcOK6Y9otArZPYKRxcrU+DBxCQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb8xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Sun, 27 Dec 2026 21:04:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso288724185a.3
        for <linux-rockchip@lists.infradead.org>; Sun, 27 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405473; x=1799010273; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=SW7KujOTUOCKgsX+SuugEcck4nChuds786PEBLoFx2KCrt0nGlA8fWxvltOsJ7ZXuO
         eSPvHKxnOcO7My+Nn9M9SH9oHPQ97mMUz6ExrWwBhw0loVWvppul4tbqxog9HoHdGRxD
         TiJlYHSlcb02cwPfPMhS2iMo8SuoPcnNotWqhurs6pkHjZP/jxlX2h6RxGW/w6a1iRiX
         yf+NrqRVBGsjd0ZB42mmSfLfKj5wpV9RF1Wg1uAYwYA0RRBnGqbJbnMDpMNpP1K77jD9
         c2fSKxgIzzz7USCAlcntv2s/kmj1GOGhUE7rMMPJkstDyn6RzIqB5Aj/zZVPCIBRZNJH
         gzvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405473; x=1799010273;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=xF2L3SkhjiCgqdr6EzF76H/LKfJymmKdGTCEelT/SZ/kVGjRN7TwR8zgZLbSUhcE8k
         2HbeKn4KnUMgZgyomViGWXhOl2CdoT9wi8qQNBHWVEHSdwNa1ecIqQZKEr6rGYh3jE2v
         ZnXLXGdBAY7xXP7KP26bFh+wf5NAMQHInqT6f/I19KHzEWC/dkot5icd1pWjJVGz+9ow
         O71mWDkGI7aRtKlEENxCKB6iiTvSPYgzP70GzipXn9mLIPZDAIzw4OMIMEM88zqZCL2d
         CM6FArYZjiADGYBfzjQr7Ie5TgTRqVWfsJcRSntyv7rlk/lfKtn9ftTdg1IsVfU3jc15
         NPig==
X-Forwarded-Encrypted: i=1; AL+hErGC9Mw5kUtTxXXuTSLD1Uj/prLQKyF9tpOMXypFZW4rB5TKGzS54iMnFPix26uu5g68O/P16fJqbNZlqNOQtA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEg9OeY29QeMcwjn5xVLaIzDcNUt0UK3v9Jwks55KpGYY3xVrAQ
	G8SRiCQa/zq04iPVKEgF8sL3jvKOwenjONFNJ+ovDv8Od93fgf7ceWW0fdFB5QtLEw4xdvav0UI
	kpc7Nusldc6U9qsUWS4BzUJrPrcbqZ9B0kxqAv/z/NTMpInqEbQGCSArf4nhoXQNhoARqCnlBwa
	8=
X-Gm-Gg: AZFdTZfjiM3hGeP2IFh0XmwU31OGRzBBpQfabhcNBpn+4SjqIhjmiuknieFQRsCqCky
	TApFZo7hOoKnAcEltsWoMBg4ZNFDkJYwl9C70X6y4GWPIrwRlpiq88GC8L4GZHWYehi2QAhYhUC
	TVivDQEUV9bH4tPa3YEPvGyafiLOwVlCz2BcO8rwlQAkLEWCXRa+Wld7nIH2b7MnpfywTk0yzMR
	O6ynRYvrcoJDfr8ZK4Z4nSCfAniHt0GTvqnmGh4/jKi7kDRny2k5ZQqdFWrKuZD4jm2EwlcOyOy
	T+sP+2HquNo0c8P8Rpt8DjSrs+cGCogL937aONgIF1MOIXhxN7uulwudyijc5vD32RYb0KGEl+e
	Y6wZ3ZvfvbzvnEUbIPKzikSYvCAr77FGCOjtWxJ3JOrPAIAOJK3/+VCrMMSuPcHAcOdam9rHhSy
	s5qG1KwUSnp2pwNe92wAYh9XxhMnrxbAzZgVCOXuPcqQsE+cq07OPtDi4WKF097bzb4ZTT6v6q
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936061985a.2.1798405473487;
        Sun, 27 Dec 2026 13:04:33 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936056185a.2.1798405472924;
        Sun, 27 Dec 2026 13:04:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm54280991fa.5.2026.12.27.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:04:30 -0800 (PST)
Date: Sun, 27 Dec 2026 23:04:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>, Daniel Stone <daniels@collabora.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
Message-ID: <uwf3ct2fciitunzlejxwnbenocmtqnhpyvztux7sdziwukq2ie@4ingbfp4xzt5>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
 <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Proofpoint-GUID: NcZqK3m7kc7oBnWpZ2kQOkt1RuSJF_rL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX1x0kZUOHjJsl
 Zc5QqSXvAVAHj59CCMPKHIa4ASICPp+OUzaIb+m5hzeGfEL2YAqCqRasJ/Ex1bkzz9/zbR661OT
 PYhqB6HU2OAHewy6w1F/srm4lngUC4SPfV6LWR3azO0eG9u+LTEwOPsWh+Eu4y7Ip/HnAkP8wk3
 GgK66ljxQiE20VF2RgJBkT6Gn19cL0/FEsLSTRooLqbBymKFdbKzGPkjCPGCPRYzM6rj4/U7P3G
 D+xLiDwgCbbnAgA1Xmjy5tpqPF/yPtTHx601Ulg0I9o714HBgu0AJX9dwuLTZQKl2AM8dnDPiS3
 7xInVPe13makQkUWjDRgbOTQtuBGHiv5jkpMox8291qO8Vh8tJywlX6QfrBvE57506nmSIk2N/N
 wZm2dpxhEfDNCtaDVsanF9DHsqRdMFUjd0Dh2F6JxrbQ9i/ln428Voy7qKsjz6Ww5TerJE86ZrE
 P+R4vE439JSuPq7RbKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX8lpaAu9cHH2S
 caTUztDZXxheWsUwj8yGfjKnLKviG+cB36lDRUB2umSSiXpVdtFgzj8JTewva9ptuSiRY9so/hM
 wfJ3ddOcJQ5b6y23VYl4lGlS0JxbxG0=
X-Proofpoint-ORIG-GUID: NcZqK3m7kc7oBnWpZ2kQOkt1RuSJF_rL
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b317d62 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=QQeLAh7waIJTev7zmgYA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270083
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_130435_280267_5199EB58 
X-CRM114-Status: GOOD (  19.96  )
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:08:52PM +0100, Konrad Dybcio wrote:
> On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> > V4L2 M2M decoder drivers have no automated testing on real hardware, so
> > their regressions are found by hand, if at all. DRM has been running IGT
> > on boards in the freedesktop.org farms for a while through
> > drivers/gpu/drm/ci. This series does the same for the media decoders: it
> > adds drivers/media/ci, which builds the kernel, boots it on boards in the
> > Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> > suites through GStreamer and FFmpeg, with deqp-runner comparing the
> > results against expectations kept in the tree.
> > 
> > Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> > Both fail the pipeline on an unexpected result, a firmware crash or an
> > IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> > firmware crashes at random or too many results still change from run to
> > run. Stateless decoders only run through GStreamer.
> 
> This is amazing, thanks for pursuing it!

Let's see if it gets any feedback from media maintainers.

-- 
With best wishes
Dmitry

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
