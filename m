Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E20A606A331
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W1C+CHjR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvQLU5na;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvZcQ8Ww
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sW1LbHIFWSSfczmmg2hjN/S1FBBUuQ84lsRYd01YmzU=; b=W1C+CHjRa0WzsekiUn9FbTa8LF
	fwHdKwP+vJEO7VUfPH6pFFg/e9r6pANFn7KG16p8J87qj1wSiDjj3fNeSfyGX9DERYTRQL0I6LNmn
	mEASUNOsLRKGYkEQgwmf7j6bGVib3pVwJ1PabWBLJ9MYIjgrhkwAGWKoLxnGoPSQzbzFYSWwhg8o6
	xhSmdYKQ/s5ge5s4lyo0JZL5zRLYSU+5uajEt3c5MbZmeUT03n/vFiccVWa1A0/HUuUzEGIIWHNiM
	fT2hoJMcIhNv7rFYkJ6FDDdWNfspmK1WN+KWsh1gCaFFBmvBqW/VjRwk+834Wk32380l16ghNKCft
	KA6MdPBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSfR-0000000AgEx-2ZTt;
	Tue, 15 Dec 2026 13:34:09 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSfN-0000000AgDG-3grM
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 13:34:08 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1TaE065253
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 13:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=; b=FvQLU5naPVDXoHKd
	3OB4IIKTOl1CBZHt7dd+KDA6IfPq1Y/9ru8aUdkSNyAr20om2q8v3ZiOmB9FvxNF
	q3jGIE9rWbKNjGiAAbfQha64e6iT4eW3Zc72w3WBoDzHDlvOtUzvMw+K0rhjnlgw
	JVmrronVhzMvKy2UNL61kJCmWkhQZw45kxnuzOARtIIwPqESiB5QggZhiqAFil+R
	7ajgpYh27iDcodIajl0mlcABUd5N8mpmYfLWM+GW4XgNvOq+5vRFVkqZVScNJrQd
	2iO5lbYFMq8iFp+kaoSHtQMFP7HKJDJDEZRxeCz+ppVjcKDSCFMM/ecuc4Hyvc4o
	T1CrnQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52h6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso127304241.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341644; x=1797946444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=dvZcQ8WwXVLuNK30FerGUkOzbAGmPvqPV5o+mlVys2Ai3pbUvaum2znh/HVjvn7HyZ
         +gADkx9KNJLHY5Tz4ZTMIQ9w9myUOIVsxuqDJPHq2n/d1IB0qpvfp0JGR2OULeb5b5yD
         ktvc3OMZ3cFS5G6i/slbpU5NJEtS4ulV6m6wDxORycqT775/sXpC00ZLxog7oErIpGBi
         ozCXn3QXLs2t7IRfJzanWTPcwSRgVY0EZB/j16/B8Y1HnqGokwDWevc9K8yr9jCVpcbm
         xEsYZ9ZmGT+quQVDJyz5IesiVJkzgYExUeu6tCvBrYcPai20i2i9C0p+ScnH6a2N0O4q
         TDMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341644; x=1797946444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P0R59JBDEDfCt0y+gZCyTp7dtNtWQBlIrG8LfmMv4WI=;
        b=mJ+1hyc6yq9YCMbPxF0C4dzlO2juYEValfGFp9xylaoWG+vcRtv3BHyCp23ZQL2Q+q
         L8dWlwKBQgGqeyA+1lBzcypceJnCcpVHtfmUFiKvM8NKCXEaxzeOInkbW/UmqD9jx6su
         AsaTxFOPNrb/7C5h5OZrsA9UE1ujEt+msXYKlipXU5TjZ6piWPGoYW1Rxcyfr3aulbgA
         fs4JsA8k3kwtZuRuw2RNt1UmC1InMuYF2HcvD4ZXvIkSOiOYHmbnksjJ+D7QFupe74HP
         J50XKVlsn4MX6CpBR1f7HGlt5lSTZ6w0V+qwAi7c4Nbhx+Km7FIU81HVztaFzM5VpiTz
         Pn5g==
X-Forwarded-Encrypted: i=1; AL+hErHZF1WnAMPXftr7akPeA0hM5LMeWF4cRVAfsp5UbqBpLHaqIfWrPh66m3AXJ55yC6HNjUGjTqCcUUYh3KW6nw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGlPZwyfT0fISX57+7k1Jy/zrlSOFQoLegchNBe6ijiN1XXpOuQ
	unGxX11Ia/oFE6SzUtajrqcbZALSMcWuCOjhGjBrLb7gZC2mj0YwYQYF1JeOBkj6Ih3EmpBXs7Y
	nJtA2WoVio56U9lH/Ie8E2UrdBGPMw0KVCP2TYvv6EWm4BrssjU8kPzVw6tKhe4cneyNkkBZ1OC
	M=
X-Gm-Gg: AZFdTZfPBpGdyWIXfr+Yf122LiTIRgGOTvHCeZJCctZ1PM6e1MIRlWHf9+jMJ//8Hmq
	8bdfJbMe6LIF683olj+23ZD/HJuGB5LCkZorXjqSEf+bji/3T+ZBJYRUs/CiSWKrIlhSApU4evP
	Lm//RdPaUfrdTEhKYX3+Rtcm1L+q2SQrBZAczlK9cm6hes3Wz8eDf3SryvMW0ppGY/z/u0NqZwI
	M58kLHLZqPuDln1t1HAPRPSVaIl0WupzCSqTi20AHREWJ+30eGbFP/K4qUKp7EzE3bpbhnHG5T5
	UMgWMSGw/O+d3mteDbib8AhFevEG58PG8RrT/SMlO3s7xl6nxqHmBNvGySil7YEL6zu7o8BxD+5
	5WhV0G3TumhKsKiTWWVLBt90iKvsoHnsAMROT3xqBLDQAVAJxJ7xpknnARXGt1v4CALpm/aN/js
	97/KW/C1yt/l4t4ZKZKesAat7bumLPl341+br+cjx67QSJvuwCQpqrB2EhwVwohuD4/Dppca4C
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645212137.0.1797341643802;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6102:b08:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7dbbeecc92cmr645199137.0.1797341643337;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm86254805e9.10.2026.12.15.05.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, "Software, Inc" <source@mvista.com>,
        Alex Marginean <alexandru.marginean@nxp.com>,
        Andrew Lunn <andrew@lunn.ch>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Arnd Bergmann <arnd@arndb.de>, Asmaa Mnebhi <asmaa@nvidia.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Breathitt Gray <vilhelm.gray@gmail.com>,
        Grygorii Strashko <grygorii.strashko@ti.com>,
        Jan Kotas <jank@cadence.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
        Jason Cooper <jason@lakedaemon.net>,
        Jianqun Xu <jay.xu@rock-chips.com>, Keerthy <j-keerthy@ti.com>,
        Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
        Linus Walleij <linusw@kernel.org>, linux-acpi@vger.kernel.org,
        linux-gpio@vger.kernel.org, Mary Strodl <mstrodl@csh.rit.edu>,
        Mathias Nyman <mathias.nyman@linux.intel.com>,
        Michael Walle <michael@walle.cc>, Mika Westerberg <westeri@kernel.org>,
        Peter Korsgaard <jacmet@sunsite.dk>, Rosen Penev <rosenp@gmail.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Song Hui <hui.song_1@nxp.com>,
        Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
        William Breathitt Gray <wbg@kernel.org>
Subject: Re: (subset) [PATCH v3 0/9] gpio: Fix lifetime, bounds, DMA buffer, and IRQ teardown bugs
Date: Tue, 15 Dec 2026 14:34:00 +0100
Message-ID: <179734157526.45613.8511539072248806619.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2141cc cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VUSkN_GpySbFFxuhOp4A:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1TNMggibcN16
 Wy+BZuK3DWtPScwYixCvQXK0Af+xLa3NjQYoYdboHKaDRYNP3iw+RCS1FZoX74dJCTdSBU9S9lp
 8dM2buLuI1YW6RfxAC1CAUOR4SsDF+sC1IzvDOpWHv6rSKO12MrVgRdGoJcc8oPSZhxob5Ponk5
 UP6xHCi1SS9BjZF8S1SBQ//PVqU3h6tLJAs9pIMueWKC2DhwIWRyeiCjV+W+t2nKF/t24tAl1CR
 hZTsZxBqSKpMX7Ab/BP1ktFcGRt9rqFevsxt3wVTs+8fZzmHKGOf3oLdQgTzbO6epg9NGcqz6Uk
 6CvHeK8HYGZixlg0e1GtXfbRUJ5mZ9w0U9awL1uOgm54//FcWhjkDVDCT5Oi7HJ5aXyWN3MmYC+
 hXjTge7NAJ8nlDF0fLwQS4xAXUXUIJXTOKElmoPKEOgvX/aCU/80fE/3hwuCCX/j15E1XiDn1E4
 i+qzq16QrW7wRvpuy2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX0oNt2lCF+Hma
 kYcx85wa8gEU51Ifh8mx55JTYmpT+XrIUtuadtWasG+QlKG/+mHl4gXHXiVCM+Qt555zdNul+kh
 eEy0f+hEHABKuuW4LdSQ8onWhbZSmEE=
X-Proofpoint-ORIG-GUID: Xg2OGbxKOAPmIxteal8diYqLRAG78EtQ
X-Proofpoint-GUID: Xg2OGbxKOAPmIxteal8diYqLRAG78EtQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_053406_032617_4531E03A 
X-CRM114-Status: GOOD (  11.36  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 16:40:27 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> gpiolib and GPIO drivers, rebased onto linux-next.  The fixes cover
> bank-count validation in davinci, gpio_device refcounting in
> gpiolib-acpi, chained IRQ teardown in mvebu, pin-range error unwind in
> rockchip, fastpath bitmap sizing in gpiolib, suspend context embedding
> in mlxbf2, IRQ masking on remove in mpc8xxx, DMA-safe write buffers in
> mpsse, and COS_ENABLE_RISING bit definition in pcie-idio-24.
> 
> [...]

I'm queuing the ones that were reviewed and cleared sashiko. I'll let you
address remaining clanker comments in a follow-up or just respond to sashiko
emails if they're bogus.

[1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      https://git.kernel.org/brgl/c/05a86b7a2153f94da495e48f5c57fa67c8a0039a
[2/9] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      https://git.kernel.org/brgl/c/e0559bc121228b6b7265cbf0a7749589cbe2b6b6
[4/9] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      https://git.kernel.org/brgl/c/fac1f0836597cb01e19d061df455af23b647429d
[5/9] gpiolib: Avoid undersized array bitmap in set fastpath
      https://git.kernel.org/brgl/c/90c87ac3faf17ce336bc6cde1da63409877113a3
[8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      https://git.kernel.org/brgl/c/5d46fbd62334e90251ba94cde5c0032f06f6750c
[9/9] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      https://git.kernel.org/brgl/c/9c028d8718fce795bfb9299bb040179a8b135af5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
