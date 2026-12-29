Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BB9606A682
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 11:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uo4sa9/Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i70+w1pw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bYfmX/du
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OWrg7A4aFHJd7Fxb6ui4uwD7TDi6oEIXAB97Lqc7FVg=; b=Uo4sa9/QGZdPy5uHS2TAZy8IR4
	l/mUEXeXXcWelAk5URFY4ABJkJlC6kjka0fs4cnzzAG+z8QyjmOCdV1Lblig+rY8Xcq1AXikHB4ws
	wX1+7aYa7IDfj1oWagwCggPEO2EWApoWfzUvZS8R94vNupikg19R3xy5fP9sWTK8zlulIPT7gyhHw
	AGnVUIERq+vOGwNVQ7YY6tcCodpQ0qYF00rAughbS4QcP5VTpXjL4e6mjACJsoma5oKyu6mlcuCje
	nmMioRF1KPR/6ce8BFHiIwagHh6jRD8Q6I7fGwfT7bx3eAqMVwHBHUNs72DNzs+PfiY2kgrUfKZCQ
	Eebtogsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVqt-00000003uq5-4AWD;
	Tue, 29 Dec 2026 11:58:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVqr-00000003upJ-1oTL
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 11:58:50 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBki4g2931582
	for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 11:58:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VouiFg1sL02MqiqDKqRyL+84
	S88kAkFCTv+0bp4SUEk=; b=i70+w1pw3eyFY9HCCfl2Al65CsDtYZXPJyKDTpIy
	lS+ABqcT+I7uPiKTxV7eQRXRSqLPEdiVSlJBo+06ZgFb1L9vHnXCaRXFRJjmKMzD
	rAcTEy2XfOyksaliXxhzmuzuk1sRfoWHyl1L2A4FQsdhO0HkWNmpyC/gQD+5YHn6
	AyqIkMyK5tKY3VnpbryJmaFBLEK/xikrxm5FbeH3INEPm/7+0w3CsHalq0OJ4yAf
	Ci+TiB+gE8Y+1A2kboiBRC5FVy87x2KZ79tXIUG+OUesjvXrEOIo8/+KWsxMDsw7
	uZjpk6bn+7AJx5DQi+4H2K9oZEVTCT4RyK7HySR6+tvCMw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qj7xa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 11:58:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa9241cf0so4346101eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 29 Dec 2026 03:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545528; x=1799150328; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=bYfmX/duk7fT4zyxwdaS5ogtIvhUxAiHWoBMCOQCI+5VURqvHIIEbym8qrSU01GRuC
         ewHynIqmiDAyrBGYjVQ3W4ZkXKffqrJHvrWgzBxGA6BEloHhrX1HpHOKcWQNps2nhUyX
         xuyofCNPmhQnJzzf3GkrcVTDyBJCupcznCcflvELTPpfTqUsUY7Eo2SJerDUPJmEz3ni
         t63jqGZPS3zJ7dA6527yPv3hKgEDqM6nBPsgskMuOfph6bXkPqKcnf7OICGS37EDhXms
         YK56UQagPWCm3aiPzWBGGgUkQ2jYpAWRn7coNfquDmlbQfeMqJ0BmZTUdN3evCydfGRZ
         VACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545528; x=1799150328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VouiFg1sL02MqiqDKqRyL+84S88kAkFCTv+0bp4SUEk=;
        b=OXXK5qvEFj366hYjdPuJePStCT17QPGOveY+i7/O0yRmJuriYeWgpoatHwFMMGZ7AK
         MlC1FzxJYibnkOyt6NZBX25VO10hNLY58qLqqCwtIScd3UxQoYdQHm5xWwvlPAkjcIpH
         5zHqMQPb5OdAafBcMylR2r2ss3u1ydgVMfT4KuPWHzrzD2nhGtTaFsRxCXcGZpMipuDQ
         HQIJtQYNMYduk5/nUgJvTfhhhbd38mt//FyH5uf9/q7T76DrSITrZezqdmOLnh38FKmm
         pAMCMg6GLqBvMKYwjAtFfGRk5veiciXc14bQS8WZZP8Do98PGXuta8PLmZYaFd57v63K
         u72A==
X-Forwarded-Encrypted: i=1; AL+hErHwD0W+oUT10mKajss3z8cad55P8rSKmA2GefkdbePq5NwH+tXZXn6T43C1hRvVYuR65reoj3yJKwMLrMQO7g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFbTu3sXrp9EZshXrMdv/KO7yJGtJLLMud8cUTER+lefRhVc5xV
	BpCN5RpXea44Tk9soP3ZYp/qGiOUCLJNEbJk5UyFhdh0HUrVtBntIDDG72XOlBvUxJwr2uhmJ+t
	nlyPjpxNwrkO/JgUH8UQqAZdLjpwVgrw5zPFgjdx4J9wfR1zBVxFSZF/aZvv16ma3U1o142dIsH
	I=
X-Gm-Gg: AZFdTZet7TxZJFre9oWK85YKu2ZQsXKoYioSK1AnE5whBzYOmCHW8s7pPtcBxXY187c
	dHA5EBBb7ldIYJmfbgFyVASozSeq/IXZ37jNv2POV/XdYu0n1vQ4sYkkrbpAlb/868nxL+/R07G
	4F/tj3o5oapz9dRQUvitq3BS1IrEe6fT0Y0BSCMlqo6coKu3tQrhXnFSEk4eSM0X/ofgJ3gAiar
	n6MFxSvxrg36nzrK7eNfMpImbrkdJJMpmWJOvVShihRjkkFg1aRPpvxU5SN0GaBUMS9uT+1Gaxr
	Ng0ZgGzmew1N4qgbknEAxbS3cphHu3ohR/4IhJ7HbTJUHEUYOOaegIv9QpovJayGqWmpFpbHqud
	JP9qNtyfLGTB+Ktcf6IBO32/yBILvx3FH8BNly4s64IDD7TA7GC1oAL1wv+g4WwXHLdVmiDfuwt
	lfjViGHSXexQl/VAjLgLOeQIY7Aw==
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510894eec.4.1798545527642;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26510844eec.4.1798545527008;
        Tue, 29 Dec 2026 03:58:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm57419010eec.11.2026.12.29.03.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:58:46 -0800 (PST)
Date: Tue, 29 Dec 2026 19:58:36 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS
 platform driver
Message-ID: <azOgbGneVJONmj09@QCOM-aGQu4IUr3Y>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33a078 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=46VV1S9gDMnkbAuyjesA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: qWBy1H5ytjfBSLKrQfIQOnP3k92Utbol
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfXx9zT8FNzkWwJ
 5y71AudonEiyxVOlCzEnHprbuH1AQhvbAPcVWvg4yX7dtn4xLb5Hq8DufjqQYlYS4M5hPZuKlPp
 70wp50GDvXtVssK43bi+2RANhETXOlh5D8SoFoDNOE19/ccTVz6K1XAWpWMR7EzjsKuP9F7feDl
 oSE0nbo2PjnzxXzkGOlBZblWv2hVOEwvtxWAy5HOmmZnNmz66W3KcKLTMdopFyxmVEzfYBrM6Y7
 f08EcxR9zaNuQGc5HNnyw6zl5SLHAcFVH9yq6PuxqYkkkLk0sdrbIjprnH2MA8vJ5uwdYjV2RK6
 efgxjF5yBoOuvq0QdclMN1gHv+SLhQS+dnPg74ltx5tNwvLbTvpWOdHPflMeCje3qGlkM+c/FNJ
 4BYACusG2L8Tm4E0dBw7JKNvYHNVKp2+zMYu8PKJloWcFyhbRmwtnTfRwaHB12UQt9UxJ0gcKxu
 MLwF8IyNk3NnaiMDNQA==
X-Proofpoint-GUID: qWBy1H5ytjfBSLKrQfIQOnP3k92Utbol
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX6iYbr6J8ssCS
 APk7rAVFcnBLFEYrAOlxWm1KCRZAvRK4hD1DvwLoA37DrHyQWjvvAowFtNfceErOPYGdrkAjzkD
 vdEOrXbHl+xT9FUp4COE2ac13bfU/sc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_035849_513553_D3576F5A 
X-CRM114-Status: GOOD (  28.01  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:49:51PM +0530, Mohd Ayaan Anwar wrote:
> Add support for the Qualcomm XPCS driver that accesses memory-mapped PCS
> registers through a virtual MDIO bus. It has a very specific translation
> mechanism to convert MDIO read/writes to the actual MMIO location.
> Additionally, ensure that the accesses don't cross the 0x5100 size
> aperture.
> 
> The list of implemented registers in this IP is added as a comment to
> make reviewing it easier.
> 
> The XPCS provider owns its CSR clock and keeps the optional eee clock
> enabled for the provider lifetime.
> 
> While the IP supports additional modes such as 10GBASE-R, 5GBASE-R and
> even SGMII, the current implementation only advertises support for
> USXGMII. Since it supports USXGMII with CL37 AN, it sets the platform
> flag to select it. Support for additional modes is deferred until they
> can be tested on actual hardware.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

With this series applied, my Nord RRD board resets during boot in roughly
half of the boots. There is no oops or other kernel message; the board
just stops and XBL comes back with a reset. The point where the serial
log stops varies from boot to boot.

Setup:
 - Nord RRD (IQ10 RRD), booting at EL2 with OP-TEE, U-Boot on UFS and
   GRUB + Debian Trixie on NVMe
 - next-20261221 + Nord patches, with v2 of this series
 - The same setup boots reliably with v1 of the series

What makes the reset go away:
 - modprobe.blacklist=pcs_xpcs_qcom
 - modprobe.blacklist=dwmac_qcom_ethqos (pcs_xpcs_qcom still probes)
 - keeping the XPCS runtime-active, i.e. never gating the CSR clock:

--- a/drivers/net/pcs/pcs-xpcs-qcom.c
+++ b/drivers/net/pcs/pcs-xpcs-qcom.c
@@ -311,7 +311,7 @@
                return ret;
        }

-       pm_runtime_idle(dev);
+       pm_runtime_get_noresume(dev);   /* debug: never gate the CSR clock */
        return 0;

 err_clk:

What does not help:
 - dropping the "eee" clock from the xpcs0/xpcs1 nodes
 - disabling ethernet1/xpcs1, i.e. running a single instance
 - removing dev_pm_genpd_rpm_always_on(dev, true) from probe

With some debug prints added (__clk_is_enabled() on the CSR clock after
clk_disable_unprepare() in qcom_xpcs_runtime_suspend()), a good boot
shows:

  [16.261689] 1a14000.xpcs rpm_suspend: csr_clk still ON
  [16.262115] 1a94000.xpcs rpm_suspend: csr_clk OFF
  [17.479797] 1a94000.xpcs rpm_resume
  [17.480510] 1a94000.xpcs R 0x0008
  [17.481231] 1a94000.xpcs R 0x000c
  ...

So right after pcs_xpcs_qcom probes, SE_GCC_EMAC1_CNOC_APB_CLK is really
turned off for about 1.2 s: the XPCS drops its reference, and ethqos1 is
not holding "pclk" at that point. ethqos probes from the initramfs at
~1.5 s and defers, because pcs_xpcs_qcom is not in the initramfs and is
only loaded from the rootfs later. Once both are bound, the clock's
enable count is 2 (pclk + XPCS) and stays non-zero.

My guess is that something accesses the EMAC APB space while that clock
is gated, and that it only hits on boots where the timing lines up. I
have not identified the access, though; the serial console does not get
far enough on the failing boots. As far as I can see, v1 started the
device runtime-suspended and never toggled the CSR clock before a MAC
was using the PCS, so it would not open this window at probe time.

A related point: as Sashiko noted, xpcs_create_fwnode() creates no device
link and fw_devlink does not follow pcs-handle, so nothing orders
qcom-xpcs against qcom-ethqos at probe or in runtime PM.

Could you check whether any MAC, wrapper or SerDes path touches the EMAC
APB space without holding pclk? Until that access is found, it would
help if the XPCS did not turn the CSR clock off before a MAC holds it,
e.g. by not enabling it at probe the way v1 did. I am carrying the change
above locally for now and can test patches on RRD.

Shawn

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
