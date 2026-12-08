Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F845606A330
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 16:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TRaBQTNE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=HGphNT9O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D395Znz0Xbjv6R8wELtJhaVFSs/AjUtKH5f6xaGpppc=; b=TRaBQTNEv/zd623LT+PNg6U941
	s8fl3cCC2UkJSdWINug19JCtegz9j5a8HPvX+Y99xH5sb6OBtHrmWXIsXZQeQngga8T9dVNBXoBqF
	z7zsy2r0oTYT4b8fB9ziVlYrT+GowKEjvYuwBvZNP9L+Lo9d4zofYiN96WUAY70f2GDmWq8xcU8qJ
	MqQm417YOFPNlxKK1I2CfECnLcI1dUx+1vuPaUSUPrfcGFg+k/ZF9pTWJuxX4HLZw/mmM2uM7F53J
	t44wGpZem7B9q+LtjqG6rlfidwmPy1GEP4gtQHbqw5/K8v6SuObeUZweO9vRFiOENKDS1jkr+TELJ
	YQAVIRUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayC1-00000009eYb-3WRF;
	Tue, 08 Dec 2026 16:37:29 +0000
Received: from out-150.mta1.migadu.com ([2001:41d0:203:375::96] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBx-00000009eUY-1yvG
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 16:37:28 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=oyIqPptLVaJmpR+msUbXzt5kb5Fj3AFcJodBPg9Wv4A=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796747839; v=1; x=1797352639;
 b=HGphNT9O8OEhRW2R0GcNL7FOuO0Ui8gQwt5TH1hX96XnAFisiAcbirz14JWscSqDg6tgMW/t
 NaV5VnwFRvTk14EXfK4uJCa5OYHCQ+7wRmF4g5XFDJw3tyrMsafwB2GjWqKEYM4U+3z2UU/etuw
 ADYwcwNURJyx++7Tyc4w/sZYAIQ+2fEd/3fgIX9P8o2dpEeXpc+0RmR9ocjA4IyLvflq2Ma2FS4
 AlsiK9fgSmNIWa6Yc5aMwZNb6utbCGVvX+aDes9Rms+H4qx9D1eB7GlI6G/qZ28vrd64sgguzRy
 BS5epozvl5lu2MxNzHryHgkUWkFL4eVzcrr/I2nNmgyVQ==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1f7fa42b43066cf6;
	Tue, 08 Dec 2026 16:37:19 +0000
X-Mizu-Trace-ID: 1f7fa42b43066cf6
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 08 Dec 2026 17:37:17 +0100
Message-Id: <DNFHY9NB0WFJ.3R57R3HS33KI3@cknow-tech.com>
Cc: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <shawn.lin@rock-chips.com>,
 <diederik@cknow-tech.com>, <michael.riesch@collabora.com>,
 <heiko@sntech.de>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
 <robh@kernel.org>, <daniel.lezcano@kernel.org>, <tglx@kernel.org>,
 <detlev.casanova@collabora.com>, <maz@kernel.org>, <david@ixit.cz>, "Chris
 Morgan" <macromorgan@hotmail.com>
Subject: Re: [PATCH V2 2/2] arm64: dts: rockchip: Add timer node for rk356x
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Chris Morgan" <macroalpha82@gmail.com>,
 <linux-rockchip@lists.infradead.org>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261117172842.65346-1-macroalpha82@gmail.com>
 <20261117172842.65346-3-macroalpha82@gmail.com>
In-Reply-To: <20261117172842.65346-3-macroalpha82@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083726_174857_1D928449 
X-CRM114-Status: GOOD (  12.93  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 17, 2026 at 6:28 PM CET, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
>
> Add the timer node for the rk356x. The timer is present at the SoC
> level and is register compatible with the rk3288 timer.
>
> Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> index 7e23f6983448..3c7178b013a5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -1389,6 +1389,14 @@ i2c5: i2c@fe5e0000 {
>  		status = "disabled";
>  	};
>  
> +	timer0: timer@fe5f0000 {
> +		compatible = "rockchip,rk3568-timer", "rockchip,rk3288-timer";
> +		reg = <0x0 0xfe5f0000 0x0 0x1000>;
> +		interrupts = <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks = <&cru PCLK_TIMER>, <&cru CLK_TIMER0>;
> +		clock-names = "pclk", "timer";
> +	};
> +

On both Quartz64-B (RK3566) and NanoPi-R5S (RK3568) I get sth like this:

```
root@nanopi-r5s:~# cat /proc/interrupts | grep -i timer
  11:          0          0          0          0  GICv3                       30 Level     kvm guest ptimer
  12:          0          0          0          0  GICv3                       27 Level     kvm guest vtimer
  14:       6468       5630       4939       5619  GICv3                       28 Level     arch_timer
  15:       1684       1379       1502       1342  GICv3                      141 Level     rk_timer
IPI4:        375        585        679        586  Timer broadcast interrupts
```

without this patch, there is no ``rk_timer``, only the others (109 + 32 = 141).
So feel free to include

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # Quartz64-B, NanoPi-R5S

Cheers,
  Diederik

>  	wdt: watchdog@fe600000 {
>  		compatible = "rockchip,rk3568-wdt", "snps,dw-wdt";
>  		reg = <0x0 0xfe600000 0x0 0x100>;



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
