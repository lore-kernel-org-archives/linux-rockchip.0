Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B136E606A33D
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nPpLlpvm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/33/t6T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6eQw5GC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gjjORrmpBgWThoEh3IETUWEYIqgSHoOHGYpzff4fDAw=; b=nPpLlpvmhYEG3o6pFcpgYgtOti
	/aPFmPsasE6CwsiG2m1foVMHB1LFBAXLSa5sqY8MvefKS9LxtqHvkNdKLTQVWqZe3KRMrBXvngwZy
	QrxOf5VWJwpjzjrp6t4TIeP9WREjSVaAVxzhM8s5R6mkcBTUj5kuk2zjfXwgn9vKKrTjD6MZn9Wgl
	B0W35R8rMtXLKIGDh8r4YL5nhZukvNr85zWfXAhha5BwxQWv+9toOhyoILC6MDb7v5nU5a4iuSbtY
	KF5MLoZ59rGrkoBdlmI6rz2av3buMpL2GruCkpvqPv+8BwCuU7k+zPDEekiUfRWAoVUxBCrgakQJR
	BejXyPcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3XV-0000000BC3V-3Mfh;
	Tue, 22 Dec 2026 17:20:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3XT-0000000BC2n-0DLa
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:20:40 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH3xdA4084743
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:20:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SJW5obJaH0pU1ZZxspDg8M
	2XkL+dANRDF1KHX9rK32Y=; b=b/33/t6TE+pfaslP6bVxSaYwq04sKf1Db1s70K
	uMhghCkcPP62PnGNPm2EvKEAE30RAOGVzRZRBrr9lxAYus/my/IqZ4Q1hGd76GFJ
	Dmj9dEa8hEQcKnEBnxZ1dRkojxwQfk02bpAD8aoR85+9RXh8cQzKzP/Att5vA9Q/
	zGOJtfDC3t7/lk659WWyJnXW4JWPf/oFYwW53nbs76A72UgX5LcVZjzTyKiDXA0f
	tr35WMVTJr929VnADetAVHZ4lwjHh1RXLv7ks+AoOHkUuHC4+zqnlvCQvnsYbuKv
	hb+tUqJHpfxk4IxxrgW1KAdFKVmJsKk3znR9puOP/n+LCV5A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29amgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:20:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso1068385a91.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960037; x=1798564837; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SJW5obJaH0pU1ZZxspDg8M2XkL+dANRDF1KHX9rK32Y=;
        b=O6eQw5GCKNvXR/I5LFH/eDMw6T7Tipwc8nqnCfR4GuN8zpPXdgWgV6HSFFIYCfVD8C
         ykjgXNqPzdrnWPxmFukjADIuNRhrCslPDkSB7SNWK5dtj2MGYXfQJ1FLqXaUibKCDpcu
         SwFwg9cPrskI1kYWHmVYGMJy/YmDG90TVALLYwEii3YUT5aagxePSV5xWYunbTEcocTh
         p72umjiDf0eZdnCquiUQUIXgW8v0rCU0xAugOehazqpE4WdvpP21rHuEV947+p2LL51V
         zq6pKvGxsaN5qKCjGrkBhVcM0IIHpAHuwPtlQl53say4ndplehTlq8VaFqPC0jlGhO2Y
         AVxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960037; x=1798564837;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJW5obJaH0pU1ZZxspDg8M2XkL+dANRDF1KHX9rK32Y=;
        b=GlMwcxS1TF+cXLSdA15AEALJdl9FKYUby4eE+YEHWjltJpu+S9uMwRtgsy94GjRdbb
         ih/ACYOWiyR9bCHEf1cUVO22PAPU21lejQ8eeqUFKLPKvKyLrgU1/kqFIRe1otvaVw0t
         TZ3CP8eYJh9PgPW0TW7ueMWpwOh0+81JegvrD7cDpvL8/EVFgDJQMa4eu8sIcAYFxLWe
         C5DskkvpbYLFBNBrbl/Jn39iLMz4sxNopKoB6tM5tPdC9yIifkVuL4s/sdxjQbvtdkto
         0gGbHcPoE//Fwlgf+TPdZmTCre65Ck6HED3y6X1L9zRMZ9Izmubj6Qh9VoGK4NrAfwlk
         SiSA==
X-Forwarded-Encrypted: i=1; AL+hErGBZXHMR3MMUU6MvAX8eD4I+UeE21nMyyFtFhIzpRrTof47VXoMwkfndz0L6qGb6VGfW477eckBFj2MD1O8GA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF53xeAbYkknezawKHDHqCZGRm+PvI6f95Hy43GxA4iICT3MCuc
	AI5t/vtvnGpFjOoOCd3cB4Rg/tCU91Z5n99Do4bNMUkUpmaeFdYs+GrU9UNySSczh1HYGRSGO7i
	+ZbCCf2d+CLh2zyTBWQVPv5FunMExyhYzje3sXir89nCNK6FpxhgDcjDseZIztGoYj7R9/wvuK7
	I=
X-Gm-Gg: AZFdTZdwYKjvLLHfuzjUfbHhHEBFatoW37QgWLkieRkGb5Az6ccyijKpw4IkIJCIERt
	Uju8AVOKpkFj4isWsFUzI0co6lYBzAmnjXWUatKpX+LI6GKfjxpMP2BEaYV2kss9kkANs3nAG65
	9RZRENiVXH63hQjvXtVPE+zOmgDFtCpCbE3w7LAL/uSckrWDQn2F+Ze9i+DC6OyyxwylzSlT0Ci
	rL/BN3IkrWakT6szuBaMrlI3J4s/jlkz7jKRsUQ6FozXlDh22GKBGRybbGxubG3/EYOCv9reMzv
	OdrO2EjReFXPchlThXBplX18eu/lb3tW2OQzW0/6TG7Tf284kpSocJSFrRCNh/3yf/O+3Qzv6y9
	f6SX4kVgsZXxTSsh3Lq4ZVOItrL0yqDkv0rcXuWNx4y2DokzaoNPgv316t91Hidnf/fph5SLVQ0
	ntgg5/aZ9T2hdXsw==
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr2409800a91.19.1797960036805;
        Tue, 22 Dec 2026 09:20:36 -0800 (PST)
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr2409755a91.19.1797960036223;
        Tue, 22 Dec 2026 09:20:36 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:35 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH RFC net-next v2 00/11] net: introduce Qualcomm XPCS support
 and add Nord Ethernet plumbing
Date: Tue, 22 Dec 2026 22:49:46 +0530
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADSxKmsC/32PUWvDIBSF/0rweQY1RtNQRmGwH7DXUYKaa2tZt
 NEkZJT+95lsz3u5cLjnnu+eB0oQHSTUFg8UYXHJBZ8FeymQuSp/Aez6rBEjTJADq/BowtCtd5M
 6H2LfwaAM1pYdBGjeANcoX94jWLfuqZ/o4/2t8DBhD+uEznl7dWkK8XtHLnT3/Ju+UEww19SIh
 ikriT2FlMpxVl/ZPJR5oPPzlxphnHOF6Q89QEpqr9AWx41BGW0IrQUhJRWsrmtM8S3bfR9VucD
 FRXWbTzoG1efYLfp166NVArzB3NQWspJMgNS2ASGtJUZS4KTiilU9FcpqwSmrCM9PPX8AqaIrT
 V8BAAA=
X-Change-ID: 20260923-qcom_xpcs_nord_emac-bf296eb48e4b
To: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=6289;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=9g/6XjKdbzShIfd169rG8hIAkB6pR9t/fL8PIezkavw=;
 b=NEhvgdbDGnqXnBXlMvbJ8qRy1Mis6RGgfHvz0f4bYZyIyXJTg5OfW7fdq2BGiaOckRP/32q8+
 iRyTIT0wtcDB7VhuyxF7calANnP6cxkwOOYw9r7dEnJPhBnm+7++yqz
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX297UxzbkDusA
 7+HU241/+wxkR5M2q8iNGMP9aajCzQEfXiIrxBN/MHo6VuvG/nmNiVOngKgQtTrUsDuzBY1cGZC
 orgrIMUFS44+mNyVw1SvosgdRqO6Qn0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX4OFDJYqPX/nn
 kXiFTRJNFScKHSyZjG3Q/8IKrfL55HxFngtyPFsiNNUejKIpRPrxEuhS+fe9v1WlabGz1tAoiHm
 DfJ+OW6IMeQn2L6SxWks/islQBCEqnaKPy1JemMlNAoy5bfO8M1PFrsGpi8DAl6jSuYQvwOg2N7
 zu0uwcZz6NHhycBoGGTolOtkhKMu2wNBbqPrSjX2lZGmkNwMhwx+HRsHc6+BuY4tdEVGR1TuuPq
 uLioMz+wwkSrFiAGcVaLki1tnrOq7WKfJX9naPofzKWKryP2ZMga2IhH/F/dy3L33LML4DS1akF
 +kwcLjteKR+rLAFIliHHx+M/YVsB8Q+smGCa+Kib1uis+O8lR9nujFQtGDm1gYs+0F9X3MGq+KE
 tMfa8ApF6wyhyB/0N28rtp6/HWqM8AaVoF+Hg2ZWWNOxK+/MMH/U5gSbYv29ikLeMtsM1MK5p+K
 hI47VaINQeIaGPTC2+Q==
X-Proofpoint-ORIG-GUID: AcWAEZ0CroNAQEy6ugfSJgmTol4GriY-
X-Proofpoint-GUID: AcWAEZ0CroNAQEy6ugfSJgmTol4GriY-
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2ab166 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=Q-fNiiVtAAAA:8 a=EUspDBNiAAAA:8 a=P6K-_5nEphcMbZcesxkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092039_199456_DFF9D98B 
X-CRM114-Status: GOOD (  20.97  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgooVGhpcyBzZXJpZXMgc3RpbGwgaXMgaW4gUkZDIHN0YWdlIGFzIEkgZmFjZWQgYSBjb3Vw
bGUgb2YgaW50ZXJlc3RpbmcKY2hvaWNlcyB3aGlsZSBwcmVwYXJpbmcgdGhlIFF1YWxjb21tIFhQ
Q1MgZHJpdmVyOiAxLiBzaG91bGQgdGhlIFhQQ1MKYWx3YXlzIHJlcG9ydCBtZWRpYSBjb21wYXRp
YmxpdHk/LCAyLiBob3cgdG8gc2VsZWN0IGFuIGFsdGVybmF0aXZlClVTWEdNSUkgQU4gbWVjaGFu
aXNtIHNpbmNlIHRoZSBYUENTIGRyaXZlciBqdXN0IGRvZXMgYSBpbnRlcmZhY2UgbW9kZQpjaGVj
az8gTGFzdGx5LCBJIGFtIHRoaW5raW5nIG9mIHNwbGl0dGluZyB0aGUgUXVhbGNvbW0gWFBDUyBz
dXBwb3J0IGludG8KaXRzIG93biBzZXJpZXMgZ29pbmcgZm9yd2FyZCwgc2luY2UgdGhpcyBzZXJp
ZXMgaGFzIGJlY29tZSBsYXJnZXIgdGhhbgpJJ2QgbGlrZS4pCgpUaGlzIHNlcmllcyB3aGljaCBh
ZGRzIHRoZSBYUENTIGFuZCBFVEhRT1MgcGx1bWJpbmcgcmVxdWlyZWQgdG8gZW5hYmxlCjEwIEdp
Z2FiaXQgRXRoZXJuZXQgb24gdGhlIFF1YWxjb21tIE5vcmQgU29DLiBUaGlzIGlzIHRoZSBmaXJz
dCB0aW1lClVTWEdNSUkgdG9nZXRoZXIgd2l0aCBhbiBleHRlcm5hbCBQQ1MgaXMgYmVpbmcgc3Vw
cG9ydGVkIGJ5IHRoZQpkd21hYy1xY29tLWV0aHFvcyBkcml2ZXIuCgpUaGlzIHBsYXRmb3JtIHdh
cyBzb21ld2hhdCB0cmlja3kgdG8gd29yayBvbiwgd2l0aCBzZXZlcmFsIG5ldyBwaWVjZXMKaGF2
aW5nIHRvIGNvbWUgdG9nZXRoZXIgYWNyb3NzIHRoZSBNQUMsIFhQQ1MgYW5kIFNlckRlcyBsYXll
cnMuIEFueQpmZWVkYmFjayB3b3VsZCBiZSBhcHByZWNpYXRlZCwgcGFydGljdWxhcmx5IGFyb3Vu
ZCB0aGUgWFBDUyBtb2RlbGxpbmcKYW5kIHRoZSBnZW5lcmljIHN0bW1hYyByZWdpc3Rlci1sYXlv
dXQgY2hhbmdlcy4KClRoZSBvdmVyYWxsIGhhcmR3YXJlIHBhdGggbG9va3MgbGlrZSB0aGlzOgoK
ICArLS0tLS0tLS0tLS0tLS0tLS0tKyAgICAgICstLS0tLS0tLS0tLS0tLS0tLS0rICAgICAgKy0t
LS0tLS0tLS0tLS0tLS0tLSsgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tKwogIHwgICAgRFcyNUdN
QUMgICAgICB8IC0tLT4gfCAgU3lub3BzeXMgWFBDUyAgIHwgLS0tPiB8IFFDT00gU0dNSUkgUEhZ
ICAgfCA9PT0+IHwgRXh0IFBIWSAvIFN3aXRjaCB8CiAgfCArIFFDT00gRVRIUU9TICAgIHwgICAg
ICB8ICsgUUNPTSB3cmFwcGVyICAgfCAgICAgIHwgICAgKFNlckRlcykgICAgICB8ICAgICAgfCBV
U1gvMTBHQkFTRS1SICAgIHwKICArLS0tLS0tLS0tLS0tLS0tLS0tKyAgICAgICstLS0tLS0tLS0t
LS0tLS0tLS0rICAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLSsgICAgICArLS0tLS0tLS0tLS0tLS0t
LS0tKwoKVGhlIHNlcmllcyBjYW4gYmUgYnJvYWRseSBkaXZpZGVkIGludG8gdHdvIGFyZWFzOgoK
MS4gUXVhbGNvbW0gWFBDUyBzdXBwb3J0CgpOb3JkIGludGVncmF0ZXMgYSBTeW5vcHN5cyBEZXNp
Z25XYXJlIFhQQ1MsIGJ1dCBleHBvc2VzIHRoZSBQQ1MsClBNQS9QTUQgYW5kIE1JSSBNTUQgcmVn
aXN0ZXIgcmVnaW9ucyB0aHJvdWdoIHNlcGFyYXRlIGRpcmVjdC1NTUlPCndpbmRvd3MgaW5zdGVh
ZCBvZiB0aGUgc3RhbmRhcmQgY29udGlndW91cyBvciBpbmRpcmVjdCBYUENTIG1hcHBpbmdzLgoK
VGhlIFhQQ1MgYWxzbyB1c2VzIENsYXVzZSAzNyBjb250cm9sIGFuZCBzdGF0dXMgZm9yIFVTWEdN
SUksIHdoaWxlIHRoZQpnZW5lcmljIFhQQ1Mgc3VwcG9ydCBjdXJyZW50bHkgaGFuZGxlcyBVU1hH
TUlJIHVzaW5nIENsYXVzZSA3My4KCjIuIERXMjVHTUFDIGFuZCBRdWFsY29tbSBFVEhRT1Mgc3Vw
cG9ydAoKUGF0Y2hlcyA2IHRocm91Z2ggMTEgYWRkIHRoZSBOb3JkIEVUSFFPUyBiaW5kaW5nIGFu
ZCBkcml2ZXIgc3VwcG9ydC5UaGUKTm9yZCBpbnRlZ3JhdGlvbiBoYXMgc3BhcnNlLCBwbGF0Zm9y
bS1zcGVjaWZpYyBNVEwgcXVldWUgYW5kIERNQSBjaGFubmVsCmFkZHJlc3NlcywgYXMgd2VsbCBh
cyBhIHJlbG9jYXRlZCB0aW1lc3RhbXAgcmVnaXN0ZXIgYmFuay4gVGhlIHNlcmllcwp0aGVyZWZv
cmUgYWRkcyBvcHRpb25hbCBYR01BQyByZWdpc3Rlci1sYXlvdXQgZGF0YSB3aGlsZSBwcmVzZXJ2
aW5nIHRoZQpzdGFuZGFyZCBsYXlvdXQgZm9yIGV4aXN0aW5nIHBsYXRmb3Jtcy4KClRoZSBFVEhR
T1MgZHJpdmVyIHRoZW4gc2VsZWN0cyB0aGUgWFBDUyBwcm92aWRlZCB0aHJvdWdoIHBjcy1oYW5k
bGUgYW5kCmFkZHMgdGhlIE5vcmQgd3JhcHBlciBwcm9ncmFtbWluZyByZXF1aXJlZCBmb3IgVVNY
R01JSSwgaW5jbHVkaW5nIHRoZQp0aGUgcGxhdGZvcm0tc3BlY2lmaWMgSU9NQUNSTyBhbmQgbG9v
cGJhY2sgY29udHJvbC4KClRoaXMgc2VyaWVzIGhhcyBhIGZ1bmN0aW9uYWwgZGVwZW5kZW5jeSBv
biBKaXRlbmRyYSBWZWdpcmFqdSdzIERXMjVHTUFDCndvcms6CgpodHRwczovL2xvcmUua2VybmVs
Lm9yZy9uZXRkZXYvMjAyNjEyMTgwMTU2MDAuMTYyNTU1LTEtaml0ZW5kcmEudmVnaXJhanVAYnJv
YWRjb20uY29tLwoKVGVzdGluZzoKSW5pdGlhbCB0ZXN0aW5nIHdhcyBkb25lIG9uIHRoZSBOb3Jk
IFJpZGUgU1ggcGxhdGZvcm0sIHdoZXJlIGJvdGgKRXRoZXJuZXQgcG9ydHMgY29ubmVjdCB0byB0
aGUgb24tYm9hcmQgTVYtUTYyMjMgc3dpdGNoIHVzaW5nIGZpeGVkLWxpbmsKVVNYR01JSSBhdCAx
MCBHYnBzLiBUaGUgdGVzdGluZyB0cmVlIGluY2x1ZGVkIHRoZSBEVzI1R01BQyBkZXBlbmRlbmN5
CmFuZCBzb21lIGFkZGl0aW9uYWwgZml4ZXMgb24gdG9wLgoKSSBhbHNvIGdvdCBhIE5vcmQgUlJE
IGJvYXJkIHJlY2VudGx5IGFuZCB3YXMgYWJsZSB0byBydW4gYmFzaWMgc21va2UKdGVzdHMgb24g
aXQgd2l0aCB0aGlzIHNlcmllcy4KCkNoYW5nZXMgaW4gUkZDIHYyOgooVGhlcmUgYXJlIGEgbG90
IG9mIGNoYW5nZXMgdGhyb3VnaG91dCwgYnV0IGhlcmUncyBhIHNob3J0IHN1bW1hcnkuKQotIFJl
YmFzZWQgb24gdG9wIG9mIEppdGVuZHJhJ3MgRFcyNUdNQUMgdjEwIHNlcmllcy4KLSBBZGRlZCBh
IFF1YWxjb21tIFhQQ1MgcGxhdGZvcm0gZHJpdmVyIGZvciBOb3Jk4oCZcyBNTUQtdG8tTU1JTyBy
ZWdpc3RlcgogIGxheW91dC4KLSBTZXBhcmF0ZWQgWFBDUyBwbGF0Zm9ybSBkYXRhIGZyb20gZGV2
aWNlIGlkZW50aXR5IGFuZCBtYWRlIG1lZGlhCiAgY2FwYWJpbGl0eSB0YWJsZXMgb3B0aW9uYWwu
Ci0gU3BsaXQgcmVsb2NhdGVkIHRpbWVzdGFtcCByZWdpc3RlciBzdXBwb3J0IGZyb20gY3VzdG9t
IFhHTUFDIE1UTC9ETUEKICBsYXlvdXRzLgotIE1hZGUgdGhlIENMMzcgVVNYR01JSSBzdXBwb3J0
IGdlbmVyaWMgdG8gdGhlIFhQQ1MgZHJpdmVyLgotIFNwbGl0IHRoZSBTR01JSSBsb29wYmFjayBj
YWxsYmFjayBjb252ZXJzaW9uIGludG8gYSBwcmVwYXJhdGlvbiBwYXRjaC4KLSBMaW5rIHRvIFJG
QzogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbmV0ZGV2LzIwMjYwOTIzLXFjb21feHBjc19ub3Jk
X2VtYWMtdjEtMC00YjFjNjgyYWY3MGZAb3NzLnF1YWxjb21tLmNvbS8KClNpZ25lZC1vZmYtYnk6
IE1vaGQgQXlhYW4gQW53YXIgPG1vaGQuYW53YXJAb3NzLnF1YWxjb21tLmNvbT4KLS0tCk1vaGQg
QXlhYW4gQW53YXIgKDExKToKICAgICAgZHQtYmluZGluZ3M6IG5ldDogcGNzOiBkZXNjcmliZSBR
dWFsY29tbSBYUENTCiAgICAgIG5ldDogcGNzOiB4cGNzOiBtYWtlIG1lZGlhIGNhcGFiaWxpdHkg
dGFibGVzIG9wdGlvbmFsCiAgICAgIG5ldDogcGNzOiB4cGNzOiBzZXBhcmF0ZSBwbGF0Zm9ybSBk
YXRhIGZyb20gZGV2aWNlIGlkZW50aXR5CiAgICAgIG5ldDogcGNzOiB4cGNzOiBTdXBwb3J0IENs
YXVzZSAzNyBVU1hHTUlJIGluc3RhbmNlcwogICAgICBuZXQ6IHBjczogQWRkIFF1YWxjb21tIFhQ
Q1MgcGxhdGZvcm0gZHJpdmVyCiAgICAgIG5ldDogc3RtbWFjOiBTdXBwb3J0IHJlbG9jYXRlZCBY
R01BQyB0aW1lc3RhbXAgcmVnaXN0ZXJzCiAgICAgIG5ldDogc3RtbWFjOiBTdXBwb3J0IGN1c3Rv
bSBYR01BQyBNVEwgYW5kIERNQSBsYXlvdXRzCiAgICAgIGR0LWJpbmRpbmdzOiBuZXQ6IHFjb20s
ZXRocW9zOiBBZGQgUXVhbGNvbW0gTm9yZCBFVEhRT1MKICAgICAgbmV0OiBzdG1tYWM6IHFjb20t
ZXRocW9zOiBTdXBwb3J0IGV4dGVybmFsIFhQQ1MKICAgICAgbmV0OiBzdG1tYWM6IHFjb20tZXRo
cW9zOiBTZWxlY3QgU0dNSUkgbG9vcGJhY2sgdGhyb3VnaCBtYXRjaCBkYXRhCiAgICAgIG5ldDog
c3RtbWFjOiBxY29tLWV0aHFvczogQWRkIFF1YWxjb21tIE5vcmQgc3VwcG9ydAoKIC4uLi9iaW5k
aW5ncy9uZXQvcGNzL3Fjb20sbm9yZC1kdy14cGNzLnlhbWwgICAgICAgIHwgIDY1ICsrKysKIC4u
Li9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9xY29tLGV0aHFvcy55YW1sICAgICAgIHwgIDI4ICst
CiAuLi4vZGV2aWNldHJlZS9iaW5kaW5ncy9uZXQvc25wcyxkd21hYy55YW1sICAgICAgICB8ICAg
MiArCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1pY3JvL3N0bW1hYy9jb21tb24uaCAgICAgICB8
ICAgMSArCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1pY3JvL3N0bW1hYy9kdzI1Z21hYy5jICAg
ICB8ICAxOCArLQogLi4uL2V0aGVybmV0L3N0bWljcm8vc3RtbWFjL2R3bWFjLXFjb20tZXRocW9z
LmMgICAgfCAyNDkgKysrKysrKysrKysrKy0KIC4uLi9uZXQvZXRoZXJuZXQvc3RtaWNyby9zdG1t
YWMvZHdtYWMtc29jZnBnYS5jICAgIHwgICAyICstCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1p
Y3JvL3N0bW1hYy9kd21hYzUuaCAgICAgICB8ICAxMSArLQogZHJpdmVycy9uZXQvZXRoZXJuZXQv
c3RtaWNyby9zdG1tYWMvZHd4Z21hYzIuaCAgICAgfCAgOTYgKysrKy0tCiAuLi4vbmV0L2V0aGVy
bmV0L3N0bWljcm8vc3RtbWFjL2R3eGdtYWMyX2NvcmUuYyAgICB8ICAzNSArLQogZHJpdmVycy9u
ZXQvZXRoZXJuZXQvc3RtaWNyby9zdG1tYWMvZHd4Z21hYzJfZG1hLmMgfCAxMjcgKysrKy0tLQog
ZHJpdmVycy9uZXQvZXRoZXJuZXQvc3RtaWNyby9zdG1tYWMvaHdpZi5jICAgICAgICAgfCAgMzcg
KysrCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1pY3JvL3N0bW1hYy9zdG1tYWNfZnBlLmMgICB8
ICAgOSArLQogZHJpdmVycy9uZXQvZXRoZXJuZXQvc3RtaWNyby9zdG1tYWMvc3RtbWFjX3B0cC5j
ICAgfCAgIDIgKy0KIGRyaXZlcnMvbmV0L3Bjcy9LY29uZmlnICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgIDExICsKIGRyaXZlcnMvbmV0L3Bjcy9NYWtlZmlsZSAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgICAxICsKIGRyaXZlcnMvbmV0L3Bjcy9wY3MteHBjcy1xY29tLmMgICAgICAg
ICAgICAgICAgICAgIHwgMzY3ICsrKysrKysrKysrKysrKysrKysrKwogZHJpdmVycy9uZXQvcGNz
L3Bjcy14cGNzLmMgICAgICAgICAgICAgICAgICAgICAgICAgfCAxNjMgKysrKysrKystCiBkcml2
ZXJzL25ldC9wY3MvcGNzLXhwY3MuaCAgICAgICAgICAgICAgICAgICAgICAgICB8ICAyOCArLQog
aW5jbHVkZS9saW51eC9wY3MvcGNzLXhwY3MuaCAgICAgICAgICAgICAgICAgICAgICAgfCAgIDEg
KwogaW5jbHVkZS9saW51eC9zdG1tYWMuaCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAg
MTAgKwogMjEgZmlsZXMgY2hhbmdlZCwgMTEyMyBpbnNlcnRpb25zKCspLCAxNDAgZGVsZXRpb25z
KC0pCi0tLQpiYXNlLWNvbW1pdDogNzM3MjZlN2JmOGU2N2ZmMGM3MWU0MDM0YTIzZDE2YWZiNjQx
MjMwNApjaGFuZ2UtaWQ6IDIwMjYwOTIzLXFjb21feHBjc19ub3JkX2VtYWMtYmYyOTZlYjQ4ZTRi
CnByZXJlcXVpc2l0ZS1tZXNzYWdlLWlkOiA8MjAyNjEyMTgwMTU2MDAuMTYyNTU1LTEtaml0ZW5k
cmEudmVnaXJhanVAYnJvYWRjb20uY29tPgpwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IGRjMzQyYzRk
Yzc3NDgzYmIwYzU4NjZkMjZmMjczNDk0MmZiZmUwOTgKcHJlcmVxdWlzaXRlLXBhdGNoLWlkOiA3
ZWYzOTVkNzI4ODljNmVmMDEzZGUyMmQ5N2JlMTExNDY2ZDVmODdhCnByZXJlcXVpc2l0ZS1wYXRj
aC1pZDogODFhNTZmMzcxMjAwYzQyNGUxY2Y4ZjdlZGJlMzUzMjhmZDhhMjJmMQpwcmVyZXF1aXNp
dGUtcGF0Y2gtaWQ6IDczMzQ5ZmNmYWMzNDNhYzc2MGJhZTIxYmFlYjVmNTc1MGYzZThmZTMKCkJl
c3QgcmVnYXJkcywKLS0gIApNb2hkIEF5YWFuIEFud2FyIDxtb2hkLmFud2FyQG9zcy5xdWFsY29t
bS5jb20+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
b2NrY2hpcAo=
