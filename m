Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56487606A322
	for <linux-rockchip@archiver.kernel.org>; Wed,  2 Dec 2026 19:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=caqDKFrz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aJkLYAqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G0PDEHzyWCxB6cNS5psGbIdRwByU5oXCUJe2Tg4p6oc=; b=caqDKFrzs2ABjYKgBOAZ5hIoxC
	uR4U1jLpRnWsor8qG9T7nz5eFQ0xbfB5WA41azByFirdWJG3cD+Ay4MkOLp8cLRkbWtbC/bCEJC/U
	a+xSdmp+KbPYlmQT4EoNNJqOhMCR6q1NGJU7FJdCAH1mn0DprUNXAVQB5CqfnpsED21tfAkRsxbRE
	RaAK3iHmbuog5qGpwB7JRR860CxdcKoFcOOqMmQ8o6p082DM10t5JCXBtfOLQqSmGQ5XpipPAeho+
	qn6O58fuRTNXsL/4/yxHiDiI5QElgVBsUnmwWAetAqGVJf4na2MmxG5gJmhkE8b5wdOzK4/T/nhll
	uji7twvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpca-0000000CbDf-3Fbo;
	Wed, 02 Dec 2026 19:04:04 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpcV-0000000CbCr-3js6
	for linux-rockchip@lists.infradead.org;
	Wed, 02 Dec 2026 19:04:02 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso19115936a12.3
        for <linux-rockchip@lists.infradead.org>; Wed, 02 Dec 2026 11:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796238237; x=1796843037; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=aJkLYAqxKTBdjEOkFH7IFqd/mW+DbEgEw4QU2FHmGzHHoLRrLZyW3eGOJQMSxlwGVF
         +5M0qvvgaDcNwu0GyZy0ZE2eNPozZ/07UxCzjJGldCmuXcxWhugtg5EE7CNuFq+RuXpx
         FFEyswAvFVFUSfZyvrAPZO92db1Fe2be/lE23TsU6m+SjeBSfQqSdtJwjgDrgTS2ULyO
         hccMXvmGc19r/1J8mA8+kcvdAV7f9zI3OYB+3bFgwBLjuUx/9VD4WY+vCnRWn2JZztnX
         wV0oadtp7ejM80MHmYGm0VTQK3T3lJgk9NiH++Dfhol+VFVefjwxVepa2hXiwReR08DV
         86Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238237; x=1796843037;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=IAcVzFmRFM1U2WMklrhk64d4enfBbth6pU520W+NM/yfYTbgLpaM4rbEZfYpeOq3dI
         QuvHSRx7Uqtg+LZg2RQX7jJBs/oI/i51X7021NvPY1sSlm9JMflvFsLpUHYoarBi+sAf
         s3n6QNUUUi0W4EKlvmloSqFUFoTbyuXIdyK0GT+eFqP23tR1B6qymBPzImDtdHm1eCV4
         oCrdrZKzvmIEBMMCJpXX85uOw/qb/NI0oHCbsIKDFN8jOvzrIJNOMI4wZr+AHLEmtmPI
         ODqzFKcFE519K9XdA0f737Cfmk6AxTsmfiErdM1I5hejmPVfKC1yBxsWAU6iE1Jdhgmm
         vznA==
X-Forwarded-Encrypted: i=1; AL+hErEllu4kQBtYtQ7d//E3c/nvNFwozKbk19/UFnZAf6nBVlyoBJ/Ma3zoclp7puz3lTHdZ/EkzOQ5H9ieppo6LA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9nonLc54dQWdRwzArqjZjuPCqUMVskGHmA6CHmGpaWKYTXasyC
	Bv0XUazcLSUaIrWE0dWRLsJ2FlUsvp8TZZiMSN3tudSkXVv5/0kxk1PY5zEicj/392LCg4baxse
	ORKSq
X-Gm-Gg: AZFdTZcB0FSIQ/QDJVHYi6qQZCkhnMIFlbnpblhkVvGnLoAlwXzApA0vi5+tXb0uGjc
	Om4AQJNfdJf5zxqFFf+SjwxDbXkigO1ufbTzpIyY7kpqf9hVXU+4DIwekvYIvWzkCg0rEos8wO7
	RyIy82prwz8QsHmAgVzWrVVSU1eLLzxVb9azdp+2+fFEHnZxQfjSLwL18T9RVCtwUerSA/hYxPf
	Y2fxsk2zKKALmI88o3uzbu5+nfRNmRIgVBkY7FneQzTsYdpkUF3sp0bHudiHabd6DHbmUcZEq1w
	lDg4kbQN+amPi58Q/05pnSAiAU4wFtOf26loX3zpCJ0CI3KcRJJgsw9E+DQhS9ePk+Kniy4larH
	vENHGVZa1XkfSGIb4KIatyPDLwppaJRGDA3iccxTBrVcuOwl41ZWEFkoiYhoesc1UYSJPYHaaGX
	QxNarNlSXLZzWxLu+FqrKY9wnxJAgKRQ3aqoFkaGFRXm7D1DRd4YF+ABgkMS68bKvlmW7qSFVTC
	Y809GFXU7zb1B09QeDDBem+o0NWMKwiCEEbl85bQeC4XA8Q6Hzhjb5Bl9nl0KalCbV+S1cZdqJn
	fJJvDGPx/mhyjNOagqRSV/ZmVpJ0PiJE+wjVfvY3dzoZ0AIfMwL+dpnt7tADClcj7mN8Ow==
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr2323916966b.27.1796238236837;
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1369261966b.53.2026.12.02.11.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thomas Abraham <thomas.ab@samsung.com>, 
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130145138.GB90630@joneslee-mac.roam.internal>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
Date: Wed, 02 Dec 2026 20:03:48 +0100
Message-Id: <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=889; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rbwLqRBFMNU7bcPH6+54Ny9ZEAnfGMh8E4lR+27hYKA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkC2VPtgiNfTlbLP5Qp0Cn85k1zrqHAkZcObgZBldv/v
 Eze/vpvRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyhYORYUWm0sEf+uf0Dep7
 vmrZijPt/9R+lmfK45ux65aksc9WimX4X3DvxEWemTv8J3CdY1Bo/KxTHMe3KexepVVWrcd2r7e
 /mQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_110359_978552_C0B9AEDF 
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMS0zMCAxNDo1MTozOCswMDowMCwgTGVlIEpvbmVzIHdyb3RlOgo+IE9uIFN1biwg
MjkgTm92IDIwMjYsIEhlaWtvIFN0dWVibmVyIHdyb3RlOgo+IAo+ID4gQW0gRnJlaXRhZywgMjcu
IE5vdmVtYmVyIDIwMjYsIDIwOjI1OjI5IE1pdHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNj
aHJpZWIgTGVlIEpvbmVzOgo+ID4gCj4gPiBub3RoaW5nIGFnYWluc3QgdGhpcyBwYXRjaCwgYnV0
IGl0J3MgaW50ZXJlc3RpbmcgdGhhdCBzYXNoaWtvIGRpZCBub3QKPiA+IG5vdGljZSB0aGF0IHJv
Y2tjaGlwX2Nsa19yZWdpc3Rlcl9jcHVjbGtfbXVsdGlfcGxsKCkgaGFzIGEgc2ltaWxhcgo+ID4g
cGF0dGVybj8KClRob3NlIGFuZCB0aGUgb3RoZXIgcHJlLWV4aXN0aW5nIGlzc3VlcyBjYW4gYWRk
cmVzc2VkIHdpdGggZm9sbG93dXBzLgpUaGUgcm9ja2NoaXAgY2hhbmdlcyBhcmUgdGhlIG9ubHkg
b25lIHRoYXQgd291bGQgbm9ybWFsbHkgZ28gdGhyb3VnaCBhIHN1YnRyZWUuCgpIZWlrbyBkbyB5
b3UgcHJlZmVyIHRvIGhhbmRsZSB0aGVzZSAyIGNoYW5nZXMgeW91cnNlbGYgPyBpdCBtaWdodCBi
ZSBiZXN0IGlmIHlvdQpoYXZlIG90aGVyIGNoYW5nZXMgZm9yIHVzIGluIHRoaXMgY3ljbGUuIE90
aGVyd2lzZSBJIGNhbiBwaWNrIHRoaXMgdXAgZGlyZWN0bHkuCgo+IAo+IEkgaGF2ZSA1OSBjbGsg
Zml4ZXMgdG8gd29yayBteSB3YXkgdGhyb3VnaC4gIFBlcmhhcHMgaXQncyBvbmUgb2YgdGhvc2U/
CgpBd2Vzb21lLiBDb3VsZCB5b3UgcGxlYXNlIGdyb3VwIHRob3NlIGJ5IFNvQyBmYW1pbHkgZm9y
IHN1Ym1pc3Npb24gPwpJdCB3b3VsZCBoZWxwIHdpdGggc3VjaCBxdWVzdGlvbnMuIFRoYW5rcwoK
LS0gCkplcm9tZQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcm9ja2NoaXAK
