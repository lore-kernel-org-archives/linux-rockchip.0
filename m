Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6BF606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 08:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3slKenNB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLGHW4OD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8aOtpCktfLvoee8tKkQRk7V4Y2LKNSIzqkXA/9kChaE=; b=3slKenNBLsLify9noFS1d1lGI9
	qrQuzgVrtF2TCCiMxFT6Sw5+kLVATB50mOPCeyfRmz3u8ozyKZBW7vGpR3dzjGtmw+OhEWQTogerh
	htqADb29vvrC5XuEw7tRpE+sSZVGTI/tDvU2W2tUZKhIt9gaHGDsEsGKkfdmViLUXzB4G5bSFoqP2
	jr83K05EYZkDn1v2NnEvpJTrpn0ZW9EVkpBSl3RaBcl5Ysd8aqsZNyrAIGJ0+kNnzd+OC5YuWo36r
	0obfECBlALKN88uF2jQj5irAw2l+k5MU91Aqjq3FqELSiPcKxY96kaWId8rtLyD/zan2/jilO4yX6
	sGLnJpaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfYq-0000000Adac-3XMN;
	Wed, 02 Dec 2026 08:19:32 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfYm-0000000AdZZ-1o6u
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 08:19:30 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f05b465cd1so31185145ad.3
        for <linux-rockchip@lists.infradead.org>; Wed, 02 Dec 2026 00:19:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199567; cv=none;
        d=google.com; s=arc-20260327;
        b=Xp1prqPklt3J63ZzuyV7uJqdiol86IivP2KiWG0bpN47TsvpENwZn9v7gFKV3gTIIf
         bULPGkfzCBHkHtBR+gsrSLr7fnmScaNpQrEJMPAcbABMU+igBslmmydihATLkK0auJ0+
         2Z6awfUCW+4Wl2Pu0EKD4Mk4BU8AGvr7UQL73KISnjLgpFqtX4TXB0NDDdSp21Y4tzB4
         Q6EawJD/DXQ39wqXiBAXNNeWxpVV1oy42BPOPCOSho8Sezpqu7/B4BuoKvnvC/2tYezx
         CTxL44rmIzQKmQeOyc+O1d7FROsjAKRvVaG5fZNlsiafakeJVtLk/DwGONSOd17zuUxW
         2lRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        fh=UUmBfAhygbXTdY7o4A2Tve236sotb5L559ZuMh9Lagg=;
        b=T7Rpy+ojUOfppkk+H/iQxze6TO3uXZm3zcr0hxZfRO5IU89Q8u+Nmm0qDsMTGSfyxO
         tp/w9RAwQvB6kR/2Z4sreMsGy7Bx41+sBcDFTtNcjiWVHIxaFEHt9rBHgNBxcdfw15hu
         uH8AryN4QypZpLoy+6VSxkcDsiWSOQKqNwc5ZKJXW3F7zZwWYjZxD9fhc7cxupXJiSyH
         6DHd5g7XvIEe7yHsbpKKJZ2kBvGTlyQLTFIFBq39v8Fyr4LTwZ9i6e31dwuI4XziNt4a
         VSwRN682bhOQSZOWeFfNl+6khVLBTe7JNP0ovs1MoaJyLYXdUYarhvSZanas+ke62OPU
         IOXw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199567; x=1796804367; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        b=JLGHW4OD1T0vhJiu+8gdTorcMMdZmbKh0tJLliFRFn/IL9OXF3lKRBVtjpUSh9g4op
         x5viuG9IwNrFv6nhYhVdv+mpnX1Cxyj25DVzimhWGVX46PYwlJeJsQ1Qbs1yOT9px1DK
         SLPYovqQvTItYtvhOVt/ThxdX0pwWtwSVx7oz1vilszoFLOH0dF4XsUvF/v93LZTI0GC
         NWBLSa5MYrsxd/WkTNkwxkhmvMsKrY1Z3cweBfrt5uKfPQzfdP376ShvqUBcGxBdCGxf
         11sQEcHfrW3J/QMVaIoTllbusSEjtVRBJZ+xhQTQpsTU6bI0KrfBV1+BhM8CtLlIDBY/
         UBxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199567; x=1796804367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fuZq2AyrsDK3UvExB1RwCJOUxYXJUzoSfoBzBEDeSBM=;
        b=oC/eToTL8YWFSSPMgUK+dk4yTYzAdagdjVhtNRI4X3w/exOKDGhCU1oEXRzOaLbQry
         2nT+FCYhrWLZtr3Lfe3p3b4sas0Hice571UN8di04AunTIXJgjSPwP+XVYjRPB97eKO5
         6VjttKUtHxTHbdsRuqu1WqPjp2hZF7SSA93iyw0zq+vHPJo1w9j7reM5wGZYMMXeRhKw
         i1UnARRoGE/NZH68jSZHes8Jfy/B7RVPuaN6Sxi+AlRH8rM1ksOL/CJ34/A5QK8MfaN8
         7a5JUK8Ol+H9P/dM4vNtUH6WZExBXEr9pPpKTnfg2FWSQ5SlkYJKC9ai7c5zzSoNdmGj
         Xr3w==
X-Forwarded-Encrypted: i=1; AL+hErEfxHQUW8zn1CvfDajpHUEuLn4mJ6g8AIF/8KcissWrCD7SGH6r/G0m5Z8GJZGkSBy6u5RDRDE4fFoeE48/Ag==@lists.infradead.org
X-Gm-Message-State: APuU4Z9DHqH+E4FaQ6oN+N7xKTFjDe7WxLzmN0T0FT45YFJJu/j3hvL+
	nqm51UQHzB8l5GCdYoC91GoMgopFl0AP5dYn4D+X1HkH9eXLwwlCFaXjvx8GZMhUfi9YtTiKPIt
	1f3ktePj0ERKhCZE1Ylt3tY8bAn+VXsE=
X-Gm-Gg: AZFdTZcpAEArH9ofTLOFItx9QqJAkCQ6TGKjdYA0QWH5iVIkj+ZFZBKOsZCr1WgcvmC
	CV9h2iJkLVXfAxpL7oIGXysz8f4bJGyBT2070sIg5OnN3+/lBzzdUi0WWMJVBlf3yj/1XsPY0+b
	6czioKYqe8iJcYxugYuqyvMOzfMfCwI4eMEQr1LLB5wYRuygxf08rXS+0KkczU4x4cWQQIRs+Ev
	6q0WOrKwWbLN6AQGgFCErPnicJn0X4BeHOP5g/x+3FSRiGNfBz0UrZk/ZCmg2LauZbxQPSCu1uf
	Q8H0IgbE5h6NLIiYeh6x2OCL3B4XC5265NuZvrv5WYzUY1F3I6ILZswyx+W+H9+t5NmoU6yPaLh
	uPOSrpmQZ2iKjBbyHlAX7UdK5ZnAspIP+c6jil5PATIbRkYLakNYX2Wo0H/K1bvJ9Va7UskpCLn
	+eyVED0s0YFZ8GKGjPbjM3arlNIAYGxVv/cCGBE9DMOUW8vNfJ
X-Received: by 2002:a17:902:f70f:b0:2dd:ad73:5b68 with SMTP id
 d9443c01a7336-2f03f11823emr374354575ad.24.1796199567114; Wed, 02 Dec 2026
 00:19:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae> <wvxnbkdpSfydRP5z9FGUhg@collabora.com>
In-Reply-To: <wvxnbkdpSfydRP5z9FGUhg@collabora.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 2 Dec 2026 15:19:15 +0700
X-Gm-Features: Aa3M54oJYowR96tpiJq3QEwg4kFTVS6uepdpDQi3Svi8kDJel_pDOmReel91MMc
Message-ID: <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_001928_498236_F7EC849F 
X-CRM114-Status: GOOD (  28.04  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

>
> I'll leave reviewing this one in-depth up to bui duc phuc, who has been
> sent hardware (by me) that uses this driver and has done work wrt runtime
> PM handling in this driver already.

Thank you for personally sending me the board. I really appreciate
your generosity. Having real hardware to test this driver on means
a lot to an independent developer like me. It's still in transit, so I don't
have it yet and can't test Arina's patch on it.

> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >
> > Probe powers the device up by calling rockchip_sai_runtime_resume()
> > directly, but runtime PM is not told about it and the status stays
> > suspended. The pm_runtime_put() at the end of probe then does nothing,
> > so the mclk and hclk enables taken by that call are never dropped: both
> > clocks stay on while the device is idle, and mclk stays on after unbind.
> >
> > hclk is also got with devm_clk_get_enabled(), although probe drops its
> > own enable with clk_disable_unprepare() once the device is registered,
> > so devres disables it a second time at unbind. With CONFIG_PM the two
> > bugs cancel out for hclk; without it hclk is disabled once too often.
> >
> > Get hclk with devm_clk_get() and enable it by hand, as before the
> > conversion, and disable it on the probe error paths. Resume the device
> > first, mark it active and only then enable runtime PM. Use
> > pm_runtime_put_sync() on the error path, so the device is suspended
> > before devres disables runtime PM.
> >
> > The two fixes go together: either one alone leaves hclk unbalanced.

As for the review: The analysis is correct, and I checked that the clock
enables counts balance on all paths, with and without CONFIG_PM.

FWIW, it addresses the same two issues as the patches I first posted in
June, which haven't been reviewed yet:

Fix unbalanced clock reference count:
https://lore.kernel.org/all/20260722115250.62588-1-phucduc.bui@gmail.com/ (v2)

Runtime PM status fix:
https://lore.kernel.org/all/20260722115250.62588-2-phucduc.bui@gmail.com/

Arina's version does both in a single bisectable change with Fixes:
tags, so I'm fine with taking it instead of mine.

> >
> > Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
> > Fixes: 03b778d19948 ("ASOC: rockchip: Use helper function devm_clk_get_enabled()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Reviewed-by: bui duc phuc <phucduc.bui@gmail.com>

> Entirely possible that instead of this
> mess there's a much simpler solution here, like setting up and enabling
> RPM earlier so this manual accounting during probe doesn't need to be done
> at all.

Agreed. Enabling runtime PM right after getting the clocks and using
pm_runtime_resume_and_get()/pm_runtime_put_sync() around the register
accesses removes the manual accounting and the manual hclk handling.
For !CONFIG_PM, the device is powered up by hand and a devm action
powers it down, which also replaces .remove. It also moves the IRQ
request after the device setup, since the IRQ is IRQF_SHARED and the
ISR reads registers.

Roughly:
-----------------------------------------------------------------------
static void rockchip_sai_runtime_suspend_action(void *data)
{
        if (!pm_runtime_status_suspended(dev))
                rockchip_sai_runtime_suspend(dev);
}

rockchip_sai_probe()
{
        /* resets, regmap, irq = platform_get_irq_optional() */
        /* mclk, hclk = devm_clk_get(): no manual enable */

        devm_add_action(dev, rockchip_sai_runtime_suspend_action, dev);

        devm_pm_runtime_enable(dev);
        if(!pm_runtime_enabled(dev)) /* !CONFIG_PM */
                rockchip_sai_runtime_resume(dev);

        pm_runtime_resume_and_get(dev);

        /* on error above: pm_runtime_put_noidle() and return */
        regmap_read(SAI_VERSION);
        rockchip_sai_init_dai();
        rockchip_sai_parse_paths();
        if (irq > 0)
                devm_request_irq(..., IRQF_SHARED, ...);

        pm_runtime_put_sync(dev);

        devm_snd_dmaengine_pcm_register();
        return devm_snd_soc_register_component();
}

/* .remove is dropped: the devm action powers the device down if it is
 * still on, which is always the case with !CONFIG_PM */
-----------------------------------------------------------------------------

As this is untested and changes more behaviour than Arina's patch,
I'd suggest taking hers as the fix for stable. Once the board arrives,
I'll test her patch first and then send this as a proper patch on top.

Best regards,
Phuc

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
