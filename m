Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EEC606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 06:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SG7rIeRV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOwTIWZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UFSQ6UpUiXmZ4cPzYqj93/UaMBVQ5tA2aKrAH/d++Uw=; b=SG7rIeRVg9M2kIHpt2suuYPHlU
	xrTysjpWNQ+MGoLfTLXldzyDCkMeEFPCFn9qT/P+jAUmQD6iSZMQQi1J8rz7BLwZkfE9yrCmw44Ws
	kZYOT6uqyIoMSphYLW467hOHikwuam3A4fIFWWklKeyd2xppFZCiLbYSpMbZDmYS2MWbV47p3FP/a
	bZRUcSvU5kddOLvXx2DZraOixxlgS8MSp5xk1WkUk0bQRcgVk/B5qZTT8e13u23uyhQJPLmoNvYDZ
	cbI7WbsPWid4eZ0MEDZyzJdBsMwG7rQz5NOLxp9oVc7PDX625HMS4UAUd7htMxpszX/CzXV/zFwPB
	xbWXPrgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQXm-00000003Ssy-1w3J;
	Tue, 29 Dec 2026 06:18:46 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQXi-00000003Ss3-20IQ
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 06:18:44 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38ab8092b33so9201150eec.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 22:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525121; x=1799129921; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=XOwTIWZhuR3ic53vFBVrx2N9rMXUKAAJho4jTzefjvyLi8BBV/emyGyh9CAtt3TpYu
         yynp52DGw6qZvU77jIZM97k3HdbNUIEH5QlMnnoafTxb1GQx9XjuohZrJpoHBrzRa7nv
         e8yWyIjtdUNL3GMuwUw7+p0gYyYaihZt9MDXd2zlG1HLWyPWES/xyCF2DJKUa08UUG6S
         1AnJFuvRoMz53x0nxYjURdrflw/dQIm/xVI5BH2QYPdsucvdwq64MoRebWL9iaF8Ij07
         TDjbWeqzW32J8tF0zDR8JCf9q6WB2VestNQ3DVE2QziZJjmbKjk9yVWglOj3JdtucQF9
         mErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525121; x=1799129921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=cdPBbb402LIcfFYk5HBzltk9PltGD6L7tD0SnnRmLGGkO9EdsdPgvk/ZBIkikmCXvy
         kXtBdRi6J8b2V3/lRk5Na/pMZz9j2RYH5B3GPj9slt+rVOt2jalnzh2v0+1XKNPeEuJF
         eAdEaPgXUzxC9lms5cj3S0YPe3dOiE48yf6QteVQgsTMcQkR4PbuuhE0FOYF4b13A4gR
         WDA5BdZNg5hv8I0225LR3muCwN79/HtZNUc0nI/Nb8un/Yc50JUW965JEWkndkxwaWXP
         Ac0I7w0JYkE349OlAoN54saF1j7gJ8hZBipM3X12wf+OOAFnkm9yqqEAhrhY6tWJp+/R
         nWNA==
X-Forwarded-Encrypted: i=1; AL+hErEUTWrjZVteu+X46QdHKkCUF6Pw2xO9eo4ITS+a4m8de4kMsEdCvm4NXwj8tLAewcWcDchUGDvXBGqLO1LpCw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF3C1Peacjc7Gub/iAbqOa9rg6f9foxYkK0tSzn7o6cxgdQ4hpk
	n1d+8QdY8BGT8ZeIcsUUO1F5JFWCnyPXZoinqIsUR6v1TT8D7SJCMlu4
X-Gm-Gg: AZFdTZfcNIobF3yOL3n4o4RPbX2IAa8WVMw78wCS1Jh8Dj0ZCCXmrTILPiFF0jHAH8z
	C/GKcTW+nC2dI4iGXC/8K0+QQskIQH5nzSnIA+eJ+n1kc0Jc5vc44etQNZ6GF1Geony9o2/lJ/8
	B0LWO7hvG89CenrM64R61etfxcGLC4ENKMiJf35oHoStibWgPYsJ51iO5Xx2Nc/LG9uGsKgmDPZ
	M2B6jmc5DEVpGE5skkrDz8+9+J9ePGScpQlDS4n37jCTf8grO3mbtPCrizBafrQ9R3fG1E2QGNq
	CAklidP+GKp5GKEuTdE5sM5sgxIXAu3b/+vVos37jzwJTA+iKm7I9z/86XySDLV6JnmuPkmIml8
	bxiFVYO4aiksinWKRZHCBN5SBBBSuBWICl5MTZLdsN7FQjcIXRFjY/0L0fQydOtw1DENlULUYoP
	EiUatdKJ0DjwqbCC4ekV+UIYikg5J3kaU05EAsCtuJCBhf/Dj9oTvCdT0CgxUyBXTQi57THyA3Z
	boVsb0Bf82sHfN1H33GOTGu+rJQBCcNt/c9S9/1bl9FE/rRSnRNYSWfEj6p8lghaIwH1eqnA7pf
	3ZRPivyvas5Oa73rYDdnur7zeYr39W6G6N7G83mqY7HpJKiaWasChRKhjqlzI6MfWGM=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr23062696eec.23.1798525121017;
        Mon, 28 Dec 2026 22:18:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm59535806eec.12.2026.12.28.22.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:18:40 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kever Yang <kever.yang@rock-chips.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage selector on rk3399-firefly
Date: Tue, 29 Dec 2026 14:18:25 +0800
Message-ID: <20261229061827.354-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
References: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_221842_521707_AA9B2A9B 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kevin,

Could you clarify how you checked GPIO1_C2 and whether it was already
low before Linux probed regulator@40?

I ask because Heiko dropped the same selector change in 2018 after a
KernelCI Firefly stopped booting [1]. He later reported a pull-up
on CPU_B_SLEEP_H and proposed explicitly selecting the pull-down [2].

I checked the live DT on my working Firefly with Armbian 6.18.45.
The SYR827 at 0x40 has selector 1, and its default pinctrl state
selects GPIO1_C2 as GPIO with bias-pull-down. The fan53555 driver is
bound. With your patch applied to ec4bfec84a86, the compiled DTB has
selector 1 but no pinctrl-0 on that regulator. The vsel1_pin group is
defined but unused there. The U-Boot v2026.10 DTB I built with
firefly-rk3399_defconfig has no pinctrl-0 on it either.

I haven't measured the pin or booted the selector-only change on my
board. Could the fix depend on the state left by earlier firmware?
Heiko mentioned SPL and rkloader as a possible difference [3]. It
would be useful to know if the board revision or first-stage loader
matters before this goes to stable.

[1] https://lore.kernel.org/all/10782218.jfpm9omiT7@phil/
[2] https://lore.kernel.org/all/20181204124653.3872-1-heiko@sntech.de/
[3] https://lore.kernel.org/all/5740207.Zs2D9gmsc0@phil/

OpenAI Codex assisted with the archive search, DT checks and drafting.

Thanks,
Yaozhong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
