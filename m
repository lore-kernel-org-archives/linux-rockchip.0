Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33941606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KXxvE4uh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BB1vHj1d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=En1M3M5q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OvBrfdIlmloqay7ZdMRVspMxHR55yfmMotpbayWDzGU=; b=KXxvE4uhmOFIk+8kNQmWj0yRBN
	PtdTJgjAV/dsHW8wptKJN0OIGg5xjFEOolXuftU9efsmOiJ265qGmbh1P9WqYPsDow7hZ9ya2j00W
	CHYTIMGv+qU+ROPPk6VrBos5JibYkhacOwVkW0zabG0hSbxqVVcmUZeOnGGNiEo5XNgqnK9JM+xZD
	kOjAyFlA/u9DgnP9Mx1ECZ91aR7UPNK8HHdNloeCUtL2+3YBh0zfbyZUcZRDxMN8aYmCSEv4HcLym
	c8M/MfYjchqILvEGmsnCByv0VU41dROXd6kGtoGe5aH5jYgoaQAay214sQPbVVl3MJ96GOPsSIcol
	NCJRcUlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsI3-0000000FmJu-2wtU;
	Thu, 24 Dec 2026 23:32:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHg-0000000Fm1y-0xDI
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:47 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkh5c080247
	for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 23:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=; b=BB1vHj1dk0OZvxHx
	DOg457qaDPpHaryngoxTm7QykLXulJ9RzGH70dhPBL2UWrh1RN2lgpexIH4iEX+p
	1E1oly8XAZEKW/dpoRRCVriTpC9G+S2UtTulVfElWXZtG5LyBrS7QufyRqCN2QKP
	1sgDsXnlwimKmhXEAf1s00vyvp5WSGl11LhnXypR9m8SJdhtp0zplqluI22dms1G
	QhKmgqduXbwDroQiIP36J0qqNt7mbF9W5CQAVTgcNJsppAD8g5irPTRbfUcnXlxp
	7iR70bjDLIIUvJphNouJxeX8AZaiWG2aJq5wTUtnf/l0HdKaDYhL3wt4VdOld5O/
	fTgBsQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw73y78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 23:31:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so623046185a.2
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 15:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155102; x=1798759902; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
        b=En1M3M5qwsqQxwruXbNYMMUbALf0UDtQbehBBWUjxe75MZjhcZ/2nKnJgB4Hzsq1pB
         Im1cJGNzHNFW3F19Bzht5jLFRC2oB76Qak/tFTtP09jYvo5hNoAKPIr6j3VhUKGXjZv8
         tJkD7H14VxghOCLxK7qCqqdpRqzE/KXRJoVNRzmSx0RfuBbUzKJIEiqX9u3Cm1zXC19I
         f17OpldoUMP5n1cINIhqeEScPGzy9hx7zB9jYTATqjTpye8qgAxWdvLgQaHqEPz9aSG+
         /K+gGzGqBAzpRIpsd0uayTN1k5VnlqNvlX771bo0WziQZt3oWQlHrJsdlCwkexK8rTf9
         22uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155102; x=1798759902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
        b=pX7KTmRhb2cggzt9F9NnqDOZFuGbbNM2/FlJ0QnXAlgOAvlYUe9EMITEp0lkv4VMEx
         i8a6nutDbcJmBbc4jNoOoFSd3Kx3Q7yFVys6aso84kirxadP5MaKYViQgBT5fKrTVdtE
         A93dXyiA61YAlsR0zq5jIP4ZLr3Q4jdi3bDOGM+lLJp8ylZ07GcKnM9vogsy2xzPtL/t
         jro9Wd24UgRhoP2Yi/uBtUK7wsf6NcYsG13696dZOxxehOBKlrSL3evT+7ftZx9ESK5a
         A/o4jFx6MQFTejRbZpDK8uDQTtpvbDg3Y6SHk9xztOZBuM0MstawUaTVdzYbMvxSps31
         39OA==
X-Forwarded-Encrypted: i=1; AL+hErHaRstkFNWKdBqKYKVTOodqNQp9j65CN2JwwT6l1+gdcaL7TWuuKHOakFXMXS4Bd15fokZODU3DcNrB0V0iWw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGHVLNT5fGeDkp4ynF3tDv6ou9tCykuwwOZRr9sIXOaaeZgCisx
	gi2JDgGuXxbBoyOqeguQmn4S8bsHVYWLhlfA+u5Pd/7YeYtsgDL2qVnA/bPzymMbpgds1csj4e6
	DBelwb0ELiSPdzpZGnOxPDl/OEeUIXgLwU3711RvviZ0DbgYTzkTHFoFQithqFpyyxmFbz84K4Q
	E=
X-Gm-Gg: AZFdTZd9yd9B7Vjro+EZtL1k5rgNH5nJ3hBiFE1v8TFyv2iX8yeI3D9RzH/rbyygv73
	bRv/NaWWQW48fWx3/DyzZ9yUFJn+z0s8GtIftk8cRIUfp7olBvnaNnlTN4DJUssh0A5B3PBayEG
	X/xA8iBGbvuhmzpiAr02X8hv8ZPaOg9SQV9lV/7Zlk8+LZmfS6/ZTJgSC+8RkPKqNJvsd1w5dRH
	93WFV2FEb/1jQuyLikjFYvQC//rSi9UXdMyPEH/muY1Kn3Y6Q3pRrUjRfoskwLpn4PXeJTddQP9
	LsVxZ0WG2Rt1iAjzre8ilqv/EppFW0js92NHlO5GnDpQIrs13L7kMeHsKm9FpjyKanAdNJ3l8FE
	C0pZWkLwo3eih7FvlO8ZenUijuRJolZaDhWG1NoX03JYyn1zSSFkqCEJnwcbs3gK/iBrhDFMc+7
	7rtQSI5rOW3mCimEJkZpN8MMvQWaPUuWQupoeuBZxcPMIbDHQae60RbB6jHRBuooEwQ6khW0+R
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id af79cd13be357-95667d1093amr1896404085a.42.1798155102429;
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id af79cd13be357-95667d1093amr1896399785a.42.1798155101918;
        Thu, 24 Dec 2026 15:31:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:08 +0200
Subject: [PATCH v3 5/6] iommu/msm: unwind the attach path when programming
 a context fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TClyWOgi04yrZJMghYFuuoZ5mDuecEgnYUszM+k1bWs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFsiMHm4dl0kGFC83/ZDy4w+vhXzNNRAtRx
 P4P13i1FaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1WhWCACN4MMB4TDj1U2pXcuojLEb+wGTnKPEQpbKQP6hU4rUcov3upnZm44if9WW8YqIdxBBjY8
 MyHV8267L9iRXDLPyR3141CzARTbP+6PThZmNjBBTcymHOVYBKWGYJV+6fijijVFB67CQNdyCBT
 DYB0ulBYizlQsmwaTBWc1X1XIou93ZJL9OIj38Gfebg4o29rrc1tSvW1AwBGgAsktd7iQ9jG7YH
 DCohOvjdxVboR1E5Bd5G0uNeaItCq1P6FH7Jf2PMSYgZkn04jo1nbulsAlX26pQrfcsPfW+zpdR
 RPZAwdpacZdiw/P+Xa9JwAJaSGbWgpTsiAoxhGBtCQKYE4P6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 83k0cn_O4ZgMvZZKoLb1Duq1aVKSw3H6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX1Wh542O0R3DK
 8hoKWcy2tcAu8burUGiexZ79vANEeqfevknCja2CdAbz9JTrMSJYKblq2wgRIbVgixWr1GgrCNn
 sMRFQfQmkDt1Kx4gY6IwLPWLOlNg2HK1HL6XrG/0eUssvsKMH56MHwFDbv0AKLCT2CA37UU5Pl8
 +gKo+HQQvqO+FJ0i8Eaxie1mn6sErigzN+LZTzw1cr10aIJN+vu0nm6DkKHIyF/yoG16oH7OKU7
 3CtkDfTY3XbT9jpGMsATZCedewtCJQyNWkLsAPCMbOpFgQ2sGi1n/KUHQ4+QAmil0efQKMDEZIo
 kQe3A8GujcghhV7KrN3BsyjQtwYcm3Q8h4eFBYZOhaXxB5Ro5QL4I7l2OA5lHuqqBaGo1VsIQYs
 bm8j9Mw3RfEcHbgoSsia0H0oKFLToqMA9P+YXm6AoJULWn6BEgzr0Or9aPM3BCK56+MiV+vwb4l
 bTu92VzZN4B64XRHkLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxboji4WvcfLG
 1bn2Y6EyAE7AJuytwsue/qTS3yoje3kaVo+hBWqSzakNp9NPZafFyDYHpFCjeRVDtdEaowJClKm
 0+EiKZmU4HAI25A/JQ6BbMHFL7pysRE=
X-Proofpoint-ORIG-GUID: 83k0cn_O4ZgMvZZKoLb1Duq1aVKSw3H6
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2dab5f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153146_116328_98413960 
X-CRM114-Status: GOOD (  17.84  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_iommu_attach_dev() enables the IOMMU's clocks before it programs a
context bank and disables them again once the context is running, but
the two failures in between jump straight to the exit label, which only
drops the spinlock. The clocks stay enabled for as long as the driver
lives, and every retried attach enables them once more.

The allocation failure leaves state behind as well: the return value of
msm_iommu_alloc_ctx() is stored in master->num before it is checked, so
a master that failed to get a context bank keeps an error code where a
bank number belongs. The next attach reads it as "domain already
attached" and returns -EEXIST forever after.

Disable the clocks on the way out, and only publish the context bank
number once it is known to be valid. Report the error the allocator
returned while at it, -ENOSPC when the IOMMU has no free context bank
left, rather than turning it into -ENODEV.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 31eae65abdbf..dce9aa5475a6 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -422,6 +422,8 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
+		int num;
+
 		master = find_master_for_dev(iommu, dev);
 		if (!master)
 			continue;
@@ -433,15 +435,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		if (master->num) {
 			dev_err(dev, "domain already attached");
 			ret = -EEXIST;
-			goto fail;
+			goto fail_disable;
 		}
 
-		master->num = msm_iommu_alloc_ctx(iommu->context_map,
-						  0, iommu->ncb);
-		if (IS_ERR_VALUE(master->num)) {
-			ret = -ENODEV;
-			goto fail;
+		num = msm_iommu_alloc_ctx(iommu->context_map, 0, iommu->ncb);
+		if (num < 0) {
+			ret = num;
+			goto fail_disable;
 		}
+		master->num = num;
 
 		config_mids(iommu, master);
 		__program_context(iommu->base, master->num, priv);
@@ -449,6 +451,12 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+
+	return 0;
+
+fail_disable:
+	__disable_clocks(iommu);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
