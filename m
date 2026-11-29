Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A32606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 09:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z9e/VVc6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVLxkkTu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nb40KzGlBRJHAsoQbh8xoraQSBvRn4s7YGzEUmgKeGQ=; b=z9e/VVc63RlxgJXsl6hMX2kF2t
	980l8IMcbSIT6Tdf+P055GtBjarO2ZyfRTGG6FK4stYoL8ZEyg8kK9SeqFPP27pbS/t04zjIO7q86
	CDaObsRlWfUMSlzcIRLH9xHnhiN3mYLxiJ3bg9PtYINLA/SyMhpnNuMiGIoRLaZwAdz5l6Yj4+5nz
	Ohjq42d+lLYY7wq5mobYmLOVQueYu5pTQDznhaye9AZLJFEgB17kf4eBnN0nt880ZnayqW3IAbLsL
	PZu47I8DTSmITCgTZp8bOytdgTKsRExC0HKGfkaueLGTOaIvwSIT44NnFgiY6b0wSrQna0kYX2ByZ
	la4yn/jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbMM-00000001m2H-12SB;
	Sun, 29 Nov 2026 09:38:14 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbMK-00000001m1F-10f5
	for linux-rockchip@lists.infradead.org;
	Sun, 29 Nov 2026 09:38:13 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48e47347279so5733983f8f.1
        for <linux-rockchip@lists.infradead.org>; Sun, 29 Nov 2026 01:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945090; x=1796549890; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=SVLxkkTuppCj9Pbv82O6psGjbpI7/i/2WQeFqpl4rVmLdJueGnAxQnkX6SxNxhn3O/
         AL4RMHPbZ+BazDDVDPNywW2bvq+1U9loVYfcNEyryhgRYn/wxgaI3EL4lfIZJUMzQM8E
         NR2mOgXKzIvnD9u/+T/jbJJaSQ5rfudyRj4FrKhGEdxVmaaPjUrk4tCTnRKTl6dVYGZN
         d/Mc8zaC/jmWOSfmZIG2eP1nSZU0nibVZSlzziBvZXDPynvuLvNcwUaKdP/1xT/Ma0x1
         IZ54ObVS6wKM4cly0TWZ0oc/LOCIQCCkE0EDjSX86xwR3SWfW7wS9aCpbZiIyYCTCoWD
         MbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945090; x=1796549890;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=PUoTGA2B9RK/D1Gbwqepe+Hhcb+BfMTKiMlFp7RadtwHvHHeAVCpTXBdHUjX0bxWwN
         fmbIFM3lEy/9AkrUz2BM+GBX2b7LNWXaO8KDIvn+74KXrCfqigrGu7sy76p+JCmlE9sm
         IeR/WXKSpEM/GVdO8eJZzzcSigZQWvkqjDsh/qu1TBaW48+zhl79Y8PgYFIfYBbOmSTJ
         vJsW/mVffZR0/vJUFVylurHlrPttJ4rVkYbYISFwU9aicV7Jq6LyghmSlKSJ9geKRsKX
         7pxegYLuYRlKj+jm7Nv0RBc9fQzCcwecfc6y3zWILvTppHyLZVqgDG7b3VP+XcTpHzvc
         IX0Q==
X-Forwarded-Encrypted: i=1; AL+hErH11zfABo8uvVeN5Q4QXt4z/7GEGEuAJoS8CH8ACflRl2trwCN/oIQBcTk1FYC7MB5Vc76IElKZnE/m3e3kfw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9T0eNMbZIRjemunh8LLEytFcl24Lcuy+r5szLzd9i4qyqHaCoF
	PsxTUPA90ZJ7cE0BdkwjlIK+oSrehYOBj3COvrMgsWdx0lpn2kIYRRg=
X-Gm-Gg: AZFdTZeL/RTuOpARYo5nSDwwGpwmz6tFv1eWAiUYPar5naqHjv5Ygb50tCM/KJNXEPN
	msHXIuIL9hkXQvVa5Kk1UTkVqQ2TtqdW+GQDAROx+eseMsqx0DUDskHVNekqRW7eJTAgX2ICgVx
	Us4VWmQZfZk+yMxcR6d026Kii3K4OVSPAB59BPOOvuXPEVtCQLH645kZtbU3/JHQmIIUkJ8Xv38
	IJwqiYCPnXK5HXL8Dh9eH4YESqjIscW/w7wsJ+8cjlGi1awfZWAD7YV0bYIg8HPRHY/V1ON8m7D
	iQLIGbR/fbZqdvHl2HyabVulW4mrSAd9KTYjcMLVKVnzNogdB8cNkG2/fXoqyNnJoOKWcUnYzMm
	NmonokzCusrpjQbxXL7xj5KH9rNxEToyZyb0IMXYDJsqOenW3WrO8w6X04J8FdehZZ+HwN+XENo
	KWnzF1QyNp5oPtOxPZmZFZXfqOn3wQqgL6tkyZJuy7pFPUmTUJ+fDI57d1N60jIzDlBp/fGr1jG
	DgsMO9cRtuf4Nn8yeqE8vL20JWO++YV47Rn+QP7bryEl8GFR2C+m7GgGczY/4SEHVjzedKOXMoB
	9tgREdmKozZUqQTQUOm+7+QUM72ZeBxG5OfmJiOsTJi+WJP8+BBXPoaHLy3EuQRy6NjNVzEPtN3
	+kZ2n
X-Received: by 2002:a05:6000:40da:b0:4b7:83a0:6c06 with SMTP id ffacd0b85a97d-4b783a06c89mr35574659f8f.15.1795945090143;
        Sun, 29 Nov 2026 01:38:10 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Date: Sun, 29 Nov 2026 10:37:57 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <5B034F4E-F827-4115-ABC6-2FD7FA405E60@gmail.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_013812_295518_CAF5B287 
X-CRM114-Status: UNSURE (   8.90  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

Tested on a ROCK 5B+. The tree is v7.4-rc4, where the driver and the
binding already are, plus Collabora's rockchip-devel, my board and NPU
patches and two unrelated debug hacks. With this patch unchanged and a
board enable for the 5B family like your 4/4, a 1080p60 source gave
12 s of NV24 video with no missing buffer (720 of 720) and stereo
S16_LE 48 kHz capture with the expected tones and no xrun.

Tested-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com> # ROCK 5B+

I can send the 5B board patch on top of yours once 3/4 is in, or you can
fold it into the series, whichever you prefer.

An LLM agent (Hermes) scripted and ran the capture on my board, and
Claude helped write this mail. I checked the result.

Francesco

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
