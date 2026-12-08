Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F80606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cFqx0dem;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=a6Cmv1sM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PUFrTv+58zwWn0qxGjBlemSKkZOBHkxVhIGNa2j4oIk=; b=cFqx0demaFxumyhjJTfFCaX8Pv
	WqKXzEvJojb2FGx7A9HSgqUXkdqt3kp4C5uk6zieGGHS/kpHRKw820iDkviMpGLkIv2tg1djFjrDO
	8Tlc5jjpquZRtsSX6mPf9sf3iHSwDr3+kaUWvFl2H0pdEER3O8ESnuKBMDswbnn5zRFENx3QsRnk3
	CutkZWYQNXE4NO9jTgCg1exiTCEDISlGkSLeoXyl3UR7vfn74S9HzIN/gwu5+vdzIzArQ8o5Zi+zA
	gEj8dMpm//WxsgszpW5Vh6CDaGSwGfLLQZl3cw8D0Ia75rn4hIOI4iAlOZMTkB4wDJ0et5pzxSTxJ
	qsoyvpXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavT0-000000096hn-2Z6I;
	Tue, 08 Dec 2026 13:42:50 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavSt-000000096fd-3iIN;
	Tue, 08 Dec 2026 13:42:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=IysL/O4PGyT+OWN7jtBcGsdM1MhTo0NVu9IPog10p9A=; b=a6Cmv1sMHcrQKYJVtS4BgGTxsr
	PfIIFyXwWly4jIpF+D1fDb77bBFGQDeR4VsL/86cdhO148sNjehYtcAlVOkH4V+o/J1Xa9svjJ9Fe
	BI3qaZF6E33DLyrFEpJ4Ug6inbdYjRNlsF/kL2thajHbuvwCKJQbbJlmdGWOUnuQECFYoILG9rH0D
	5cxwAA+fU8AJzcFeoj+7zLQXGtEZXwMmaECDB9owmAopYXHXeTQKaff8et7Jm8UMh5GzPInt8DmLa
	0uF18QPvZFz+tG69cbt4LbhJDu2LB9q2tyhQOiDKdKvv3dWoSTvpVmjvg25BMf4tWW2WGOUzVM3El
	imkT/I0g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Takashi Iwai <tiwai@suse.com>, Markus Elfring <Markus.Elfring@web.de>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
Subject: Re: [PATCH] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Date: Tue, 08 Dec 2026 14:42:39 +0100
Message-ID: <vqW7ETBQSkOyGBkikYpOuQ@sntech.de>
In-Reply-To: <01ed94d3-18c9-4c31-bbef-f97b1ae35ced@web.de>
References: <01ed94d3-18c9-4c31-bbef-f97b1ae35ced@web.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054247_755062_63E4E6DE 
X-CRM114-Status: UNSURE (   8.37  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gU29ubnRhZywgMjIuIE5vdmVtYmVyIDIwMjYsIDE0OjQ4OjQ3IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgTWFya3VzIEVsZnJpbmc6Cj4gRnJvbTogTWFya3VzIEVsZnJp
bmcgPGVsZnJpbmdAdXNlcnMuc291cmNlZm9yZ2UubmV0Pgo+IERhdGU6IFN1biwgMjIgTm92IDIw
MjYgMTQ6MzY6NDYgKzAxMDAKPiAKPiAqIFVzZSBhIGRldm1fY2xrX2dldF9lbmFibGVkKCkgY2Fs
bCBvbmNlIG1vcmUgaW5zdGVhZCBvZiBrZWVwaW5nIGR1cGxpY2F0ZQo+ICAgc291cmNlIGNvZGUu
Cj4gCj4gKiBPbWl0IGEgY2xrX2Rpc2FibGVfdW5wcmVwYXJlKCkgY2FsbCBvbiBhbiBlcnJvciBo
YW5kbGluZyBwYXRoCj4gICBhbmQgaW4gdGhlIGltcGxlbWVudGF0aW9uIG9mIHRoZSBmdW5jdGlv
biDigJxyb2NrY2hpcF9wZG1fcmVtb3Zl4oCdLgo+IAo+IFRoaXMgaXNzdWUgd2FzIGRldGVjdGVk
IGJ5IHVzaW5nIHRoZSBDb2NjaW5lbGxlIHNvZnR3YXJlLgo+IAo+IFNpZ25lZC1vZmYtYnk6IE1h
cmt1cyBFbGZyaW5nIDxlbGZyaW5nQHVzZXJzLnNvdXJjZWZvcmdlLm5ldD4KClJldmlld2VkLWJ5
OiBIZWlrbyBTdHVlYm5lciA8aGVpa29Ac250ZWNoLmRlPgoKYnV0IG5lZWRzIGEgcmVzcGluIHRv
IGFjY291bnQgZm9yCmh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwv
Z2l0L2Jyb29uaWUvc291bmQuZ2l0L2NvbW1pdC8/aD1mb3ItbmV4dCZpZD0wYjUyMDM5Mzc5MDAw
MWExY2M4MmFmZDJjN2U5MDRlYzc0ZTQ2ZTc3CgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1y
b2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
