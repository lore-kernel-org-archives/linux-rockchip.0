Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC52606A338
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BUH+R2oQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e66k0HEL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWdHIEU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7xwEVl6hRO911QamIj+UbLUbJEanl4W6PXzysuHOcXc=; b=BUH+R2oQVeyd6kvJuavtE74+Y5
	sP67OL9ZW+iS5KZ9xvAPiGMKcBJSxiW/pP5/Xk/JVEiqn75xgJrd24VbELn1saDzham/tokE/3f/i
	TQav5qOc1BEe9W/Y9lLv8BOhSCnDggxs7Slc2oEG8Cd0VK934PY/Vgb+5xSYxfdwkvvGxLq6OPWIB
	A1Dxo/ifHP5kIB2t9iZJbkPjF6DSTrz6TlQTeO/KRXuLxzUOZceZNcO6j7vWXDkEj+W6u+MMerlWx
	VEvei6bG2SsVZsEYZVCLc/TBU1wMf/oBxEnP/sMwEeWAoAXDqP3u/kn1s2FdSufwpZTBBmu5tVIbr
	25IlK/nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xg-0000000BC8U-1286;
	Tue, 22 Dec 2026 17:20:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xc-0000000BC64-3XsF
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:20:50 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH606x132599
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=; b=e66k0HELJWzVTNhK
	rB1j0ktzGrQRDsDW6YVf2sWKf9Kzp+XjysDr7eks1cwX1bFaxK5AIL2OnbJ1h4Fu
	bsp1paFa+eDtmtgjsuD++tRHtKFERGgv95yXACbSHOm+uDJ+nyRu4YXi/PA885ky
	S2FzPAPfTRuV61aHkvpjeSFbV43dJAtf1RLcV10ovpN2hJKvPkMTzO+A7fSlZE+a
	i88iLPSVbFjGYympUDn1MGkiQDCofdcGYV5cRLIcUwdJm5Jaj0r2FzxzJrs6YBqN
	pGWeScWi5Vug8CGg4roILCeUgs9bDENXVi0ZGRTDmBOMf8lQvp0fVnRAmgBTbAAF
	zaE8Tg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac822e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:20:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso1280940a91.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960048; x=1798564848; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=LWdHIEU0ixVDgjB7rAcy/SopJXgBqoauv/2eKWiKHx0SxcNrnb7DdVRlbkn9Eiqmwz
         QsmJtMqQEmWs6q8MY/LQhltQAZFzI4bKMzM9VUwVAz79LjZ17cg8YJP1F4Km/N7GdU9L
         0pRLPUNh+X8HG+tw3WpNiti7tpDJwo3VtnLu4qTmCc1/i1YwvUmdcN8TlpJFEWYAd1Kl
         kCfQfrHaXQEwV2PZs9HvD3NWTcSfMFtyU19rpeOHDzgXviLt15Yz8YsSYg9tPYuHOQ4H
         sqXio9XZbsbd7ZMCwPLA69zjSvQfmDQzuZLwCzHqxVbhwibHTBmwDrne5JSMB/K76m3J
         JQlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960048; x=1798564848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=Zr8jUUHYaZnM+J9uh0A62O6pBLf7QBNDFmXse8n5ySAlZRtGJ5WrxdDhPxpaiXi7c7
         tVyfivEAPMQ8q+qLVsrOZmJog3NjMSgTtbm0DYDDSLl+4QkPJdZTq/2JS7L8GgjNcqXl
         GbrjvZOd5lY/t8K3+nCOYmWHtIJiqMQ/MphDg6bwJite7HJvxRCWJAM6HLacNhkPHr8H
         UT/bRiTINfS1zNuk2MnuZqAoas/kbb39iI7nPkWq2RoLg0k0yXAJXbndj5nA3rQggSyR
         /cSfeH9jeOgOmmQlSdlKhkFAiOMo3B6DIQEv/+rlBxsTMuzTV22+NcBvH04PKxZ3yHrT
         Ajmg==
X-Forwarded-Encrypted: i=1; AL+hErERSZZVUpBWQNeTSl6JNGQh78OjMuW0+LZdfpII0eS8pI7apJ/Bc6FHWteZVvUrs1q9nNnR9ygHRYs4YHVv1A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFOJAblQz8jqUbihzelYYl1VfamcMRbIJ/Ce+LezRzuqjM7d6E+
	sLH01+UTl/pozqGSRFymPICeSYzLsXzss0X8YrKlNP7QuIYU8ev9M/N06ASI/92hXRxf8JPNEgG
	vGSkL4L4UJPQgk7+r8/t7ieUXxB7WhUL9Cyy25Vx+PEm73XfWiPAYwzjrg1Rl3htuFZbwaxaHxU
	k=
X-Gm-Gg: AZFdTZf6Dh87P7ZD0wV7GGOeaca3tLo6v61m1bmzX6ptOUpUBafDaA8HslJmaDVvDJD
	e+AQpCJtIvkXh//hITj7AFb0E/SlZ+oftIVnk8RlO9aekPNZJx16ngWSwLkN2YbmvWagVlS+Ei/
	u0n5OyMNEKCPR7MX64tNPiOU4qvRrrL+tmvyFPN2kq26k0Ar/D+faJHNBD3rIjC9g7lVWfzcfps
	Iu1TgvsNObeLdu0fjK8zOtXnfCHab+Gb6JEb3YlWFUW7GNba15GUaKPVBB/v+Mc6gBrqvAKXbs+
	mJC3rs1AkbIM7Ofygt6s8zrFZWzYozaXF/Q8Iy+fXP622vIE+clWwvSrC3nk2P5Kaevr0ajfIWh
	fGCt0zO7mZYPQDtm9+QJ/SWb0WwYzkCXK2sTbZXfNiN6/FDlkopxxn5c5HDQZpaPm4V8R7pdBr4
	2ylKNVyK44QALBdw==
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892489a91.6.1797960047541;
        Tue, 22 Dec 2026 09:20:47 -0800 (PST)
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892440a91.6.1797960046907;
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:47 +0530
Subject: [PATCH RFC net-next v2 01/11] dt-bindings: net: pcs: describe
 Qualcomm XPCS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-1-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2405;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Y/cDPmI4wnef6HlE3HqYYbK49FjDsIUz5jxzowN+cuk=;
 b=YkqcwPg0NuEbNK8y1KhBwaRs3zg6ufRdbJhLK6K7S7AnS7II+RNkD7v569OhsFZVQJJpcpU8X
 ToTQNYRt1vGA8yl0Wo1/MhraWcp9TPqYKh0VDBKGZEn8TLTFRsuFkxm
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: G7uLtMFxo407YYX5Xdi5teboMYD78P2W
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ab170 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=S20prIfZlSYRO2Q4JxwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX/gAoaaZ3tBqO
 Tgem+hKyneABC1Shqi6jy2r4j8tuvzY7If4C2ObUGVLBDzMCtGCsbUpj0HTC+x3irLcAbxvb2sp
 RwP9hg/IsXyLq9e3RmZ7tYsU0YOBF2lb005s4iCiJnbv8yCvThr1VR+8+PMh23sJWVweBaSNR71
 vpHkOIuJ/n4kDzaT7uQ8BCls41WU+ogh468Q1DfFbS45UPZPiRgTLYgaWNB7/rxsDedWPsEDQDE
 T/Ztm9ALDsGUPO93vot9RPeZNhkp6eQlJukEWuxnSKz6mUvMH52ptL2IkGlBxzxSoRtLNQ/8Ntp
 6yzRSxryHIqLS+FThR5b1h6o9+dVQCK+AjdepAXjn7fNzNSklzHghcsGiO39WPq55xoW/p3hNOu
 GjOvfS3uO4Ro7f3Vl+gQEF8L05sD/AbtglL9WczNW78bLPCTQkhLuEGEsZ0i0ntBIp7SsUaYeZd
 YJVCht4Q6Q/1f4zBFGg==
X-Proofpoint-ORIG-GUID: G7uLtMFxo407YYX5Xdi5teboMYD78P2W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX9rIfJIck5Kbx
 MA2EnJtRodvo5vm4PN6WJUkJ3tsWFoqsVKZVVz0uSs2gMQdxvYC6CQ1QJoqErgkkWZF6xUV2UlS
 VCmuI81u14xvpv5PoDSCvZX6SDWr6Kk=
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
X-CRM114-CacheID: sfid-20261222_092048_908193_CF91FEAF 
X-CRM114-Status: GOOD (  15.42  )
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

Describe the Qualcomm DesignWare XPCS register aperture, its
register-interface clock and the optional EEE clock. Nord is the first
supported SoC integration.

This binding is derived from rockchip,rk3568-xpcs.yaml, with one notable
difference: the SerDes is owned by the MAC rather than the Qualcomm
XPCS.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../bindings/net/pcs/qcom,nord-dw-xpcs.yaml        | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
new file mode 100644
index 000000000000..4d19efa2ae40
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/qcom,nord-dw-xpcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm DesignWare Ethernet PCS
+
+maintainers:
+  - Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
+
+description:
+  Qualcomm SoCs implement a Synopsys DesignWare XPCS with separate memory
+  windows for the IEEE Clause 45 PCS registers and the vendor PCS and MII
+  registers. Each 16-bit register occupies a 32-bit word. The PMA is provided
+  by an external SerDes.
+
+properties:
+  compatible:
+    const: qcom,nord-dw-xpcs
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: Register interface clock
+      - description: Optional XPCS EEE clock
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: csr
+      - const: eee
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    ethernet-pcs@1a14000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a14000 0x5100>;
+      clocks = <&csr_clk>, <&eee_clk>;
+      clock-names = "csr", "eee";
+      power-domains = <&power_controller 0>;
+    };
+  - |
+    ethernet-pcs@1a94000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a94000 0x5100>;
+      clocks = <&csr_clk>;
+      clock-names = "csr";
+      power-domains = <&power_controller 0>;
+    };

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
