Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9996606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eAx0iuCU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlL50iFh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JSixXRpW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=glFIBVOl8EaGxBo0INFf0lg7zt2xsXYNZNY7vVq+FLw=; b=eAx0iuCUNnuRXybgCo6u8AdFty
	QENhXmrrjGjUUe2kMf3RFmOQ/ZRGWTfAD8TmKJZcwi8MBhu47QJH2LMSFVLpmQrT5U7pzPug3dlqI
	YDU1jVpyIK6PhLTOWsj2CeEbHxP7Kdpcyu/pUcXfFnsxtnW9SfLRj6DCXq1I6r5+S91rIMuJ4iCGJ
	oTqV+oEwZLcGUOU1WU5KUVrG/2g5Kn9HuPERq5AQnRMQLjgAK0/amVnzLMB/fDvXzJvWXlBx1kz1o
	018J27uHNTEbNo+pJZN+fGGGW2SWrI5uNMvArWeuzGYGJZCkCqFJQgYUtTPM3j5ZmzEJLruZGUcw3
	VUfnavuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3YZ-0000000BCr5-2Qg5;
	Tue, 22 Dec 2026 17:21:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3YS-0000000BClL-0XkM
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:45 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4Y2t833690
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:21:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=; b=VlL50iFhV3H2gaOJ
	+OtXWybqK1SXSsOPm3LgFE091LC6bUkY4vabyn9Pmr8OuzmaZ4ftEOTRjdMPj6E0
	EArQ30LFz/ObQamf2gZ5No8ojvdw1rFOH+gjzB40BcDpJDOR5pFIkY1APiM9pzs4
	I8qdLPOfGZtWWCeV3Yn5i2ndi54yJQGHw3ML5/2IZluyNRmioNJnawGL5BBFm95k
	TEHsk4YybqMgvVrYnoRPFHHdWVpOQ175ExZOR8MxrUYOyIbX92E5uPUNmAC5J7N3
	0GjcBuUtBZefRxaBJc0ybkPqoYjHROf1+5Efp4WJPae+XQnbYZt+irm3Er1n3m2q
	2+8tqA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8g6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:21:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so574496b3a.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960099; x=1798564899; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
        b=JSixXRpWEMIYnJGMhmueLQA4h0pTkQTbAp2vHF2Xo/ZqmQoEDAN1HtB4+B0aiteRLq
         SW+sxEHwIxmR5FaP1PBSdhIDL5OUYKnPGPi3uy1G7gP7TxzoVZXEyjqJR66+vuReJ2hl
         WjvtI344ENNC4Ve3Mm7OxQkLgBkal5RzPeFAGVrna6o+jXNBUnChLuHtEZRjredp18Zw
         6j1lDXXrhkxHioiIs+PA0AK6xHELI/m+DKkvZwMZ66PEvGm9ItcahkIF530X0BFu0bSh
         TLDI4+vVvFIO3v2mtFJvkUNbN1JxURcJoovRX5pxUKzPbDCYaJ2bL/8j2bMOR8V8dN0t
         v4+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960099; x=1798564899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
        b=hZUUBhbyXO36mL5ijGXXJNA4QV/LsGsjLkbZRPIMOND8MAIZ7DJ9ga04oxib9f7B+P
         1I8ID7yrNtVtQvblFLcKb5kcXVSYLRbNuWJUkptj1X9IQOfx54M4D19mubfELZq6VNwb
         auDc56dKmLakbtO6c3wIydKKaULA7mI6XnkR1pv9t0S8KbJbTBPxsbA0WqMSk2lchr4x
         1OEPEkURhco89GDzsaIKqpAd48fDhbHM8mo6CnH9IcioN2tCcyHVh2W8skhwuttsbBph
         fDNh6ueAB7aPdgBza1pvIioyPgX3RUREp6mPllskZkcYn6eO9p648bn3wwmi80JboiPJ
         9jfA==
X-Forwarded-Encrypted: i=1; AL+hErH5HFHZNFbBtASyM7Jn4cJP5Rxza+6oyWHAJXDqfFCmkjXAmaNCWiK6K08qdgaNvQS75yylUJuQMaBx2yGK0g==@lists.infradead.org
X-Gm-Message-State: AB4q+uH/473KEhN4EIL9dhUno1f3Fmmf1lD8mb9D0kHE25oDpIgal6Dq
	Wl3Lys1YlYyVsjWzjz0mKYiuk1HNIlK/sPWmWLMA+Rp4rbypvbJGfWwddpgfTCrehbfyGtzOgXO
	P3nT8CjcsJcEA9O9vyEjCG2sPUuu3VrweqveH3TtUU69kvb8eOzlYlp1ntqZm0XGViEyRIT9gXn
	w=
X-Gm-Gg: AZFdTZeLnrmQNyQ17ODmw6ID7ohnhHjg7HNWBE/ZBmCNfuTiox1i9Cx8lroiSwX3hnh
	yKl/C32wj+CR2zS3/QfKrto6ip4ZYmfnS9nSUZTr6KapZ6WCZE3BZyKe85crT6yQ463qL2xjnuL
	71QXkPRkUR4YPivNmPYxEhpJkM+678Vj6LN15HJ73f2aTd7LaCllkrNYfwnJEFkuht+Ya2CEpJN
	pKwSt2qUgF3WmUHfyHOI4cUEC9nv2xPhxH0LN1+QuMx9Mnt9U1x90pbHsmMncbxfemSFB93V3I6
	KZ0tIAX3QNhDZZAEbkQtAe2CcZmAlgnoNFBFRcdXk21d1LvR0XUF4HLmMACjLkvgX3ez0sGN3qK
	S2s7pEhbRBtEyNKHs6maMsP9HruUBZ7rAaUCBMQZn8hj/ogsCTmkLc/KeeAVuAwE5A23xLZzeSi
	6Ll7PHbYvTmrUCsA==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr2491663a91.41.1797960098541;
        Tue, 22 Dec 2026 09:21:38 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr2491627a91.41.1797960097898;
        Tue, 22 Dec 2026 09:21:37 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:37 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:52 +0530
Subject: [PATCH RFC net-next v2 06/11] net: stmmac: Support relocated XGMAC
 timestamp registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-6-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=8267;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=FEq3y1Rdq0gZNEsGrUHunKOsErSZeNzdaoL4LsqXck0=;
 b=GmcDCseVtrV182wZSNDcotOhIQeLsOZTNS0LHMJ6/W+UGn1aBXVfTq8GB5pPqJqJdx69nPKmw
 UGQynSuOevKBUuo6PLhhxdeghK2W1hhgVAl4fZOspAayZ2QTd/PgtYg
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX+NiSbuUiYq7w
 t119qLblG43fwTFMLaf4swtSwJkN4eMi5pFAemlBAjHYOTdDNAhJIkhnD3XPdH/WLS3UwysQvEm
 EmSmEF3i/P9N3vjEmMZ32K5czZPbhsw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX8nxOSzlUiovo
 ZmCwSil6B1vTs9r1vQc1Y9PJPP9O462JPkJjlXKgoq3GM0faVDFfgc1z7xQJ3PO/5lMBjo0MUgy
 mCvfMSrOwGkqBpOW+dfysuzgHcvAzEDm2bbX99WVC172IwBtkkoxfAIpexk6zbdklO/3impoNvD
 Xi+26dCS9BUFWBsarE3hOQsLSYeg3AoYXnuUZazGvT4N7wG6FE6ieraBl37gaxNFqESpXj6f9ty
 MT5v36mbqymiht+dsgelK/BjUjp0Tk0q2DhKZBBBZihtG4NVG5oXLOfd5jFFKy9WA5y/3+40Hs2
 vfhjp62WNsoARJUK0If9SDDtPRVYJdE7QPxcpZdYzxWe0Ng2hNn9/gh1xFAolpQ2Pbhqgjs208J
 ZjZzVVUhUSFRSWKzhry4+JBh0sk9XBhBQen85L24xGLchP2UAUi2c/Vjh/ESS5kNqAIZwo3TZA6
 35+sn6WR8lA570skMcg==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xEKev2wSPUfvsQHNuvUA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: tWwI3Uj5cI1Q-oHDnli-NrP1B7eZFPRo
X-Proofpoint-ORIG-GUID: tWwI3Uj5cI1Q-oHDnli-NrP1B7eZFPRo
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
X-CRM114-CacheID: sfid-20261222_092140_200348_4D816CEB 
X-CRM114-Status: GOOD (  21.60  )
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

Allow platforms to override the XGMAC timestamp register base and use
offsets relative to the resolved PTP base for timestamp status, TX
timestamp and PPS accesses.

This prepares for Nord ETHQOS, where the timestamp block is at 0x7000
instead of the standard 0xd00 location.

Update the dwmac-socfpga cross-timestamp status read to use the resolved
PTP base. This prevents a regression when XGMAC_TIMESTAMP_STATUS
becomes relative to that base.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c |  2 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h        | 11 ++++++-----
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h      | 17 +++++++++--------
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  9 +++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c          |  5 +++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c    |  2 +-
 include/linux/stmmac.h                              |  5 +++++
 7 files changed, 32 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index f4277896484e..d1051d2d6d23 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -370,7 +370,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
 	 * the FIFO level and is not cleared by reading the register.
 	 */
-	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
+	ret = readl_poll_timeout(ptpaddr + XGMAC_TIMESTAMP_STATUS, v,
 				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
 				 100, 10000);
 	if (ret) {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
index 734e7630f28d..14ff815198b7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
@@ -14,7 +14,8 @@
 #define MAC_FSM_ACT_TIMER_TMR		GENMASK(9, 0)
 #define MAC_FSM_ACT_TIMER_NTMRMD	GENMASK(19, 16)
 
-#define MAC_PPS_CONTROL			0x00000b70
+/* PPS offsets relative to the PTP register base. */
+#define MAC_PPS_CONTROL			0x00000070
 #define PPS_MAXIDX(x)			((((x) + 1) * 8) - 1)
 #define PPS_MINIDX(x)			((x) * 8)
 #define PPSx_MASK(x)			GENMASK(PPS_MAXIDX(x), PPS_MINIDX(x))
@@ -26,12 +27,12 @@
 	GENMASK(PPS_MINIDX(x) + 3, PPS_MINIDX(x)) & \
 	((val) << PPS_MINIDX(x))
 #define PPSEN0				BIT(4)
-#define MAC_PPSx_TARGET_TIME_SEC(x)	(0x00000b80 + ((x) * 0x10))
-#define MAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000b84 + ((x) * 0x10))
+#define MAC_PPSx_TARGET_TIME_SEC(x)	(0x00000080 + ((x) * 0x10))
+#define MAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000084 + ((x) * 0x10))
 #define TRGTBUSY0			BIT(31)
 #define TTSL0				GENMASK(30, 0)
-#define MAC_PPSx_INTERVAL(x)		(0x00000b88 + ((x) * 0x10))
-#define MAC_PPSx_WIDTH(x)		(0x00000b8c + ((x) * 0x10))
+#define MAC_PPSx_INTERVAL(x)		(0x00000088 + ((x) * 0x10))
+#define MAC_PPSx_WIDTH(x)		(0x0000008c + ((x) * 0x10))
 
 #define MTL_RXP_CONTROL_STATUS		0x00000ca0
 #define RXPI				BIT(31)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 8acacf4d9f59..c637ff62d521 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -226,13 +226,14 @@
 #define XGMAC_CT			BIT(1)
 #define XGMAC_OB			BIT(0)
 #define XGMAC_RSS_DATA			0x00000c8c
-#define XGMAC_TIMESTAMP_STATUS		0x00000d20
+/* Offsets relative to the resolved PTP register base. */
+#define XGMAC_TIMESTAMP_STATUS		0x00000020
 #define XGMAC_TIMESTAMP_ATSNS_MASK	GENMASK(29, 25)
 #define XGMAC_TXTSC			BIT(15)
-#define XGMAC_TXTIMESTAMP_NSEC		0x00000d30
+#define XGMAC_TXTIMESTAMP_NSEC		0x00000030
 #define XGMAC_TXTSSTSLO			GENMASK(30, 0)
-#define XGMAC_TXTIMESTAMP_SEC		0x00000d34
-#define XGMAC_PPS_CONTROL		0x00000d70
+#define XGMAC_TXTIMESTAMP_SEC		0x00000034
+#define XGMAC_PPS_CONTROL		0x00000070
 #define XGMAC_PPS_MAXIDX(x)		((((x) + 1) * 8) - 1)
 #define XGMAC_PPS_MINIDX(x)		((x) * 8)
 #define XGMAC_PPSx_MASK(x)		\
@@ -246,11 +247,11 @@
 #define XGMAC_PPSCMD_START		0x2
 #define XGMAC_PPSCMD_STOP		0x5
 #define XGMAC_PPSENx(x)			BIT(4 + (x) * 8)
-#define XGMAC_PPSx_TARGET_TIME_SEC(x)	(0x00000d80 + (x) * 0x10)
-#define XGMAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000d84 + (x) * 0x10)
+#define XGMAC_PPSx_TARGET_TIME_SEC(x)	(0x00000080 + (x) * 0x10)
+#define XGMAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000084 + (x) * 0x10)
 #define XGMAC_TRGTBUSY0			BIT(31)
-#define XGMAC_PPSx_INTERVAL(x)		(0x00000d88 + (x) * 0x10)
-#define XGMAC_PPSx_WIDTH(x)		(0x00000d8c + (x) * 0x10)
+#define XGMAC_PPSx_INTERVAL(x)		(0x00000088 + (x) * 0x10)
+#define XGMAC_PPSx_WIDTH(x)		(0x0000008c + (x) * 0x10)
 
 /* MTL Registers */
 #define XGMAC_MTL_OPMODE		0x00001000
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 3d2e2792a0f4..672842c360a2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1183,19 +1183,20 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
 	u32 status, num_snapshot, acr, i;
-	void __iomem *ioaddr = hw->pcsr;
 	struct ptp_clock_event event;
 	unsigned long flags;
 	u64 ts;
 
-	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
+	status = readl(priv->ptpaddr + XGMAC_TIMESTAMP_STATUS);
 
 	/* A waiting TX timestamp holds the interrupt asserted until it is read:
 	 * read it and keep it for the TX path.
 	 */
 	if (status & XGMAC_TXTSC) {
-		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
-		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+		ts = readl(priv->ptpaddr + XGMAC_TXTIMESTAMP_NSEC) &
+		     XGMAC_TXTSSTSLO;
+		ts += readl(priv->ptpaddr + XGMAC_TXTIMESTAMP_SEC) *
+		      1000000000ULL;
 
 		/* If the queue is full, drop the new one, as the MAC does */
 		kfifo_put(&hw->tx_ts, ts);
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 656050c0fa07..5594fbadf219 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -394,6 +394,11 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 	priv->hw = mac;
 	priv->fpe_cfg.reg = entry->regs.fpe_reg;
 	priv->ptpaddr = priv->ioaddr + entry->regs.ptp_off;
+	if (core_type == DWMAC_CORE_XGMAC &&
+	    priv->plat->dwxgmac_addrs &&
+	    priv->plat->dwxgmac_addrs->timestamp_base)
+		priv->ptpaddr = priv->ioaddr +
+			priv->plat->dwxgmac_addrs->timestamp_base;
 	priv->mmcaddr = priv->ioaddr + entry->regs.mmc_off;
 	memcpy(&priv->ptp_clock_ops, entry->ptp,
 	       sizeof(struct ptp_clock_info));
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 1881149c1243..1aec003747db 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -198,7 +198,7 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		cfg->period.tv_nsec = rq->perout.period.nsec;
 
 		write_lock_irqsave(&priv->ptp_lock, flags);
-		ret = stmmac_flex_pps_config(priv, priv->ioaddr,
+		ret = stmmac_flex_pps_config(priv, priv->ptpaddr,
 					     rq->perout.index, cfg, on,
 					     priv->sub_second_inc,
 					     priv->systime_flags);
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..fc7f468b8e10 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -188,6 +188,10 @@ struct dwmac4_addrs {
 	u32 mtl_low_cred_offset;
 };
 
+struct dwxgmac_addrs {
+	u32 timestamp_base;
+};
+
 enum dwmac_core_type {
 	DWMAC_CORE_MAC100,
 	DWMAC_CORE_GMAC,
@@ -361,6 +365,7 @@ struct plat_stmmacenet_data {
 	int msi_rx_base_vec;
 	int msi_tx_base_vec;
 	const struct dwmac4_addrs *dwmac4_addrs;
+	const struct dwxgmac_addrs *dwxgmac_addrs;
 	unsigned int flags;
 	struct stmmac_dma_cfg __dma_cfg;
 };

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
