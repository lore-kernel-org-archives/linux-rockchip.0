Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63912606A327
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 15:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IMrGhS4D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9itb3mf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:CC:To:Message-ID:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NAk/+EwmRGGQ2zi3KCW7Zs3jIK15r1nwvTxIQymid24=; b=IMrGhS4DVgnyFOagtrr69Kh+Le
	+yGqsVjotykHOHyxz9NPgyZiuhp76+Cs3ckRZ/sXCOXMVgXOwVqX9ywsfYFFjprUZbrrdbHR5yyIX
	h7hPLksKUJ7U1HI8XBiNBTWvms2noSx6MFlt5zbJMQI1EXet+afRo9mZKuWK4WXDe2bdMxWYq5yKy
	XpC1OZAUwnZ4k11XKvY+LAIX3bB2+Je+SB0oANAH0a22SO+O0o9j4CPi+TWib+wf2NdTsWdxZan0U
	rXYDCprB3zSqxUe+3NiPXs8WsItmf0ptEBrPNwW2WANa09JQhAn6DxJFo7H5qTbhzzg9rLRa22FlN
	xaJditkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrPP-0000000EFrM-1Ewu;
	Wed, 16 Dec 2026 15:59:15 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrPL-0000000EFp8-2YTg
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 15:59:12 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3aff917a861so18704871fa.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 07:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436749; x=1798041549; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=y9itb3mfcZEbCqZQBdXZcS0mvElhskFBk6g7QzgRMgpH+nZGLxeIWI7gAWeueaauiD
         /ikhH9Zq0HvCDLKdSvH8NaNmc538KUwwl8JIlYVqSHVo7V6kAVOVQbddJ418LBi3f9ma
         kLOsHtrbow76KMR0cdNDHDdDx0s3kZKfomYMGb51eWbo1h07QKaSGeVWckKSUHYCBzbK
         3afO7HbSgdeh/NHkTKEBUeBBSpwVDQKWrJ2f5A/y3DDXWlHtysClxkkzAU7R0vNPPGFY
         siwewX79aEMFp1zoRPehJA2Evw2V2tEoMyV7HK0tZhdRoE00XpFFaaTvFpeU0+c63y1p
         WYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436749; x=1798041549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=bJlAr60UpBJ8rfI43sogaYpHTlxjzYjAreWWJSOQe1Bd+lzMJACKIRW9kQWxqIOhrL
         eN4A4D8weNlTjih43XzZi5ITU3uKOr3qG2P5rHsNI6lEQxg8hK7huFmXpCOjLyXuUD9Q
         JRT2+LSIjFSzi/7nQynIBfXxjBGSM0Z6YRISqE8qHSdyQ9+djakIfpXNtu8buRtUBF1e
         pABZcokKfzazsRUAO4ONwKMQ7idYeRBVuZTQvt95xoXBPPhqbnX8FTuh1P+VxZjahv5V
         NGmLRa5eWb2q8i6UaA6NCQYIJA+Q/bEyzSBJY4DaDiIf2ZnNSgiXTNza1je3XnqncHS9
         kxCA==
X-Forwarded-Encrypted: i=1; AL+hErHQ4JX7altNgQTcTzq2k/rbVm0FEszmy8Ff+WoEpB1uFIsCCWyMzpVGYl64Y1Nac+wtYCCRL9dit/L/SBCTcA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQFugpOOCumbEzBeHafM5ODSJ+c4zXPo1eQ2iWWAgPQOMYO9+n
	fH653Uxq8WuPOcsaeEyg1DCWAEooEomwWKVkMEL0vP/XbeX0leyKVTnL
X-Gm-Gg: AZFdTZfsLavFvAzvtxhWK31U45MUqqhNawsFWassoQw5bhwDM2Qf+LknpVNLE5ZXbIa
	agV/OL6JPGfiwwb5T/uRYKu5V21o5SmNUqSkcm8oBrqwelsi8K7lEkB1tB0GPpKeZoKCz60DS/m
	hsUg5olnQPkjOCLBtHMa3JRPujzzLkBfH+s96V6jkLNglIEhWKmqupVai/Jh26d4qhlXnaxYPPb
	AwNWe94CmMqAJe4Of+3uHIUZe1jFe8iSdOV2IlaJlNoRMwrIit2hhnxEe52jU84dR846vKUioDD
	5KDmEpxRMJWBCPDZl/JVUuEI/7SoSXfJgx9eOpMG4VKLBZYikTigR5TuFRp+XJDzge6FUsnjO+U
	K7dNY2ec1g4Msj4Jc44+jHk7u3msjR1E2AQkAUiQ9xeWPCOCpgLIuTQ2XRBYVHqwXvlWp8zFewR
	GQs7JL0agNLN+HYPoddN5IaVfVIhDsAdOchEdjcHs9WoXnRuFPGh02mt8cnnhQ32yquuQ20mdRt
	WnJWEx0lVO4q5TiKwo+saqu1dQqb6lzz36UkwRO4L181bAvPqimqOumOoCtpn9x67haf3ywRlrO
	6HLGP16dYDcGQvyq5+zYsd0KFDbRxtytxkiibc8Q8c7SdqAcc68JmI/T6g==
X-Received: by 2002:a2e:ac18:0:b0:3ab:4f5e:3edc with SMTP id 38308e7fff4ca-3b9c930d719mr9981811fa.15.1797436749012;
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa8f2sm7478581fa.2.2026.12.16.07.59.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:59:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:00:27 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <368146494.20261216230027@gmail.com>
To: Alexey Charkov <alchark@flipper.net>
CC: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
In-Reply-To: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com> 
  <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
X-Bat-Referred-Message: msgid:CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com?to=Nikolay%20Vostrikov%20<anergo@gmail.com>&from=Alexey%20Charkov%20<alchark@flipper.net>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[PATCH]%20arm64:%20dts:%20rockchip:%20Fix%20USB%20Type-A%20wiring%20on%20NanoPi%20NEO3%20Plus&date=20261216163304&size=0&uid=1603&baseindex=1584&action=reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_075911_677677_3F91BE35 
X-CRM114-Status: UNSURE (   7.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On Wed, Dec 16, 2026 at 12:33:04PM +0400, Alexey Charkov wrote:
> Why phy-supply though?

I used phy-supply because the Rockchip USB2 PHY binding describes
it as the VBUS supply. You're right that USB_HOST_5V powers the
connector. The PHY only senses VBUS.

I tested your suggestion on the NanoPi NEO3 Plus. The usb-a-connector
node worked well, so I'll send v2 with that change.

Thanks,
Nikolay


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
