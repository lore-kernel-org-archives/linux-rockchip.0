Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC17606A680
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ac6qCu73;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWiWX+nM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZOWZTFDe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vl567ifSllsGUW/dlPEeDGMcu48icHf29Vcp2WXBGUk=; b=Ac6qCu73dAGMkLQDeCbtp/7GxB
	N1E5+jwQdzGQLb7WmkiSV7rYoiNkZsNymsoSr4w/7Hort5GvXTUzcAvv7PX044Yx8xUwFLiebbHJX
	tJ8cxKQfdvLWahDIXmp5uY198SbYxqozA6CIE4nFIf4qnr6wXcbcypeIeKCpNXpOFzy899RVXSxwZ
	Pundi7Oai/4LT4gMhyjTJNRvLZJC2jlbpMIiizTxYaWsCDp/UfzuQCJSFgna6GlIiL9iymuc1sdDP
	QesTtPl5n9pg7earyoc7vr7S21TJ7mmXk+Ustag1o1rkwlN2I5e6YVLxWqde4nLBY9JM5qVeEtgvs
	tWWsZZSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Y1-0000000BCLq-2rFW;
	Tue, 22 Dec 2026 17:21:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xz-0000000BCKu-44NY
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:13 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH60cU132602
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=; b=EWiWX+nMakiZJ9QS
	P4+tjHo4udk8zLdAlGn7OX1HnRIBjBMZsAMdRrN85yAohapIRJWyx8o/agfe97TG
	AtFRnQCV5qjtlSjt/PFVNvDGGhEVCpo7FTX08ov34gdcj0dMy14JkgsdfzzycjM7
	JIK8o2lHkXfMygfjb/yF/T+3ckTEkO7O97LiW5kycCzX3CCqSoSzzYJPtRjWwSLJ
	wCaVWVJ2+CYB6cbvIA8oqstA/xSPG0J6ym/NH8Kkv9ktSaPCbfLjWxB6X6/ARe/M
	J0ER9L5c3qtJx13pPQt377d8/0S3Kk++Rl/C0bQzAtimWvTAzKzifW79T5HRJYFm
	W4nUlg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac824k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:21:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso1069023a91.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960068; x=1798564868; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=ZOWZTFDeHbrKGZTRfLr5agr2RJbyKEhQ8nyX3O6UukY56hJxcFdB1U6lE9LlGJZuM6
         wfzf1NGdMOtnLD9z6z+1mia4oiWjkPgt4U6/C63CL70i96juqWsr7Y1fQy4u0sYbrFt6
         qzSkGJ6A8ANkHfJVtJuWks0PosGdm4cWgscQO64X2jvBD/wOjgULEI/Uq/+w7TGiDjil
         GSNocwGmF70p4Wyqzq6TkXcgPdWAPnPe4K03B6WfW0dOVaGzEf9DJ7JD02zJxrrXRChO
         yErqQeeng2UoCNG6R6LIzFnS7JZRDJAblVw/pEM9+A57N9JklnQ0Ts8CPWyeJLPtC+hk
         iUYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960068; x=1798564868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JNnPNYb0o8MA4RvIZDjjbt0bbiH5PXJyj0+gDCCvHIk=;
        b=znl7mEjPeVUqz029KlIv9XqMWki8b1oUU6lbyR9Qa25wOGwI5WfDNKNH7x8KwlY+7H
         PgF+jq2PVM4DS/xwdbrqqIHC135mwQhyN00v1O8X9umFIeemaIACqHsvdNnD8cKOp0gF
         hu93SvhLBgGOww408Kj61sozmAPK9jFSmEwChL8Of4+CkEKV86NTHxS3AzjrbVCWrsWt
         arj2ud3uD1gD6yhS0pkppcqR9l8k8uTnrQd8D1CLre9jncDJbxDV7Uc42Dmp7jtOFps3
         zj8xkWPBVJlYEAYE4aHmmximhEl+LcFg8RcUQyT+mO2Utt72WSAbv58uqzllXKpZhEWl
         ib1w==
X-Forwarded-Encrypted: i=1; AL+hErE4F3BK3PB0P37ubgW10/1r/mK7OUogYiTvYXc9vLapQDTfBs7GWmXKzV1gYBKaJlEX60Dw84cfB0MDSowNAg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJr5+pvzCJt/U1CAAAPrMjmp8nigkjMGSKkXT4d3hZsvEedZsW
	E/240askYnNiJiJh7YvQIz6L5v0PivWT8pdLepz7DGQFd+fsB0KuDrQ0XGREONRqomQh2xNOeza
	/7RhbBBHTPv1ephXVCtwcORvH8a95cAPdvLffPrwmB+fxcYLz/J9XiZfqcwdljEQIu1mzRVlbPP
	g=
X-Gm-Gg: AZFdTZfYRX6DhCoWIfsAqDMNmhuKTteWirjtQ//WVYfWw364GS2KTrM/1RDeK042WPK
	O5z+6/pC0dzZHwAMPI2takRjlPkMG9GnaKvsI2mk7f52oPdUtXL83B54yvZVI+pEqEckm/wTQ6K
	CkeXOSCLlng6Mm+ATLUSYIT2SeKs7nbJKNBbzalOdfr3AIdVQCLM8whAPfJxMDYce4Hq1Q/gHMc
	tX/t1T7W0Id/1Kx2iY8tR3zHHOa6yD2cVdmW3HrplOH2N4AEmBdr31AmXTDUT7Okk7KqolYlGfV
	Z74CcTD8Ikxv6SVvw5In5InNygIejsl18foJQsk/GNVIMu8W8rAnbdEoH+YTZpPve1cwdxtcjPJ
	sYeh2XE24cYArD8CrKEaibpm25gr+0bgZl1GTQfUw4ug+dTNtb3+ZBnvol/4o82ctGDOOLhP179
	ySzcOLPBZXjkSd4g==
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872358a91.54.1797960067669;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr1872311a91.54.1797960067016;
        Tue, 22 Dec 2026 09:21:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:49 +0530
Subject: [PATCH RFC net-next v2 03/11] net: pcs: xpcs: separate platform
 data from device identity
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-3-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2125;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ezvSNGbK5oVVKlDsFCBkCR9VkFIj0YPQZ/pArX7EMUs=;
 b=qjyD97E0nCqssaz66qHpbqs0GQG+0qqo6zsKNflFjdRT+lsUJs/u8riZWQkUwq+AZVAbchfql
 EUteK/kMpxUBA5DBays21S23nVTtz/eM+/uncQqnevn8C2QxJznea6A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: M45RTc-08OG-aHe2SaW1sJ7mT_iKDi98
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ab185 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=6CRklW3AbHPCHm2wk4YA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX29dczeQ3I7nF
 0nVrKF25pnWcBKV89lGRdzCZtM2uQpfd91bDPAvpUMmzCjBkH2c7M0dutEThkIRqH8zHAw/Cj4s
 7pStjgaYRZYsbvADxfJ/ar+/oYBcH9Bbyvtad9+b+86KB0TdCuhm0xJSJxg2HwQyuFKYI+e9gF6
 OnOOftnk08QMomUsnyhHihboBarX4MGmzzniS+3pu5F/vF9C1Nf4neQocMndZelihfNOyXQY7Tj
 zyTG9/xn4tulzbCWvi6r7AABsguwRr3Tf7TJzMFWaVYs+PWUl2tyA7Xg+O57kDTk3aDe2XYdSKC
 hBqMZ0WAF+9MKYAQIkjZnxqy6q3KCtxASBbZK3pE+Pdkk8w5s5KRh4REiJSvW8md6Uepb6oBrzG
 29OJxCxv2u6yM158FvTeIQ8mp5l3sFv/DA3lXoZkIUXdOBFj3tl5+GqTs3PtFQFH3ikCQWaqt2E
 n7U7Rbr10wIyaSnsd5Q==
X-Proofpoint-ORIG-GUID: M45RTc-08OG-aHe2SaW1sJ7mT_iKDi98
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX+0n8XPGw3h42
 /YxdxJZrjGZ4k7Hd9/axkBRSd49OtgSmS98LPP+zM9PxKrS5LCHYYUi5IIpI6sqc3fdvfh74zny
 hpILnfaLDY33PCD9vEIUN6gpq0NQF08=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092112_020581_1AC8DC3D 
X-CRM114-Status: GOOD (  17.24  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow platform XPCS drivers to provide platform-specific flags
separately from the PCS and PMA device identity.

The Qualcomm XPCS driver will use this to select Clause 37 USXGMII
instead of the existing Clause 73 implementation.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/pcs/pcs-xpcs.c | 10 ++++++----
 drivers/net/pcs/pcs-xpcs.h | 10 +++++++++-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 34307fe689a7..3ecba4c57a9a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1597,14 +1597,16 @@ static void xpcs_clear_clks(struct dw_xpcs *xpcs)
 
 static int xpcs_init_id(struct dw_xpcs *xpcs)
 {
-	const struct dw_xpcs_info *info;
+	const struct dw_xpcs_platform_data *pdata;
 
-	info = dev_get_platdata(&xpcs->mdiodev->dev);
-	if (!info) {
+	pdata = dev_get_platdata(&xpcs->mdiodev->dev);
+	if (!pdata) {
 		xpcs->info.pcs = DW_XPCS_ID_NATIVE;
 		xpcs->info.pma = DW_XPCS_PMA_ID_NATIVE;
+		xpcs->flags = 0;
 	} else {
-		xpcs->info = *info;
+		xpcs->info = pdata->info;
+		xpcs->flags = pdata->flags;
 	}
 
 	return xpcs_identify(xpcs);
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..bd99de569833 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -94,8 +94,15 @@
 #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
 #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
 
+struct dw_xpcs_platform_data {
+	struct dw_xpcs_info info;
+	unsigned long flags;
+};
+
 #define DW_XPCS_INFO_DECLARE(_name, _pcs, _pma)				\
-	static const struct dw_xpcs_info _name = { .pcs = _pcs, .pma = _pma }
+	static const struct dw_xpcs_platform_data _name = {		\
+		.info = { .pcs = _pcs, .pma = _pma },			\
+	}
 
 struct dw_xpcs_desc;
 
@@ -107,6 +114,7 @@ enum dw_xpcs_clock {
 
 struct dw_xpcs {
 	struct dw_xpcs_info info;
+	unsigned long flags;
 	const struct dw_xpcs_desc *desc;
 	struct mdio_device *mdiodev;
 	struct clk_bulk_data clks[DW_XPCS_NUM_CLKS];

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
