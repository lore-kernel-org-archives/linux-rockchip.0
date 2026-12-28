Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EF8606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 05:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WmRpJVrQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6fyfvCz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RrDPGMN/aXdlZOlFGxUOdimNkV9KxPpjyv7ur+yWv10=; b=WmRpJVrQWxNF7apag3hfiWh3kY
	dxSmTsQ9WXODQSjON/8iNqodYM1eJvCDXetDcYUWokvZyuEzSpcmhMEjBEyyUjI+sH4BYwbg+9eS3
	NuDAQjcjW+t05PrgXBE5sXmm1WpV89IdG8MBczbYvYiRxwL6x85oD66Jn+ncHVDmrBF9+AbLxhL/J
	624xHnI7G5ChgbOnssGf0kOEKogL4hsetfoz/3gkARc6oc9vrio4+nqKOacn+UxdEGhACIGL/ejmt
	1TtsgtHLjT4lkW19WQTRAo04pDCypQvoslDOvIyG5+UAMIFwguLR1kKxB7rBu01irtdQRYwG2Ck3T
	97NTeY1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3bG-00000001e2q-0gaA;
	Mon, 28 Dec 2026 05:48:50 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3bC-00000001e1t-1lZd
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 05:48:48 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce41378f809so3849400a12.1
        for <linux-rockchip@lists.infradead.org>; Sun, 27 Dec 2026 21:48:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798436925; cv=none;
        d=google.com; s=arc-20260327;
        b=jb9WxHlnMVcmcnbBw1GHrDkkzS8dLVtIA9cGAhxHBVpDqfpLyoPjWl1KnQOEKeGRvy
         onSMCLjREv4GWfYGkB/3NLRBe006ZJeyFz21WvwJk/vEtb4+cNpWJzj8GnQKA0RBNxkg
         x/6ZwixOPuQbPq38hdgC1Wxqm0F4VyXnhDJbp155Wc4GvNK6MqABYypVNk35kM0ERVwf
         xe9XtwpeZF0E/98rnEIErXCxzv24EiFiKRD/CFgL2CzWPH7GlpxrYYg0jO3Mlyl89nXu
         IiT3qUjstTJdHQFiUA0BoQcCMADmxziaG0HKkWB+bUzS/ZMNIjSBxM0MCHPR9Mys0P0t
         gXPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        fh=byTdTqKweQ54VovEYWtkM2Glc41D/GQ2tcvXFu4OaHc=;
        b=VofbL4syImTn9sBv2IAN8XfaOVQgdiSKY9dqETnc7C4zV8pz6Wx7miaU7o7z3PTBDC
         lEUEoXoDcbwefPix+NTWeOesw78Pk5lxJ4Y5Cr8EwJBVFGRfnbemiNn93Smy0UJJrDaF
         hj23QF+UGgvcrp2S6aBLt6Wc/z6a0YszcG9VlFxvnNd+/Nc6+f+rk76znKadA/B4B2Wx
         guqGybZ2N2WfYFICU+OIRSdz1tIPq1mTA8FhiQBawfsTOdcjgLuipYLaEZChtnYAhh6A
         85LlVYxTBJ9EdV+d+K1jMj02tkfXB3k6juW5viXQ7TlERf3e978AjJJl9PpvKdhj3b9m
         Ix7g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798436925; x=1799041725; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        b=L6fyfvCzzW9sfw1DGku3pjbF9HLmtjwM02Q33OBHL1b3lnD9kTF+img1TgBFMSgdpF
         4CGev2ykmp/kyBXCMlahGgJtKH0lB61J1D6nlf3sepQvqba9bAdVEJi/ZlQWLJAI+gZw
         Vo2Wk53vUauePxobSTJ8zjJp29gSlMmO4sneB8H3LpjQtK1eIe+q4yb+HlNs8BrU+qUu
         eo+3s5wg6QyuvdT/xz/71hPRyml7FZo606noz7SJpZjeAynC8M95RsYXXhS7HyPnfxTr
         lOZqTMhvvTuiMv9I/ekm2fv7VapepgwY49JPXShTxK3agistZw7hCgDemIapA9fcLKBF
         o1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436925; x=1799041725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnaYJ2/WVzd8uE9V7pkaiB4PZrgFM++x5SGkOiWx0+8=;
        b=Ma+tAYtJvzBDorhEjJYijvSAlAhZgsufJfEJLngiIIYCB8HK73FexX3IsRXiAykevP
         XFJMfIMDyBNn2XcwjcwRvcIHEz8wJVxnrS2xVJ6vtLNxXE2CMfWbWn51YGP9k/CMl4ic
         15+pen1/S+Qs4xnWCMDcEI7VxlJ0MHb4RNqolRR19tS82oxKFLgz+UifhyCTpC4Zb47/
         4/hD6q4/UImsgq+5tZa9V8CgZnPuYU113gnws4clebnZ4Awud45Z4DWvXD5WkkOoQivZ
         dDhmNua/rVIqvvJiLUKc8dzPnxvuSi3k39I1FNGSvInMlphoQepg1da/vIJtvtCcaMlL
         ERTA==
X-Forwarded-Encrypted: i=1; AL+hErEbJWMY77b3Om4kTcvWB0/MfPVHh51Cqg1+rlJcu1MPIZxA+nQ3QtAfwmUHpMP37iPfL7CENfDw8fPNqA8sVA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHaEm5yYYcuhH8dLyF8safSeNo3PrsecF/GpPAtQqS3eAD9+JsR
	oOcEXc8iVeQ47VQD3DfD18AV5qYqdWJLDMtbUa8d4/6DMZUU3WeGuV9d6ORjU6ZWPVPlnDeVJT7
	vIBYKJQijDfVI34TIZE/a0O4AAECWLmM=
X-Gm-Gg: AZFdTZcxXWTTwPIXVgqtVYfnh4QVKfv/fgtEG9+dsPCPR9DzAUZlTqZOlJPgxhxd5nj
	Nv8kXZc1XV8BELcbSCFGjT2pR1ekKaWMcXZeGSLEiZDorhEdgdvfazeM9qJhZJiH/S5v9MSCFqZ
	pcQG4BK7QmTOs7XDwnpO1fPgbd5+SYkYUUVV3OrPlWn5u8U0HfBJedbrXpNpANlgGUD3ybg/PX8
	RqPIzxipJHT7sWJeiFJlasrlo1cXqsCNuWQ29hSrwahnQ8xUmVoMV7yztESm1xBN/OlcnnD1GE1
	8XjNxlAjKUIm8yh8AjZHvieeRhK2T3+jo9ppVROFEDVv8YC78AI8C95y7y+RgnrvRBaJV9+hOwu
	kYLdKT+n1k/mfPkWMttOl7P4bQs1th/ebhd9Kedf0ENksl1bpVBkSWdnPHLBF6FvK1/lXF7u9k5
	/PkcvCdCbM6gRIQYJI1dGTxFCqOoImIelboQ79YNxe4+s03K2JDXDng5ipR/20BnSJ/c71mA==
X-Received: by 2002:a05:6a21:8b07:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-430e02b1723mr17648466637.57.1798436924817; Sun, 27 Dec 2026
 21:48:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223125105.4862-1-phucduc.bui@gmail.com> <20261223125105.4862-4-phucduc.bui@gmail.com>
 <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
In-Reply-To: <ugA7Qp3ZSuC6Bf6l732XkA@sntech.de>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 28 Dec 2026 12:48:32 +0700
X-Gm-Features: Aa3M54o6-fHuoNrsVXbCukiuFeNl3R2damnSxpaYbVwUXflbbu3Zh4zCBLrjR-Q
Message-ID: <CAABR9nF902E8e=8JhiAHPNKW94P5TG0ZH2_NnXEULpPFUXj0qw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM
 control hclk
To: Heiko Stuebner <heiko@sntech.de>
Cc: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Sugar Zhang <sugar.zhang@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, cassiogabrielcontato@gmail.com, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_214846_463431_A2DA04F2 
X-CRM114-Status: GOOD (  12.75  )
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

Thank you for your review.

>
> I assume this was tested to hardware, just to make sure there is no
> behaviour change?
>

As noted in the cover letter, this is only compile-tested so far. I only have
an rk3576 board, so I haven't been able to test it on hardware yet.
If anyone with a board supported by this driver (e.g. px30, rk3036, rk3288
, rk3399, rk3588, rv1126) could test this, that would be great.

> > +     ret = clk_prepare_enable(i2s->hclk);
> > +     if (ret) {
> > +             dev_err(i2s->dev, "hclk enable failed %d\n", ret);
> > +             return ret;
> > +     }
>
> please add a blank line between the clk_prepare_enable calls

Thanks, I'll add the blank line between the clk_prepare_enable() calls.

Best regards,
Phuc

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
