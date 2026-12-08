Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F1D606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 20:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0DBFB+g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jzUOFIYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EV6w5xsaic4qYF6SNEkGUZlzIPBibyS0y8t6WX1xLAI=; b=H0DBFB+gW69KsC6/lI425b36Zl
	VNyjqm6ynbJTM5Et5v+rLlezTPGo+v4a7Kdk2xNkTP0v4sQdDMJGvaVgIrdRPBpsYYIvicItQlKeY
	iFnIiP5r7ZFMxLZZV3Yhw80qG2tYbCYYElojFHK9lgQaIzxsk7RxXnyAdyu0ygoaRecTH/uUerzxg
	a6bQZznWWmAHxMU1tsUs/C1nAnf3Ee2l7QegRBLWGwkUOSQvG9pT+9hcopEH5g+4Q3Q4VgmfrIYGH
	sUjs3Z2noxHrLOxLckpRKf7G+x/y9QcNXest2nOR3oBVCvbTa4vwvOgzl1u9jV52Gu7LJNkBE7Ecj
	v2iu8KMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb24m-0000000AJ9O-2qQJ;
	Tue, 08 Dec 2026 20:46:16 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb24h-0000000AJ8M-2eqf
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 20:46:15 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso31649a12.3
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 12:46:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796762768; cv=none;
        d=google.com; s=arc-20260327;
        b=Ult5ophp7fX7GoRmeIVU2IPitN8ffV/PUfMANodeRykLYUeqmqRYCZK6a0Zi46Zbwb
         t67DWlFsAPi6/jZErmJssg7UE6FwbKnkaZpvjEp1qVfL0uOW/rckbcHatl3OOmzI8Af9
         fZZcthCJje/vpjnLGL/i2eCjpFFmIEduL/9wP0f7gGbOVW3cpbmpdeGGf7TkVlVO1nYT
         BE0qF9l9HDeDmUQ5MZ051XnUXJNYkGYmOY3Snue9sxPJe4kkHIAOJ278rky8siP8NoHk
         MUKbvkITrbZc9GDHARYgSbAbEMRZZzR1iQK+XeJ9kh4/sENPV+Gm+6bMod3mdfFYumJ4
         55Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        fh=aK5IybkX57uFN2VCX4cSZ6G8//Fn3EaI6gKglp5J1zk=;
        b=B8fKZC0ZW60nbnEKrduHyrhR7mtRj96M6F6vvr1IEbmx4NJOU9aHlBnoTu2D6Cn0ox
         +5CVv25FwvzW64L3X3j024JJcbkxftxN5BvkWWd0FTrTbKtjYsUDfG2B5PmxB8fLwbdM
         Z5NQXMCgyPMxQi3Zobl4KwIqIIQX/4R4a3wuE6g1NLyFNClKwWHqyWpOwhp+o0J6/19M
         levQaBe8E2j1rPEupI3SKgLhDRHu4kIbqQQPdaAfjz7BouABzmaZWzKVjEgskA7l6soZ
         Y24DVQShtsND9e5d/Wtms1K+OyNqMxnzLNVX0+I0hYCuGdS7HKAzQkbHHnmb3WOsHGQd
         vQpg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796762768; x=1797367568; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        b=jzUOFIYLuiBDH2SHQbQ1Q+dRGgOSSmPiLgha2fHog7vxzY/B5gpmOdJbvCaV0uFwuU
         2p7aeAKXkDsgxpu+ox9C7PyMXTlGTVuuPI0L1vQDrPu+yes4fOpZ6j9f7i3Xjas7Z9eQ
         Ar7lBeupBh07eLfHTrRHi5yb3mkLScRJPTxsw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762768; x=1797367568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        b=Oo7llVN5E4pI3sZrijOSkzWz8OgtP3zaDoccEXoFfLy3vdqmeM1g8xGCEoCrQUu0Jv
         kqMN5rKVpoLzFV703XnpNVmYgm8w+BOpaD3dxdc4F++ZkuH7V3G5RsFDOmN2qSKB96L8
         ui3xrBm1nKKQ/YXgvOiBXDFlgHIwWtHuIhDs0oI/ygU+92TfNkTQOKuof5tnVfMVwoAE
         U+2q/tWJwsD271DZkBNL10VB+hNa13GSQUFZ4hRFPdEv+cv6/IXXQDa9DmCiEaknBom0
         VkZE8rN1M53OhhqSbyJ2YJIYQzg9G+EVqBtUTjeY/HnjFaeY5Vr1bkUp1AbFjNBP/E8o
         IgTw==
X-Forwarded-Encrypted: i=1; AL+hErG5ACApfvc9d0WKFyt38SCG2urw4dQq7uYiKugLQOkFTGVpMkIJdg5USUZLmWjtfl4IiXoKQxBU/bGrrOSRDQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH5gIa5NQlYaqxTaPtSqgVMT+36z22n9+f4SWVIb4t8xMNMQbdX
	iOmMM2HpjYAr5Mvq4i8tATbHJvIgctOpriK1/SHUQPN20kKkpPac3oHfj8wrCylzddncItTqsPp
	sL2J2ZBtOsTnGwC2J0a1Ps/4vOJHueFy4DhaoAnjI
X-Gm-Gg: AZFdTZfHZ6P3cRaG4ah1NGuj3HtvFbLHyCNQwK4YSSSxlPvspIQrlFyUTW2Xc1TB24N
	uAu+CFPVcR1Qv3Wqarvau5caBKaEuplZDi+0/c4hFJo5QGdD1noVH6MnKSVguHmILDlL6B912To
	ihSm7uwf8iqMpPOuAps95brZpf/KCBRNsXZ9eQNM6GzAlszsJFIcBHUzJ/u5m6g0IX42ObHnXzn
	O6p0AEagauB8cuOiOSxUK9NAEPJ1rvzrYRBESAn49CSdpEbsL6gactQUzEwbsg9+rJPhubN6p+P
	6p48RqbhKn2WwOhQXPBzgHUAdNufYwaHeqr3fcHHfs0cC1tFzelcSuefLb9sxAnkSBDZfXRCOsb
	oXmwvaiWfiXjLBZUo/Nl5DGAseUw5VTHFQeyzpgn4TRxwOBb+0HZpY7FGvkQzdWVQFMoIJDqlMA
	c8
X-Received: by 2002:a05:6402:5007:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6be65f76890mr211016a12.27.1796762767935; Tue, 08 Dec 2026
 12:46:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com>
 <20261208133033.2212023-1-angelo.compagnucci@gmail.com> <20261208170348.1280760-1-weihong.guan@gmail.com>
In-Reply-To: <20261208170348.1280760-1-weihong.guan@gmail.com>
From: Simon Glass <sjg@chromium.org>
Date: Wed, 9 Dec 2026 09:45:54 +1300
X-Gm-Features: Aa3M54qqATlCYYxxNdFzXpL_MXTRy1LQ69cJBNiT_fQ3025dzFcMTh1pgHzN08I
Message-ID: <CAFLszTjPsMfz4F9xH6vZT1v8xaaVA3aWmuYEyuWK3AQKgsw5fA@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	Jonas Karlman <jonas@kwiboo.se>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_124611_680287_5434C22F 
X-CRM114-Status: GOOD (  13.94  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Weihong,

On Wed, 9 Dec 2026 at 06:03, Weihong Guan <weihong.guan@gmail.com> wrote:
>
> Hi Angelo,
>
> Thanks, that helps a lot. v4 is out:
>
> https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
>
> I tested it on a Mini B from RAM with the root on the microSD card, so
> booting from the SPI NAND and the Mini A setup are the two cases I
> haven't covered; your Tested-by on those would be very welcome. Note
> the NAND partitions in the Mini B dts are those of Simon's U-Boot
> series, which matches your setup.
>
> For the timer: with v4 the kernel should say "arch_timer: cp15 timer
> running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
> clock (date, clock_gettime()) can then drift away from the kernel's
> when the firmware leaves CNTVOFF nonzero.
>
> Looking forward to the Mini A patches.
>

Thanks for picking this up. I still have a board in my lab but haven't
made time to do another spin.

Regards,
Simon

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
