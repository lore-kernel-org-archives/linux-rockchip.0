Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35566606A696
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0g/KayHb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CujX10nE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cJPyeMW8jjxUyLxivBW3YNZmzS1UGjniZcQ3VfTcDEQ=; b=0g/KayHbd8O/db12AIkUWPYeQ0
	a6OYOEd86dZ7UJPtLGGcyq7jrshj6n2CCAxwktERe5Bd2D24XyfhTDyP9TrwZKuJlDJG8t8pn/47W
	23uSYyaAm+mk6EPEmcMrlHnocIUeBYYIZScBgNcksEX8evGFmJ64/3noGoU6hDXMRSusSUPfIVmA6
	7o47IY+476CojGz0f+M8mF45Y7CQAB/uQP8/Ie3ydjllxQZuNg16QkB06kb98tTHcgtrdyqqeN3ph
	y3RB/hrq2uxPR3JCPKLxtq80PkbSYrcUp+tog7VLnHIrQdiIRdNpeuf4x5krtcBNe+d6jjJRJrN4m
	7wtkipEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4DZ-00000007MEm-38x7;
	Mon, 14 Dec 2026 11:27:45 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4DU-00000007MBA-0kRQ
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:44 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1968528a91.3
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 03:27:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247659; cv=none;
        d=google.com; s=arc-20260327;
        b=eLMULzi+z4GK37cc+DmeUykLPQk2ZT1VyahAc22+6f6RuvmfN8NfQW7Gqf6aUBJ5d0
         ZlrmbxLFgs4BVv9zV6B8Kv8fcBmeoL9k5OLjTHKxtp1BSPf7UVqRye6rkKMYUruvzBBO
         qhB8z2WIXafdRA/byirA33ZsejPoeyLnUXoaj2irSlxuRspMnbopzZMNEoaKvuUqINgM
         hHhrKDDzOrOubFOJ107euoYttYECEgak7Ev/XvY1vbLHfAvAIEpAXKPfc0PcmA/IUQ1z
         fFaQjF7/RQca8EGBP/hJj0y+BdRlLfmUOJdrMSvaSX8bPacYLAmrdrBKGnxDcSHzjXxZ
         eXAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        fh=F2Vet0qpRgY21KSPDptaxsS68DWnfuIXpwNjMAaPdEE=;
        b=nVcSMyMyIdAf/3boPJyH2G5GdRJoPnV6u2JyXXyxV6UhDqNJfnhHNtkhSFeUQfKxZp
         u30bhmIirLmxBZHQF49wNsDzm2EVzGMBBy408c6Lx1McIpgFHP68Uk/hGXoZxVfPNot2
         FMqJilj/YkIG851bIvgWzOLMf5sbCq6TXGUN7Y2D/UbFSuykFW4BkcXFrfGzBKFbMfDa
         09N7sJVWbIWxS08BaRKpf9kreaijwVuPps/y27ZGYnOEGDQvGJnqBbB1ZkTYz5u1WXCm
         TbIHX9sw0/bWTAGsK7mDPqwtSuVNB5yyX8FyXcXVgqx1XXzzsfWOPWqQ0IM3rH4v0lXZ
         dI5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247659; x=1797852459; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        b=CujX10nEMT7TVTJRVX2uWMDhyaoXYteH0kctbhrMSs6s9wvWJxDEa0xA/88DO3zT+M
         5mnk8G4IgOcNPPSFEYtiLSigXA6Mq5nQpsPWsAnlDojD+7Zh9S/juNY91jibO1V0mFkq
         pi2NeYnHPCN+yH37qfP8zn0oA3Z82rzQObNGdkHA+LG3j6g2JGGZVj7oKt+djE9hW5tB
         kQsp+W/5WQQQKGr9J9+2pYVAL5YNXazLpkmyky9YUwcMRfK7WGVWGa1olglzhG62QTch
         rU7ixclC/tNA3uJfLRcaZfeeTO1Bf4IjYlFHecHmbcV8gVB6/jFnEkJb2H8O/IYEEI15
         fssQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247659; x=1797852459;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        b=Obs/NCEfdtjIONnNaaxBkHY2DkhjklqA6hNFjo3BHmb8S2m2ygBG8bka+hBan2w4LX
         HrfmFXm5eo47tekI3sZ+gVouuz4xNWhtmi9PeuiacyVl/puxZ2VCxd4EmSBMj/VUNwOI
         LvoAqSjOvSlMJh2fOLQ8GUhkCY9n5NBDPHBUFCq18poIb9qpHnJrBuNe/cHdFICp/R04
         JbA9llzXcJ73uI68yGNRvzYmh92CiRopth3Nmb9MrREIP9A6mJvcIEV490R7Rr4TXBRo
         YW+TdHs5u+9kiGaqWqa+X1ZgXTagwS6vUP4IdeIEBnKYtg07upv3cfHsRo/KhKy3GAoJ
         lEKw==
X-Forwarded-Encrypted: i=1; AL+hErGp0xhCRcTAtgNZ44Zzx2L7si0BfUUZea6lqdQP9XqPukvsRBE+EPhV5VV96UJnk70HCZb2QBDmDcLEeUWTFA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFlgOab8tb5yF9ZCAuJaa16yDhYQpeBCS9gTH9tLs+5cHJoCoyI
	H/7w33PIAv6SI101hw90vTRKAqdQIPsoYjCYtFCAHe0DM0vO+hn+klKGwDAPKR1lDbhGcbGYIPc
	VQO4VtmYrtyANVcsd2E2S1f5bQBjgHMI=
X-Gm-Gg: AZFdTZelxt/cW/isqt1+CK5rvTNf3rLucNuentO8yLzd6VKey9ImT0K+CTuvG5wFmim
	lFdP2ouolVZjQhknlop9rSp7KAtxNJPpB2TWsmfFgXvmXz73QeHlEiq3iQ4tC1Fh85WjeM9+6yF
	++2fPq0i0Cm/oMyiOUQIGl7V+zs7pZdssPBsDLCe78QUnFMEg0tiWFFOu1qoqf9dEVB4A03Oknn
	6F+ZQhgQxdANMc6zpSs8qOtX4uMFOwdsAFrkRyahdP4sUX1C6EOagk8FEyIVPNyEgZPjgOyAyYY
	2dgNgy3522pCwtoiYcgDLw9to4yyuRaWQoCz6iyzvoJZox6Dfxm2sOWa3hzlx2a4wqNGyQYFaYK
	qz/kOvYBDwFS7gLVNztG5BSuX1GwycPAiv9CjB1QvId95JMv+xvU7jZdStVucUkGcWRG9GQDt93
	xT4L3vQYGFL0VD3V18HaEd+IJo4s7Ug1Ci8IqWGQvgdfVgWseR
X-Received: by 2002:a17:90b:5784:b0:3b5:35eb:5e98 with SMTP id
 98e67ed59e1d1-3b8e9d2fbfemr5223532a91.6.1797247659017; Mon, 14 Dec 2026
 03:27:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
 <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com> <y6UYhxmQSrO71uD87sbBfg@collabora.com>
In-Reply-To: <y6UYhxmQSrO71uD87sbBfg@collabora.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 14 Dec 2026 18:27:27 +0700
X-Gm-Features: Aa3M54qmbbm4sw4IXM_mwQ6_bKLVXvNDycTsyC0-kGZFzXi7IxXjjf35p-pbV6g
Message-ID: <CAABR9nGho4qr1_NORgqBi=ugCLeNxNGFP9H39rqOv=Dd3Egy_A@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032742_669425_4B4B5375 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

> What's blocking the CONFIG_PM=n build? If it's something common to all
> of Rockchip, then I can at least stop worrying about CONFIG_PM=n even
> needing to be considered in drivers. :)

It looks like Rockchip explicitly enforces CONFIG_PM=y at the platform level,
as established by the following commits:
- 7db7a8f5638a ("arm64: rockchip: Force CONFIG_PM on Rockchip systems")
- d1558dfd9f22 ("ARM: rockchip: Force CONFIG_PM on Rockchip systems")

I tried dropping "select PM" from ARCH_ROCKCHIP to test with CONFIG_PM=n:

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..a9407e1e98a0 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -357,7 +357,6 @@ config ARCH_ROCKCHIP
  bool "Rockchip Platforms"
  select ARCH_HAS_RESET_CONTROLLER
  select PINCTRL
- select PM
  select ROCKCHIP_TIMER
  help

Config used:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-config

However, booting with CONFIG_PM=n initially triggered a kernel panic:
Boot panic log:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-kernel-panic-with-config-pm-n

To work around that boot panic and continue testing CONFIG_PM=n, I
disabled the &gpu node in the device tree:

--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -300,7 +300,7 @@ &eth1m0_rgmii_clk

 &gpu {
  mali-supply = <&vdd_gpu_s0>;
- status = "okay";
+ status = "disabled";
 };

With &gpu disabled, the board booted under CONFIG_PM=n and I was able to
reproduce the unbind/bind issue, matching what I pointed out back in
June :

https://lore.kernel.org/all/CAABR9nF8GebpxX0ry-MMLCfsyPJ6EUpkEtYdASAep2jX+d5gnw@mail.gmail.com/

Unbind/bind error log:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-ubind-bind-with-config-pm-n


>I've wondered before whether
> anyone actually uses CONFIG_PM=n on real hardware.
>

I think this hard dependency on CONFIG_PM=y is specific to Rockchip's
platform/power-domain design, whereas other platforms or SoC vendors
might still run or maintain CONFIG_PM=n configurations.

Best regards,
Phuc

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
