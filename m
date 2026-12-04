Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ECA606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 20:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b90gCWB0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1jPoDPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XXokxXsO0DjqBXIgFvj5OeSNx8EzXIJ+3XlPxAc1ORE=; b=b90gCWB0zNw5F4ttAsrYuvXz9b
	X0xDOnV+nB88ZCScacdteljF4XxTNRgZaqa+E6oU3h3PVwe16GSRLeG+9KQNGtS8Xf1qxDzu80yaR
	2MGbKEWEiCKHXUH59KQ+DHVkMJhjIBeLitYyyThZdZwbo6XIrJsHZ55EC9mgk2Zo8kd9l6wJnjSJb
	ewc15E/RB93HhQ2GTK2R53nKmirx61/sWzwfV2yIUUWDMBDQGcRbxHvz/VF5Xssse1Zz4cJTd4TcV
	95XZoA9GDB6Zy/Zd7rkhuUJokKys7GxUVVeBTQxa7siwp9yO6x1Ku5mNr76vVSDpYl7lR4PYPC0dw
	JA3RQI2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZtQ-00000001RJb-38zw;
	Fri, 04 Dec 2026 20:28:32 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZtN-00000001RGe-0ebS
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 20:28:30 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-387486ad5abso2063961eec.0
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 12:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416100; x=1797020900; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
        b=E1jPoDPilI+gYgE1932W4irFGD9Yfjvyjjl/YSGsMVGTueKkoa+E5xjPuv9RMsvlMa
         NFyYOhEwuAfsH8wk5+h0AAK1IMdtwV/xLTrjHNHWbSi4FGCYg2ncCtJirxKP8PKqM7kl
         UgAKWO13CP3ybEKLaRUrYuzkdjx0P5uGXtylOFVhI0yFC3+JO3CLzWXwYJtMQYd/rKd8
         8Aqbh8ml0gEc/RSQ5w3/7FUa/P9LFgl1neXxzq9OxH7LbcIlSr/FMC8DdcTN5mK3cdcG
         RVMQR8rrvlsuJNcLsUCyFh8QMD+qPUf8F/UO6qcDMfzejCJezaV/caeYHguKHeaqH/uI
         lyxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416100; x=1797020900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYGS4i2zjI/KCejQDXtBI/UuyjUEtxPinfJnXpKTeO8=;
        b=1pKqwR/aJNsexQXdxxCtid4pgwFFrxKnsKOZ+NoiZaTgbYSBPh4eG77PVq57KKJIwB
         SoMrK2ytgqziKYEda2xoyh4hFsMBZe8qpX7U119rJ7/hzWbp/fKILucP8lnd6yy2v/L+
         AmRpo6xRDaN5FWj1G5cYOnC0j4v2nrrvcmmuT3wguKczvnBzhQZHjErzKahEFyb9kMOp
         STaexwYo1FNahNepB4OzOT4txY9Z9txHgWG9fHrs4ZftBPRBJePVUNmdZFJ0SbP0rSCo
         AhocD2XWEtV9IA1p1y31boXhg6h8daEblt1ztP34HngULVgJlympBTk/WVRT1jSesX4O
         jq+A==
X-Forwarded-Encrypted: i=1; AL+hErHbYhiMJ7dJ3d6D7gnMN6/ngiQzMKB7HAITjcpfVXgiF57pOZZr3AjxoknJmwTfOUXrYknz1Xgr3EQ+s0VT9A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFx94vR1EXkX1I1PMRJ2gmqhNiTR0KWrCPnN04+fvxQLm7a6D7A
	HNXPwOceC1TAX2UYo86pE+J98lRaA0zR0Oz6FdtQh4CVvuajvpZ2cdHv
X-Gm-Gg: AZFdTZfI60jNY9FhELUzRMvWr4lp2Kt4FoQUdH/WsINFOm5OKXWm2BkBHD+r5M3ACBM
	t3JppaoleHnvAZKDIcAFc4igLkoIAxD2GBtzcNiIZprXOxQdhwPaEMrOqJ4DeP1C2NVDAVFPq/3
	mmx7vNOMKlKKSRNe0B+Ww6aKMpEddZRurt8XmZO1LDtWzT+Hse2SryeMbKJx/dsEhJpelPMQffw
	FH2ew9e2xokvWQuuncFdiy1NphfFXajR+ssb/azth7gbCy7T4vs3TUAZ3lPtUl5bhWHsTvryz+y
	MkWSYEJo2ttPMz1Dq28O34eoaFEXDXIa6ny5xx0clbi392+T0sZj6Ch0l4oXQOLLAu8vIJvRTBs
	XBdTiSC7vj4FzsYiTpH3a4KW1t1pEUCLMW0rekI82Kj2GmyuaXjgIlbelF2GfCEMGipXaYvMnCz
	Ldz3Usi9GRqAJTlPD0jV4CgLOdM3yYZ2TgKlVTn4HVTgs4c7QMYUpj3iNITBxbxvXLPR4jMNQWh
	HDwAJhBMDGG9HL0QRmm56BB0vqLgJRP65jXbza1mvagnJj3dyfkQhkZUw0PS6WaFvpuz3tC8v0q
	4GPNJ4UZZjQv8dIt3W+KCpioQCCrf13KbgqBlYcu2qs/OZjzDfKClG0h05y+NUfVhPNl0Exe90y
	TkFDHOybhC3CpePE6TnHojFlbePPd++izD8A2bnUtK0RG7OOemmBokNTFZaC9Tp3HcnzrZkNdxJ
	8+BmKbRAcfHub78t9uZCWD3fHv/VjU2AqSq9/h7P7t1A==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr3927116eec.2.1796416100048;
        Fri, 04 Dec 2026 12:28:20 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm11312791eec.19.2026.12.04.12.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:28:19 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: akshatrawat095@gmail.com
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Sat,  5 Dec 2026 01:58:07 +0530
Message-ID: <20261204202812.1049983-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204111238.425-1-akshatrawat095@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_122829_361888_0F3B17AA 
X-CRM114-Status: GOOD (  12.50  )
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

On Fri, Dec 04, 2026 at 11:12:37AM +0000, Akshat Rawat wrote:
> In rockchip_saradc_resume(), info->vref is enabled before preparing and
> enabling info->pclk and info->clk. If enabling either clock fails, the
> error paths return without disabling info->vref, leaving its enable
> count unbalanced.

I'm not sure the count is unbalanced today. probe() doesn't release
vref or the clocks in a remove() callback; it hands them to devm:
vref to devm_add_action_or_reset(rockchip_saradc_regulator_disable)
and the clocks to devm_clk_get_enabled(). So with the current code,
after a failed resume:

  probe:          vref enabled (1)
  suspend:        vref disabled (0)
  resume:         vref enabled (1), pclk fails, return
  unbind (devm):  regulator_disable() -> 0, balanced

With this patch the error path drops vref to 0, and the devm action
then disables it a second time on unbind, which the regulator core
warns about as an unbalanced disable. pclk already behaves like this
since 560c6b914c6e ("iio: adc: rockchip_saradc: fix missing
clk_disable_unprepare() on error in rockchip_saradc_resume"), which
predates the devm_clk_get_enabled() conversion. A following suspend
would likewise disable all three again.

So whether resume should unwind at all here seems to be a question of
what state the driver assumes after a failed resume. Jonathan, do you
have a preference? If unwinding is wanted, I think the commit message
should say that it trades the leftover enable for a double disable at
unbind (or the devm teardown would need to know resume failed).

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
