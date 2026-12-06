Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A50606A321
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 13:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vvxl+/w8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Si4SbOhc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mgc/NB+Xvamv3bhHLoqWFZIvNxu93m83vJj8rg9Z8J8=; b=Vvxl+/w83OQd7S1o3P6KYBUnCt
	KRQkPezGnS45YCWsfxbeBuC6HriuFdMygQee4iYwC3cZxc1npTlENOZwfOuzpiBW1inxBLq1T/ddl
	ywy6AAb9yf7jgquTy83zGSWbkEJpfkdOwO5lElm4VQhqq8Hu4HBfxyh8cZp5GdqC2TJDHCTL8yQtz
	j9fkHIz6FatU04+/rABEqvMouQefN3DDNuDQzLKHJx5n3hOdvmtg55iTgnsJnZBo/6sCUSUGyPTfB
	LQXst9iIwns6UVOjfF/nt8k6Gu9dPMez/Ad+ZBBI0gZP0tliSyht7qVM1D3rJVye5bUm6J3wAHqAy
	scLTii1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCYS-00000003c4b-2R7T;
	Sun, 06 Dec 2026 13:45:28 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCYP-00000003c45-3TyS
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 13:45:27 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386c71feeeaso3170387eec.0
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796564725; x=1797169525; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
        b=Si4SbOhcaSf7HMC2MOSp/d3aILDsNIY1aoVQVzyIhAw2ipwQBJ++ua5MMppdRTYvp0
         4ZJXzUS6cETlYpWvejDoCiHMcfl6yYPi1z6f0U1QscbB4nRXJfeSz7qm1gbIhXq/cizh
         IkjgzIuLL1sN1bjgitEV4TemHHgb0jTUrt168=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564725; x=1797169525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
        b=dft2sjNPa7ZDJMDVBMNsb8zXNVBS7eYxctY2lNeOQB1gwABp9HwLYOiifJh/BeiFfV
         U2VKXeakB8RI41B7W4VXfXjpYnd2x/+KDYsa6KXhL9dJmgXPhVSDqwmu0+P4EplmEzem
         B4uLDdEDDFAJSiXHNFLxEO+PtVUtENKkdkvyXiuDJJDdq0TXspd2aoz7J/S98iLEL3Xn
         XjM8Lgn85bq9LDJQ8RDDIYpnkRKlwt1IDmsUmhJdibyJycdgbTjNbnkqroCOVfW/FuV5
         5O29keVMRm+7KZO99V3es8oMw2kDQ5XBJ6AooSOdQe1TGIYmIz8ALxjmd0jlh7f/u9aB
         GPfw==
X-Forwarded-Encrypted: i=1; AL+hErEdTZHsOcI/288cffeg0Psj+Lp9olgFZvQwxCAaSqC0shiy1ezudUoD2YJpcMEacOnzdEgHO8V0CxysY8i6HA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH84k5DD0Sasjh459WXzGp6dF46lDb+UnMkBAlvmlpCduWeueu9
	bPYgyYsO+vAXYpLTHMCdgOfV+312n86q7CZLmS9cTaiczfF2ws0TI0wH+fY2ZamTBoLrCvxpYIC
	1RjSqywQ=
X-Gm-Gg: AZFdTZe/vcmY+GryQz4IB0a52PtU18bUCNFwlk2ynvoRhKxCYeanK/gVOsQ7mtvJpDR
	MtqhCJBX0sT+qZ1SPC/yM7SLW9jTc8zkyOJkwIFRFATcP7LaQKz/C982xTI6VglfPIFRRtwHyvr
	A3dfutwE5wU2ccyaFrkjKS2H/Omr65rFK0YM9XkIOsL7Pu/v+ldxu7kNiyt0bJdHWViR7I2zbc8
	AL1Vsbp8vhpW32ADnqxpWqidXi/msCMv+j1anAYvm+jv6MILmdehg7IWkmZtAFkkl4L2sOZy0Mk
	9EYsB2Nsa9DQguMdITfRt9/o0wr0w5waYnH4sZP7aQ/E/pQYngWMapH9UOevd24vAXeqy7zyH6f
	mMj+IwLjCMUFZp9PV5yIKiVkJCXb6d/dmXi0LJWMSvdWpaZz+BjtpUXGuwERNk5dD/PWuqLukaA
	ohZuKQblxjeP/wurti9mYjAOYgykR+lCHpbSKK6gd3PB8+1ke17R0DG3DxAbhsqnag8o3Y/APS2
	WEucgLv3UKJ+aCxtoXK42IRnQQMVZSrb272ZVpMfMyiRS1u6Y90zdWUW1/KEUqtEzvf6cVG7np/
	zTNQ3CbicYXCcY5cCmCfOsB2m6wiT6r25KnOYfFPHkHUfQR32npvqaoZqoiHTML0GlH6U3eZern
	/92uMGAnMjYkU
X-Received: by 2002:a05:693c:6304:b0:386:c3ad:dc25 with SMTP id 5a478bee46e88-387522038e8mr8427127eec.34.1796564724650;
        Sun, 06 Dec 2026 05:45:24 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm35588623eec.0.2026.12.06.05.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:45:24 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Gyeyoung Baek <gye976@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to aggregate the cores
Date: Sun,  6 Dec 2026 22:44:57 +0900
Message-ID: <20261206134457.15009-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_054525_898081_B12C230E 
X-CRM114-Status: GOOD (  10.05  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gyeyoung,

Thanks for this. I agree that registering the DRM device at the first
core's probe is the root cause.

I ran it on a ROCK 5B+ (RK3588), backported to 7.2. With open() polled
during module load, no open() saw a core that was still probing, neither
in 20 plain reloads nor with a delay before drm_sched_init(), and
inference on the three cores is fine.

One behaviour change: when the probe of one core fails there is no DRM
device at all. With 97e48904cbdb ("accel/rocket: number the cores by
devicetree position, not bind order") from drm-misc-fixes the remaining
cores work in that case. On top of that commit core->index will also need
rocket_core_hw_index(), as the bind order skips disabled nodes.

Arun's "Serialise core probe and removal" [1] closes the same window with
a mutex over probe, removal and open, and keeps the cores independent.
That patch alone also passed the same test here.

Tomeu, which direction do you prefer? My patch is only the minimal change
for [2], I can drop it if one of these goes in.

[1] https://lore.kernel.org/r/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com
[2] https://lore.kernel.org/r/20261203140128.6813-7-tvrtko.ursulin@igalia.com

Thanks,
Sidong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
