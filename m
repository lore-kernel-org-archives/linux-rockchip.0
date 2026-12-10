Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADB8606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TD+F8g21;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BAM71Td6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8z6fD//QhWh9Hr7ciw4qBO76hdMP3H5gQRrF3b06LS0=; b=TD+F8g21g5HG8e7OlgmT9FYM9w
	6aye33T28C48MAEVa697MgreCNRuwnXODN5iJIYNc7gwg+GLYo8uYAdGYrTcZDuEa4vJBZcQKW+w6
	H3WV7JhNqlISMyQV/FWvW0m40DFXcE49NA61PKhCIBFWuSL7wpKWhqpA4ITRtE7BPV7VvwZ11C1OR
	dodDIzIunLedARdbK48tln64kJ90X6sZmk27QbYke1Dmwk2eoYSSfvyfVHsufDAertC6uuxjA+yMd
	y3/FtZVLMA0MPOFI6CDF+xzW8v2Te/k6PVa5zdVaLFhXSgrM9CmsEDybi1kqk7iGTgWeRUdq6y/S+
	M45Rp+6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRP-0000000GCx3-409o;
	Thu, 10 Dec 2026 18:00:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRM-0000000GCuw-0SrF
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:26 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvfhX1930853
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 18:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=; b=Hh6OteUpkK2J+PN2
	97wcRKyxjs7ZM9/z+WTTK82+B1+ty1pzQG3Qheul0j0TN3PmbfbVZVsMUPl5mrGP
	GuRpnoXoPTbqKi30o5HyRDsEaIs+BZZ+qGIMykiVlDrDF3HYCRxzEwBU/zc13BpN
	8DqtLC+Es5XapN2W4bAG4SXdPrHCH9S3XdF3tFuvV+t6xvUuZDS66XgLDB/SkpIb
	6M8p7xzzmNsAqydo864bXZBtLf1qirx/Z3GTLvVo0X2t3UJ2DfLt4HG19WV05ag5
	2oqVYYlx73bR/L2dz7ozqLkLZDc+bY8QLbflOQL9u0BF+6o5RvvWYszdR9i+3Vhu
	lCvnyw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa394pg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 18:00:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso30572a91.1
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 10:00:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925623; cv=none;
        d=google.com; s=arc-20260327;
        b=jelr0iI1OStaoXVMsF+4Zx4EZTFap58vKaUqe6ingQrKksMrBkbWf9UYqO+bIk527l
         TYShXY5uxZdzulxi3g/kDyGjFDISIFoY7LVmuBbQgZ0QoOUbNsZ6TYgItANZvD98PEJE
         Pcye69HRGEAF4XxTGKdaNEEVWLSw8WnY4bNoy6pkQEx2YAAAB39s5aIm2xtrA5u/YYQJ
         y94YvCqt+SPC7F1xiRO10gAp/hh+7OvhDjrIqjaPq6D+4HG6KRmBvQDml/q6HdEAAZ8d
         z0atk6a/wDk5LD7TIz7Dszy70u3b13gQKxnoswd/ayZ66mX/EHcYHuXUAB52WiqXiR5t
         dasA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        fh=I53S1AEDTZvMHEJX9MzayrIy+18QBibhqz2VwO84seE=;
        b=o5wRa8W4TmKdognYjJzsnzu5mTcmDI3JN92U9aVw3eg6USD5n7FLLPRUKhs61ZtfbM
         kKZkZuNOLVTDi8oJUGYOR5tMOX7NDKltgJr43ZgUIOmtiNFpCXaP4sTgUgj87L7l8UIX
         J5C0FuCQyCcUDuBuJHHqO+TipAL0WpaW/s9q1DRoFTFBHwr7VSnodnd/cXQaTLy+cfjZ
         WEDZCtGDCc6FV/t/Y6h7UkwzmLXRRj4YEzdssE1qomK6C6XbBnct/MlU+r3RqgtFv22X
         Cg2k4kGZ5mwg08zPNI39k8qtC5UWltY405PpFxRpndI7KHbnYlMOEp/GqBsdmHEFv80+
         lzaA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925623; x=1797530423; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=BAM71Td6642Bc8P8uFWqhHArQKlVfGBlcu+HiofSWUVWA3f7rJV10lG0o3ce25sSBE
         KoDwXKsaMcgLahNpVevnA/fYW+RmHj0dCFn9u7gyJFsu64dVbXPbP3Ww4IZwj5DLKGQm
         Ofmw1cyQWY6LbIsNuGrVrWpDOv0VbGOXUrA3gWpkvk1wWL7WtQFEQ6vGu5AiIwgEt8Dt
         DoYMzwj1O9waksJIUwQkr1Llr38qbqtC2DImA584pDtD5HAatrrbN2X+++5EkKKvBRiE
         +GXDrJRzTIDJiuXDrxjqfRK7PcLriBfAEtvAR6K4rU2FqLyx41Ag5uNi37sq8LaHaRTU
         c4Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925623; x=1797530423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=e+jIJ0kwdePA2J4WOAxNa/ZoSS2slHuzj15vQyOiCDjfZltlHRPp2WE/rIkKGPRiw1
         HX2xkDzC2X/nBaJaLn6ud8hvp0Ua4q7FPkfzvFs9s8h8jfwb4zuUURF4AQucJQZg8HGu
         EayM4rPz+CJoK1YZNaQEjMEsBjHBzLOmX+5BbYNXpA65lsn+13ac/963IBwZclFt5C/O
         +AO3fYaquainy6dMnDaL/3BII2Yd0amLZt/yTILKRb2HbSCshIgVpjbYykWaN0VYODn2
         BBosVAQi8laterZ+L1EP2ohe0LwinaYuljxUuxRGiv0IJqvp0zUbWN5mhOdoL+1g+iQX
         zBLg==
X-Forwarded-Encrypted: i=1; AL+hErEpAyQxFPbOceLin15e7y72MHwB7oo62rIWMrq3XML5BIjG5LM6ACIH0/XQWNOhAmayvv/8bF99uOT9Cb2oLQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHVtLObt7I2ZE+3+OrfFOg6/Y3Isb/Tyt4Om9GowRWuoeZY1SHa
	xg/W8YOSIX9xbF285feSdp3uSVT8Y/dklt8KVjXOqYqiXZntwHh6OMSZc1TtfRrJEanIHIa7ZBR
	nf7WoImOQhGvVtyGonzqXGWTO0uBi5vW+TQxtSPBDQqMrwTX1iTPrcs76muIu9jf1u7KaYlNUhG
	YoOPidR6PqC7hdklK/1isG+2F0RWWSBPB2hX6+luVL9pJ+VkNh9A==
X-Gm-Gg: AZFdTZfUYiUbpb+q9pfKjDybIOlZvIU1lwU9ZnmQrVJMvXPa1xb34yioQARtQL8DYP/
	Weg8bsgQCcCMiaKtjq5JxmHCXa8JzuYYqFw2tmd2OQ3hT+/ng15JcWrIaxHkLs8IYDJF+65Uh+G
	s/ETcJkL35KbC3xwFGSTpr2W6Z8e87Io+hi7rYU32gLXttRitGdEYGJludNQ==
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b89d056cdfmr1972336a91.39.1796925622638;
        Thu, 10 Dec 2026 10:00:22 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id
 98e67ed59e1d1-3b89d056cdfmr1972301a91.39.1796925621675; Thu, 10 Dec 2026
 10:00:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:09 +0100
X-Gm-Features: Aa3M54oY3G4aqrg2Dr39BpULJwJ2z3Gu6ikyOns3445SSZkHQrrHFSwR2fr-838
Message-ID: <CAPx+jO_WYCfODxTDoyHaQ5SA6uYsWMdraa54TN9Yge4gvFAyjA@mail.gmail.com>
Subject: Re: [PATCH v4] pmdomain: rockchip: remove subdomain links before the
 domains on error
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        Kevin Hilman <khilman@linaro.org>, Caesar Wang <wxt@rock-chips.com>,
        Elaine Zhang <zhangqing@rock-chips.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>, Igor Pecovnik <igor@armbian.com>,
        stable@vger.kernel.org
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX0U2QunUuP2KV
 9mDFM4+jX76yuZXUEsrXNLHvG+xzl8BX4nkYdCFaEakgaRqLbKQRSX/GwMZe7anXQKqi+wzKi3E
 6YhMIiIKSazB6UAqCgaBGEiT1X/p/X1uH0JArnPulkK5N1tuQyHvIWT+POo4ikc5mvdqk0OhMwT
 e43tXEJRZznvhA0f8pXTNfSfNYdOR2SUb1AL5w4LUnyr7SmfcdaBpMZeipuko7g/oEVu0RmtA7b
 GAuuRgQmyvNsOhrQPb2i/v9hn53nUc6MbdyKycDNUayg7HWe6XZdswT+ZGu0Qkx1TCuk4pHrX0A
 etc73Y+3QB0k9LrwLbr6EXlS0h94j1TV4MGca966x6uGe6H2ZmJDTP36eb5B1zfZVFfjsC5uBjC
 DhkBeOr5v22Ybu0HhdPBxqcDyEPeU12+NUJ7IC3a/X9Ps92b1/tPc/U0mtVuV7drWAsjnNDCh+D
 40dICRTUk2tr8bqGRGA==
X-Proofpoint-ORIG-GUID: y5MALR4VQuA1o5QbMQ2nBZdDBsrBBQeR
X-Proofpoint-GUID: y5MALR4VQuA1o5QbMQ2nBZdDBsrBBQeR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXzGPXt8L3ZCA3
 vxVTBKc4eQUQ/TqN7oeGKcXiLfTCo9fT42oCOAJ8YBEPYmt2la7Sw/WNczzOX3gcXCLlcmA7Bit
 XLZLVSFco5eReVK9l1ekz/JOuwWVtK4=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ae8b7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=AoSjsy3fDKdT2xN3wboA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1011 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100024_204581_AEAF132B 
X-CRM114-Status: GOOD (  31.50  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgMTE6MDHigK9BTSBBcnVuIEl5ZW5nYXIgdmlhIEI0IFJl
bGF5CjxkZXZudWxsK2FpeWVuZ2FyMTk5MC5nbWFpbC5jb21Aa2VybmVsLm9yZz4gd3JvdGU6Cj4K
PiBGcm9tOiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFpbC5jb20+Cj4KPiBXaGVuIHBy
b2JlIGZhaWxzIGFmdGVyIHNvbWUgZG9tYWlucyB3ZXJlIHJlZ2lzdGVyZWQsIHRoZSBjbGVhbnVw
IGNhbGxzCj4gcG1fZ2VucGRfcmVtb3ZlKCkgaW4gZG9tYWluIGlkIG9yZGVyLiBUaGF0IGZhaWxz
IHdpdGggLUVCVVNZIGZvciBldmVyeQo+IGRvbWFpbiB0aGF0IGlzIHN0aWxsIGEgcGFyZW50LiBS
ZXZlcnNpbmcgdGhlIG9yZGVyIGRvZXMgbm90IGhlbHA6IG9uCj4gUkszNTg4IFJLVkRFQzAvMSBo
YXZlIGEgcGFyZW50IHdpdGggYSBsb3dlciBhbmQgb25lIHdpdGggYSBoaWdoZXIgaWQuCj4gZGV2
bSB0aGVuIGZyZWVzIHRob3NlIGRvbWFpbnMgd2hpbGUgdGhleSBhcmUgc3RpbGwgb24gZ3BkX2xp
c3QuCj4KPiBSZW1vdmUgdGhlIHBhcmVudC9jaGlsZCBsaW5rcyBmaXJzdCwgZGVwdGggZmlyc3Qg
b3ZlciB0aGUgRFQgbm9kZXMuCj4KPiBGaXhlczogNzlkMTJiN2E3ZjIyICgic29jOiByb2NrY2hp
cDogcG93ZXItZG9tYWluOiB1c2UgcG1fZ2VucGRfcmVtb3ZlIGluIGVycm9yIGNsZWFudXAiKQo+
IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogQXJ1biBJeWVuZ2Fy
IDxhaXllbmdhcjE5OTBAZ21haWwuY29tPgoKQXBwbGllZCBmb3IgZml4ZXMsIHRoYW5rcyEKCktp
bmQgcmVnYXJkcwpVZmZlCgoKCj4gLS0tCj4gVGVzdGVkIGFzIHYxIChzYW1lIGNvZGUpIG9uIGFu
IE9yYW5nZSBQaSA1IChSSzM1ODhTKSwgdjcuMyBiYXNlZAo+IGtlcm5lbCwgd2l0aCBhIHRlc3Qg
ZGV2aWNlIHRyZWUgdGhhdCBtYWtlcyB0aGUgUERfRkVDIGNsb2NrIGFwcGVhciBsYXRlOgo+IG5v
IGZyZWVkIGRvbWFpbiBsZWZ0IG9uIGdwZF9saXN0LCBhbmQgdGhlIGNvbnRyb2xsZXIgYmluZHMg
bGF0ZXIgd2l0aAo+IGFsbCAyNiBkb21haW5zLiBUaGUgcmViYXNlIGlzIGJ1aWxkLXRlc3RlZCBv
bmx5Lgo+Cj4gRGV2ZWxvcGVkIHdpdGggQ2xhdWRlIChBbnRocm9waWMpLCB3aGljaCB3cm90ZSB0
aGUgY29kZSBhbmQgdGhlIGNvbW1pdAo+IG1lc3NhZ2VzLiBJIHJldmlld2VkIGV2ZXJ5IGNoYW5n
ZS4KPiAtLS0KPiBDaGFuZ2VzIGluIHY0Ogo+IC0gUmViYXNlZCBvbiB0aGUgcG1kb21haW4gZml4
ZXMgYnJhbmNoCj4gLSBGaXggb25seTsgdGhlIHBtX3FvcyBlcnJvciBjb2RlIGFuZCBkZXZfZXJy
X3Byb2JlKCkgY2hhbmdlcyBnbyB0byBuZXh0Cj4gICBzZXBhcmF0ZWx5Cj4gLSBEcm9wcGVkICJk
b24ndCByZXBvcnQgcHJvYmUgZGVmZXJyYWwgYXMgYW4gZXJyb3IiOiBZYW8gWmkncyBwYXRjaCBp
bgo+ICAgbmV4dCBjb3ZlcnMgcGFydCBvZiBpdCwgdGhlIGNsZWFudXAgc2VyaWVzIHRoZSByZXN0
Cj4gLSBMaW5rIHRvIHYzOiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjExMTMtcG1kb21h
aW4tcm9ja2NoaXAtdjMtMC1iNzAzOWNhMzBiODdAZ21haWwuY29tCj4gLS0tCj4gIGRyaXZlcnMv
cG1kb21haW4vcm9ja2NoaXAvcG0tZG9tYWlucy5jIHwgMzMgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAzMyBpbnNlcnRpb25zKCspCj4KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9wbWRvbWFpbi9yb2NrY2hpcC9wbS1kb21haW5zLmMgYi9kcml2ZXJz
L3BtZG9tYWluL3JvY2tjaGlwL3BtLWRvbWFpbnMuYwo+IGluZGV4IDU2MzYxNGE3YmY2Ni4uODFh
OTE2M2I0M2NjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcG1kb21haW4vcm9ja2NoaXAvcG0tZG9t
YWlucy5jCj4gKysrIGIvZHJpdmVycy9wbWRvbWFpbi9yb2NrY2hpcC9wbS1kb21haW5zLmMKPiBA
QCAtOTkzLDEyICs5OTMsNDUgQEAgc3RhdGljIHZvaWQgcm9ja2NoaXBfcG1fcmVtb3ZlX29uZV9k
b21haW4oc3RydWN0IHJvY2tjaGlwX3BtX2RvbWFpbiAqcGQpCj4gICAgICAgICAvKiBkZXZtIHdp
bGwgZnJlZSBvdXIgbWVtb3J5ICovCj4gIH0KPgo+ICtzdGF0aWMgc3RydWN0IGdlbmVyaWNfcG1f
ZG9tYWluICoKPiArcm9ja2NoaXBfcG1fbm9kZV90b19nZW5wZChzdHJ1Y3Qgcm9ja2NoaXBfcG11
ICpwbXUsIHN0cnVjdCBkZXZpY2Vfbm9kZSAqbm9kZSkKPiArewo+ICsgICAgICAgdTMyIGlkOwo+
ICsKPiArICAgICAgIGlmIChvZl9wcm9wZXJ0eV9yZWFkX3UzMihub2RlLCAicmVnIiwgJmlkKSB8
fAo+ICsgICAgICAgICAgIGlkID49IHBtdS0+Z2VucGRfZGF0YS5udW1fZG9tYWlucykKPiArICAg
ICAgICAgICAgICAgcmV0dXJuIE5VTEw7Cj4gKwo+ICsgICAgICAgcmV0dXJuIHBtdS0+Z2VucGRf
ZGF0YS5kb21haW5zW2lkXTsKPiArfQo+ICsKPiArLyogUmVtb3ZlIHRoZSBsaW5rcyBkZXB0aCBm
aXJzdCwgc28gZWFjaCBjaGlsZCBoYXMgbm8gc3ViZG9tYWlucyBsZWZ0LiAqLwo+ICtzdGF0aWMg
dm9pZCByb2NrY2hpcF9wbV9yZW1vdmVfc3ViZG9tYWlucyhzdHJ1Y3Qgcm9ja2NoaXBfcG11ICpw
bXUsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGRl
dmljZV9ub2RlICpwYXJlbnQpCj4gK3sKPiArICAgICAgIHN0cnVjdCBnZW5lcmljX3BtX2RvbWFp
biAqcGFyZW50X2RvbWFpbiwgKmNoaWxkX2RvbWFpbjsKPiArCj4gKyAgICAgICBwYXJlbnRfZG9t
YWluID0gcm9ja2NoaXBfcG1fbm9kZV90b19nZW5wZChwbXUsIHBhcmVudCk7Cj4gKwo+ICsgICAg
ICAgZm9yX2VhY2hfY2hpbGRfb2Zfbm9kZV9zY29wZWQocGFyZW50LCBucCkgewo+ICsgICAgICAg
ICAgICAgICByb2NrY2hpcF9wbV9yZW1vdmVfc3ViZG9tYWlucyhwbXUsIG5wKTsKPiArCj4gKyAg
ICAgICAgICAgICAgIGNoaWxkX2RvbWFpbiA9IHJvY2tjaGlwX3BtX25vZGVfdG9fZ2VucGQocG11
LCBucCk7Cj4gKyAgICAgICAgICAgICAgIGlmIChwYXJlbnRfZG9tYWluICYmIGNoaWxkX2RvbWFp
bikKPiArICAgICAgICAgICAgICAgICAgICAgICBwbV9nZW5wZF9yZW1vdmVfc3ViZG9tYWluKHBh
cmVudF9kb21haW4sIGNoaWxkX2RvbWFpbik7Cj4gKyAgICAgICB9Cj4gK30KPiArCj4gIHN0YXRp
YyB2b2lkIHJvY2tjaGlwX3BtX2RvbWFpbl9jbGVhbnVwKHN0cnVjdCByb2NrY2hpcF9wbXUgKnBt
dSkKPiAgewo+ICAgICAgICAgc3RydWN0IGdlbmVyaWNfcG1fZG9tYWluICpnZW5wZDsKPiAgICAg
ICAgIHN0cnVjdCByb2NrY2hpcF9wbV9kb21haW4gKnBkOwo+ICAgICAgICAgaW50IGk7Cj4KPiAr
ICAgICAgIC8qIHBtX2dlbnBkX3JlbW92ZSgpIHJlZnVzZXMgYSBkb21haW4gdGhhdCBzdGlsbCBo
YXMgc3ViZG9tYWlucyAqLwo+ICsgICAgICAgZm9yX2VhY2hfYXZhaWxhYmxlX2NoaWxkX29mX25v
ZGVfc2NvcGVkKHBtdS0+ZGV2LT5vZl9ub2RlLCBucCkKPiArICAgICAgICAgICAgICAgcm9ja2No
aXBfcG1fcmVtb3ZlX3N1YmRvbWFpbnMocG11LCBucCk7Cj4gKwo+ICAgICAgICAgZm9yIChpID0g
MDsgaSA8IHBtdS0+Z2VucGRfZGF0YS5udW1fZG9tYWluczsgaSsrKSB7Cj4gICAgICAgICAgICAg
ICAgIGdlbnBkID0gcG11LT5nZW5wZF9kYXRhLmRvbWFpbnNbaV07Cj4gICAgICAgICAgICAgICAg
IGlmIChnZW5wZCkgewo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IGZhYTZjZDIzZjYyNjk5OTBiMDll
YzYzODQ5MjM5YWFlNWNkYjIzOGIKPiBjaGFuZ2UtaWQ6IDIwMjYxMTEwLXBtZG9tYWluLXJvY2tj
aGlwLTM0OTdhMmU3ZmRmNQo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gQXJ1biBJeWVuZ2FyIDxh
aXllbmdhcjE5OTBAZ21haWwuY29tPgo+Cj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2Nr
Y2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
