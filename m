Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B34606A31C
	for <linux-rockchip@archiver.kernel.org>; Sat, 28 Nov 2026 16:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h8cbB3Wk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yig8u6tK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HMi2ajOKxQiK7VcT3GdBnTm6BbzB/ZJRKVI1gcPGyT8=; b=h8cbB3WkobbtaUL3sU3Erobbu2
	U4Jg9cKt29DUUvZ28wUh+yL8kZH+CfN/exmnawM7Eyi8olourQ1GXXKGjCKudZ5vfRdFnfbG9AfkK
	5x0y61sD+tRFVfO1FuK9BOa+90KVKqK71gJU8YSgDvmQX9viJVFxBwQWcrUyqU4DZDBG0EhrdBOuy
	Cs5kxt23UTbwJLKtjbxMEiqAR0+PJgEzFJEmYYCDhULgByipYtQpD/8p8pe5n6MiLTtYPpzU6EIs9
	xg2rj4geCatVPlxwJqO5iSFcbdng2aIP10yKSEPW687XjtJWtc7oOX/nM/CK22Lsvv7CtLiQysOBk
	ZWifO8aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLIf-00000000yid-1Bba;
	Sat, 28 Nov 2026 16:29:21 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLIc-00000000yhd-1uYT
	for linux-rockchip@lists.infradead.org;
	Sat, 28 Nov 2026 16:29:19 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-49d05d51553so62744995e9.2
        for <linux-rockchip@lists.infradead.org>; Sat, 28 Nov 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883356; x=1796488156; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=;
        b=yig8u6tKn/xMauY8SV1UdXNvL+eVIkOopT5IybjGr/tVN3oPSOIuQvxXMGQd/lelaa
         2DuDTCSKgcOWK1J68tMC/2vOPfQf10Ubc8ZKJ7vMopKd+raI2+3e+uX7Jpc7giPpBZ1w
         rfDUwYhFNf6hqoENk4zQ3KQLLoWWm4kf05qq8i2XC/3kgViHMXwbgDOtV0AET2h09czy
         Z/Fx57Ed8BfS+OpBc6HSuTV8Pcj0zAnA2Rb8KNfwHfOQznHiqYZSIADaFNDLD3rpQvPY
         vGFGFbZqsYbupMnDki35UMqgLHKKi9S0KUeiZjIL8mDv5qh44ByyrGm8lxnefLyL+baL
         ZaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883356; x=1796488156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=;
        b=vQLTmZBQccdWCbsWRC/Y6MOzxcfIbFMBg8DNSSe35MDyeGf5h/U70TAbMlY1Q9PBMK
         IPKfTZonXSLFX0vSwNIHIs/fI03eH3JN+LD2w/BIGmH709kWEUZJVnHRiI4knTM/Vmxk
         bmwsuT//eAV7B+jtZa49evh/wawI4qvcmr0/PkRKyPFpqfNzJQkfqh8Fh/NBsIE6JVVS
         g3FKGQBPiE1P8YOCGru2DrRS5AmfG5OPbfRmmoMNefYavwlBT5cSgOLXJp0TbUwLkOwU
         K0xn8WiGkQEpjQ7wbRtqcmTUtAGROC0bUX8JdCh4kXdw/Ky8WCjKTN44D7vq3VQukYN5
         bC5w==
X-Forwarded-Encrypted: i=1; AL+hErFIvM4jcmSsQ0wGlx3PRFTrQhniC+KTi44zudVVgIE9S2YBRLp7JtaiT18gVaBuCvN4MEVjuthirgRmOKkLjA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/LQuLQJvz62aKOu8AW6KDHJNt/3euJePr9iPOdE++UXH2WAqel
	Vwmqk+bZNdvje6slRa9wvkyC1wOQA7LIMC0jIyluZhGriQw+GRLbWHoq
X-Gm-Gg: AZFdTZeTXLhjtUfV687kuITWCR76Qwvhrlppt7dASKNa24fHL+95/aXvP3fu+zP8TM1
	GUgzX1wxj0MOIK3qyS6Etoh8lLtKlf8UOWAA9Vg5vWxZ6b3+mM0zrcuqbED7QFW7X3iXMr0mHYJ
	8s+04D8NEYpLLbNuiKgThFoGb2eGIXV2Wtvqk0l7rGPWEtpbjrY2Fw8B+ZkOk45h4eY1+jSHQYP
	3ZDWu4vr0uG1ITNKz2NQJN0qGxFewvTFeaHkyG9u3G3hYPmCufGn6IUS+RRNesPdhQrF5gohBqg
	1LbWWEUbtCnPhFbtcbfIX5ljkTStNJ5dV43TenIty22tu2K8kKCuidoF+/v9gDjqSP14oxD4ZOU
	u7rZyocD9XGTpINs+wcIplBhqIk8lMkhJoF1cVZwVsuIIbn/0gH+1fW6WVR08RV1yt1xLdvZONh
	8NUpF3rVu4NvZEKqblxfmrG4slmKRQfs4ysolgkcJQeK4hxWSe/L3Fp082fKnszefhXjJpgGeUs
	h/OW77Hw5XRSPwgIKMQ30A13qLNa5csvTuivIM0a7IAFWGU0YcBGfXfjB1J5j2T9XLWQAw3T89U
	SirGH63De5CL+W0syt0Q7Y2d+3dPiQZJDLXI500iDyP15fJuHb3BGjD265JlE+rzWLRUMLNyK3F
	vbT+MuEAFzw+DB7M5jLFrxZhJdKGvxzOkYhyutRYRLfLIDXV4OgSRMEJRbBLcB/L4rKCt
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bb8881fbd2mr569003715e9.28.1795883355573;
        Sat, 28 Nov 2026 08:29:15 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb895f7bc1sm307819185e9.3.2026.11.28.08.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:15 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andy.yan@rock-chips.com>,
	Liu Ying <victor.liu@nxp.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the hcomponent lbcc
Date: Sat, 28 Nov 2026 17:29:13 +0100
Message-ID: <20261128162913.2534854-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com> <20261127095556.1794628-1-romain.tisserand@gmail.com> <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_082918_503871_4F23E9E8 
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Icenowy,

> I have to copy the ugly extra lane bandwidth logic from the rockchip
> glue to make my panel work.

Then the callback should help you too: with it, the TH1520 glue can
return its own lbcc from its lane rate instead of the core guessing it
from the pixel clock. If you try it on the Lichee Console 4A, a
Tested-by or a comment on whether the hook fits your glue would be very
welcome.

On the GPD XD panel burst mode is not an option: the ILI9881C on it
gives a black screen in burst mode, it has to run non-burst with sync
pulses, which is where the lbcc mismatch shows up.

> BTW is it worth to get a GPD XD for $50-?

For mainline hacking, I'd say yes: RK3288, 2 GB, 5" 1280x720 ILI9881C
DSI panel, RT5631 codec, ESP8089 Wi-Fi. Display, sound, pad, Wi-Fi,
touch, accelerometer, LEDs and suspend work on a mainline-based kernel
(6.18 + a few patches); headphones and HDMI are still open. Boot is
from SD with the vendor RK loader.

Thanks,
Romain

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
