Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EA6606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 15:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UkJzMOOk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlPoSSJg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0KwP8pX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8YoW+i2TLCCWCUBHw54tcUf6hdj0fDNTrKTn4zdmxz8=; b=UkJzMOOkyGWwuw4dTXpEymYSSz
	Vo/85Iap9m6cKS2DOBZLLU4rq7cZ+lYAKFhSRL2bq9m9gFseGJYx4J+vjz1fnmyZLRNT/B7qvQ5gz
	39nk4EBfR6AH402FImdIZrD1zwQH4Unukk7iw2TAklhUUzc7jYSZxQhTR3aZJS9Sca14cjpEvqQru
	oPl1gvfYb2nxk2Hk5O3ifr5e1PcpF4DsRvi10viH/qgdCAHTwPDisun9LadWrOe+7gg5ORO488mPC
	w5FWtQ9DAOR2JUOk1KDlFvZHMSmbrxeU8eKhpXCI1B+/8fQikyqqKdHhvG8MNKybGHUwVXG9R3Wqk
	U4QKrNGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHN-0000000AzZG-18dF;
	Tue, 15 Dec 2026 15:17:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHJ-0000000AzVt-26e9
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 15:17:23 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1oLg469203
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 15:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=; b=LlPoSSJgP93OG1ye
	97Y56K+HFAW3rw9wl9C1MzOK5lRwxvJ+RJNlIok6sTFX63JIdMcCyb8z/aVWieqS
	1pxHRQd4harU6spQqcfCztI+k5mrgHLwXs/IsVWP/UgJMMQk6i6Y/75zu4c6Cn+A
	LxOilC9rMVXv6vanN3amygdrpoInTlA9jkXbL+cRG+DtV80GFknivMGcY7FXm6Ol
	M2Bvt6NGaGlPssd/yTm9qes+WUpYiyXD0jNHs8Gigqmuvu6nCwAqXafMczjy5Zkg
	h0fN086s3Qn2UanclMx8DevW1fMuxtOCtBbnD2jD2io6MR2AX2zQfH3jzqkazowo
	Xmshow==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt29v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 15:17:20 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b58273e3so732162a12.2
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 07:17:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347839; cv=none;
        d=google.com; s=arc-20260327;
        b=tC9fMoXyzslRBJSzQFXTZLgq29PgVO6z2WtjwlUm8D8+utPmo4lsKsnJWs/97me1r8
         bIxkbibzkdHFP8wvmCtAJVoW53/H7kbBbuxXjeJ4QnavRkRKx7MJypmFLLGuCa5+M96N
         KxSyW5A7Aj8VFKXfX69/l1hQXfGNKjyxPU0fXxURgVDH2JOfJ+wyZC5IlZXppn1eeo/6
         ke9/K6u0S1ylj6j3gfmM7XJWxxlugBzhyRywly/UGKjNKNFlAxHLH8s/0lY0QsP2sOwB
         zQD6i62tl2wazodCFk3XmPkvhqe6I5+q6F4Ob0/roW8KqTFlZaSOFXeIeGvlKB27IvCN
         AMQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
        fh=SBd7TZJFNbPzieG7vB069RoR/VuCxiCrK0sMQ9L/4zI=;
        b=rWva52IZ8B3LjEgnLKLW0r7cB5krMiyEXzdt9bCN9HaWlu6FBzGaCE7ktuicWhRSoG
         uNIbJotTRIeW5dioPCsI8sBCiWBf90iBeudt0+4NoOB9I+UIpk5vByaarKG1HG6bfZYS
         82WPXL8GNpPYyBr9qmZMyskuL+lHgHhmoqsGIhf+T/HnbJXVPqdml4nXXWgRTE1bVqLu
         ulmwYy528XWCXyPUrGN4dvvTMoGxxPLwW14E0SuBjFPt86YoAVa+LZNjK4dqZfkEnzPE
         IayNzcAxX3foPoBb7F/SSdZxCpAS07btAVbH+OF2U8G/c0E8FGRZI5l/FQ270u9MjspJ
         +Csg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347839; x=1797952639; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
        b=J0KwP8pXBg2kbOoIPO+iZMUCRkEtuwUw0qO8SYpqnBU9XOuenF9/kZudBHa706ygmb
         dIlhidVYFpFDGgOUExrWdG+GtV8cbAyUK6HDIJfazXuMXGq5nXJyqWTViw+0+kdVIJX4
         Ee0aVSWWo4vqckxWs4UvPcq2UqqFKk8m+tB/YCQ1DsNx33M3pBQrWWyFHsSmyGD8417o
         MMasdQJhWdXR0jR0DERRqkpT5e53HqUvZ1ZD/j/s7abYWaB5N67ozDKEx46nU0tly4vY
         YxdGoGZgSkyk+M7hu6Zwl7moqeyLT37AwMYIW1bbsSKN0F2ji5KrSzZzyh70JONixt0Y
         rSnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347839; x=1797952639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
        b=160wgQjSctCQ86tmAaAP/+pzS2IavYCaep1158Pgw3ftCj/a8zQ3JcUD3rEHp9b/Ee
         5pS3bAwOM1EB2896+gAPWHzTsWaEP8KNaxLyEp4ceFPJL38bWHPuJMyZFyOjNZrBaw3e
         UCiu11r/gy4d7OYdSj4IFzDG2DEF0vGLy0CtMAYGpYsiWDwIHMoV2ZcVROGcXP5uc+1w
         tUiULwGOPURXNi5TSF4xLrmQ6MPZ89kXSYHBdLiPhSw5cwT9rnrbc24CAHW52TsPZaCT
         qbEaYzAs/1XHVjXjmG6MM73Wworz/8OfmHwnqCVCrTMkWKlopuG4XG2T5eTHTEYtUI2/
         X5Hg==
X-Forwarded-Encrypted: i=1; AL+hErGh+MlUpGegHYnh9h9OV7lgLGlXaje7eXiNJ5oNOg/F6yWuZwzoljvHzB7S7sYdrnQB8OAEJho4Y6ZBvytScA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXCYG6YT9p0qF7RfKqE4Cja4yuFtR1rtNznCIkiXgtDwKm8qnt
	ascThVMxAwJpxGEgMsxoIFD0rVEPGuTel1jivhHnE+LT++AMHkcLv/1nhF1wcK25RthIOP2d/3b
	nnmMU+okq8KYfSO/wCh5pi0gt5gb8+zUazFuGxYyZ6WWLWVsi6ZaXnqQHrDu9GgWTTkRIWCUbqP
	xYGdZVATMrZpVGNafGR4H7VqBsARqxQHR+WPB/1YK8vwcGgCmZww==
X-Gm-Gg: AZFdTZecEKlzzLtNvmvt0RPTMB0gHtNU++1Xx4acUJJDaL41j2eOzicxGa16eGt2z0h
	MtclsCaF/MPotMjkGwgBVCkARnd0ocBYwUYb/7A7KEwGM8HzG42XL0j4n7FZPYvAkz07bjbUYB5
	UspGrW6B3uCYFroY6i/jiHmy4/w13Tl8GVZOgaLNdBy//+ePMHoSg2m0vWfioJYWrPfZFf
X-Received: by 2002:a05:6a21:ed13:b0:41a:adc5:a2a6 with SMTP id adf61e73a8af0-423426f260bmr9338921637.30.1797347839430;
        Tue, 15 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:6a21:ed13:b0:41a:adc5:a2a6 with SMTP id
 adf61e73a8af0-423426f260bmr9338874637.30.1797347838957; Tue, 15 Dec 2026
 07:17:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204062230.10387-1-pavone.lawyer@gmail.com>
In-Reply-To: <20261204062230.10387-1-pavone.lawyer@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:06 +0100
X-Gm-Features: Aa3M54rXgehJLUK-dw-jp3I9fHWwh-0MyzlkEtF7KC8h_XiBa28You6NrphnB4k
Message-ID: <CAPx+jO_ovBSxnJmPxqdq__9p6gTtcUAG+LXhjbywREQ7jRs3yw@mail.gmail.com>
Subject: Re: [PATCH] mmc: dw_mmc: Demote the data timeout message to dev_dbg
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-mmc@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Proofpoint-GUID: -IRHqyv0DKl2lorzdKW2XmJFyJK6-1_X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1/H/8OIIz4DK
 19cpuXXZINO8zGDD3wPTjO0nBTF8AcdAdFFvr5Hyk7L3wtUdyW1Lq5tDFD/6gyThYVCzNw6TFtW
 Xuyo0IeeP8j1N8a3DvmC4CIaTqvf1a8=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215a00 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=s8YR1HE3AAAA:8 a=pGLkceISAAAA:8
 a=jAOIXn2G5wU-MoNB-z8A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX6a9y1oljRpE/
 ValxOE/SIqYQLR8n3VBDuVG7dRyH1nmR+fXtLSQWludhXOVW+lrMFUAtEkYcEKzWWIX4hy5A2Ax
 zqReoTHmlrd3gNE/ffBmEDXm8gXsRKxVUCS5IFgWDl0Tu9RXVCYv60Vtj/14O+xxEtl9pPhiF8T
 aWt/L4xORMYVOf6bEu/PXB+pagG5lhL/t0NPHPmIKp/iMj8t+AbcJvZB4A33cooJFWMXatnEkXN
 NvW0ihDzW6BJHvcDInrIOfeU9KSrROj2lRRupUGOSFICrVBjnUuOkH2EzzK9rIfftOZ9ud9DLB+
 F0bopjPoZMxiy0vjO8AJlLQWQ1fS7ZrBLR0VCuqO6xB0cN3/Nc1jXr0OixSJSwKwZ+eRzjRqehC
 8pXmKV0NFA7d0mwV7jzv1eadoWDlsWcbbb8SjOnIE3Qtr9+YNLliriTI+1tv8MfLw+4LbwX4Z5B
 9EUWtWA+oOCNMUhYnDQ==
X-Proofpoint-ORIG-GUID: -IRHqyv0DKl2lorzdKW2XmJFyJK6-1_X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071722_153012_710A31CC 
X-CRM114-Status: GOOD (  26.66  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCA3OjIy4oCvQU0gRnJhbmNlc2NvIFNhdmVyaW8gUGF2b25l
CjxwYXZvbmUubGF3eWVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBTaW5jZSBjb21taXQgZWMwZGIz
NzEyMzZlICgibW1jOiBkd19tbWM6IGNvbnZlcnQgRFRPIG9udG8gdGhlIGNlbnRyYWwKPiB3YXRj
aGRvZyIpIHRoZSBkcml2ZXIgcHJpbnRzIGEgd2FybmluZyB3aGVuIHRoZSBkYXRhIHRpbWVvdXQg
d2F0Y2hkb2cKPiBmaXJlczoKPgo+ICAgZHdtbWNfcm9ja2NoaXAgZmUyYzAwMDAubW1jOiBEYXRh
IHRpbWVvdXQsIHN0YXRlIDMKPgo+IE9uIGEgUk9DSyA1QisgKFJLMzU4OCkgdGhpcyBzaG93cyB1
cCBvbmNlIHBlciBib290LCB3aGlsZSB0aGUgU0QgY2FyZAo+IGlzIGJlaW5nIHR1bmVkLiBBIHR1
bmluZyBjb21tYW5kIHdob3NlIGRhdGEgbmV2ZXIgYXJyaXZlcyBlbmRzIGluIHRoaXMKPiB0aW1l
b3V0LCB0aGUgcmVxdWVzdCBmYWlscyB3aXRoIC1FVElNRURPVVQgYW5kIHRoZSB0dW5pbmcgZ29l
cyBvbiB0bwo+IHRoZSBuZXh0IHBoYXNlLiBJbiAxNyBib290cyBvZiB2Ny40LXJjNSB0aGUgd2Fy
bmluZyB3YXMgdGhlcmUgb25jZSBpbgo+IGVhY2gsIHJpZ2h0IGJlZm9yZSAiU3VjY2Vzc2Z1bGx5
IHR1bmVkIHBoYXNlIi4KPgo+IFN0YXRlIDMgaXMgU1RBVEVfREFUQV9CVVNZLiBUaGUgb2xkIGR3
X21jaV9kdG9fdGltZXIoKSBoYW5kbGVkIGEKPiB0aW1lb3V0IGluIHRoYXQgc3RhdGUgd2l0aG91
dCBwcmludGluZyBhbnl0aGluZywgYW5kIHRoZSBkYXRhIGVycm9ycwo+IHJlcG9ydGVkIGJ5IHRo
ZSBjb250cm9sbGVyIGl0c2VsZiBhcmUgYWxyZWFkeSBkZXZfZGJnKCkuIFVzZSBkZXZfZGJnKCkK
PiBoZXJlIHRvby4KPgo+IEZpeGVzOiBlYzBkYjM3MTIzNmUgKCJtbWM6IGR3X21tYzogY29udmVy
dCBEVE8gb250byB0aGUgY2VudHJhbCB3YXRjaGRvZyIpCj4gU3VnZ2VzdGVkLWJ5OiBTaGF3biBM
aW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9hbGwvNjEzYWM3ZDgtNGJjZS00NzY0LTkyMzQtNzY4NjM1MTIwMGZiQHJvY2stY2hpcHMu
Y29tLwo+IFNpZ25lZC1vZmYtYnk6IEZyYW5jZXNjbyBTYXZlcmlvIFBhdm9uZSA8cGF2b25lLmxh
d3llckBnbWFpbC5jb20+CgpBcHBsaWVkIGZvciBuZXh0LCB0aGFua3MhCgpLaW5kIHJlZ2FyZHMK
VWZmZQoKCj4gLS0tCj4gVGhlICJDb21tYW5kIHRpbWVvdXQiIG1lc3NhZ2UgbmV4dCB0byBpdCBz
dGF5cyBhIHdhcm5pbmc6IEkgaGF2ZSBub3QKPiBzZWVuIGl0IGluIHRoZXNlIGJvb3RzIGFuZCB0
aGUgb2xkIGNvZGUgd2FzIHNpbGVudCB0aGVyZSBvbmx5IGluIHNvbWUKPiBzdGF0ZXMuCj4KPiBP
bmUgYm9vdCBvZiB2Ny40LXJjNSB3aXRoIHRoaXMgcGF0Y2ggb24gdGhlIFJPQ0sgNUIrOiB0aGUg
bGluZSBpcyBnb25lCj4gYW5kIHRoZSBjYXJkIGlzIHR1bmVkIGFzIGJlZm9yZSAocGhhc2UgNzAp
LiBJIGRpZCBub3QgdHVybiB0aGUgZGVidWcKPiBtZXNzYWdlIG9uIHRvIHNlZSBpdC4KPgo+IENs
YXVkZSAoQW50aHJvcGljKSB3cm90ZSB0aGUgcGF0Y2ggYW5kIHJhbiB0aGUgYm9vdHMgb24gbXkg
Ym9hcmQuIEkKPiBjaGVja2VkIHRoZSBsb2dzLgo+Cj4gIGRyaXZlcnMvbW1jL2hvc3QvZHdfbW1j
LmMgfCAzICstLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDIgZGVsZXRpb25z
KC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tbWMvaG9zdC9kd19tbWMuYyBiL2RyaXZlcnMv
bW1jL2hvc3QvZHdfbW1jLmMKPiBpbmRleCBmZjBiMjVkMjg3YTk0Li44OTc5MzYyNTJlYTA4IDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvbW1jL2hvc3QvZHdfbW1jLmMKPiArKysgYi9kcml2ZXJzL21t
Yy9ob3N0L2R3X21tYy5jCj4gQEAgLTE1MCw4ICsxNTAsNyBAQCBzdGF0aWMgZW51bSBocnRpbWVy
X3Jlc3RhcnQgZHdfbWNpX3dhdGNoZG9nX2ZuKHN0cnVjdCBocnRpbWVyICp0KQo+ICAgICAgICAg
fQo+Cj4gICAgICAgICBpZiAoaG9zdC0+d2RfZXZlbnRzID09IERXX01DSV9XRF9EQVRBX0VWRU5U
Uykgewo+IC0gICAgICAgICAgICAgICBkZXZfd2Fybihob3N0LT5kZXYsCj4gLSAgICAgICAgICAg
ICAgICAgICAgICAgICJEYXRhIHRpbWVvdXQsIHN0YXRlICVkXG4iLCBob3N0LT5zdGF0ZSk7Cj4g
KyAgICAgICAgICAgICAgIGRldl9kYmcoaG9zdC0+ZGV2LCAiRGF0YSB0aW1lb3V0LCBzdGF0ZSAl
ZFxuIiwgaG9zdC0+c3RhdGUpOwo+ICAgICAgICAgICAgICAgICBob3N0LT5kYXRhX3N0YXR1cyA9
IFNETU1DX0lOVF9EUlRPOwo+ICAgICAgICAgICAgICAgICBzZXRfYml0KEVWRU5UX0RBVEFfRVJS
T1IsICZob3N0LT5wZW5kaW5nX2V2ZW50cyk7Cj4gICAgICAgICAgICAgICAgIHNldF9iaXQoRVZF
TlRfREFUQV9DT01QTEVURSwgJmhvc3QtPnBlbmRpbmdfZXZlbnRzKTsKPgo+IGJhc2UtY29tbWl0
OiBmZTZmZjhkNWQ2NzVjMDE3OTNiOWYwNTFkMTYwNTVkZDRhYTc1MjQ0Cj4gLS0KPiAyLjU0LjAK
PgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgt
cm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hp
cAo=
