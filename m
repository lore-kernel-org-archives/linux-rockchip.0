Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5336E606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 21:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MLNlGvBl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=BLDzrzaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ua95A7eX5LBVfA7L6FYx2WAEQgJ2l9Pya6D5TWRTzQs=; b=MLNlGvBlCC9lx4ktOrH5ROmU5p
	hUWtShrFCgW3QALOhOtkwVezRF/3qRhm1fqTeA/lsAYhe4QgobVj/V0EQkDc3ylFI4nYIaFA8CnK4
	rlfsmox8pcIxexkfcKF++Fad96eSB/PB5k0nMfXvHgau80qZfmmVgkj/IvjI4Rn8PbV+SBjuSp0VY
	bzvnv1QEXvDsMC19feP5THRqy37/8ClSGUTCVKHlZZg5jsENWRS3fqciwTIA9yb8MF5PPYJUTgBhj
	v8K1WQSujMQ0BKAWc8SV8a/Hr0YHBo/3kEiqGtwgUZXWd6Eha7JF+cXTgrMdyHDO2lTzqdvO+f1Xg
	NdsO8G+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2WT-0000000ANPh-2Cnr;
	Tue, 08 Dec 2026 21:14:53 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2WL-0000000ANP1-3DZd;
	Tue, 08 Dec 2026 21:14:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=+d77q7Q9LO0eeUtnc1mlTA1OQa1OC2fH72Gh2r4IfJE=; b=BLDzrzajK6SzbJ4E+6XBU4fzFc
	xHvIdKNsmexS6UNGUGTQdWO6h9XDml61mC8IAZlP15wXyWcXRhfPL2LgC/c3sDINAtHRhNRJT08SZ
	9ls8UzbgAEquOwSNI03mH1LcUyDVWHYfKMi/OrqACb2DNzB+hO4WW2jrWvvS9ooFllupUIArpu0Vq
	ALl9Z58S8hGW47Pyb0CW+mgSt3/MqycE4dX9PbzfypwAL49W0PbNt3eHe+NFxb8FpblklclzCmlF1
	noRz3+/Pe7+CO2h2lljL8QCPi5JwN5Libp30BpK9c8X5d3FzRWusCf0LPqn5ebMN3AiAngNaJxTJl
	cNdESEYw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Mark the Orange Pi 5/5B Type-C port
 self-powered
Date: Tue, 08 Dec 2026 22:14:29 +0100
Message-ID: <yzPOIsQWQ6itBhxOQ6fCWA@sntech.de>
In-Reply-To: <CAEy9hNXiBRaj-JtjOAy4de_BQV1jAKUjUCkYzSpksu605HTNZw@mail.gmail.com>
References: <20261112-opi5-typec-self-powered-v2-1-751906d65b70@gmail.com>
 <lAAxUnzGTXWSlQTm8PmFcg@sntech.de>
 <CAEy9hNXiBRaj-JtjOAy4de_BQV1jAKUjUCkYzSpksu605HTNZw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131450_226030_DE272635 
X-CRM114-Status: GOOD (  14.59  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpBbSBGcmVpdGFnLCAxMy4gTm92ZW1iZXIgMjAyNiwgMDg6NDQ6NTYgTWl0dGVsZXVyb3DD
pGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBBcnVuIEl5ZW5nYXI6Cj4gPiBBcyB5b3UgZGVzY3Jp
YmUgdGhpcyBhcyBmaXhpbmcgYSBzdGFsZSBzdGF0ZSBhY2Nyb3NzIHJlYm9vdHMsIGRvZXMKPiA+
IGFwcGx5aW5nIHRoaXMgYmVmb3JlIHRoZSB0Y3BtIHBhdGNoIGRlZ3JhZGUgY3VycmVudCBmdW5j
dGlvbmFsaXR5IG9mCj4gPiB0aGUgZGV2aWNlPwo+IAo+IEkgZG9uJ3QgZXhwZWN0IGl0IHRvLCBi
dXQgSSBoYXZlIG5vdCBydW4gdGhpcyBwYXRjaCBvbiBpdHMgb3duLCBvbmx5Cj4gdG9nZXRoZXIg
d2l0aCB0aGUgdGNwbSBzZXJpZXMuCj4gCj4gV2l0aG91dCB0aGUgdGNwbSBwYXRjaCB0aGUgdEVy
cm9yUmVjb3Zlcnkgd2FpdCBhdCBib290IGVuZHMgYWZ0ZXIgYSBmZXcKPiBtaWNyb3NlY29uZHMs
IHNvIENDIGlzIG9ubHkgb3BlbiBmb3IgYSBtb21lbnQgYW5kIGJvb3Qgc2hvdWxkIGJlaGF2ZSBh
cwo+IGl0IGRvZXMgdG9kYXkuIEEgbGF0ZXIgZXJyb3IgcmVjb3Zlcnkgb3BlbnMgQ0MgZm9yIHRF
cnJvclJlY292ZXJ5LAo+IHdoaWNoIGlzIHdoYXQgYSBzZWxmLXBvd2VyZWQgcG9ydCBpcyBzdXBw
b3NlZCB0byBkby4gVGhlIHdhcm0gcmVib290Cj4gd2l0aCBhIERQIGNhYmxlIGF0dGFjaGVkIG9m
dGVuIGZhaWxzIHRvZGF5LCBhbmQgSSBleHBlY3QgdGhhdCB0byBzdGF5Cj4gc28gdW50aWwgdGhl
IHRjcG0gc2VyaWVzIGlzIGluLgo+IAo+IElmIHlvdSBwcmVmZXIsIGhvbGQgdGhpcyBvbmUgdW50
aWwgdGhlIHRjcG0gcGF0Y2ggaXMgYXBwbGllZC4KCnllcywgdGhhdCBpcyBwcmVmZXJyYWJsZSwK
CgpIZWlrbwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
