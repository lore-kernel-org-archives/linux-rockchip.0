Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272DC606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFxHgiDG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5pinpRz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fv+vUXSmx/nGMJS9CXQwe0Of1QwJfL9diK7x+nq9KGc=; b=PFxHgiDGRlhMTuVD+5scPgJkRG
	Cuk+GP9onihe1ZPhpvL7OpiukH7Q+KRKu6JsuAtBIyo6Z+GUxf4UaQsE0StNXHmLFavgDLSq/D4+z
	qSvywXvgS52STykoxxeK7hZ3JzdivpBahrbbaF+cjiDc2ZFKLiPng3RVepErfrMahT8zHurBJegrr
	IP3mN48dvlu8k/h9I0mG5+wYdj73weDzwe5SIK9jCqgfMPZBAii3avp8sthcbNcIWl2GLom8YUO0V
	YC00Uk6UPadMZwqYDCnJHhGOsDr+jScn83KEXpvVJcbC6wjRcB0kRM5/8cHvWhcYbKJWX95tYJoAA
	hkvTxoAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdNj-0000000F2IL-1jJh;
	Thu, 10 Dec 2026 12:36:20 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMs-0000000F12s-1W5K
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 12:35:33 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-389abda70cbso2768788eec.0
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 04:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906125; x=1797510925; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
        b=s5pinpRzOXTMTXkebky4ZVQfuV1JBNeHWQ/nt1oNtKFHE6CfTGcRmBr5ajXdv7BSsq
         8byT28jubfrqR+NUiVP4lcJxYF50J2EyAvl1UBghfjw/LE2s03IZxjoNlfNUUhp7GEvD
         PhZu0x7AY7Hf2jLmj4l7ei1xKnnUFi2WQaC8RppkGzHeyF3sxlF8fa/d1mE/kzhD03hi
         3f5tGndgJuiPHLA+IoFkxgbuumzM0+vsnvnc43qAYDLvCMnqPyC2tQpmSSCbDoHNPph0
         XUuRYw1u5hSoy23+aWZG+Qub86Zt33xd6TpFNmetBMGRdUmE9BW58PxzX46Dbis/7BE2
         gejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906125; x=1797510925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
        b=FANb7LcbsUTeLiV4xxcN3ZsDEnfPEE8Y8Mh12Vd9IZ0/5/9sMw3Uuhjiy5GkjkOtiJ
         Cw451T+7jPCMuAJJODOrBbB7pxZk2Yqy9rxvYULeMWuEbr0Z4VIFBMsEUlfdel9cEvBe
         0y1Twn1sFpMBKcMSI03Cd2ExXU4zgTvQz9+MYtYfiMvxT6HWZA9TdGkuKoKp0sXp46mS
         ofJPU8f1Q3TSnQ3UbQ47KCYCcoXVOCl04cl09Xs58358RxxS8AnCs+9RabSB+gzBrugo
         aWotoCjDGW2/t3HBkhnGHAIcmNeanHLDdEYmnaEBQe7CaElmmgx2cIN7ZNiPzJHMSlBi
         J7YA==
X-Forwarded-Encrypted: i=1; AL+hErGF4eGSlcDRc/eOn2eXdE8X9Sw0mb3Yd89Lhi+FSpEKpsJfJwRKDDjA45oKRJQ4tq21JA/p2GVfAyQdc7+6Nw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFkzz6d5KuRZUtoGi8LRor0NLOq7uMCBg6kMvyjufGSd/UIyUdr
	Xtz48XRIqhYY/nf8cyBw8ud8lEJTipVtMQbWkv4YMoT/JZUEKbSRkyJRrdoIKIwD
X-Gm-Gg: AZFdTZf5n7km33HYCs1oc4a0+mn2NEgIRGF8KGBPeUUnwgW5XZbnS0uGFN80C7yTOGq
	U20blOvwVCDAN8zhAvg+T1FdZ8/vWf1APz1LTSCLJwPYQYJnvdCRTjEGPhETqIq5K/m80lmnGah
	2ZJpIFymngVoNI6E7ub03hiMOCvtlZXcnpgemmB7Tye2MsPILVkzTlulC5rw/bz6Mri7pR0aJYE
	fuBSQWTfOW+ia9RmKhGarZbBJXT/Z132/hJEIqvsmP1VbrB+ANyfL4ZtnFXqH9KEUdc+BUS0o5G
	4Mo0sBcZA6MDJZMeaheWJgawILql2hUrCaD5fe7FluDAEXW29c7i0uzKe0KuMRVYhc0mGdwnz2N
	V0tK9GvxfH/Iczaowqkppuoid4urn0arVaeb+CjikB6ki0J+KWSXeWANDUQcHWNnudQFZl9aBH0
	4ThRh+t7Y5fOfi8tPZhjgidPoiIIpWXZD1b5qSXXfjZMTX2vNoSnhGyulug+FTUQV/dA+x9qgeK
	+ltVSGQ9n+kP8iFDdqz32PvAiBFuTxTsqWILoI26VDjxbOegrSVZVHFRH/8eDvkiZd3kIOu67qL
	o7XKa1eWVjJ8xASZoAuj1jW0DIBeUEVCtWmFr/N7xA/8/49eLfTKTcSCqUWOkJvrL1UJI4xZ414
	WF61h2zRl0vR8e/YyxuHq1A==
X-Received: by 2002:a05:7300:42d3:b0:386:319b:fb0f with SMTP id 5a478bee46e88-389bc6597ebmr6158876eec.38.1796906125279;
        Thu, 10 Dec 2026 04:35:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm17294653eec.4.2026.12.10.04.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:24 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Eric Anderson <ejona86@gmail.com>,
	mfd@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 12:35:09 +0000
Message-ID: <20261210123512.1471995-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
References: <20261210014155.1436295-1-weihong.guan@gmail.com> <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043526_448756_F5C1A0DC 
X-CRM114-Status: UNSURE (   8.97  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSGVpa28sCgpPbiBUaHVyc2RheSwgMTAgRGVjZW1iZXIgMjAyNiwgSGVpa28gU3TDvGJuZXIg
d3JvdGU6Cj4gV2l0aCBhIHJlY2VudCBjaGFuZ2UgdG8gdGhlIFNQSSBmcmFtZXdvcmsgWzBdLCB3
ZSBub3cgY2FuIGFsc28gZG8gYXRvbWljCj4gdHJhbnNmZXJzIC0gc28gdGhpcyBsYXRlIHBvd2Vy
b2ZmIGZvciBleGFtcGxlIG5hdGl2ZWx5Lgo+Cj4gU28gdGhpcyBpcyBkZWZpbml0bHkgbm90IG5l
ZWRlZC4KClRoYW5rcywgSSBoYWQgbWlzc2VkIHlvdXIgc2VyaWVzLiBJJ3ZlIHRyaWVkIGl0IHNp
bmNlOiBvbiA3LjQtcmM2IHdpdGgKdGhpcyBwYXRjaCByZXZlcnRlZCBhbmQgeW91ciB2NCBhcHBs
aWVkLCB0aGUgQ29kZUJvb2sgKFJLODA2IG9uIFNQSSkKcG93ZXJzIG9mZiBmcm9tIHRoZSBmaW5h
bCBzdGFnZSB3aXRob3V0IHRoZSB3YXJuaW5nLCBhbmQgdGhlIGJvYXJkIGRvZXMKc3dpdGNoIG9m
ZjsgcmVzdGFydCBpcyBjbGVhbiBhcyB3ZWxsLiBTbyBwbGVhc2UgY29uc2lkZXIgdGhpcyBwYXRj
aAp3aXRoZHJhd24uCgpUaGFua3MsCldlaWhvbmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1y
b2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
