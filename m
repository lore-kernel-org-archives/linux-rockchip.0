Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33F6606A337
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hS9IsJ+b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B+XLQEYX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iuP1inG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tujn2ZuyQVM7d3fjFNI3TtDYO+Sj6KEHQYoRzafYTVE=; b=hS9IsJ+bcB8B4kng6o07f8mvr8
	Scwy3eqqFgh0jQxSryw7fg6kkeqZ1ItxEowez95+TNGo/FM+Sj9QHZ2g5590sbSSnL4JEwF2+mCBp
	Dy0WeQFFW3mj8xEH5kDRuit7qQVMNIS26UKYdQ/CQtqJfg3pNeMI2GDUDBY3MTQtx2OPv0vmBE7nS
	cBCeyxvC516fd168cb+gct5qD9mpI5IGcOb+hb3eqD8lH25S5SUXQ1yaI1r/Z3+Rni65HAJG5i3pu
	cstP6XR8T0ewatAzVE4McaWHgWcdrAomYe34z4RyQL8YZy8ZfWso0sI2G3xUTK+XEDDRMXYfyhwEP
	FUATq4jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHe-0000000Fm0g-1t2i;
	Thu, 24 Dec 2026 23:31:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHU-0000000Flrq-39Uy
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:35 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOM3BBH1828381
	for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 23:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=; b=B+XLQEYXb6loRZAq
	dsfM74lgpKgFK+Y1btmDXXnOdibRsMkGhWgfYb5Uyi5Q01oRx3KMCGs/cdy9/oz0
	atdXwwf12xGvlkcK+MVymf0R0jWqySBA6vF8pn7wl0FgdEQR6DY6LyiIohKp114V
	VEdB+W9GuSyU/kE+qx5qMF+W4Fn/JQbXeL5wmA1ubpbYWzgvy7ZkPbvJXA6zqKqQ
	VVwdKvnG4DWbtSrLSmgQf1WADrAysD1Db0XsysETVSPrvR2NNM5dsiT+5jbD0/a1
	pSFvxnHdf/KKA96YKsMDaWR2iPZh7dV/asV+fIeka4/YA12DdMh0XFMPIdXKGu0M
	DFM7uw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug83tk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 23:31:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95275a70b81so623570485a.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 15:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155091; x=1798759891; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
        b=iuP1inG6eMDfrQV6i5nrSmwZObE+xiQG2VgoOzWbpbsV/5D93YBfDBnn5NDXwk7KJb
         HMCZANGSAak44AkKG2lX7GRIo1DM4SD2hQRYE3mXmQQGVe+Zo1AddTcvjAVIzi1h33+m
         j1qPBpfgNQcqLXnr5FqQmK5D0Y2H63b1ZWv0kwjtkUylDvzBzrdYhTqQtpP4IIFJjKRv
         52mePk1H5TjOArWHW8vIOOJ1NCkh7dnQXjD2V0HfpXfh8VCklhFyWMHYL/WzugqaKatj
         4gfN4hd9YMeFT6bkP8UA0MzHPaFpUszlVpxG2WplkRmDBZcRbt/N2sLiabMAXCZNOpnT
         AFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155091; x=1798759891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
        b=S2sZKc72W180D5pLqU99dUcw4aqGm9vwfgPX3E0UHs4FrmYu2VcRbwC4ajAf8r2b8E
         RdcfRns1eNQs2samh5sNoeITR4GAx0GV+WI/joiKM3JW7c3yo8ZGwNVr7IsIlZw4nxus
         J6fUHgCWmPa5xCM/m1kYMUYasjZo17CJ1p9hTt0JE6qgGiIDvFPj2Cw2WMFYakDa2M1j
         e3bq7Hh5kJjh6OYOZR9MeZx0kFy4nn5KhO4LX/G4raM16cwqfE8iEs1LaG/xJ7F8ZduZ
         Y6KGuIf3z3jImL8lu6ryjS/ZX8efWZ4jP15CMV26FvNAdGFjG4U3xwKWdJozaKUjQxti
         daqA==
X-Forwarded-Encrypted: i=1; AL+hErGzmedb9wSmQGG0DIfqXuRaDZWfN0Mj3wC5V8cLdytwv6m3XdIlXZ7lPtXIQJs35HCFkEFpf3nKW27pqxJzPg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGq9ZW+5a6Pz5Oz+ghRz09e3zO/ciKnZuS7bRCjsVkoT+yKUes0
	ROr6CYlnd0b0Ww8WrFz8KFoCxzSSujJHVQIJLkmMjHcPGcPwK7TqikzAV0E5LfJOC99OWD4gmL/
	JMLTgtehVfuIV/9iSIAKm0fTbL9EdnSNjfPkSZbgZdd/qkEKqNY52ewarG9ibDWuTGncBDnfCgn
	M=
X-Gm-Gg: AZFdTZfVf2LwarazOTLVEG/xtbr3SobPpafccbBusRfGKtjlNUE0hC9cL5BSot5cgSt
	kW3epLGFg8+w3iaKraoCEFvng2s2luV1uG1e86ZGmVi70bpqQ4+YzDw289fCbYlOevFKe7FpcyD
	AmMoug7aVJ1+3OULIwGc+HWzqEu9NresY8Wm0APrN86FO+A45lFgCPlPVWPiaq+3ZWWF4DJuv/k
	BL8iUzApcaJ9oe2/EsBWf/JICZc5mIF+XE7Mfv061ajbyhcwoF+TTXdHJkXbDXWJQey+5hNRNu1
	5Tn0keumYIXQRXi229ZPwgyVQlizx0vwKXRoQT9z2OGqZbUG5XkQP/2jY8v/LbRT/iqTefDvzNY
	1wKt6WAjMVXWmu+d6OzH4e2Giy/B/ViNuhnHhiq/kGIHAt9esy88KSF0rV6Pf7sUnE0wrd1nWPI
	nodZUrI3ZXWcaPdZB8NETJFEk8h9xwTUPQWLXkd70ulyIp36OtHStHhWeZ5dkEk/Do5wwMVUnm
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr1998113185a.1.1798155090938;
        Thu, 24 Dec 2026 15:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr1998108685a.1.1798155090504;
        Thu, 24 Dec 2026 15:31:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:04 +0200
Subject: [PATCH v3 1/6] iommu/msm: look up the context master that belongs
 to the device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261225-fix-qcom-smmu-v3-1-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5556;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CZMwT/fJ1uw7abJRTt4SkBtwcKEnmz32ctKm2eHyeJ4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7buaodPawXMPW0q8oKn/NDMZ1YvWjOneuKtxTduvIxbO
 ufVvOeOnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYCPcv9n8mv13Kf9f8d9H8
 nnhV5GHOod7o7isPPazr/ELer+/I8+7ruhjf4rO5tL73t1cIS8yKP5c2XO6bEeI29cfzkOizgaZ
 hRZmbLE6yGS1PrFhTGeqwUazvkbPAg6qQbVFls2deVjhQcuHI9cw77w4X/brMdc/LOJExzrm6fe
 4m3Z4MptVrz20zOdL2I/DTZhdNwwU5my5fT98XfXPyg+0vVit/3B+b77lJ8+UrB+3r2nrL0thlj
 fikLL+xMT/K45DV/h2w07uo6mxBuaF18Von1VVyUTlWegy/XJdJV5qlckTkLvb9Zx7zulgquGrd
 2ptBNa8mueiF8vpkrQ5gCZnoVv1nXTqvW9CGDhnfbQG7AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: zB5k2miL4x40mrxkQHX6Uu53B8BJ8rZR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX7SpN5sH/x6gL
 hHZF2IlfOAi9WoFey2kQtY2q4nTHl3KV4fuA96Vbx3u3IJd9vSxISBKreCs0p73PjNfHAp5uXn9
 DpqHlvy4xI3KOJLzLcPXkgOhiTCYKzwNFp+1dHV3u+s2KdW5RQ6bOPzZi4nTUcirRPNfnKHLt1X
 dq15+6y5sJiE5U39z027jRF22ru0BtfzbCNFgrZX807FQ7w+i51s2mEne001byhwoxZboTlbbBs
 7OePHub2ry6VIxIE1ezVB2zj4WG06yM8CB61PdTzA0+PoBEtiYeyD+eWDMR8UPUyRgCosi0ib+Q
 /oEzEeh20amAyLr2KH8mvqMMzn1ZGQEDLNQHr6gRxfgaxWSUfvPnUuOcaQB3kZ0hda+jc5kHavF
 QdxLxAYn2yw9jXsePRviZyUgOZpy8XbotkLmGsEK3UNLHJSFUnjMcY4bzG325FtENUVHpuAdnjs
 nHhjV7Rcs7Z57Iu7y9g==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2dab53 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=uOawWkO2UrFjr12J_lAA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX3N52zU/Lx0v+
 2UDMmomBRTvNdryCurkntUJaNA3y5pu2ku3iQAc3XyUVMOXkG9TO96cF6n7WAHMeZsOdTodCBza
 mEOO3MMgo8sSjgbAjqEJK/IABG8fVnY=
X-Proofpoint-ORIG-GUID: zB5k2miL4x40mrxkQHX6Uu53B8BJ8rZR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153132_911299_51DF13C8 
X-CRM114-Status: GOOD (  22.24  )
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

find_iommu_for_dev() and msm_iommu_attach_dev() locate the master
describing a device on an IOMMU by taking the first entry of that
IOMMU's ctx_list and comparing its of_node:

	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
		master = list_first_entry(&iommu->ctx_list,
					  struct msm_iommu_ctx_dev,
					  list);
		if (master->of_node == dev->of_node) {

Both loops visit every registered IOMMU, and an IOMMU whose ->of_xlate()
has not run yet carries an empty ctx_list. list_first_entry() on it
returns a pointer computed from the list head, so master->of_node is an
out-of-bounds read of whatever follows struct msm_iommu_dev. apq8064
describes ten IOMMU instances and only a few of them ever get a client,
so the very first probe_device() walks past the end of the others.

The first entry is also the only one ever considered, so an IOMMU that
serves more than one device can only match the master that happens to
sit at the head of its list. The attach path then compounds this: once
the head matches, it iterates the whole ctx_list and programs every
master on that IOMMU with the domain of the device being attached, and
the identity path resets every master's context bank when a single
device detaches.

Add find_master_for_dev(), which walks an IOMMU's ctx_list for the
master whose of_node matches, and use it in all three places. An IOMMU
with no master for the device is skipped instead of being probed through
a bogus pointer, and attach and detach touch only the context bank that
belongs to the device.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Fixes: 42df43b36163 ("iommu/msm: Make use of iommu_device_register interface")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 91 +++++++++++++++++++++++++----------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 4e73e5d6c40d..3c5e3e4f738d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -359,22 +359,28 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 }
 
 /* Must be called under msm_iommu_lock */
-static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+static struct msm_iommu_ctx_dev *find_master_for_dev(struct msm_iommu_dev *iommu,
+						     struct device *dev)
 {
-	struct msm_iommu_dev *iommu, *ret = NULL;
 	struct msm_iommu_ctx_dev *master;
 
-	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = iommu;
-			break;
-		}
-	}
+	list_for_each_entry(master, &iommu->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			return master;
 
-	return ret;
+	return NULL;
+}
+
+/* Must be called under msm_iommu_lock */
+static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		if (find_master_for_dev(iommu, dev))
+			return iommu;
+
+	return NULL;
 }
 
 static struct iommu_device *msm_iommu_probe_device(struct device *dev)
@@ -406,34 +412,31 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = __enable_clocks(iommu);
-			if (ret)
-				goto fail;
-
-			list_for_each_entry(master, &iommu->ctx_list, list) {
-				if (master->num) {
-					dev_err(dev, "domain already attached");
-					ret = -EEXIST;
-					goto fail;
-				}
-				master->num =
-					msm_iommu_alloc_ctx(iommu->context_map,
-							    0, iommu->ncb);
-				if (IS_ERR_VALUE(master->num)) {
-					ret = -ENODEV;
-					goto fail;
-				}
-				config_mids(iommu, master);
-				__program_context(iommu->base, master->num,
-						  priv);
-			}
-			__disable_clocks(iommu);
-			list_add(&iommu->dom_node, &priv->list_attached);
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
+		ret = __enable_clocks(iommu);
+		if (ret)
+			goto fail;
+
+		if (master->num) {
+			dev_err(dev, "domain already attached");
+			ret = -EEXIST;
+			goto fail;
 		}
+
+		master->num = msm_iommu_alloc_ctx(iommu->context_map,
+						  0, iommu->ncb);
+		if (IS_ERR_VALUE(master->num)) {
+			ret = -ENODEV;
+			goto fail;
+		}
+
+		config_mids(iommu, master);
+		__program_context(iommu->base, master->num, priv);
+		__disable_clocks(iommu);
+		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
 fail:
@@ -460,14 +463,16 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
 		ret = __enable_clocks(iommu);
 		if (ret)
 			goto fail;
 
-		list_for_each_entry(master, &iommu->ctx_list, list) {
-			msm_iommu_free_ctx(iommu->context_map, master->num);
-			__reset_context(iommu->base, master->num);
-		}
+		msm_iommu_free_ctx(iommu->context_map, master->num);
+		__reset_context(iommu->base, master->num);
 		__disable_clocks(iommu);
 	}
 fail:

-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
