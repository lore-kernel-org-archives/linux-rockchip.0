Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A65606A325
	for <linux-rockchip@archiver.kernel.org>; Mon, 30 Nov 2026 11:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0U4BkW3T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUZMylX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TQu2oEQ8ueBdhsYPXIPJ9C/WRMzdmjEZKdx/Dx9aEk4=; b=0U4BkW3T4f8QWy2LLO5JOzB+T0
	Gk+NeT82hUo5GtqO5zQsHQv3jB9+TJVCMlaP8XbXpymyo9FD/nNP8iEWaVMlVDMrklG32rQc6+9ad
	qFX2qC/5RkX9mUZ0vpuKl1LwMs8ZZbInulBDDTHmOO6j+mBb3olPkEs9/qbk1JTUa8kVoPy8FTQcA
	LJKZG552DChDW9rKFjp/AGjxMtIP2MLujJFlA/ZjN3UpKQWmMir3K5JK2cRnUEgZPwE/SfG86bqde
	0XEcNI0zsSHT5sP8923a9EKsW6OM7BmJqzftyTspZJ/pw/L7fO4/H1XfqETH4yId9WCsvR7qSNLCP
	MxUi32SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzJR-00000004HaX-1VSW;
	Mon, 30 Nov 2026 11:12:49 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzJO-00000004HZk-3dpb
	for linux-rockchip@lists.infradead.org;
	Mon, 30 Nov 2026 11:12:48 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so93706155e9.1
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 03:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037165; x=1796641965; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
        b=aUZMylX1+Jl2aN5Ghq+M37bi75uItzDKDTcw8WUKmjlor1OEN3DZeUPyM+5oTz4PR5
         BMJbBLYb4dii2/6RuIGks1e6CDY4LIfRAtBpQd4ldSLxS+kdYMBd1AnOWYjEfKl0a5BT
         RBcPTVlZoJDEn0sXeF+7+OMa4c2ojaZKNwX4x7OvMNJNTd+yVUz7+CW/Dt6c7Lr8td0b
         ZwuL9CMyFZYQqsv0SuTgQ3iUWyqj5xpjYLBJr767m1arQ5PyasT8QFIxuSgiyxwj2r50
         tO+f0yS5QD+VtaCeOF8s9vlQB7L7BR9DR6nnP98sFO5efmcIdof5fY2A0B8EVAdMM0K2
         baJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037165; x=1796641965;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
        b=m2d9POSO4pWOGc5Lo/Lgxx6YfRSfkQ+rqeSjROGUdn2byZv9ZYeMBSwWuvLX0Q5QkR
         JL6/rIt2FVqmFAuVXDGilzUVJROqJXcBKruJ8nfgcv0AzU4S9RYXeqhU2BpWAe6zIDKD
         qBGrwJ7qhkPqeExheeRL3XT+wCDRQaoLtjxwF49SpEXYH/qk3CffHnQdmc79sAvk668Q
         YGCQaKpmp1E3l3SxKFt17tr2sY03v6QR2PRa20BgLEt8kKOpXVlTObwZULSG5F8bDikC
         W3Oc/52OxX8BbwRRgWw85QPHdvaiQQSzTwKLBvEXQPd98gkHiOlel0WYYWehQxjNTqPm
         8juQ==
X-Forwarded-Encrypted: i=1; AL+hErHdOPZuqB/bWvCvooH45qsjwSJ1e6+mfEtfpn0mRSzcoeV7czDak9rsYGSxH7yl9Bdd2qNGe+y2SXkadn/mUQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+CeQ+ya3KXrUcW2ePeWB2HejSN0w5F5uxkiDrOUX85MLqdUjg2
	ArbvCBjcZLGN8JuC95NuIOC9JTQMp5mXMYiVNY21BPlTeCc0Q5l75lE=
X-Gm-Gg: AZFdTZeQevjLjhBXYFFjtkT0hztOWEDVLhCQ6ulZfTLkraEjzHkMXV1aPdNFlnxG9SR
	pX9x/Z4DTVQGQTQ7FjBoXrGYocH/jp3l/X9MhrHwPHCeL7wrWE/TTKK92Wn17Hob948S3qaQW9L
	tlqVELvMpBnPHkShgy21Gks0k+zB3IXL7BB5OzQC9oHSc/B5lZwovDZZEH3sDFwL2HP+hadeg9j
	b2F8rqYNAe02AK/SsGxf4WtwQE9cfp03ElX/QvJ/tJy4gQROjiIuge0pCzyz5qJSn7M9qzDGdq+
	FagFvl9L4lWx+QWpIm7xZIkASfF+0uQWFJ1AsolQ5254xfSxcIC6c3zMTa54N2kgm22bC6atFNT
	3j147czhYP9CeXDE+d5NtYMV9S3Ih0EY11DaupOa7FcxlN2R6W7V6sbpdEUYtkgIPhmpxLeHbxD
	nbSf9E6AbFf84911tiyRYNOqk8U5oRS020oP37Foh65jL+FfjkRzMN3X/TWNbSNZb21fMpFYYWA
	ZkQVd/un0vVnBML50d93E97PRPVRzVvGpnUrIBr8v2CuIDVLLbesXOlXnT5pM33fRNkhaU/wETM
	/XlhQ3TXTaqvcjS9SnCtFFZ7DU/qKz/JD83yluYX1LvB2BtpcO5OVpjkVp95TXiD7xBGRYtlgcP
	vyZy7RQ==
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr614522255e9.17.1796037164772;
        Mon, 30 Nov 2026 03:12:44 -0800 (PST)
Received: from smtpclient.apple ([151.35.252.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm70131340f8f.59.2026.11.30.03.12.43
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:12:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
Date: Mon, 30 Nov 2026 12:12:32 +0100
Cc: Lee Jones <lee@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Message-Id: <A31CE74C-6AD3-4884-B0BB-F1D7726B283E@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
 <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
 <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
To: Shawn Lin <shawn.lin@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_031246_923116_D6FD6173 
X-CRM114-Status: GOOD (  13.18  )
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

Hi Shawn,

> The CRC error case may come from the abort command which didn't
> disarm the watchdog. Could you help test the patch below:
> 
> https://lore.kernel.org/linux-mmc/20261123191703.179283-12-lee@kernel.org/

Tested on the ROCK 5B+: plain v7.4-rc4 against v7.4-rc4 plus that
patch, five boots each, alternating.

 v7.4-rc4           "Data timeout, state 3" once in 5 of 5 boots
 v7.4-rc4 + patch   "Data timeout, state 3" once in 5 of 5 boots

Tuning succeeded in all ten (phase 59, 69 or 70), 36 to 70 ms after
the switch to 198 MHz. The warning comes 0.4 to 2.5 ms before the
"Successfully tuned" line, and there were no other mmc messages. So
the patch does not change this warning here.

The message points the same way in all ten boots. dw_mmc prints "Data
timeout" only when the data events are the ones being watched, and
state 3 is STATE_DATA_BUSY, so the request is still open and waiting
for data-over. That is a different case from a watch left armed after
the request has ended, and it matches the one boot I traced earlier.

Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
