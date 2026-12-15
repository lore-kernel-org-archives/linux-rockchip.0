Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAE2606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 12:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gEMXxcca;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=aIeHVfgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UkWb/7QFNhzu5ch5FitTY5GHDg3Y7s4cfbuX+CFklYo=; b=gEMXxccaQCcto67lABOwhCVJCI
	74HN2/uwLGEo5+oqbIWbA2rwpTqhY/3P7sXl3GyBCzRcMj9JfLj1okK7veXl10KgeBY4fum/KjVX0
	a4sGNnCWvFXTyo9KSl3AogKQETWpBHS88x3muH8TfwP7lrA8PMw9J+vt8pTQpXbn+xKMN7MSQ7dTG
	xMaAGcXuL/2U+LhDzWVrMkmchm1W/DQabK20UJzdFonnjH5hyLiGALhDP56DP+oOpyLN1AoNJIfAM
	DtdGGU9sUXYb7Q3Vyxe+XP4m4U1X/HrtSQK6J4AraGk2Tc+i1gLjGBbr+GneC7iyFoXPwrs0aA+c7
	7RNiFMwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRlV-0000000AVrT-2TNe;
	Tue, 15 Dec 2026 12:36:21 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRlS-0000000AVpk-3oVp
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 12:36:20 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c52748f6330so108298566b.1
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797338176; x=1797942976; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=aIeHVfgVFJLvqwQV0NmviMXvGqz0aGX/L4RTX+T66ROkD7crq+lTMjRcRpYJdInT7b
         gBvUXLyslJb/hH3RPDclHxTSsLkniHOANXsoFrHHKSGn5zTbPKeUpkfIAq1QKJyU9JsR
         5+xIh7h2NT4aaw/8LPutJ8ocowmus7T5GvRjvPH6bdSbO5kPU6N0zR/UieX/jjMGsKG2
         /h9VtMN0/mSSCWKpHnOTgURDZq5iqmQwNnNsC6+3j4+/OI4NYCWZ8GgeN3HTgqqmflX/
         DvzJb3xrlLDukt0Ef9kmmcgEHVp27HDf+PKLyDwQovArauVPJGEy7UoYcDHxC/5o+S7e
         fgvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338176; x=1797942976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=Lo7DdXCzXraLB97VmZ3Hl9EPHV6oh1sOZ2sdDMvrxzXP+IirHxikQy0QbqN+nW8/ig
         Gl/WKhhcdheHmc7NCBSw6J4B/VvxN/ZGinrbENUCWobc5aYJJ91uGbu/3nbqgJ6qX5yE
         xcZGTK4Cb99daYBJ/Lw/u18LSoFPHkKiPIfj/naa9C2zz1omrNW72pSi6AroWdnX/HiY
         J8o7nhjiNu8wOK1ImbazkMzd8fB8ROsFWGMgAUH1+gdcA/gnJgqRlNPSrO/TsolJETK3
         P6Wa9qhEOUFaSu8FtI5L3ME2vEQEnitKEPT+a/NA+usc19AESqF+N4eqj9c32r2BSSvb
         Cz6g==
X-Forwarded-Encrypted: i=1; AL+hErF5ReXk8p09R1gkAKw4OsrtnRixiVBJ4EYTEJPf3eoAi+MdFWur40r2wXBvp8VSAvEW0bs0nyZYisfS2Ca4Eg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+SI7ISHKNWZdb1oFUUQVmCIm2A9FgREwvj6Ll35nVJ4keTaGbn
	TFKuMVzH4XSNJX2s/O56kkFWQbS09ffYBGHWdMlgNTVPJgmPal07tdj9szL4TGX2eQ==
X-Gm-Gg: AZFdTZd/EVx1Jz2Iy/dcXXll995B0WaAP1vazNEnrXSY4qHJPt36WDVvC87TzVtAqeS
	LW289KYCEGRbyQEwShKOBlgi2K8Y3LXMgs1nCGjxcJCLY0//iG/9VN3mu8izLWmy1U3qJrBmzmd
	g1tLLr2sqOjBWs2+zohli2jdSn1ib+zljFczeSszu3m6Vhj9phwDdVx9UIAS+9IzFVSl5vkbiMg
	qr8KHZU/RZVgGQxfS/sVVrCN7XtfLsGp7rwFf1VpzdE6+aO5otNMZD2ZpSkNXC2CJ1xt5FrAI+0
	tgw3EEkYW3gCp63zwCn/vwIJEnx+LR6EhA/c01hJ/w2d9JsQ7sZEndShqT/seloVX6NT7D/yCyP
	/gF5PZvkc280/bEG4P/xSTboyZDp6sCtj5QacSw1jkHxee+hFtBBRQGbpd4mpL4vuY0sgfi1IoD
	oVYdSuIOHXYN+eCbQqkVr6PNXi3YiAVJCULVnVd7qmgE8SgtAOoKzjmUOTepFuSiHFgSVNY6KXi
	PVVvyTIUSfVenyyyYg8II+kIjLEcEPxqmw5Dg8BWmIayyWPhRv/+knfYX5k2kwo4gqd3poHJInk
	NqtTw7j5B3PrId4R+mUIZSgRLUaLwL3P1Wf/E1Q+Ba0CovVcwB87p2CFaYEPDfQwKS6kGdw/viv
	ON8wzk8RExhAMY8ShZPJ4b+Jjb8hLOIS+3mY3kC3p/X+211EV4dcXBEb/P4BTWOiDBornK2VEk3
	0tixgfLSdZaKEiieF78vhPrQ==
X-Received: by 2002:a17:907:6091:b0:c55:7351:eedb with SMTP id a640c23a62f3a-c55f384cf92mr689233966b.22.1797338176307;
        Tue, 15 Dec 2026 04:36:16 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:708b:b0b8:18f7:2be9? (2a02-a466-4d7a-0-708b-b0b8-18f7-2be9.fixed6.kpn.net. [2a02:a466:4d7a:0:708b:b0b8:18f7:2be9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee46sm54009466b.44.2026.12.15.04.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:36:15 -0800 (PST)
Message-ID: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Date: Tue, 15 Dec 2026 13:36:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043618_984986_8993884D 
X-CRM114-Status: GOOD (  10.82  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/07/2026 08:41, Igor Paunovic wrote:
> Add a shared simple-audio-card routing the receiver I2S DAI to
> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> the receiver as bitclock and frame master.

Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
on the "RK3588 HDMI-IN" card with the right frequencies and level, at
48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)

About the cold-start issue from your v3 testing note (EIO until a
video stream has been started once): the driver sets AUDIO_ENABLE but
never resets the audio domain, while the vendor driver writes
AUDIO_SWRESETREQ right after it. Doing the same in
hdmirx_audio_setup() fixes it here: capture works right after boot
and after each replug, without any video stream. I'm sending that as
a separate fix to linux-media eventually.

Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
anything else for those? Sorry for pestering, let me know.

Thanks,
Ricardo

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
