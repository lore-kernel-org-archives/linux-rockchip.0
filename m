Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E768606A680
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gk66rYqN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGyfqoqd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtgpmwA4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TeFJiekZhVQDV0aRHAAZz/CTa5dBHEhAPBLJuEkC+UY=; b=Gk66rYqN1yNaWHl+7Jb8RBLxEe
	8wDH5OCa3u9vC5Ci90NscEHGWlt0h9GoiFOHtIDUzaOZuaCCNxDwlOaEYsGIM3LsgsMgtpG0KJe4R
	LEH9Yo/QK+dzXrEclPKHOyA7aCDgVYXKlmmQ3XU6/v7BBY8jQr/wGPloetByexMXxI4OY4lwgTHDM
	odzjxDQS40TQLAOiW2LaMd568wmjwhXJxj9dVfRRUB2yFaM7VTUsr7gDEB632LnfSfk90eA4ZjFS9
	rwdBQQXZE2R19OVqQ1ZToKeP1Qyf0UdK/gf3kefsQDDjKIx6lNgf/f4CGrHaQqAIHOzMY/G7avxPr
	y6CuRerw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xr-0000000BCG6-2PiK;
	Tue, 22 Dec 2026 17:21:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xn-0000000BCCV-0zXn
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4kWw833901
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=; b=OGyfqoqd2XLjOieB
	bcGeEHu0ZJbRlL8mbMXRet8VYAT9iAkOneOeR1Lb/arB2VV0841hTI5MMyP1O7qC
	OWx5lIZ5LCLAWfW8cBRe4QL8Q3eBFM1KRC8gO5tjyTXuNlc3ymDgwtDM739/xPBy
	U8T6TwnhAU8GwcB83IOaz+fuiCxOZSDcbTyGJgUzP+pFa+bR3Rrpl+96uKcx7MDN
	8g2142aA0POCREH6NGXJnqOPB3/JariPI63QjH8+K0q7QnyXdC0n2kBNlt7RGK3u
	Wi4N5wFAZama9UiQif4NFnT0V4tKReka/shOod2KVVXziA6okPEUNs9WZhfQ1yTV
	5lISjg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 17:20:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso1281149a91.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 09:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960058; x=1798564858; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
        b=LtgpmwA4KalmXmaiKIFoys91dGw14Yf/ZuaRgBCLbwFBpfeM2ub+rUuj9Zq9r5Am0d
         ezn6Sec4jnCzuYAhI0o2Sfecrs11ymrDAkdZxteBlJX9INY+t5Q+vMDeTksT9//1t2Jq
         2rTFYSdvhapHlrKcoajkLNreHpk7N3vz/3RtZhOS3XWHJF5Ug2LNTQQdXVG1rDJiMKXj
         +J5USTsI3opdUpVRVV1aASA9Ajc6R9O1pBYoptaxjY91ybtDLKE50B656pSuAMjY6RG0
         m+smXGVEmnHfZHlFv0dHEHgU56jKSoWfE3M7tY1SgQDtJcz5mCFWv/McxCI1dIy5UFJD
         2qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960058; x=1798564858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
        b=iqhoeX/ODasfUs83KgfHaY7jefooXzSr0VmpkDMB7SOx88WdEzvDusUTto+6TNB/TI
         WFRvZcTeC+wOkBgKyRJddpmQsIxmLeP3LY2UvvPlrhgNYyIDfr3pbv/vWrX3xybwpADn
         fa3bRLdFfdAi/akI0rjrE6VGQiMMeQg1MxBVje5YKhkdMUUO0E+PvwskT26t0nQ+NjaL
         oTvPlMLutBT8p6sMbvvYwal6drrPuZLzivUQkTciSxLMmKbfBNQX9W12oWtNCHulUhCu
         nJ5aeELaXGyIK1pgLf8wUDe5Uwb/yySilFlwRhXlJifot7A5hHrZjHApRGqlvQ6jDTZd
         +mPQ==
X-Forwarded-Encrypted: i=1; AL+hErGeB7R/n1C7R6NZYgnreSkjAbm2SXRHXPaupnkHefeWcymTagxWPT6lU4k0pAp1oS5V9MSw0h1AC5mp+6klUw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHQAHPUCsDnnSgeAU9LFAxkYpggdE2RHE7cbF57itBXRn1/O42Z
	7lD9rX5rbC9Sr5SlFyFpHU9ZcYbqLD6ulAGSF9i+v9NCbz9xPxeGruNhgmFbjGofU/l4d8wVR/s
	VXjedWpgYcfJ5OBdfiPLNiybIgQI6LW1BJ4fnNggsjtBUC71oVF+eCNy4csf8QhsyvZBlnK1Tff
	A=
X-Gm-Gg: AZFdTZfBhNe7A5tN5GOINr+7Cii5wHnojf3Bp5L7E8XmTAK8kX86A7l8d+Sao1Ewctg
	6eFRrbwuZDhyddtctwCOIDG5uE7POAGv4lxZhJk0SA/n+piNlS481znAzqKUBrQm5zA55uTk7u+
	SaIQILmVnjQ4aYBklMwdKPwpti2rrSoJTVHNkMgrnGF8Z7fF8Gnny0RlfvwNTyR13tVlmsUsLRA
	8CPTHFdHatCtyQUx6w4G+VHvBU7hfVLEXhslC88BnsTXHKhCZEQ92/oZ7nqIta/VFGI6hQ6WW84
	W12N55ivNr5y3k+f7C1WTfbo9j2UE+H67ObA5MasoSIBgMUbUNyKc4qn6x1NGMKUBz80lX1amcI
	4gG9gzVTdPt92kgMKaODozEqWO1p717RAMUns7Q6DvOzezkW+MTWynlKxq4ZIjKHLYdQjWMNSfR
	ZzXuJfQoNSyiVRdA==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2611657a91.67.1797960057489;
        Tue, 22 Dec 2026 09:20:57 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2611617a91.67.1797960056946;
        Tue, 22 Dec 2026 09:20:56 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:48 +0530
Subject: [PATCH RFC net-next v2 02/11] net: pcs: xpcs: make media
 capability tables optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-2-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2609;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=DInQwjmVVMjQnu3fYR9HkqTLUIHfs/4tUdsNIZ/1nUY=;
 b=KATOKLrvFIYwwXGqgUJ/0cI9H9amzN3l0k9NAG4HkywjDAvvgUf+/NqS93WUEgGDfIvKOgYnX
 heO58hXxlMFDWu7CZ2b/716GESUs0FILdGDNWGvXlGxUN6kDif+4GYR
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX4qKsfPZf5Qse
 DLP/4/0mM6HX0QTQJ7Zx0pR8ksswUYhcg9he+mJ/yN+6MGIZLKaKzsgDgLhXC7iMvk5BJtWbl+3
 I6FNnX7aPij8CO//sP1gmL0aiL3bIq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX3YMLUFHaj2c9
 8p2Msk3qwV6XNR5TYNrnJuVHEM6stTXm31rGirv8lVs/av+EGZ/ukUK8mDzAJi6BVqzw8cOUUak
 kTtc7Y/JOzOruBYhemt4ecXy1iVVl7JwI8QfD3LEf9KoDSKoulSpaKTnUnrxEVU/Pv36YhZoZR/
 4jLUXz4N1LD034kmp7DP7Kl/tHDKvFQHNQ7TZT6Dwyr8QpFGuLbDdec/HTdtpN8cuTQNHZI7lDZ
 wNod7hSsrt58KKEocVRrOUS0mJYFEeEKJ7W2/9Q588e41W5CLgg9ab4cYFnncvsMYkcQWnircIm
 drGigM2ZC/hpWsceQaKE0XcXqKFUH7yxgHWw0LWc19OLjRk7T8IbWMLznSStTTUF+J0NNKrGNBf
 5Tp5XSRYajISV1n1PTLX1++debE/wHtmwAFSQwEyLzMObc6PHVls+b6842VDHSwlolIK0Hi3SiF
 QmeEfOgz2bk3VyaSlTA==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab17a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=W_hVwo6RvvueX7s0cYsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: yVUEog3scmKctb61XoDeIF09fmKToXRj
X-Proofpoint-ORIG-GUID: yVUEog3scmKctb61XoDeIF09fmKToXRj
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
X-CRM114-CacheID: sfid-20261222_092059_275632_A7902A9F 
X-CRM114-Status: GOOD (  20.78  )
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

A PCS on the host side of an external PHY has no visibility of, or
restriction on, the PHY's line-side media. Phylink already limits link
modes by the host interface and MAC capabilities after pcs_validate(),
so a media list in such an entry only encodes a particular board's PHY.
Allow compatibility entries to omit the supported media-mode array.

Terminate compatibility lookup and interface enumeration on
PHY_INTERFACE_MODE_NA instead of the supported pointer so an entry
without a media table remains discoverable. Return success from PCS
validation without changing the supplied mask when that table is absent.

Existing entries, where the XPCS faces the medium, retain their media
arrays, preserving validation and advertisement behavior.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
I would love to have some feedback on this. As I understand it, the PCS
should not have to always add a media compatiblity list. Especially in
this case where its a MAC-side PCS and has no visibility of the
physical media used in the link to the external PHY.
---
 drivers/net/pcs/pcs-xpcs.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index dfdbde37538d..34307fe689a7 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -173,7 +173,8 @@ xpcs_find_compat(struct dw_xpcs *xpcs, phy_interface_t interface)
 	if (!test_bit(interface, xpcs->pcs.supported_interfaces))
 		return NULL;
 
-	for (compat = xpcs->desc->compat; compat->supported; compat++)
+	for (compat = xpcs->desc->compat;
+	     compat->interface != PHY_INTERFACE_MODE_NA; compat++)
 		if (compat->interface == interface)
 			return compat;
 
@@ -659,6 +660,12 @@ static int xpcs_validate(struct phylink_pcs *pcs, unsigned long *supported,
 	if (!compat)
 		return -EINVAL;
 
+	/* No additional PCS media restrictions; phylink applies the
+	 * interface and MAC capability limits.
+	 */
+	if (!compat->supported)
+		return 0;
+
 	/* Populate the supported link modes for this PHY interface type.
 	 * FIXME: what about the port modes and autoneg bit? This masks
 	 * all those away.
@@ -702,7 +709,8 @@ static void xpcs_get_interfaces(struct dw_xpcs *xpcs, unsigned long *interfaces)
 {
 	const struct dw_xpcs_compat *compat;
 
-	for (compat = xpcs->desc->compat; compat->supported; compat++)
+	for (compat = xpcs->desc->compat;
+	     compat->interface != PHY_INTERFACE_MODE_NA; compat++)
 		__set_bit(compat->interface, interfaces);
 }
 

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
