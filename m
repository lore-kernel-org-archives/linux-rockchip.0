Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D25606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 17:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o1/orW5S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvJF4d3Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v8FxvPUEoirztUy1DeYnm2uBl4A6PQC8UTSz5FuAsGs=; b=o1/orW5SXQ81jez0EIEMD/1E7O
	NAgdo3T8mdcTHNwjMAM96m8ZGcqlvJyd3SRppELziM75TLjTPdt4oMhBVgeCxxrz/MN/mmEa7CbJY
	TyHJ2fihc7Su/btRU8lKHWQLBQhgt2FZUvzejANU/hAq6Th3XZM+dZZc2w/5q5Rs5obxFgHWT6mdk
	kyvWLuZWoPfByEyKGHtOcIKKcQETJAbY4XYzPDDKhhFEAnoK1hueGl57qZHS1r1aamQHRPO5G3ogu
	ri40qdsmhoJHvou73kEaaj+LJowXvsisICbOcAwpWYpxWcbukoWsqqyN4KAR18tLS3HFKZ8XshoDC
	abMZjTGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJWL-00000000KVb-1Uuh;
	Thu, 31 Dec 2026 17:00:57 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJWJ-00000000KUb-0SU2
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 17:00:57 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5057515f8f.2
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736453; x=1799341253; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=bvJF4d3YVVeGnaygq4dDl/cHPsfx8l6F/nxNQQFiFep1qhsj1Y+QPndatQ8DjAvCv8
         j8dsHp18ISHYMbtjK8rYD8YptEFUAGlhMiDa+/mEPCVCJ7uLSDHbWyHpr2WTs+9i+acg
         LzPMI6SjjSecBNFmBz3vU63vJ6U3YjoHrfdbFLLfG7P5C91XYqxcCGtnfH2q/Kph8myG
         xVJCRmB9Ai5NbKNnd5nwmWONAZyeeveQWtmh5XEpy/SERGstx1W6ElkbWY9/D8YMU2pO
         Tz4vGcCGDY98sjNTt7tUAfHUK5KqQpfH2nWpba2oZt94Jb+FBKSmOx30SfYajmKGocTP
         EIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736453; x=1799341253;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=K3Lb18DLi7rC7JWyf98JIkMwFxEOU6hFWf9Bg6bBIo0MBdYGGupxs6qwpD3EWcQyjE
         UNzCt+kiygoX0ii1iWLCf9y47YsQxFbbRu3TOCj2TmhmoxbnGOaXedwUHjIDyWsr9WvU
         kxt1FxwZvS9zw2uYXZx87XQ6AmmLYvIfDJZ6nYOvwzEzxVSRhMOPxu0gsr6ndZrT6m9I
         595MUHlv9BIr8jR9jRAGf2bgLg6beZspf3x9NaVSaEBlzOqEICCdZMn1CpFsb0NgeQjN
         crUGbQ4EyFrNAYSjpLaXkIlcDKJYzcCalxyiSGlb4c/qJcJwsqDbTA8U4nZaG40fdR/k
         W0Fg==
X-Forwarded-Encrypted: i=1; AL+hErGdXgVTxUbZssiTyNf2zZ34fXXJWwTe39iH5zFGpvkSTGGRXt8bh9IZxXHevJVH2QVUvc4B5GfjwubwCRnjUw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGwRydzZwOcvH0goIkSft+Uhl2yXMNmFGx+Ykl6apKK7DhVPRrQ
	nwe0TlKhg0jsTYsvFVLBzuMY4hNpllSFWjRdjlS4ogsflR8Umc8XjGg=
X-Gm-Gg: AZFdTZdMvueTVPYn40wbzDwCKO77oHUftdaSlu+hNW6EyXXvp1/GvcY/I8uE1Mas/I6
	Z6ca0UD/zd222kGKKdV5Gat2FIOkplR2iyquJdHBRJlZWCUD0kKcFAgX1g+d8EI8ZjWVprKFVrD
	NPpr/dYO8kbpIqHI1YnEuhvbKE4KxBI502mtaF0cjEfQd74JiER9X98Y0pTsqGCQfkb4nINreEv
	ScFYbftYD5hRBDuMzleNW17I5I+GKPbjGWnlTm9GO+jj3x1xt4P9XLpY+HEwm3VcjhHuJjJPOiU
	BFFI2YrlS6HPz9zCtvxkcsTXNxbH5QWZpDYQqY8Ths9e86ete6Nr4REcjoLiyxA5K7Jm5bkLiub
	IUrLdJSRwblli0xm2qeD6+9TbGduiVnJ7Lj0aiu5/dgSeBEa67Sc8eaoGPJN2w1nYy0NCYr+ZUF
	gf13WXxTqf01geL01pUzS9zeTqQCH3q9vd+oaWZLyBsBq0F7wrIZj1fbSQTvMz7U06TFgSPZGaT
	+fNdBS3bYMgzuqAJEf5ySkW+rTc44cWBU9yc+YZ09kvqIj3GRIn9EqBaSwWLzsGALlUDejX9jmo
	oL/4vUa5vsIdb9oSWbD3OR7mjbc2TPPrEFNm4O2PtcBOQwGTMSGbfh1izwTDgrkUAr21cWIWr1f
	gc1KmMS05i1fpDa3NOxIyLwvbLFFiLfs=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr496935795e9.20.1798736452759;
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm57236723f8f.51.2026.12.31.09.00.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261230-062009-re-ef6aebf6@iav.lv>
Date: Thu, 31 Dec 2026 18:00:39 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-Id: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_090055_161334_0EEA019B 
X-CRM114-Status: GOOD (  16.41  )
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

You're right, I missed that path. If the committed state has scrambling or FRL, the reconnect already does the modeset, so my hunk isn't needed for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, without scrambling. drm_connector_hdmi_sync_scdc() returns early there. If the new sink supports FRL and its max TMDS clock is below that rate, the next commit with the same mode switches the config to FRL without a modeset. This is again from reading the code, and I don't know of a display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha scritto:
> 
> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu in
>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
> 
> Thanks for tracking this down. Please send the DTS and binding change, and
> mark the DTS part for stable too.
> 
>> Since this is marked for stable,
>> could you hold it until that is in, or keep the clocks on from probe for
>> the RK3576?
> 
> Holding it is fine with me: it should not reach a release or stable before
> the DTS change.
> 
> Igor


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
