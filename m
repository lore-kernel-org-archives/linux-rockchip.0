Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067C6606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 02:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nowpHnzl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Gib2aKo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VC+aiJXSOEsNrsBIPH8U+KR9/gfEuW/DZEgHy7obGnA=; b=nowpHnzlaapzFxlFaVOsAKK8Qw
	gNQYVp/WjgRPtuJQuTZhXBc89l47fdqssWe5go+mqea4A7eJqj13dAhhHCtmpH3pXmHhljIxs16m3
	ZmoQvqzq9+uS0SIeJuZPKUM/FL1bPlEG2mGbGHztiNd/YytgRwy++snsGNJi98sltBZkPeUUTx0ks
	ke6Gu9AjqB4FOof9byWSePw5RDmQy39w+Va59SJNb+ezoEbHPrpzEfI0re2CHE02zYDUhrh/XgZmf
	W5Z7cLIq5tpIXiFiwt3/eQa+KNYL5Dcb7FfVJYoDjy90zKDNXi77O+x7zLhtZNH2uujeKFB8XtTd/
	GxulUwmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJLx-0000000GSVb-0E1r;
	Fri, 04 Dec 2026 02:48:53 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJLu-0000000GSV1-2kk0
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 02:48:52 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so166920a91.0
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 18:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352530; x=1796957330; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
        b=0Gib2aKo8n0pC3azOdA3PElL4zDbDVXlp0yOWtM6+dRLespCTwe8kGDXVGh+Np0M+j
         3CbcBT0P2bRX5W8sXXfs8Qy5/BVr/ZH+iZ6jwDyVFDSkYVCeoiCyU9YokaHPxqdChqU4
         iQKXNVl4+o+4CtRWWjpkDCI5lj92AG37OApXC3NQPMjRO4WLZ1oZIRIJXkHqEfXmBFoo
         BSloFCMClO+07fk6MYKGJ5lMCC1xWiuRcl2qUqIPKVN/6Y3AnlSxp5Kf5uaAD1oYf35m
         5YTQ1mbOuJEjtmCDerbY/vBs4kj/oOg/2aDDhbqyeHkVMwOT8RWCCPVwEoy60KDlUseg
         4rpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352530; x=1796957330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
        b=Nh5iI+ztCwAVt56TQMUh+5dFRV/LhZA9pRyJj/LvohSO5FghNLm4jC1LtZH6yNthaG
         qe2o5/ub7jEYkz3EE/lTcZ2QZB+y8nGjs2jLUrCl4HP54/fA9qjGi+OykjKTwAfL6E09
         XvoSYg8SGAClAUguKzrUbNeDDqPWAyuXkO9KHbCpUfDTNbqMTR0+bF76+26hsrduYu1M
         LciHhZ+M8440QsabosD6VMkCxgKP6Vw+ZpT0MRV8vpUSRvro0PRwnU/92eJyhqbYd8R5
         zA/VJCfaEL1QmPEcQTpseqwBL6u8fDFFmV/aWPJwJ1m9b1492gjdrELjZCslxapEyha7
         NZkA==
X-Forwarded-Encrypted: i=1; AL+hErE1ocMtso1Kgc87Zhyyqkxpcm7up9EuZiOicDbbViadCk9143mSiQbM4pYE8NV4seqBMw76FC+pc71uHtnt2w==@lists.infradead.org
X-Gm-Message-State: APuU4Z+INRlq0Roq9kyWs0cEeBBDSAvveZoF+km8WSQDGmUQPpQCjjgu
	h2Vokv0T9Y0v0kYm6FdYLP8F5dPAMhSyc/ZRNSe3Xr06ALHLdB7IHSQ=
X-Gm-Gg: AZFdTZcS5Cxjl4KIfK7HjWSeQPDGJxD4JpXsfVDlrHV5039hsnhQAlBdj2BMfjRGejN
	9vUliyaXXp38Q7lX8eN7M8l8QDo/P3fGrwiHgTAC7EDQAPWXqYUmogdBuKwftVJC6JUMEVLU2Ks
	/D2DRe7NdlUGJYbKHpEO7HMvLzOg/xScFRsVhZO8WkAiQWn2lLmOC85Oxeqw3zhr1xVj1FByfXx
	9kvyuGcNMcubc92QZ4lLL14DYUnaCzjOc6zKx1dmbJRUhRf+MWBqZ1WdLx1zBCkOpWEYii44f5G
	QQJdRQkdHfX0SESgA9ELdSXwTkMRklKaalwDXwnjdK04SjXgdXluvDenHNiYTz4S7w7T+aEd2rR
	IdjrFrZHTTs4Fq/09FRtXzcVnWy6Az4SlnJlFyC4kb+QnAtZw1LoikOvgpUDWY26wOJ9p4kYWS8
	POVwVI03h3spk3ZN3ggASWGJNYNkO1OWVm2WEH2AOhZbxEArN3uOUIqKf1psBzwfIQsJR0plPAV
	uZVPDnbEAL8/FYdSmsJ/ZltItvIGk/uwePET5elafPx6RLettZF/4c75gVc2eWS0ct9eGgpxMHX
	3yFfJ9TbhM/Y5jcKpFXeP00h0WKNcTmwvxSVEdNRAQ==
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr465206a91.7.1796352529792;
        Thu, 03 Dec 2026 18:48:49 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:8dda:609b:7346:d02d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm533659b3a.13.2026.12.03.18.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:48:49 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: mfd@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Peter Geis <pgwipeout@gmail.com>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mfd: rk8xx-core: Leave a warm restart to the next handler
Date: Fri,  4 Dec 2026 09:48:39 +0700
Message-ID: <20261204024840.159492-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-248402@kernel.org>
References: <sashiko-outbox-248402@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_184851_217374_DC6B4B21 
X-CRM114-Status: GOOD (  11.76  )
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

On Thu, 03 Dec 2026 18:35:35 +0000, sashiko-bot@kernel.org wrote:
> Does skipping DEV_RST leave RK817_SLPPIN_FUNC_MSK armed with
> SLPPIN_DN_FUN across a normal warm reboot?

Yes, I think it does. kernel_restart() runs device_shutdown() before
the restart handlers, rk8xx_shutdown() sets SLPPIN_DN_FUN in
RK817_SYS_CFG(3) on RK809/RK817 whatever system_state is, and with
DEV_RST skipped nothing clears it: rk817_pre_init_reg[] does not touch
it, and only rk8xx_resume() writes SLPPIN_NULL_FUN.

My tests did not cover this. The warm restarts I ran were all
reboot=panic_warm after a panic, which goes through emergency_restart()
and does not call device_shutdown(). A plain reboot with reboot=warm,
which does run rk8xx_shutdown(), was not tested.

For v2 I would add a patch before this one, so that rk8xx_shutdown()
sets the power-down function only when system_state is
SYSTEM_POWER_OFF and a restart leaves the sleep pin function as it
was. Lee, Peter, would you rather have that, or the sleep pin function
cleared at probe in rk817_pre_init_reg[], or both? Before v2 I will
also run plain warm reboots on the board and read RK817_SYS_CFG(3)
after them.

> Should it include:
>
>   Fixes: 56f216d8efbc ("mfd: rk808: Add reboot support to rk808.c")

I left it out on purpose: the handler has restarted the PMIC in every
mode since that commit, so this is a change of behaviour rather than
a fix of a regression. I can add the tag if Lee prefers.

Thanks,
Nguyen Cong Thanh

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
