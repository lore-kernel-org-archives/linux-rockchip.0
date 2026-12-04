Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A7D606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 06:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AQGimwP7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRqaP0Jk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ztS7TZ8djMn8jexJnqfW71EuFea3XfMsdwf8HORKG7M=; b=AQGimwP7462hUt8iht5u9rDwyI
	/yuQxIk9sXumVLgSdjwEF3s/3rRWEVLbf56vKT+x8ueDtJNqGOXfb7PWUIDJOsFzbiGgHa+woPPrf
	c1wur4orgget5W8IeTOSLqukkW19oUsEJfkykrouEmQMeBvQ8Wh+PPCRnSp1lZAE6A/Rqm9WUumaB
	kdthG7GsUdbzHA5H+Pe71p5foHWYVsn5K5p1eitQoKBAAIlVaC6iAcPlk+Gi96mExdleBBoiRYMas
	HVGXQs3zIpW3Ncyv3admdEPGRAbu2nDXZA0ecSXFY3a0LgNqqK7pOiSg4bSDC+1wY2sTahgZCy22j
	fYo9Od5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMby-0000000Gm1U-3vSA;
	Fri, 04 Dec 2026 06:17:39 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMbK-0000000GltW-1QO2
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 06:16:59 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-491971ac844so499245f8f.2
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 22:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364986; x=1796969786; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mUCIJcS4tKWuxInUwv0mGZgcB8Z9CHjk/HiGOJ8o4A4=;
        b=NRqaP0JklrqxToFqdKMlT6s/Fs0OIwhL/AkxzOxxUot2BSHKf/tXkxOHIM/979s00p
         6V05pPDThuo360ao7KwkAPzY3a5H0JLOg5UCn+aAiRIcapSB+dYdtVmmJCx9jgrV/W2f
         YArTKMLUCrI92y8d7xDz5IJR1fJ/+OnWQPoxfnh+SMGpIZIIDhPJqMXTZI1r3wE0yJiK
         F+/GSjDCAPKGbjewi8YmP2ZJ4U8nLXrqDJ3nLek1zyUdepoMBf6e2rWsH2ERjIbQdE2h
         IlVwarm0TrA0y1urRd2OOSbug4WjRGH/jsdo58KjLcO+ZUb/GQSwcYvp+/gW1iwvzeAF
         kXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364986; x=1796969786;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUCIJcS4tKWuxInUwv0mGZgcB8Z9CHjk/HiGOJ8o4A4=;
        b=F9SNL8Cn4Avy5MQwYiHgt4D8hxn+PVkb0RimJ4eSt3bum465PCU6dpnAcr9Hwo2bsR
         hmeZme5S8T8uLo/5c4YjAcJluEB2adnPuF6FKMRu2Mr0NZyHdYqljAgoeGlBkWO/foFq
         ookAEGR9FcLh5dIrqoirpwLBdH1Z0ogULSLBDPqNTt5sOtt7NBNMGUUeyA0cVGOQ4hO7
         kHQBFnPYiF1wKQ+3XSgITNt9LF/DgdHzvhKZ7votBUlx92ikFFyMBucBM0EXtRgRFGeU
         juKIbMTns2GulBCnHmHB0EkfSZUowFi5WueUIen7Efo80pMKZg6FgXCvaOCY3ULmKJal
         i9nA==
X-Forwarded-Encrypted: i=1; AL+hErFxEDsza79DKXpF/DuEMr+Ti/885gH5sSbJFr+aSjPqnVUBxODvu8l8WfGGpMUP/0jq5sM9sQ0MPRUIHnv2+Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZoqsUIyy3Xlexa71l/j2TWbl+IOKJ+GJM9eTEDvxEjvES1YId
	nHEu9OwhxWrCf56dlZM/zIemXVNtK26indlfhwl3N23jJ/P6nxj+dMRCaK2N
X-Gm-Gg: AZFdTZe6uwdD/zIKkh6RPijrVdsXxBPoQpmD3246laklTjBeGzQZNfgAZ05ttFe4SOh
	rD6Glwiw8VajkowcIyESfDBZ59DqQ3xfUKgxH8VlwYOalrjcRdjvp2XN/TEIQbm4uCb4Psv3dNZ
	c26b6W2CnzYUP1Y6PX5LooubB1lQ7SGbqEMJtggxneH8pit51MjqEp49KFewefhgZwp68x6irN/
	4nBgFbJQaCS7SnizBM+ylH+kDVyPd2yDQG7pb+09Gbihsef0CqJeZO59xqF5FLs0qoQnUc+k4g/
	qsGzmuQuIGnEYBLdeTwxtp0tp9k2B0nRbwvbHF97euDYA7kfLgyNdVTx5Ose3F0J1F2MNtlhPQz
	w8Lmjt5VPCLh22VtjifM9q/nrvLbXYb58bcQk/tIiOfdqB5rzWgUGnjbS8O09h67WUeATye9T5R
	5/O0f50QSlu5kIoBiXdLCRVJE/WonlN6iYxTn6K929GJ09bM+vvgBYlZoecn61sCwyQH73cb8XJ
	Qyq+3ezuwtQPlVBNyONLZksA/eIGqtrZ0rHN9SNg9yp9kELUnABmvwpZOksipcwqpVrnHtFjjHD
	VYbVyrjKYM4VR2Oj4SdwezpkhySJhR6XHEkBY8VLcmIZqNkFGPXnnBTfdGCRXAzas2GmjkO2vwM
	60qo=
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr14230525e9.30.1796364985549;
        Thu, 03 Dec 2026 22:16:25 -0800 (PST)
Received: from smtpclient.apple ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm139918295e9.6.2026.12.03.22.16.24
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 22:16:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rockchip-devel 7.4-rc4: no HDMI signal on an LG TV, fbdev client
 involved
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <f1c0401c-08a5-4bb0-9630-ab6e6b0fe16b@collabora.com>
Date: Fri, 4 Dec 2026 07:16:13 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-rockchip@lists.infradead.org
Message-Id: <6064D479-9DB7-46F0-85AD-636937BE7980@gmail.com>
References: <780DED67-E098-4F6B-AE69-36BDBA980F04@gmail.com>
 <f1c0401c-08a5-4bb0-9630-ab6e6b0fe16b@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_221658_683360_9AF52DA8 
X-CRM114-Status: GOOD (  17.66  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

> It would help if you could give it a quick try and see whether the
> issue is still reproducible.

It is. I built cristicc/hdmi-frl at fa08aea4573a with my board config
and booted it three times on the ROCK 5B+, same TV, same cable,
2560x1440@120.

With the fbdev client on, two boots of two: the kernel console shows on
the TV, then the screen goes to "no signal" when the desktop starts.
The log has the same lines as before, at 33.6 s and at 12.9 s:

rockchip-hdptx-phy fed60000.phy: invalid hdmi params for phy configure
dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
rockchip-drm display-subsystem: [drm] *ERROR* FRL LTS:2 configure failed: -22
phy phy-fed60000.phy.6: Runtime PM usage count underflow!

fb0 is registered at about 0.45 s without any message from the PHY, and the
console stays visible until the lines above. SCDC read from the TV
afterwards, in the first of the two boots: 0x20 = 0x03, 0x21 = 0x00,
0x31 = 0x00, 0x40 = 0x40.

With drm_client_lib.active=, one boot: no FRL lines, the desktop is on
the screen, and SCDC reads 0x20 = 0x03, 0x21 = 0x01, 0x31 = 0x00,
0x40 = 0x4f.

One more thing on this base, in all three boots: a NULL dereference
when the sound cards probe,

pc : mutex_lock+0xc/0x60
lr : snd_soc_dapm_add_routes+0x2c/0x8c
Call trace:
 mutex_lock+0xc/0x60 (P)
 hdmi_dai_probe+0xa8/0x1d8
 snd_soc_pcm_dai_probe+0x68/0xe4
 snd_soc_bind_card+0x4b0/0x86c

between 7 and 15 s. The udev worker dies and a normal reboot then
hangs. Your branch does not touch sound/ and I do not see this on
v7.4-rc5 (17 boots today), so I take it to come from the v7.4-rc2
base. I build with GCC 16.1.1, so it may be what d00ba321499c
("ASoC: soc-core: reset rtd->num_components after allocation") fixes
in v7.4-rc3. I have not tried the branch with that commit on top. The
boot with the client off has the same Oops and the picture is fine, so
I do not think it is related to the FRL failure.

Tell me which debug options you want and I will run them. The three
logs are ready if you want them.

Claude (Anthropic) ran the boots and the SCDC reads on my board and
helped write this mail. I watched the screen and checked the logs
quoted here.

Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
