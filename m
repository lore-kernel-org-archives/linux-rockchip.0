Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10DA606A336
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SK0oKJ7h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMw50irs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EgEFNPxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w9IV2bICAxJ4RHec0Mm5FoxFBPVKkktISnqhHu5OUyA=; b=SK0oKJ7haoCDWJzQSoJO+RUJfd
	RwTAKIEAPYstcnGjRI0Y/3sPO9OZmCQNTxE3v7khIqIFhxXkuPV0INvX1B8wrkWYmBKWThjxZuJaU
	A/AnijXtCV63cOAKUl/A6EJnQWrYrE+UoctDQENguq0ff6bf4JFEmUrS7HhiNMoBhWGjt6X+ypX/N
	nePeOhXI94u4kQ4UVLOAdhukYyzg2fJajEuas0mMU10+bHX8i+xacbQHXZEfT+nHF0UHxFHjfS0zH
	phpnKOxjVlUtRsFFfbbXmEHJ15r+ZxsZXU928V/WwUs5hh2cc7Gr/u8O4Rfc66ewfJkbVmU/oX+/Q
	E55wgOaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z0-0000000BDEw-39IO;
	Tue, 22 Dec 2026 17:22:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Yn-0000000BD3w-1b1a
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:22:13 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4oAn3246764
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:22:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=; b=AMw50irs2o9tj1PW
	zy6jK2xWjlbK4YdI5BGQNvkQVOXoDPsA/lvxCfdkTKNhL3Cs2njMkzZONSRpfYkD
	UPDaLcOJDZgvJKrYzXoyVRV3R/O6WBYKZuQrjz2cxphScJW0SQN0R5H70OoFKnfM
	hd8WEhftEF+rmwrdZXAPl6CjE7t/WeeoZLTH1rgBOLWw3Cx9GSbZJ0cDlL//CDXt
	LOPz+3W6qYWQ1YlgTnslJFWRQBd3X76z+jNveUHE276g+GWMULtynRISpRCKil8d
	bpSt37GaFjrhNs4LiPuOVw8C0b2iOVe/GoC0G1rDrxeM3qwX0aXKml5qAzp6q0Ku
	R8sUcA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc41kay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:22:00 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd65070d3feso656107a12.0
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960119; x=1798564919; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=EgEFNPxbpbYOJoT3eI0H6svOzTUEv96Aoy9IzERKKbuXYBPewTz5VpWDyIipyESvFS
         my2vniPv5KhU8bzZaL+n0TGBXLWJDpUF59It4cupC1ex+8eFxxnRnO6ZP/nLZli65/qn
         5tDYJ++xXZ/coGf8zi2bBE43+X5cxEoSGSkQfSMxfQm8w2c7/8LCBp6hvYzpHsoBblEe
         Dmm9fWCvVOjTQ9D3ZzfLUrUDRNu54RWZ1fz9r1vU1JWKOSlqMCSannRDWiUnhdcqVJRr
         bz0fYBb1d58OXpT+HkRryPissvVciPJKQsVWBtXxrbl/PelA/KclcIs495Yxjev4d5ov
         y4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960119; x=1798564919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=KAccVnvlOB02qrbXAuwGmBQeGHzu6TvJY3mKvjA39bpH6AQy+OEstUJGUcwLNsu8nZ
         yw5eYAc6//3Iylk8HBANARI+/ohHDSEAk8C5PKk3WP4WyRNb8kVA9QCX03FuvwHrCluv
         H9uQZpGM8Iuf/aawhSsjcJs8IeZoISmH6tOdRCapZ6jNRoy1hpncN4F1Pnu6/jeHHdwa
         DQWbxoRhA27t8Qxyv8cFNTtH5FNeV2vaVMrHcjRhiwWFLawnbM2cgNPXJ6CMC6GC1HmE
         rsY1vSz1MbN1xw27FeMKa8EvvUsW7NlAKZ8nqV2Rn4VtJZ56slbRqa080QxbZYk3msqk
         LZFA==
X-Forwarded-Encrypted: i=1; AL+hErFIqvHTIhXbqoq4ntMic4qlc70xNIkxBp/OCSWr33/6n5SsfSFbs/SQxGlAv/gHFORK1zQvo0ay0gH+8rB+uA==@lists.infradead.org
X-Gm-Message-State: AB4q+uELBR9gW4P8XiuDuahkQKV68E/SHIxWPGGe0WPPI21P9T5Hy3Dd
	hNXkb6w99gG5YdCedBHsnPAOED5v56o80dglS/s82E9/btU3rbKI389yIPd5vDy5sA4Ibo6LkOU
	fWHc67fA4zgpdDwaexMcOtbySCHuinIMVkMjirlk2ddTqvdLylD6GTj3TcLuOyhHuYjQ1qJKmBJ
	A=
X-Gm-Gg: AZFdTZdDF/COeVl6xGRBfWBRjBtE2HIPfNTE9eeWGIHs8svz+ggyNDrMzNl0pb/NWIF
	f/BF1XCWCU+3WrupujGpOvQHpjDj1GQMyjHSwaVeJuI7WOPleUbUsVJlTwQayXf+It0wAvhODh9
	qmLarnuKZd9DF8VF1wWVZQZnKY+N01P814NvOR+NNaDWUYKvS3mCc2PAE+3VNlO5KvO86r/lsIp
	rmp/iXDFKJpwYCi42Xr2M0KjqUD98xUUjezS98h4jWFi3+zi07xY8VEPr9tPlRpBBu7DhmGI3Om
	UdmNveX9hR/rGYH6KHuIGl+nl5MN9CyDR95VmGTNEmXG4efSMrLQZY9Z8hzdDZ1uBSVCWEtJJ5M
	sI1pFp705nJyyfjCvRtb1iwjc55SkWSAprLgqr4BK9t8DX7CcW32iTSBz6/EJTzKrQNxABBKTZ5
	9uo581wM8iJMWxJg==
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667114a91.6.1797960118779;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667097a91.6.1797960118278;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:54 +0530
Subject: [PATCH RFC net-next v2 08/11] dt-bindings: net: qcom,ethqos: Add
 Qualcomm Nord ETHQOS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-8-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2969;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+xUxPl2TmcXASr0+aXImOZlCS9ZSQHh+haNjcgacdEY=;
 b=JRvsqheffP/IMsKAijuG7JnVrRQO/1wbMYZs6g7Y0A3FTrv/d+L50zeo0O5iFrnSYdUE6Ngc5
 fmsgTqpmM7LCPwcLwF7e69+f8DMBfDZzMPmPThU/SDlylx+C+blOLYV
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: YqK7yRc6KR3OReJlgwRek3d4az5WruUL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX6s0szNCRTALE
 dWRYbqahmwmIpbd7q4t+xr9J7JyNt19eCdSUe0F0sBKGdN+Tl/Mn4OFKTWCDKmk5YtNVf3wTGuJ
 /nlsgWZgsUbfGjFZrbtxvcp9wK4uVbiBCYNQNQSNULaQ305FhiXTIgQzTtVvxLAlkoGX5ZrVg9n
 VnJr0Q27wfJKI1ZsRWCkbEnRo5idlkKaXmhcfCwW8M4yYnf6jlStytiwEMjC/SHk/lXQHA+4dpN
 n45ml07TKQDbMjjw1/UlYd7E4Z6kfNelUg6V8OXHJcqFzaO5NgdaPzUIwPcV66XmRY9L9vNKUQX
 eTX5jyPgXVnC+KJkykNIf9/sJ4v0teLrSrETUiWf/JlF3Ej0N5s+wp7E62AZfVyr3+sYe9DlK/O
 MPuqshKAqZlPNzPhlJlqRZbs67s2JZ2McuWSvR3GnoykNMiCw6JgD+B4YWnxLRwf2aLDjj8wf+B
 Qo8eB+urQaC0qtYGW1A==
X-Proofpoint-ORIG-GUID: YqK7yRc6KR3OReJlgwRek3d4az5WruUL
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2ab1b8 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6l9qC5-sOkY32VlyV3sA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX7t4WTYMdTBYH
 MIfBedAwq5M6u4vvFjVCKojZyMhPyL0xFmnxLIazQ+6BvnxgqY0kzDsGbin2Aswf03RZuxvofVY
 rTr7dCJ+vQ0UhDJU+xGSPMwR8ifBWL4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092201_569618_A72AD69E 
X-CRM114-Status: GOOD (  13.49  )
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

Describe Nord with its own compatible, the common four-clock model using
phyaux, an external PCS, an Ethernet SerDes and a power domain.

Nord routes Ethernet DMA traffic through ten distinct SMMU stream IDs
per controller, which the board description enumerates separately.
Restrict supplied IOMMU lists to those ten entries while preserving the
one-entry limit on older Qualcomm integrations. Update the common
Synopsys compatible and TSO handling.

Nord ETHQOS is not backwards compatible with any existing IP, so add it
as a unique entry.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 28 +++++++++++++++++++++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..03bbb7922d0f 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -17,6 +17,30 @@ description:
 allOf:
   - $ref: snps,dwmac.yaml#
 
+  - if:
+      properties:
+        compatible:
+          const: qcom,nord-ethqos
+    then:
+      properties:
+        clock-names:
+          contains:
+            const: phyaux
+        phys:
+          maxItems: 1
+        iommus:
+          minItems: 10
+          maxItems: 10
+      required:
+        - pcs-handle
+        - phys
+        - phy-names
+        - power-domains
+    else:
+      properties:
+        iommus:
+          maxItems: 1
+
 properties:
   compatible:
     oneOf:
@@ -29,6 +53,7 @@ properties:
               - qcom,qcs8300-ethqos
           - const: qcom,sa8775p-ethqos
       - enum:
+          - qcom,nord-ethqos
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
@@ -69,7 +94,8 @@ properties:
           - phyaux
 
   iommus:
-    maxItems: 1
+    minItems: 1
+    maxItems: 10
 
   dma-coherent: true
 
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 619c389d8838..15f7bc2405a6 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -72,6 +72,7 @@ properties:
         - loongson,ls7a-dwmac
         - nuvoton,ma35d1-dwmac
         - nxp,s32g2-dwmac
+        - qcom,nord-ethqos
         - qcom,qcs404-ethqos
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
@@ -566,6 +567,7 @@ allOf:
                 - ingenic,x1600-mac
                 - ingenic,x1830-mac
                 - ingenic,x2000-mac
+                - qcom,nord-ethqos
                 - qcom,qcs404-ethqos
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
