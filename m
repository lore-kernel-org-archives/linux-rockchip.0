Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907DC606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Jlq9dCx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PeyUcmFW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDZMbDtO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o7RtI7HgLrHK2/1MAm9KsTW2QR5EyFRw+yOjqe5EYyg=; b=3Jlq9dCxNdLA8M8YQ/WygIvj3Q
	8dYOJRTmtOyOOzdYdnutN0eFpvZTqGoBIfffttHraiR2xPJnMyhF4rJB5kvyxMTEYF3op3+6yzYbW
	3yIXXrpy6Laq60MKgetXSz3B53+V04nW83MmIPeT20RVvYCjmWbT6S1TZZ5xOj0eVxFwjOY7GF9wX
	nfmMd8M4vtmjE9dfoV73hI4lx5v4F/d/dQ57wymDO3XqkAXEn8IOjPNh4wRw6XUFqnkDZOQPyorn8
	F8sNrO4uBmdf+6dc4KS2kG306SyE/78hx6D+Y9y9MRVzSQCuPr8qKezN2l/mT+l2cud43Zvejs7xz
	nBU157uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsI3-0000000FmIR-0Xas;
	Thu, 24 Dec 2026 23:32:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHc-0000000Flxm-0CPt
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:41 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlRl72524337
	for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 23:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=; b=PeyUcmFWUtTBme1I
	xB7qNKc3XAX1eBLLrY23vXf+4kkbRA0q4ym2Rxoy6IhrQbDTfUwwDbkbU2+gCK2r
	lmOnwuuGx9+1Pj2u3ZNMJi6oJpfmehLf+0qxdtV9PpNT94J4Es8l8XwZ6OwwTd20
	+QA+NxNjHtqLxRoxdpyDIuKwaEMhhJlbIoi4nGfVz2zDawTln7gINYnqcyBdB2/8
	hNjAZkzU5Rz2Y+jH2XWKxMZCiLDysC79KAlrQqDU4iC/XCkw5/Q6ayzuzKhrQra3
	sg3/zKeQwg7l9SyHh04jcEAW52cs5O56V+VZLNCnPe71HZMgqD7t/K8PmVkyq/8S
	Wh2fEQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 23:31:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so478472185a.1
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 15:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155098; x=1798759898; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
        b=GDZMbDtOv5s15L2QT9ezOt0uzfGSaFjMvpMPwpr596/F0MhSTTUIZ705JiXxs3j/Cw
         VTCaIkw4i1WZWcOUsDRnNbGFZWRAX+BXxFGc5CBMxTyCUbcUT24fGWMCIXgbtet/oD9s
         5MKKyfDAGuTHL8TO3CtApcweIydhzkYTAB937gPgM3cTl6aDCiwFA8TCP4/425F+oazW
         VZWZEmXGVtwFYA9kklbVH/fRb69AdNp2edGLUO7z3egjWSzQ9W9vWioMq0VmYdTNlazo
         dCGRuunqSe3Av8HGH/ES165aXOxh+rzvAq1ai0ii8m/HMPRgvRFXaAYvMuFdl7oeHQFx
         fKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155098; x=1798759898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
        b=UH28+XFEMVYXtvvOHcTuRbVxOd5ry63eIxe8eQfw9fA16gUES9xlL7mozI8entxAJJ
         mIkFj3hU+egS7DWoqH7A/TQYfgPrE2NPE5gQf/1aXcVAnFXfNM0mPB2RyFHXcckY06Hj
         5eOGwdlz9z1JgF58mIvtEYO/Tt5tTzAgmmn0+nb4zykXFbO623LnAuwGbNmBXVbDUw1G
         Ys9BuHTYxT6ENubjQobvz/e9doDZfo6bNimB7XRzrRT+YR1woSNWkZIqPtJqfxVUL0h/
         w7RifZO/Z33nE5F7mNQsHQ286gVecVNKsNwjbeNkGuD2L8PyYmhOXkMaCwoeRNZyapJF
         cuvA==
X-Forwarded-Encrypted: i=1; AL+hErH4I9Rdi/rDOD/68TblJ+WiwGM9zNW7MYqPe+nE4xa9HA1wiTlaZPEddd1C1p7yzb7Gjf69MT6Ok33hD41vDA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFrmy2AAI4zQFQnoXWTGZSUzPCAdLssWVXL2IM5fRt1SCY1bdQ2
	RfyJubluJJjHkmSUd532VRrrM2EZAPEzj8f2pvLhOR/1yphLy/0ObbzYp93vWxtDhWGekqSAIgN
	kuCjATosSivTEL3OJqsoRp89av9B2fpGHZHmusYDwpjepr56mCNqlW/CzyeSH0LJ1kGpcsfrUBa
	4=
X-Gm-Gg: AZFdTZf2LOueEGk8W4FG0M/vzNR6Yxr6drRfY5TUasVazPWm5co8gXotoOe3klrVr6v
	5MqT4La9fQiXI6a0jcxM1wvzJdnTER3pXK4SNcEg7eKZfkvysuPQyF9mrad8byIoHFnGXuIK2/J
	rHboTr35P8qiWDyUKOfQpcEeeiLlQ1QUfaBIniwB5DePBBC/bx9iA+ypWBSsKq0N+5cwO9sOwot
	p7uLLnKwX+mBVKtnqxs51UO07tiJI4Ba/dAfPM0DqWyUeAyulcG9Or2fgqREySzI1VYSJARXSFd
	wdWfP+i/srFaNK+l1Pj3qTV+F6vL5AWhLFBwhurG24e1r9UEKiZRXlrIIXbBsAOQyUmggTxrzY0
	Z1HZKiY8mmU1t8exRc4F9tzDdzEvCaQUgONVwMabst0xhTNshBYwwSWJ9YaFPmTrgBWk55oKSTX
	pyMJBZNdb/4xZyFLRJHduFtdwjrPVQemMpiDNyARcnJHqWe7zkLbG+O8A0s5zZXJs24hellXUt
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id af79cd13be357-9562ba37f46mr1886661485a.30.1798155098098;
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id af79cd13be357-9562ba37f46mr1886656285a.30.1798155097612;
        Thu, 24 Dec 2026 15:31:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:06 +0200
Subject: [PATCH v3 3/6] iommu/msm: use the IOMMU device for page table
 allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261225-fix-qcom-smmu-v3-3-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VIS0R0EW2yb+wykcUg7sRv+J/G3XK9Z4kKONfF58Wg8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatDL0i8rD8u7pDtaDRYVqRLQSGDV1INviEBZ
 2+a7MjCLiCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQwAKCRCLPIo+Aiko
 1fpqB/9Q+5eokMJ111qipHmjh3yj5Ja5BbuNV2FNPlVGueB/NhwbWePCpyjqdmOiTLcAbRphD9x
 /qkDlLAletYpKxTvLDj4nusvWXHOQnd4vdmpOUXTFlSmIkx6ys+9HpqQkWiuFXBrJcuKc444HKW
 5yp+0vlbIKEiHpqwyjwJvoHN2jz9i52Unkc+odPcrm5cubc7ssHSkJHo4KZqcle7cZ6SVpCLpEk
 ayUSqR9SR/CyxxTUgLV0BOLa0iWjWZCVzSNZU1v/G/41ByE4IFgPyjfH4I7pcpsd2Oq1jciz55z
 dvCWdVxwKv/AdGTpUZMD4+RybGQCISQJFZ24U/xXq/LATaW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX4aTT2v8zNpKE
 Wn2GfwzRKWjt0iJLRbLfZc9Mfyibao7yvvu3ajeMMnPcE5zz+B6qo8qiP0kKiK1g7huVrV8ezEh
 3oLDSFPTftoEgipX37pKormWLmAKL94=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab5b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=qBQ8OOdg5lpXHOzljU0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Xa1A9YvL1TRQsJJY80pLErGk_mYf9arn
X-Proofpoint-ORIG-GUID: Xa1A9YvL1TRQsJJY80pLErGk_mYf9arn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX9Mkk8w/drVbq
 Rq3lxAZ9OI7mYRye1qxcQnXMoLM9l/negD7Cg1sZmcT20RwWlUdVFsPFMEz/+6aZpt9m4WBPDOt
 S9UhMrb/UybKWmho/ILQc4gi2IYNi8deA7wozDCBhPLZLEmxlkZHEaXu2gOyVMWUS0eq8W9py+6
 G4pIDz/X+Aqx7cMrYmcrjwrL970hOok5pTq0LlvViU8G8NvzIgJ4/yARNN7QV7qrxzjLKg1WFbK
 AnzjbWjX2GJCdBDJPezVu1g2nOPm0EErhY1RpWfoWJ4HQ6Pc8le4+pwzTUqjn4AaBTRC91/81jt
 yZzPX1EpRASo3ZU4Qc5LM6HJCUNmea88ePfocWpN2Xu9mxHQ3+1yXf81CbqZKbgLT77p87DO8fx
 tB+Wcl1Y4nLdXAe2IiwjLDNPueKIIQuUgJOpvyOcYZp+UANjR3FG+fCMT0FVjz76D2aOR7xDGkv
 V6+ftZNkt/UAY13hbYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153140_200376_955249A6 
X-CRM114-Status: GOOD (  18.88  )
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

io_pgtable_cfg.iommu_dev is "the device representing the DMA
configuration for the page table walker": io-pgtable-arm-v7s hands it to
the DMA API to allocate and sync the tables on behalf of the IOMMU's
table walker. msm_iommu_attach_dev() instead stores the client device in
priv->dev and passes that, so every page table is allocated and synced
through the DMA configuration of the device being attached rather than
through the IOMMU's own.

That is wrong on its own terms, and on ARM32 with
CONFIG_ARM_DMA_USE_IOMMU it is fatal. The client device carries a
dma_iommu_mapping, so the tables are mapped and unmapped through the very
IOMMU they describe. The mapping happens while the device still has the
direct DMA ops installed, because arm_iommu_attach_device() only swaps in
the IOMMU-aware ops after iommu_attach_device() has returned, so
dma_handle ends up being the physical address. By the time the tables are
freed the IOMMU-aware ops are in place and treat that physical address as
an IOVA: iommu_unmap() warns "region not mapped" and __free_iova() clears
bits in an unallocated bitmap extension, dereferencing NULL:

  __bitmap_clear from arm_iommu_unmap_phys
  arm_iommu_unmap_phys from dma_unmap_phys
  dma_unmap_phys from __arm_v7s_free_table
  __arm_v7s_free_table from arm_v7s_free_pgtable
  arm_v7s_free_pgtable from msm_iommu_identity_attach
  msm_iommu_identity_attach from __iommu_attach_device
  __iommu_attach_device from iommu_detach_device
  iommu_detach_device from arm_iommu_detach_device
  arm_iommu_detach_device from arch_teardown_dma_ops
  arch_teardown_dma_ops from device_unbind_cleanup

This is reached on apq8064 (ifc6410) when the adreno GPU probe fails and
its DMA ops are torn down.

Locate the IOMMU instance before configuring the domain and pass its
struct device to io-pgtable. priv->dev has no other user, so drop it.

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 70355384616d..ece7b2d4913e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -43,7 +43,6 @@ struct msm_priv {
 	struct iommu_domain domain;
 	struct io_pgtable_cfg	cfg;
 	struct io_pgtable_ops	*iop;
-	struct device		*dev;
 	spinlock_t		pgtlock; /* pagetable lock */
 };
 
@@ -337,7 +336,8 @@ static void msm_iommu_domain_free(struct iommu_domain *domain)
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
 
-static int msm_iommu_domain_config(struct msm_priv *priv)
+static int msm_iommu_domain_config(struct msm_priv *priv,
+				   struct msm_iommu_dev *iommu)
 {
 	spin_lock_init(&priv->pgtlock);
 
@@ -346,12 +346,12 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 		.ias = 32,
 		.oas = 32,
 		.tlb = &msm_iommu_flush_ops,
-		.iommu_dev = priv->dev,
+		.iommu_dev = iommu->dev,
 	};
 
 	priv->iop = alloc_io_pgtable_ops(ARM_V7S, &priv->cfg, priv);
 	if (!priv->iop) {
-		dev_err(priv->dev, "Failed to allocate pgtable\n");
+		dev_err(iommu->dev, "Failed to allocate pgtable\n");
 		return -EINVAL;
 	}
 
@@ -407,8 +407,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	struct msm_priv *priv = to_msm_priv(domain);
 	struct msm_iommu_ctx_dev *master;
 
-	priv->dev = dev;
-	msm_iommu_domain_config(priv);
+	spin_lock_irqsave(&msm_iommu_lock, flags);
+	iommu = find_iommu_for_dev(dev);
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+	if (!iommu)
+		return -ENODEV;
+
+	ret = msm_iommu_domain_config(priv, iommu);
+	if (ret)
+		return ret;
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
