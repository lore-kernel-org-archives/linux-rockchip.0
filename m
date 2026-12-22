Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7135606A685
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxZcPoQg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=omHC3UzW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhmTs3dy;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn9tl/VV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=50WM29UqPzffLHJxVZu6prUv3GdNSQobI0M1pKrs5/M=; b=kxZcPoQgHwOaxKgM81DAzIquZa
	KEbb+yJFUSZayMOEU7wsBQxDmuAzu5XAlJu9hcjoUkLqbrKZbDKiOX+gRiFpjPbrrIMv4fNXEtJin
	vTE3UG5CXqgRPWViyY0PP8b/K66YXFNor9d3CIglydT/w6a3mMT1S0VuUiIMZfL4hnWs2+zR9tv5f
	IN3T4rIBBt556Lp5Ma9i7mY8xYPHjM0g6e7cZyJrRi8IXDk8z9tl9JfzFcqDUd6cUZ+ezRc3BgamK
	x0paWXAoO+ocGrl7mwSJGbtdY99QkR/me72kz74iUu9WBNW+uwYmyzt+KXNcfwy0HgvzT568uYrGp
	OOBWlWhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z5-0000000BDJ5-06VM;
	Tue, 22 Dec 2026 17:22:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z3-0000000BDHU-3wq7
	for linux-rockchip@bombadil.infradead.org;
	Tue, 22 Dec 2026 17:22:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=; b=omHC3UzWD1JRvNRZZpyinuqHp/
	fl/21/tbM0Rzzq8jQnIyFO2fzlQVE1kQLL2bAleUBWpo/TN2DYPoZq0BdLc0b8Jv+BxeEvIB2b1NB
	P1KFk2RSBVcyOroAEiTcBBwUKmM5c8WBXNi8h/a2vjGLbQN++UsMj3O5H70CmJ9+M4bppMTAP/pXN
	ejAKlYrXFv5mbTi4Sdb9HEJ1lqR7aHNUrGPc//PTCZkakhAnBHRSIGf+B0KsDKAEGU2xd4EqTla0n
	XcsSd2xhqMlkNNyVKnlkBoEh7aCDnfZMMMh2qQzh4EKC3ZiLLk6y5EoTg3Y/nLmLLPL+sWIs6XPAm
	ytb27S7w==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z0-0000000BXTy-2WcV
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:22:16 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4Z2E833705
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=; b=VhmTs3dy+Owgd0xs
	V4kdGTjYWHARYZer2qYh0sm9Spr+IQvphHi60wD2+PD/cLmcy3WKX+f0bXznCZRu
	S3tnC2ekMBKw4WwBAdyVflUIaOYRc+rnXF3EqezidU9Z3SjjEkCboLxABCh/gdAO
	bxwucJJTgSRu598SXDFuGSCiEcq3STpZy9ALmaDslzGae2zQvGQ2/XEF1tCdsZ/2
	9v4l37MWFwnoYHrR/X0dTCY6X7vXgzE14qttyyK/SZYdKx+gN7cFQPDKa5Q/L5Ll
	of5qK3p72TfTyI9Hp1/d0u8bjnC2h0c5hV5B4x81gdf5zksmI/0LCu62iJGjFqju
	P7ijAQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8jn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:22:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so879370a91.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960129; x=1798564929; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
        b=dn9tl/VVZIyLYLdy9SyaMmnAy7te/g7siXkM4CLae74rHrw8eOTBXtLajTGdViQdyy
         y2yt2RZ9jolbWVfwkxNUaP8gn/H4wREw84Z2b8z+cVFmm4Y4Jj8oWBnEi9939Hk3ZFYu
         1iZoAOosnh9qEmT7KxO9SLFyPmKOYoV1NktoZLvetBalJevnlOIK8Rhu5NpETzLohxUt
         iqF1cyTy2KvC7BS/APFZXa2SogpwzoAf4YpC2XWcjf+MzOcdEfXg+KDH2t8Af6X7kt9i
         IxevMQ5dtTmwUsgtqlxuJcSCp6B0F/u3n5xowLx5NNVjeO+gV2iW3N+afK+iQBYzof+B
         8QbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960129; x=1798564929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
        b=xVkcBxwkHx/r7sV/xYjjcvW1yMBetls4tLsMeJ9hWH4eDpo0VP1EZu3eI6KIzN8u6B
         l4XX1qfG51qaL9tUIW9RDonEOGz2zRf+OBRcIh55OnNQDflSv80nUhj1fNnD1U+02acq
         NC6UQV4OnSCN58tkBSlboavzlgFJsmbOvnpmOFce2767Jei4peMtyd+mPbgVJshOXpAg
         kCtwJUmu0V5lhD5F+W1BMn2Bb7+SIScB3t3NOo2rRjOhQOnYK8zbOy+dRXGFgHyPBEMN
         9v2C7cV9UIcIdZkQItZVCHZm4AlE/u1tG+uwwiKXIIiG6H0/YW+Lw3c/Q2zDQW6sWyC0
         tFhg==
X-Forwarded-Encrypted: i=1; AL+hErHCMspE1aCBx6BBPOC7OseZ99m00nzeMV1Tdl6xi8Q5FbFdF3I3ylxTnOO3qscihVb8VjIXDQrLVD0gfWOL+Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uE4EudXemqEcg68GjHbYi+1yJH2ylvec66LVjwL7eGszePgV+we
	cr5lRHFvMS1ZbIQzdciYaQ9PG26e+AA14nQnWGVZMdkEm1U2fDi/4RcCQucz+aUluoV3CAUDNqF
	GaaftjElMj8+12Yu581/SkKDWIcvFrOMXeYH1NGBHOBx47cxLhxUQT02wTtlGiyzIvdoiIzcApw
	8=
X-Gm-Gg: AZFdTZeSfJeAwb6l+eoz4wWrFbxJ2jIq/YC/GqKUCgDRLDNZ6pf0C8Z051JAAAQ7eKt
	YUybcNDA7pV++owXBoEgCaNOc0rr+Ys1y4PvUzk9Xjlttnd93CS6iUerztlU9abAgvcaP2pb//W
	iVlpT2MJwGj7c+Y83jt+xhogbkQwo/3UvFtesFmh/JZNFh9rCSD+ONdl9Ev+oIjG4/p9CIQpFYj
	rhJSLmQFMGsb3H8/2QSk9dDxm4TMM5gq7wu17En1noi0NqpyYP+lVGy2NLaiiATm0okvV8xvBrj
	B/phPnQhHIqbqFTnuQwugdVElq2L+1mHdw3MRwrGbpjtVMFrTOpZmFGnFybZyG4914slJJWgD+i
	U26Ax/xfc5qTBfSgbSowg2Zu8vXAE4+ie4M0shO86rYKXBSLq+aAcgiLoBKrfHF7vDp33GNp8QX
	axKdQqwrnaGrVkSQ==
X-Received: by 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr2644739a91.57.1797960128920;
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
X-Received: by 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr2644687a91.57.1797960128381;
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:55 +0530
Subject: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2577;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=KN31fQSRCfE+n9MfOjXYZGvgt83cuEiNbiVt+tF31RQ=;
 b=vMgzdQELF52g9E8ud+F5cbVFkVaM7IRNHPdoFwB4DYSuUGppTmr7HyIc1+bgGVrRGigMeUUr2
 S2dYCJl5s4sDnxZjB/HtAHI3swfO2m0SZb/T3NApVBu+Cx4DjJ7/rjf
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX05jf/7S8Z/33
 BgzzGFmu9aX8OjR8Gz97o3ramKikNUH6MvXhTgz858fPMA1+fI9NdIKOmixbwc/mbrrRTTZ7hSd
 UlRSZQolm4dVElNg9geQ4uQdf5sr1ME=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX1Uq3PAiFj/Ak
 tTjVh2nMym6quaqhePsvHoLqygv5BvjTDtig0Fj6GWCiR47POrF+QPz+OBCpK5JCL6EQE8pTUhn
 SFH7NBJNYa7DnYualGnoHU/K4l549qI5/tp6I6rW45OCX6QPr/6uGem3yWt+pjhy5SoXL1dSD05
 zLTVzGM8Ce93aaYfzTL67pSjOfaxAD8T8m7d90HxJ2+Qv4E8NLVyMG6qtXtcjYZNyS0FTiRR54B
 fhERshB2amEUPNMxQwF9n/JCbxZi8SbjChLzhDhiMAA+LymHTxNZpuVlV2PqPr7Nh1wMrpDZEys
 +lfWmwmNq0wBfiFC1Lggft1w7GkA+DDq/k0SmZhNgPrDTatYM6cEPqu5+VV8Q3a0zPCLPtu0/ke
 fW7jSYc4G63NbRCAjAX6pwRwUB/h5XCR/9SthWliOMN4jqaz5Sm2PUPXYuHMy5bkkYwBq38eaTr
 jT3A62CGJNLZZ/VI0jw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FcZ8Y1R_wLkId1s34sQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: _c4JIuKsNdNVFnb2u1PD1C2VHo5mdU5f
X-Proofpoint-ORIG-GUID: _c4JIuKsNdNVFnb2u1PD1C2VHo5mdU5f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_172214_997139_6DD1539B 
X-CRM114-Status: GOOD (  18.04  )
X-Spam-Score: -0.9 (/)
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

Add support for an external XPCS, following the Intel stmmac glue
driver.

Resolve pcs-handle in the PCS initialization callback and create the
XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
callback and return the phylink PCS from select_pcs().

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..a5f0be3dbfd1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -5,9 +5,11 @@
 #include <linux/of.h>
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
+#include <linux/pcs/pcs-xpcs.h>
 #include <linux/pm_domain.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
+#include <linux/property.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *ethqos,
 	return 0;
 }
 
+static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
+{
+	struct fwnode_handle *pcsnode;
+	struct dw_xpcs *xpcs;
+
+	pcsnode = fwnode_find_reference(dev_fwnode(priv->device),
+					"pcs-handle", 0);
+	if (IS_ERR(pcsnode))
+		return PTR_ERR(pcsnode);
+
+	xpcs = xpcs_create_fwnode(pcsnode);
+	fwnode_handle_put(pcsnode);
+	if (IS_ERR(xpcs))
+		return PTR_ERR(xpcs);
+
+	priv->hw->xpcs = xpcs;
+	return 0;
+}
+
+static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
+{
+	if (!priv->hw->xpcs)
+		return;
+
+	xpcs_destroy(priv->hw->xpcs);
+	priv->hw->xpcs = NULL;
+}
+
+static struct phylink_pcs *
+qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interface)
+{
+	if (!priv->hw->xpcs)
+		return NULL;
+
+	return xpcs_to_phylink_pcs(priv->hw->xpcs);
+}
+
 static int qcom_ethqos_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
 		plat_dat->tx_queues_cfg[i].tbs_en = 1;
 
+	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
+		plat_dat->pcs_init = qcom_ethqos_pcs_init;
+		plat_dat->pcs_exit = qcom_ethqos_pcs_exit;
+		plat_dat->select_pcs = qcom_ethqos_select_pcs;
+	}
+
 	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
 }
 

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
