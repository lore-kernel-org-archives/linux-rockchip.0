Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AEA606A332
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tl9jRRnj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+L3fSBI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PnyPYB6Kc5j/kHsbtnu1E/6CfjPv/km+OaEsjv8Apo8=; b=tl9jRRnj0iX7DFzODYXA7xBIrq
	t7pgzUSEXQ5+TAv6dghNo4Z2tV/+bxjGT0HCUTGtuxt3nt1RjYf85FeKqWclxLpWWemRI+V9zBb0K
	MMk6KuKGO8owRpf2L5e3igIcWnGq+lrjp5A0dWnK4uTA5zblSUemcizSNusHrH28hlc4Zg+zxQu3/
	mdb5Z6qGCsem0I5cAYAWU+duwUp6myeBMZI/0DEmSdIZxoibi8zGIDnHpbd+4cBWP/QdYFCY+oh9i
	Uz5JJhr++I+JnB2BW9TVUopmlyMO/TWx1FNNydNtz8Q4IJ1kGeq/63ATEzJtuFQCd5vol1xLKJvCJ
	JTxmlkZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7p-0000000CvL1-38ko;
	Wed, 16 Dec 2026 08:12:37 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7Q-0000000CuaT-35z3
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:12:14 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so981679f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408731; x=1798013531; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=j+L3fSBIROkhwWhwSjP0OzDqivl27UgPDrGOTQu9I0NYxVtaXhnaw5k8UWfrw1tHTd
         f4wkzCLI1dnKjB3mLv1x70WsxwCLOK/yRISv7yW3Xzj04AQ7CZBiZABzxWyWEBp+cq++
         nAymjprJjq9jXCJwQyGIxD6ihOpzAD09IJZ6fLO/o45XnowX9q0/aziP/m1uGYGdpbfj
         Lpw1Mdu63aK6YiYX8hPa6Uc1BOpEcPk+gCqVjRQM89WFWzeoH247IWosHAeJGJ620B6v
         bh8OV2EDq1KrQN+excS6ezCPgLYq3EIjpWcY40GTrvnYaUzYkEFhuEcu3mT5DrNvwPy2
         cp6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408731; x=1798013531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVVLRREHrtbwsUjzbxmcE8oQA/JuY3lqXwZKWSWz1qw=;
        b=s8Rrp2nCE4/GCD5QEX0yTvm9ABMh4hIU+X00NGBC2VXb/4ogK157OapvOWwBF0XShv
         LDnzPb2/DWz7+AnyWjU2Bfeu6pfI4LF0I6paPwwG6KByNlNV+IS5IgGXbQhiE91FOP9h
         p6uS9zG2Qc/OOol7yaUEBFqDt8zDKz+FjA9jrKzCq1/1oL8oN9x5DlmEqjIghZKEalzw
         Fn9es7w9R6T7clG7XeJUp89Tl4hJpnlO24lvWeZO/RNdHN4M0xmqsV140doKmFjtBPjt
         BmDOC+uuvkNQOHyCfYS9GeAVlNwVtpAHH2Zf5V25JyG0r56sVOLrgJc4YLU8kKRJ63Ue
         vF2w==
X-Forwarded-Encrypted: i=1; AL+hErGOg5jhs5hi3In+2FUEnSiS+5nEBou1GthlWrRokIRwee52JGpPlBI/8z0/CNAzgbJexxkJLamYKzppjjOhAw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHbeRMWCP+CZHh5Spo5LyqOFeKD57HZU3SDyEv2BsxSaRtM44Zu
	ztMMgEU7udHk8X/94X/D0yssQBZDkfqjzcA4GcdFOqIavDvgluDVgF2b
X-Gm-Gg: AZFdTZe3JUFrhCNB8HgmHz15/O7UlTfcNMHYaxR2XpifxCt+oMMb8G/cRwG1229DpqB
	6F1L6y0TrqrELq31AOIJO2V0voOMjAvNAiKSCBcjsJShb+X6ullYuyeKV7ZLRMbgrrQgWNMPXjf
	TEbaRqn809y+9/ZGP98Efa9/OGR5lLk5PROsk+K55xRVOR8FGXBUkm1emY27muG1mTRF2j0gok8
	pZWm8XQeG19uXMa4i30kB9/JmhtNtjkuJCdbx2bLQaYvWWwqaHC7oAdHnY6PWe80VDwBJ+RdjQE
	Hffmf9d5RucFGunq9hb+tTUeyov9Mgl1DKgm3DgDiOJNhnbpJFXi5koz17+sGacSyuvUOssOiLQ
	Fld9YLvC0OlndHP9MKIglnwBQ95an3qik/JnjrDoH5yGG584SmOjL8sZcIi8Vn2rHeupv7iclj/
	On2hsoz9Q79S630c61eSMvnSRuK7m2fjvr7RE1ePGQ35/y8yzn2pbnHbj+THA1w9JwLRlRAv8bU
	rrhJKL0CFB3GqTdmsX+oQ+bE6OsgBqfSUwwRmrO6szBpYM1Ya5fqbOWFCk73wssK/jk7UbKzhlM
	ps15lVVorig73vBfLMeN4J0C9i3HCI64zgIsnyeCCBaAr5mbQ4piylLvGiB7e+Qq2FQmltTJD8d
	/UC9nN+CoEEtReLARB6At
X-Received: by 2002:a05:6000:2310:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ea5cad0f2cmr3711210f8f.43.1797408730963;
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm3783207f8f.54.2026.12.16.00.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:10 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Midgy BALON <midgy971@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	xxm@rock-chips.com,
	gahing@gahingwoo.com
Subject: Re: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Wed, 16 Dec 2026 09:12:10 +0100
Message-Id: <20261216081210.2333416-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001213_024265_F2D940F4 
X-CRM114-Status: UNSURE (   9.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

Hi Chaoyi,

Thanks for the review -- v6 (sent separately, [PATCH 00/13] ... (RFC v6))
addresses all of it:

- Cover: subject lines are rejoined (they were split by format-patch line
  wrapping), and the series is now ordered by subsystem (dt-bindings, dts,
  accel driver, iommu) so each maintainer can pick theirs; happy to split
  into separate series if you prefer.

- 03/15 (RK3568 SoC support): you're right that the noc_init callback was
  only adjusting the frequency.  v6 drops the probe-time rate change
  entirely -- the compute clock is left to the DT assigned-clocks
  (200 MHz) and later devfreq; the NPU runs jobs correctly at that rate
  with the power domain doing power-up and NoC de-idle.

- 04/15 (reset before detach): comment shortened, and your Reviewed-by is
  added as offered.

- 05/15 (keep domain attached across jobs): attached_domain is now
  cleared to NULL in the error path (right after iommu_detach_group), and
  the long comments are trimmed.  v6 also caches a refcounted
  struct rocket_vm * instead of the raw iommu_domain *, so closing the
  DRM fd can no longer free the domain while it is attached (that was the
  postclose WARN_ON in rk_iommu_domain_free).

- 14/15 (iommu): per Simon's hint, the DTE being 32-bit only constrains the
  page-table location, not the PA in the PTEs.  v6 therefore keeps the
  40-bit DMA mask and only adds GFP_DMA32 to the table allocations for
  "rockchip,rk3568-iommu" nodes.  (The NPU's AXI master is separately
  32-bit, so GEM buffers are still kept below 4 GiB by the rocket driver
  patch.)

Tested on ROCK 3B (RK3568, 8 GiB) with v6: conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 99.2% exact, ~129 ms NPU vs ~156 ms CPU,
no faults, no WARN on fd close.

Best,
Midgy

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
