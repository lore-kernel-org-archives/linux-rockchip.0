Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4C0606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2/BrasKu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=dIIs9OCh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fjM/DbuWQfDlc3Zj5mcvEjvztXLhafsWJ6T6C7xvzfA=; b=2/BrasKuSaIQyEY3WdDhIUdOcX
	aqg6qU57rCO5CJ3S29dpI9AUvnek3yfxlRyV8nbqyG4eJoE0ea1eV/M+SiCwp7ZsBciKjkq8gHKYK
	ti2bDjQDS6YkOcgioeRAgZEYI3qwRmTY1qUo5hvm6R15NvQDmB/lCGJjEWhS7q6vVFgleLi97HCps
	MrHeZQpQl9tHiyV88AHKIWlccv37ZQt32yorxuEwNxbva/CWv3vELPyrDbUoLNvkrfDPP5hR9Tzl7
	5LIyN8lDz82FFdUdT2grdHLp2ndUJJwC73Bp32ztfDfo1FVdgg+N+9Y6YyytHL5YYo2b4/v1b70Yq
	jGGZfkRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIsQ-0000000GP8s-3FYO;
	Fri, 04 Dec 2026 02:18:22 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIsB-0000000GP6k-3F3Z
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 02:18:09 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so545975a12.0
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 18:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796350686; x=1796955486; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rRo+bxhoPfN/3D69ZpgUhDT5DaatId3qIH16kABOoxc=;
        b=dIIs9OChqYgTVcSrpIopHUilMxQS6W187CuhVhmiuOrfjqF8pJcrEBc0RpKje9v3hY
         5HEJBUESXD2kIW7h/+WF8N1pd1Ae8hhfH7svwoQUImlt69EA1wN+uOgqVXq6HZBWGrk1
         hMi2e7s2FoZAj22VcQ72LFS2vtVbSe4mLBXXPgIIbHlcZj8ESbT+Bq2MoxC0bltY4OfA
         XuoEIwtPW9aj9oj35OaQQybbi0CDjz8H3hPke+BrK4aUpABdNCnE1F8PI/BzNbxe13Ym
         LHEm8f2aB7FrMggjXMewqxkH0IrKu9tf7ImoLmFNZcOH4UzRa0REfJ5SND9wbgX23DZy
         vSVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350686; x=1796955486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rRo+bxhoPfN/3D69ZpgUhDT5DaatId3qIH16kABOoxc=;
        b=e0BAupRP/kLtfW2Hkogic2hK3gFyIDfXtnbTmfPOzzi9PQ1WTUANo6tu3i7pZ4NNI1
         jvEv4exdM28oMICXxrI8HHWcF37Pdk+PdDALPix0zLp5f81nh//d8JUOsIB9ry93yH/a
         mR0VIbPEMosYS8XGXVsTRpmEgfkVQR5sI/TL3WcwvDqC8oUG7QnKVLWDMcKW2+HC9wzv
         LShgyfZSxAv9lgrwk1sQEvh0+gKa680MKanmzff/ieRiqCXqh2ZMBhMG8zCv9HM2dqb2
         HEMS7gCtkmCPG1ID8MH/i+FrWG01SSyvopN+FYDxru9EyPZEtIScq5TJJeW6RrIB6zt+
         dvSA==
X-Forwarded-Encrypted: i=1; AL+hErEdbiTVouQCBfLqTnVNeXLLkBgl0DmA44HdOnUUVOPv/4+gTegZMjgHg6K/ne0ANwOV6MAsl1pRCzoECX0Ktw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/BcP1ggRLonvyh4kULk7htCMS6CciUbSTVPONzo4HRqRPv2vVj
	Gg0fD9OOz2TXkxjHt+P9aCq4fh7m+M1bDLjFTZ5OJKih8C3H0hQ+u7dw0H3Shjuwxg==
X-Gm-Gg: AZFdTZci8kTn9eDFNAT03r3M0yW5uBX3qJ67aCF5lTimzZtQPFVON0dyvPb2NOFjVVH
	4pQ45aln81CboI0wRQy7Mhjzl7yC2/yFmzzxLLSAHsCtG8bMBLsjZdWFBcB30k3qJ+1uluxC7dT
	FXtSmBrEOzjquPJfr810mQabC5MFBy8KJp7TlLg02JOylOlMY4OMHGnUe4g1r/hPUoThM47pYpr
	qoD6By+dF+PU7BNTutD8ez+fEPj/WQa+ISymH9qu4fu0QBCKnPfjsQMHUSTM1BXT8WlTTOUIgCD
	jGHVl7RJj3ebBMyuG6lx6iV6uO5gE3LqRODayRTj4sqbO0G/78QZbfkFt+slHVzJE0YjsYul/8y
	M9uni+s0qsuR3HP3dOcIT2dQ6L8kbN7TzQSftxCMuQWcJ/idKbkIpx+DojeFVpPeggRCXcrARCr
	RRiEqNsUEwS6/hVw0nf4dTpWNxmhcFt/O5+LUGx3nnOFP+O+EyBmrBi8YqQBDojbTR+xK9D5bc0
	FZpO64vRA9HamsaTbgexcXvigha6nGSB3XoH9ayJycOx7U3Z8bmO153VLT2aJeXAwCZQTZEs2OC
	jcLRbGKi9YTuqj5kLZXH8govmF1iY/5gxmTzlfTFBNmLJaZO6A9zW4Lek/yNsb4O9P35G0wgTxH
	vVHNw6T+ge1K29J3R7cSA056drRawTSztBUpU4WpuYoPc7CEqx6NJDzaCIohwyfvRdupcbU5zFA
	CxPuw1mWdZBBE1dYog3QqB
X-Received: by 2002:a05:6402:eaa:b0:6b7:221c:beb with SMTP id 4fb4d7f45d1cf-6bcbee5892fmr425271a12.0.1796350685740;
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:e97d:7def:c516:347a? (2a02-a466-4d7a-0-e97d-7def-c516-347a.fixed6.kpn.net. [2a02:a466:4d7a:0:e97d:7def:c516:347a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa1eb9sm351968a12.12.2026.12.03.18.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:18:04 -0800 (PST)
Message-ID: <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
Date: Fri, 4 Dec 2026 03:18:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/5] net: Derive stable MAC addresses from a unique
 device ID
To: Alexey Charkov <alchark@flipper.net>,
 Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
Cc: Ryan Leung <untilscour@protonmail.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_181807_857429_DFF697AA 
X-CRM114-Status: GOOD (  17.61  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/2026 20:36, Alexey Charkov wrote:
> Rockchip SoCs are shipped with a unique CPU ID in their internal OTP
> memory, and Rockchip bootloaders use it to give boards which have no
> dedicated storage for a MAC address a stable one anyway: they hash the CPU
> ID and patch the resulting addresses into the device tree they hand over.
> 
> Kernels started without that fixup, e.g. straight from the SPL in Falcon
> mode or by any other loader which does not implement Rockchip's derivation,
> fall back to random MAC addresses which change on every boot.
> 
> Derive the addresses in of_get_mac_address() instead, as the last resort
> after any stored address, from a "unique-id" NVMEM cell referenced by
> the Ethernet controller, so that a Linux image can use the same stable
> addresses regardless of the boot flow.
> [...]
Hi Alexey,

I tested the whole series on v7.4-rc5 on a Seeed reComputer RK3576 Dev Kit
(both GMACs, ethernet0/1; DT for the board is submitted with an upcoming 
v2).

With U-Boot (mainline v2026.07) the fixed-up local-mac-address still wins,
as intended. Without u-boot proper, it gives both GMACs exactly the 
addresses U-Boot would assign, and both links come up. Thus:

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Seeed reComputer RK3576 Dev Kit

I also carried the approach over to RK3588 and RK356x, and it fits them
well:

- the RK3588 OTP cells move into a fixed layout without trouble, the same
  as your RK3576 patch; RK356x already had one
- the "rockchip,cpuid" compatible goes onto the RK3588 (id@7) and RK356x
  (id@a) CPU ID cells as is
- the GMAC "unique-id" references apply the same way. On a Mekotronics
  R58X-Pro (RK3588, gmac0 + gmac1) both GMACs got exactly U-Boot's
  addresses, and so did the single GMAC (gmac1) on a Mixtile Edge 2 (RK3568)
- it also works for PCIe NICs: on a Mixtile Blade 3 (RK3588, not submitted yet), 
  the two RTL8125B behind the PCIe switch get ethernet0/1 aliases and a
  "unique-id" reference each, and r8169 picks the derived addresses up
  through of_get_mac_address() with no driver changes.

So all in all, the approach works and carries over nicely to RK356x/88. I
can send the RK3588 and RK356x DT patches once this lands, unless you'd
rather carry them, just let me know; they'd be:

- arm64: dts: rockchip: Derive GMAC MAC addresses from OTP on RK356x
- arm64: dts: rockchip: Derive GMAC MAC addresses from OTP on RK3588
- arm64: dts: rockchip: Move RK3588 OTP cells into a fixed layout
Plus a few different instances of
- arm64: dts: rockchip: Derive RTL8125 MAC addresses from OTP on Foo

Thanks,
Ricardo

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
