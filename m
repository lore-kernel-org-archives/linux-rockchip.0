Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F708606A69A
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rs78yOmk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZk1cF1X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=43EEOo2h7ZQQ/hVbm2aubVRVAfZ4BH/T64Pfizja6Ag=; b=rs78yOmkVLR+kDsD8i1PwshorL
	jS1azr13vlrN879Fff0Gdznt9JvcawhMrBK8EbVHysm/hVTnxx4CJxgtch737BbkUwwVOVVPoQv78
	1tlTk7WewUBozxhyvWsO55grJMOCPfIkA2bO8zrf+s0oTPyf9oVHAHDJYkjZSVxtdMr1b2l9UU/+a
	0jMAnkErB2LGom8k6vf8DFVrgMdEadZCsNQkAZdWrmRhfEMoeWG32Mxq+7O+un9nicAe4V5bzkp5e
	ABpHKAlD4KbHd2ByLx0+riwM1sAbj519EoMKGFB+lKN1iI0Td7JEIHJR258kp14Zjkgm7JPz9e4Kv
	H8HfC0DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cq-00000007Lci-3WeY;
	Mon, 14 Dec 2026 11:27:00 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cn-00000007Lal-3oLd
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 11:26:59 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1267204b3a.2
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 03:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247617; x=1797852417; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
        b=tZk1cF1XBRlfwdbR5dH6wRGjv3JmjYQCDowUHXAjD17E/PKzCn12YIiHZi6Pl29NL2
         LPZIVm8uv2+6+9z/s1FpDjK/1sKeHfIUDMOapljWjYm4YALl6pzDLB2yPBzFQZQmf7HU
         mGn7N2XRhxo+JbaR95lWX21fdWCuCQzV6/U4jydDCxUEiZbwW+5wq709SV/VyT8Ngu2L
         8tz5PzTrS8STzpg5cX1s+aXQ2ZF7a5UaLTU5I6Ga5v7LAz8SnbUYIO5DbjpweOLqH+oH
         fs6tOdoAD31eJt3NNeAEZLbCjD15ByzqSFyZRVV/kEUEiQOv2D8agwlqYUP3vcjbKesF
         yrQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247617; x=1797852417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
        b=Y1lK0jpMZ3FHqL9LerfYeHxC5I1dUIPvY36N6pX8WuCJvBcPShRR+FKnDUYLhTrVFB
         1MINZBls8GQwBICyLHiYx+DXjUWCnu4WW+sjEcyBhOqc0JhhF71/1cdIz5auSjasFXQz
         9BCcn1n2sf1RxXcNHZumRCxcIl/bYhx0+2p90sNXXpPW0W5PSm0q2onA2qlTZhfjkJYi
         OOtz7FAoNJsbQ0bCwoluWMcMCPT3cZnGwGuxv15QOepXU3r/RO675tnw0X6m96oRiF8W
         rWG/JeP3Pbw1SbZY1BCYzWyDTQKEYSwHWzbRfgnf/7PAATwinWQOb9nnN8CLAQ+Q7TC9
         T4rA==
X-Forwarded-Encrypted: i=1; AL+hErEtA1eT22MCeg1za2QTHdS2A/GXBGVbzs55Jq/om7FedlpHtw/PDq4xnz2Qsq3k8nQDDBA/Su9FVk+vlVT6ZQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Tx79zWnzve/AxbyHM8P7bHWWR1VSAP9ZFFoYxU5A8/e653h/L
	GghwpLm03xEqYvaZ7dadjSm55WGsYuul8DQNVdGAtSIlN1Xf8kjGmKv7
X-Gm-Gg: AZFdTZeHixk+zKO5CfN9E3HDPThdfK9//5S2OMzrScTC110SrQjoMPdZf9xnol/r6eq
	tGEOBIrgVwqUIorAuH05+csqWKFFYNRxS+T2EKlNC9WI4A8+hLsOLClG8RRVhY1lNhxd2P8ifQU
	copN8nyLj81K3QCCplqbAh2Lq9UkhV6t5FbXlClyRxR9Sw+u3SABNVHgzkMruVspxy9x7H7PEHw
	toQe4QsQcwuSl1H9rBIK2Rbt5n3XIo6JiLkBbFDQCJ6NirTMwaZaFM5qEgPkmd2McDCDlJKdfb2
	PR2MjeiglylG7hn9qiN0YZO97xjTyRhtR9zmAKGBzBzv5dmdLv7LMnjpFZZykYZKFn49WUO+Aw1
	7n12S1WWcCU4RBe8BHYND/JlUHvhgjGuMjay0lgrNAKa3BZ7R23sUaMOjehLSZNmsSNhehFzPEc
	An0cRGwsFo/Lo2WdxubkPrOAMp6VCfuEw3mKfApocUSRmdmRp9BEviSQelNOdjSqefvUJ8gpmE0
	JVhyoZZGQeMWFIjOKJ3Su5cOyPQ4ytNJhlbOEzvzEND2lezVUsdQdUkGWgBrFMUyqAEy1ezDQlD
	olx6zj9ZlCyTicR2e8w9vubH7yJ0avxGNj+4RYasn/ep2CHWGsEp76EyjUW/6vVi2m13c2ZlSZv
	eiPVBcmMo0zcOuy+uf0p266SGeJqT60rDOSC9/X2hsyZGDifOsWQGmP2WlM3dlGy2e40=
X-Received: by 2002:a05:6a00:4507:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8e983f2ea97mr5017324b3a.35.1797247616765;
        Mon, 14 Dec 2026 03:26:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:26:56 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/3] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Mon, 14 Dec 2026 18:26:37 +0700
Message-ID: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032657_957387_0BE687E9 
X-CRM114-Status: UNSURE (   6.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Acquire a runtime PM reference in the IRQ handler while the device is 
   active.
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Best regards, 
Phuc


bui duc phuc (3):
  ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ
    handlers
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 118 ++++++++++++++----------------
 1 file changed, 55 insertions(+), 63 deletions(-)

-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
