Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A607D606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 09:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=crR20h40;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBIAyQ7P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:Subject:
	Mime-Version:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=ZEtEhMPalwfzegW56awFlI5vw+OZ4oDyQfzQBFVn1Bo=; b=crR20h402/O8Kf6ZesVDtFRAiv
	FwLQgKyWqP/HlCwt0nDcX7KCs3wJ7B/oK1s+wo2a6Pn0wMHWyAMLzAsHX0kZUyNpo32u0394sMiYH
	2zgqDQtXHPr59aFMNbCEE6NjBnVf5sXKxTDwOB+hLXUL+6sIBPWVhfa7ch5CLRTli0IZSgZ9V9Gx6
	gjLOUKv9C990beNKDqjtt0OeBu6dGz7H8PyvNiQ3xq2rLOQFKoLeTc1CBtYvLbNZc6f7zQKzdjX4w
	UOZR9COfX/+ZJF8/AxdJp1dqwdiTtLva2nHu0bWbV4BUhZp+uihrMtf6r1Zif7vwZgLXi7nSp8eJs
	twzGeVSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbM2-00000001lvI-0E5F;
	Sun, 29 Nov 2026 09:37:54 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbLz-00000001ltm-3CLn
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 09:37:52 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so7919647f8f.0
        for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 01:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945069; x=1796549869; darn=lists.infradead.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMTOApD88tRM1k6pIrrWrijxGCoPA9Dd2TMu+ZWu/IQ=;
        b=aBIAyQ7Phuor/RKu2FDyPFHVGCj6QCE4FKGzeQvLUQ0k+5gWcHQ/zdkALmoq9bGukr
         baa2/7dmYOwUcZ2WymhgC07UPLM3Mbd2JtI8JIAnHjY3pfP6tGU7D7984FNcyrEPgkmW
         yGYWLLvRRR8LXrRe4w94LAoJiySvLWlmldYifSA0VHJ1Sv4EPiSREN2pGFOQyjLQelO2
         JepwmRf7Btf5+m8gDzgzcr570cyw77VezcwGttyfVKzFYVCqL34QO/UMdyKFtvk3PqeC
         +atlQAup4XTIyzzwiIiNC+VBiwU0YBsrHG3Nl4qUHBCbDsR5/SrHoEkbBW0QyKJaNsWq
         KQhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945069; x=1796549869;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMTOApD88tRM1k6pIrrWrijxGCoPA9Dd2TMu+ZWu/IQ=;
        b=03+bjEGPBL2r4coT6KsaFIuFwGzJ19YmZi8P1poFXZfGa/xA23UY+S8IuwoGZ3miBP
         zLC6YJjwZa5NDGZUhius03vJCk7ZheXP20zfaBx6BKp6rk1Eu9QjE5Nx3kTDKqRKprhf
         yYgN24Y378T2eeCx+gSMsOIQ8XvDEa/VoSucWY7t5pAYKUtsHmzJDUyuHtBHaMRhEh7C
         OAPdpV+DiTOz7UF5JGl2T9zFH1uLGQmoL9w+FsnLaefCOQoWrd26oeoHk9BmtCZWvaHF
         pgQHrROzv3fqrTGz/ZOM8tG3kUQ/tv1qZ9rYR+gS/U/bWFz5mZlkANTmmojf1b2tIpYd
         6AeA==
X-Forwarded-Encrypted: i=1; AL+hErHo2E+wc3V+OdUU8Ux9yEU+v2k3AS45d0Xr1KxAR66zZDPNnTzyKUnIdxNlInlwrxrO+o126yNYR4PFQrnhTQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8GT3gMo6E7hNeUfzOKLAZgqyVYsw2m3VlkeJwxcQ/topNnGa/v
	UIwg7YtD5x0dL15N1w+wGEYpZiQHRLXlkce8EvHEBP4rtMjdEnP3L94OD6Ze8Ks=
X-Gm-Gg: AZFdTZfnVgZmBUB+RtmYPP9FjvPOEZan1Pi6ixnOT3CwoTObpe9i/hntdxNR15FtYys
	0a1lkzC3w5y1k9BCGLJJS6MqcQW5Rljp6jesLy44Nsbz0DVGgt+SFvlNtqP7fTCrRiVpHR1DlWR
	lOxYoY83jH6YYrCHxrHmwJ8OYMSzcSaSb5SB3jc/d1Rad09dz6febYJAAvsl26AHQfRJNhuujjo
	ILVs0ufhmePFTQtdvBXkIzlXKalVZDuP8ckij/HZ72lvgK2mryqEcx4rY9oKmed9JSjbjxj29dZ
	KfPFHFemTvlCghB7YEin6J7/qR4CeRgifMPP344nVQfzNv0p2VYdO1m2yVGan4qelYtW6DzeqdH
	LPVKgycxb02UkD2i2ej0sTp67YfXftutH9PtgoazbqEJqt4SYyPjwPxtUd1BO27WCc2KExKyfPH
	r21mkzl2/Ul/PxtfLLr2htQuofWzqc/4XCMT8u3AZWUf2WqyjhepKqzELLUCQ8sN1xvOOvqTd2t
	QMAF5wRCx67azq5H8QgAY4nAq0cCakR8ijiT5KXtuRP7XuJRFXIrAIFUXNRNZJkjbREIn6Upgrt
	e47voy8xSubmAm/wkCanvxSIR7s0hYC/2RyltRewZvZDp3qXbLZxQ8olmIK8vgcE3XSg5LMA4RP
	11oR9
X-Received: by 2002:a05:6000:402c:b0:4a3:41e1:9d16 with SMTP id ffacd0b85a97d-4abb19c05d0mr58173523f8f.25.1795945069290;
        Sun, 29 Nov 2026 01:37:49 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.37.48
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:37:48 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: rockchip-devel 7.4-rc4: no HDMI signal on an LG TV, fbdev client
 involved
Message-Id: <780DED67-E098-4F6B-AE69-36BDBA980F04@gmail.com>
Date: Sun, 29 Nov 2026 10:37:37 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-rockchip@lists.infradead.org
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_013751_844559_855ABE8D 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On a ROCK 5B+ with v7.4-rc4 plus a squash of rockchip-devel at
98ed5f9da2de and my board patches, HDMI0 to an LG TV stays black at
2560x1440@120 (RGB 8 bpc, 497.75 MHz TMDS). The HDMI files are the ones
from your branch; the HDPTX PHY differs only by removed dev_dbg lines.
Same board, cable and TV work with the July branch (21fb387f5888, on
7.2-rc5). Plain v7.4-rc4 with the same config and command line also
locks at this mode.

Most boots log:

 rockchip-hdptx-phy fed60000.phy: invalid hdmi params for phy configure
 dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
 dwhdmiqp-rockchip fde80000.hdmi: Failed to set PHY FRL rate: -22
 rockchip-drm display-subsystem: [drm] *ERROR* FRL LTS:2 configure failed: -22
 phy phy-fed60000.phy.6: Runtime PM usage count underflow!

One boot had an FRL LTS:3 timeout instead. Later modesets look fine from
the kernel side (TMDS, scrambler enabled, frl=0x0), but the picture
does not come back, and 1080p60 on the same boot gave no signal either.
Reading SCDC from the TV in that state, status flags (0x40) are 0x40
and scrambler status (0x21) is 0x00: no clock detected, no channel
lock. On the July branch the same registers read 0x4f and 0x01.

Booting with drm_client_lib.active= and nothing else changed, there is
no FRL attempt, SCDC reads 0x4f and 0x01, and the picture is there.
After a switch to 1080p60 and back SCDC still reads 0x4f and 0x01; I
did not look at the screen for that step.

I do not know which modeset starts the FRL attempt, nor why the link
does not recover afterwards.

With the changes up to the current head (18db57aaeb6c) applied on top,
the log and the SCDC values are the same. I can run patches or collect
more state if you tell me what you need.

LLM agents (OpenAI Codex and Hermes) scripted the SCDC reads and ran
the boots on my board, and Claude helped write this mail. I checked the
logs quoted here and looked at the screen myself.

Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
