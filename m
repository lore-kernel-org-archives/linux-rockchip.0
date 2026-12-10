Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2006D606A325
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xs1hzEK4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIfICZyW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haUI6GA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8ji7L87+89ndNAkARBeX3orgL+4l3h+BWkeDzTWcBG0=; b=xs1hzEK4k2Cv8qC3nPoZORkO9b
	NH0Q7ePXUtnld2sksW4LzsZObt1JcjJ+4/F2EthkiUL2S+W0ux/KZHqAx+gmvaNZWya0RiXOtKARM
	x0D1VoSEdD7Upb50GizQfAp9x7quU7hwQL5bGGuDoyvuEI9FFWERKnTyyyyoRBmgrk1ZlZIkokc2J
	NxwLITdGz7u69iiFP5GKb1KPLAeJgWBL/eXSAPbatVrF8jTwOkCZrj0Hka6vtZnM2iyLuabJtz1lN
	+eYhUL0EkmStBGWCdmlKTpNnhAPOFg3pmFeAqZ/lYzCIdT8J67l1MlW+xfTxwTXbO5iU6ac4lzVu9
	B3XGff9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRT-0000000GD03-2rSC;
	Thu, 10 Dec 2026 18:00:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRO-0000000GCwI-2wdL
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:28 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxwM1715487
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 18:00:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=; b=UIfICZyWfsn7x945
	Lp+njpP2zWxTOoDOTsuumjqSgMn+tYecIoWJTmVARrJseDy/HQQ5dgx8fTXSWW5h
	b9QT7vMs7kt8m94B3Al9Win5DppS2suulz1Ds3lwg2O3WioyZ/ls8V/qgjZewaYp
	dg/tshW7OFVyBUaY8ob5ZZUv7GHLXKWXBUPPASC7/+mF1T3fYKWJqu0z1VbT+TvZ
	YxnzJrITxSmCxz6MW45ZBI0+E+ZlD8hUscy3t7D8j18tvpgS9XCD/Vp+5ZZMwISZ
	xjVkXSolzN5tVxY2t3U9id5FgUjX6E2kMZd01EoE36nP1QEynY0gf28sLRruNVDx
	7qz9/g==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9dek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 18:00:25 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce18f535d81so68172a12.3
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 10:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925625; cv=none;
        d=google.com; s=arc-20260327;
        b=LCwQcxwXDpDReXwz0c5NozZ/dAiOVRhBZMArSAFEdYZqxCg+EtozW3wr8+E5ks24ht
         oouU7upbHXgQB8mkTlk2liryUrkqgpdEZU6XRHQEt1BzKtoXdGOpCljVrkKxPPC4S8C8
         vawQq55utcSI1lWpCRn/Yhx1gr2BAvegZuxLaS7Ag1SHY/7+Q42mAENN7zY4JfJCPtI+
         gwIDfGAeg8WvalOklQmw0Qyrl/NlPXM3JDMaxzrcuE6XZA8xUMbNCS39fQ2UDXNCIXT1
         V9xxSCk+HHCzgAyDK9d0tAF+z40gHB71E+nwRhy/2oEIRPpO/++3zuoFSYTPIniZqsYO
         r0uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        fh=slDpPgzBTSPbzBup+9Zglo3HWk1Y1eDoFpcDhmcGeWk=;
        b=NJjtv31VjeDRYASPt9d0GS7z+/ZjOTL+2EekopshcmHJYMy6wfkRmDzHHA4UVVZMSg
         8Y0xGHhhLj21lTpC664Tg0wuNWgD86TBTPtqvBeEzEVe/Ufi+YPEP6Hism9bpQtZuzuI
         C6CH78vtK6EswMkoV+6uH/Gyb0FHb9d9k7eFbQ4D2jElEmU4oBmjjTQjhqwEzoC4vpjK
         KC2qxsSUIeSpppZQX2l5ilRgMxxApoa4XVdanxt0apXUMv+fvoLf34H1/7eT3Q+EOV6P
         4/UQdx27BzBJp0rlalawILdmP9hs0Kde3XIpbVYu43G8K/tOa4PO5WdbNTTILLzK5jTR
         Vu6w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925625; x=1797530425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=haUI6GA2M/DSRj9rLTNijAeDMxomq41KpolEpKhb30RkCsojfkNOLwZBcID9KZq6ap
         R9/2k6ZfPDUnhVsOftSsXA7nTcOfbiaaxctP/4G0xEfqcapcy3mxxkUxUsBO/HjlYuQ/
         7EIvAxf7RAaBifDYB2o8Wr5DVv1QRPbvNBClZ2DE9keSc9H2le2wnyWCvMNlpKFwG5C8
         /JbRMU9g9QpONKZyF0d4XTLsWk4JAK3oT88VhAFcxerZ++vWepJZ/uz2WpBLv/+9wvZ5
         KoJjyuvi2ipdrfCCwBGgsWKDhr2S5qB7zWxwCFCzh1bwWlMu2n0etYui7wwuwa/k4Nht
         syJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925625; x=1797530425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=bXVMrKWqb07865gWDOcLhLghbtmddQgW7Unv8FGs85YSmyuL8Lf//3SEGyClWJRMnP
         YSnR+FRo0CnRKfXOo4xXD3KPfCmnFmZAbRWaT8OZnrEoHKp6THXUfQWQOsYntLGZP/tt
         aHyxbl3R3kDK1aie859WZrE5rPybtEDIqDEio1yoA8sbrcKsxceTyX8CEbmgeABjuCNz
         bZ8gi80zqVTq7mM1l1zduErvz9I6F1x5HxPs4XdygY4eamLCvT3FJo5hXWRbBlMwosWV
         +IhmzI6T7Zl4wU3W1TP+0RiElK22JkRWhgok1OyyQWch1hm7AJUOXLYuCNFEXCjPDktO
         hRlg==
X-Forwarded-Encrypted: i=1; AL+hErFl3758Ahn3kyDiIxAqRtW4dkfsJe4gHcQ3OhGml0RaIRfSZ18vSlfmcaJnZaruHhBWM4iy1keFibAJXyAv9g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFsEgj6/lfIxa7ebppdNc0/HCpYCkMKL/dQaCSGV3LcftVAdI7y
	nmoG4fCAeraRgYa6wQwnDCJAaNgixLK63jNxpaPqlr3YEfroJJj2X25BXdd7S0ovqRlNnLhRP0e
	b1JcSnOPKsKyMZrhdTlXLBSfecIDXI4SuG1+uV8VX6biqMNgwPmc3v2dhNsyg9r6M2XeA05/4Ro
	h9UM4Mu552PeXLlz2upyuH1qE7BhvDg4IXexmX459Nib5GVXjTSg==
X-Gm-Gg: AZFdTZdvocjg4Gvc5gbw7B5UfbPj1T6erYcwEoVQ+SMoUfdoXILyLwO8hqSePUafXK5
	/DC8FwM9Py5y8BotWtZhNdDF9xh8FEPG6YDAarIOhnXtf2K+sSXY2eKMlTxbBdIPrXuU5PGKArA
	kUrHHlF1i2Fivxoe46r5ZFjdhi1kmrRfUK5FBT7bRQXzoADz0386rXjYhCtQ==
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b86f6bab5fmr5811723a91.27.1796925624810;
        Thu, 10 Dec 2026 10:00:24 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3b86f6bab5fmr5811689a91.27.1796925624093; Thu, 10 Dec 2026
 10:00:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:12 +0100
X-Gm-Features: Aa3M54phwK42aBt52TYnf24CCLB14zUlu2tCCPjKDVv6z-bDR4GQu_ZEl8fBD2s
Message-ID: <CAPx+jO90n8qH01Pxn30j7cZvCD_s3F7t6TR619E0N_N0kev+mg@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: rockchip: probe error clean-ups
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>
X-Proofpoint-GUID: gbSxcHV26OW5dFKKz8T39cPkhcvmaBtH
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ae8b9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=dM82IilDzqbesE6T6wEA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX2MrvrBfVuLuW
 TKMKDG9e8rzT4UvDV2ANssWnLdBtuXuaq/7DiPGjxrgLwE8Sq3TKnIiK6aWymbSdzDxx+VbLHCG
 pWRm9BrbiF+46AXxL8AA6zVnO/HuvcE=
X-Proofpoint-ORIG-GUID: gbSxcHV26OW5dFKKz8T39cPkhcvmaBtH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX7kMlo41o4Vlj
 80gd0N170907g5BOXT4UPKYUcAQCl+FuyeSmnpviyZU78IlwuLanGJeNpzbQqUX5yJb1PHLC84y
 X8o3QS5f1vnYVjbLostzkzJfkQYwQfw+le0UqbLfyaQoeO3tydS1oQESeIwgP1HB6UvY+sby1Ux
 NWYzE/ZY5w5HJin0nmqh4Nc0dkOiAZXjDbVfOm7N5lnkc/XZhZlxiSN6APEMcTqx/pELo+1ctnW
 E4b8bzNX1WzfrIey51ngiQNXxqv+tGjdvnPsHSk5MADJll/yixjHxKMvmlt5YiTnvorqvmnOXYF
 Xv1bMo4yGJvZoZxJCf/7UUGVsycOlNIVEs0FtQL8RKeY7fYKVewdXUTqYRfPk5wayrjBkjLNWUG
 fKkqTtH/ySVAuiY5Ph/Kw5qeiK/FCv3KnajeKpqdaggnSWtZCByHixNYqAhjT2DHxPtLWorXM1h
 TU/4iBlBs9SaJNeDTOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1011 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100026_869531_3C8B8600 
X-CRM114-Status: GOOD (  16.82  )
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
PiBLZWVwIHRoZSBlcnJvciBjb2RlIG9mIGEgcG1fcW9zIHN5c2NvbiBsb29rdXAsIHVzZSBkZXZf
ZXJyX3Byb2JlKCkgaW4KPiB0aGUgcHJvYmUgcGF0aCwgYW5kIHJlcG9ydCBlYWNoIGRvbWFpbiBl
cnJvciBvbmNlLgo+Cj4gQnVpbGQtdGVzdGVkIG9ubHkuCj4KPiBEZXZlbG9wZWQgd2l0aCBDbGF1
ZGUgKEFudGhyb3BpYyksIHdoaWNoIHdyb3RlIHRoZSBjb2RlIGFuZCB0aGUgY29tbWl0Cj4gbWVz
c2FnZXMuIEkgcmV2aWV3ZWQgZXZlcnkgY2hhbmdlLgo+Cj4gU3BsaXQgb3V0IG9mIHYzIG9mICJw
bWRvbWFpbjogcm9ja2NoaXA6IGZpeCB0aGUgcHJvYmUgZXJyb3IgYW5kCj4gZGVmZXJyYWwgcGF0
aHMiIFsxXTsgaXRzIGZpeCBnb2VzIHNlcGFyYXRlbHkgdG8gdGhlIGZpeGVzIGJyYW5jaC4KPgo+
IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTEzLXBtZG9tYWluLXJvY2tjaGlw
LXYzLTAtYjcwMzljYTMwYjg3QGdtYWlsLmNvbQo+Cj4gU2lnbmVkLW9mZi1ieTogQXJ1biBJeWVu
Z2FyIDxhaXllbmdhcjE5OTBAZ21haWwuY29tPgo+IC0tLQo+IENoYW5nZXMgc2luY2UgWzFdOgo+
IC0gMS8zOiB0aGUgcG1fcW9zIHBhcnQgb2YgdjMgMi8zLCB3aXRob3V0IEZpeGVzIHRhZ3MKPiAt
IDIvMzogdjMgMy8zLCBhbHNvIGNvbnZlcnRpbmcgcm9ja2NoaXBfcG1fZG9tYWluX3Byb2JlKCkK
PiAtIDMvMzogdGhlIHJlc3Qgb2YgdjMgMi8zLCBvbiB0b3Agb2YgWWFvIFppJ3MgcGF0Y2ggaW4g
bmV4dAo+Cj4gLS0tCj4gQXJ1biBJeWVuZ2FyICgzKToKPiAgICAgICBwbWRvbWFpbjogcm9ja2No
aXA6IGtlZXAgdGhlIHBtX3FvcyByZWdtYXAgZXJyb3IgY29kZQo+ICAgICAgIHBtZG9tYWluOiBy
b2NrY2hpcDogdXNlIGRldl9lcnJfcHJvYmUoKSBpbiB0aGUgcHJvYmUgcGF0aAo+ICAgICAgIHBt
ZG9tYWluOiByb2NrY2hpcDogcmVwb3J0IGRvbWFpbiBlcnJvcnMgd2hlcmUgdGhleSBoYXBwZW4K
Pgo+ICBkcml2ZXJzL3BtZG9tYWluL3JvY2tjaGlwL3BtLWRvbWFpbnMuYyB8IDEyMiArKysrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDUwIGluc2VydGlv
bnMoKyksIDcyIGRlbGV0aW9ucygtKQo+IC0tLQo+IGJhc2UtY29tbWl0OiBlOWE5ZmVkNTdiNzJi
ODExZmJhZjYyNjczY2Y1NjcyN2EzMzU4ODk5Cj4gY2hhbmdlLWlkOiAyMDI2MTEyNi1wbWRvbWFp
bi1yb2NrY2hpcC1jbGVhbnVwLWUwNjdhNjk5MDliYwo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4g
QXJ1biBJeWVuZ2FyIDxhaXllbmdhcjE5OTBAZ21haWwuY29tPgo+Cj4KCkFwcGxpZWQgZm9yIG5l
eHQsIHRoYW5rcyEKCktpbmQgcmVnYXJkcwpVZmZlCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgt
cm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
