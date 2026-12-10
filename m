Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BB0606A33B
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9NYNH1o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCoucLs0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sx0hIxU2aalYxJBrd5NhLbWlN+1SqB8uXind4I26mio=; b=f9NYNH1oLCl6WFTIWxGTlcXkOf
	pginMHd6/NzjqRHuI1TeQdmqjyDc6jTI1HB5fGLPo6aZ4W8VOfdYchw/alPxEoS1mEQZF+ieBniG9
	EfIBdoin/McXBQTOSo0uFZLKXNBtX/xtiLBoCtpFGdnBXrynownoX+fQFlfBiD6GNTsJdWjVcfY8f
	4Cl76IcngnUvYP/cO6VvBBPBJ2TZI7qvSHp3VQ7v2n0e8bcl4P5O5KJrLAIX/uSLjRdi3RHL3CTTL
	t8BXlqGAaZNoPZtd2QPtIj6A4DSFVdmIwn18ErOaG9CYoy9ByXnziUwCrrvS+Tf/9p8NvTmddqTeE
	yYIzGRLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdlW-0000000F8tn-0o2A;
	Thu, 10 Dec 2026 13:00:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdlV-0000000F8sZ-0OcA
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50179627B9
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081D11F00A1A
	for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907652;
	bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KCoucLs0FxCgMcoWWyQkaaJZsdQ6l0PK20PKfPUo3MRaqpngRJpuG5trXiXTxzhis
	 Uk0N6epPDki8QTAfkvnCBZn5lQ0qDn+UbhR8OTSxfJ7ow/KD9FpwpXRpJck1PQJSfQ
	 Sw5mmLpE8M+H/I0wlw4MS2ksBAz7IFcQcH8wDPe3h6ihx8RAnBQo1nMAM6r5fb5s62
	 +6eBlTEn1gKXxKZs/tSsHusRtaxaXqEuaJN4ifnC+4dJBs8WUG5ZmYYz4zG/aGmpFJ
	 +BqOgcsXOTHex6ar6786a9qN3V0zJkPpp7QRWQQoin16ONJ785HJ4lPzV8YzrRyvAO
	 Kih0otMse6Mkw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso434808e87.2
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 05:00:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGHielqGi14YFm6uL5jxSB6kJI50R2J4Q2CiVPXJfjFC9s4hJFbsNOeqSfPRMQz2wZS4yBbTqPcrnLvKILXw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9fc0kFR70D4dwKddmfjiUBy9n1nOJZV7Y2YpxtZLW0zxIWy3U
	fiIQCxCct2glk8u00m9wXwXotsRD7p+MP+e3Kmen03R+rTwWHcMBytvpuo7GDnveg+m+Y9+7a56
	fQMQTr0eSHp8MKT58IqEywQgoYMRqKD4=
X-Received: by 2002:a05:6512:2207:b0:5c3:a01a:ef7 with SMTP id
 2adb3069b0e04-5c3b4bc61b1mr1484089e87.49.1796907650840; Thu, 10 Dec 2026
 05:00:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201113351.342509-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261201113351.342509-1-a.s.protopopov@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:00:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
X-Gm-Features: Aa3M54phuIBYz3Xhrwm9_hfdSWig_U0dJgk7ZpHgbVavikvUrz0AqJe6KfNsTv4
Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxMjoyMuKAr1BNIEFudG9uIFByb3RvcG9wb3YKPGEucy5w
cm90b3BvcG92QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFRoZSBzeXNjb25fcmVnbWFwX2xvb2t1cF9i
eV9waGFuZGxlX29wdGlvbmFsKCkgZnVuY3Rpb24gcmV0dXJucyBOVUxMCj4gb25seSB3aGVuIHRo
ZSBwcm9wZXJ0eSBpcyBtaXNzaW5nICgtRU5PREVWKS4gT24gb3RoZXIgZXJyb3JzIGl0Cj4gcmV0
dXJucyBhbiBlcnJvciBwb2ludGVyLiBCZWZvcmUgY29tbWl0IGRiZDIzMTdkN2I5ZiAoInBpbmN0
cmw6Cj4gcm9ja2NoaXA6IEFkZCByazM1MDYgcGluY3RybCBzdXBwb3J0IikgdGhlIHByb2JlIHJl
dHVybmVkIHRoZSBlcnJvcgo+IG9mIHRoZSAicm9ja2NoaXAscG11IiBsb29rdXAuIE5vdyBpdCBz
dG9yZXMgdGhlIGVycm9yIHBvaW50ZXIgaW4KPiBpbmZvLT5yZWdtYXBfcG11LiBUaGUgcGluIGNv
bmZpZ3VyYXRpb24gY29kZSB0aGVuIHVzZXMgYW4gZXJyb3IKPiBwb2ludGVyIGFzIGEgcmVnbWFw
LCB3aGljaCBsZWFkcyB0byBhbiBvb3BzLgo+Cj4gVGhlIGxvb2t1cCBtYXkgZmFpbCB3aXRoIGEg
Y29ycmVjdCBkZXZpY2UgdHJlZSB0b286IGl0IHJldHVybnMKPiAtRVBST0JFX0RFRkVSIHdoZW4g
dGhlIGh3c3BpbmxvY2sgb2YgdGhlIHN5c2NvbiBvciB0aGUgZHJpdmVyIHdoaWNoCj4gcmVnaXN0
ZXJzIGl0cyByZWdtYXAgaXMgbm90IHByb2JlZCB5ZXQuIFJldHVybiB0aGUgZXJyb3IgZnJvbSB0
aGUKPiBwcm9iZSwgc28gdGhhdCBpdCBpcyByZXRyaWVkLgo+Cj4gRml4ZXM6IGRiZDIzMTdkN2I5
ZiAoInBpbmN0cmw6IHJvY2tjaGlwOiBBZGQgcmszNTA2IHBpbmN0cmwgc3VwcG9ydCIpCj4gU3Vn
Z2VzdGVkLWJ5OiBCam9ybiBIZWxnYWFzIDxiaGVsZ2Fhc0Bnb29nbGUuY29tPgo+IFNpZ25lZC1v
ZmYtYnk6IEFudG9uIFByb3RvcG9wb3YgPGEucy5wcm90b3BvcG92QGdtYWlsLmNvbT4KClBhdGNo
IGFwcGxpZWQgd2l0aCBzb21lIGZ1enppbmcuCgpZb3VycywKTGludXMgV2FsbGVpagoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAg
bWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
