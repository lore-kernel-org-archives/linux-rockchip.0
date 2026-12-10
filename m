Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D26606A32E
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 01:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=izi9S6TW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sns/DF7O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=atgfoPf6RnAc1b8ILC1SGzqY7OdjpxYWjpuAWvZDTiw=; b=izi9S6TWQzlhT7XWclXbElz9Sx
	d+pn4h/pk80ReWmTTGuIGs1brbcTi77QfdpjCOhienCgiyl4Rx0SQPSTsX37KBds+Eep4p7Uh8scB
	D/KegmOmwD77xV5pt8bOyTIsYXoqoEJbmnONuOaKf0vDi+rhIM0faZXs+2LmRHFs6g6zhpDZb3OhM
	fsKarLf65468mAXkcD6DfSaxevVOGqibgZ8j38tkUzKwsxUhsX+a7NBDk6lJikKhiTa0fWGJanP1A
	8J4qVyWzsoSk0EXQIMqfOEg+gLiIyyGOpTGLp/U3PkQbH48JIJZLzxJ/n2wT1/HQoCOuS7s+d9SVg
	fLBpowmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaW-0000000Db6W-1vSO;
	Thu, 10 Dec 2026 01:04:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaO-0000000Db49-2TAM;
	Thu, 10 Dec 2026 01:04:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 494FA442BC;
	Thu, 10 Dec 2026 01:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16CD1F0092B;
	Thu, 10 Dec 2026 01:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864680;
	bh=5MivPVNoRikgF/tLUnWHdXc3sT7+ZK8jGu6rOl20eyo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sns/DF7OVvANei86mcj0N+YEZLRruVH3ASvsXtLT+awAOh/AlZw+2x3bEQ4shKWRo
	 C+q6rehPYVrGcUQ743TT3BG7Dc+CF+3ltRsQfRfoM34O2R5LWjsukEXkeQJlr+ygqp
	 AmJiFDylJJbVlUWlUIwy8CQkkZngreqYiN++WJYMVhJjeU3luI34wE7McEu0ZAQCGg
	 ySdl8yL2/eLXQ5LaYZBhwpd0Ie45HZGvs1TkzdqVzCOjaYvpcNBGROHVXhEDyxHbzV
	 0A2jLSZ9l9HKlCZ64U0ePt4DbngtjqPz0ySDy8nkjP+Whcr5RhNUQ9hoyDqtNWJ2Wv
	 FWScseHY3u7uw==
Subject: Re: [PATCH net-next v11 1/5] net: phy: move irq_suspended and
 irq_rerun out of the bitfield
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev,
 florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com,
 shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, willemb@google.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 01:04:38 +0000
Message-ID: <179686467832.3148.5914697008573848831@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
X-sashiko-severity: Low
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
bW9yZSBzZXZlcmUKaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hlcyBvZiB0aGlzIHNlcmllcy4gVGhp
cyBtYWlsIGlzIG9ubHkgYW4gRllJLCBpbiBjYXNlCnlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5p
dCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4uCgpMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3Mg
Zm9yIHlvdXIgY29uc2lkZXJhdGlvbjoKCi0gW0xvd10gVGhlIGNvbW1pdCBtZXNzYWdlIGRvZXMg
bm90IGZ1bGx5IGRlc2NyaWJlIHRoZSByYWNlIHRoaXMgY29tbWl0CiAgZml4ZXMuCgotLQoKbmV0
OiBwaHk6IG1vdmUgaXJxX3N1c3BlbmRlZCBhbmQgaXJxX3JlcnVuIG91dCBvZiB0aGUgYml0Zmll
bGQKClRoaXMgY29tbWl0IHR1cm5zIGlycV9zdXNwZW5kZWQgYW5kIGlycV9yZXJ1biBpbiBzdHJ1
Y3QgcGh5X2RldmljZSBmcm9tCmJpdGZpZWxkcyBpbnRvIHNlcGFyYXRlIGJvb2xzLiBwaHlfaW50
ZXJydXB0KCkgc2V0cyBpcnFfcmVydW4gd2l0aG91dApwaHlkZXYtPmxvY2ssIGFuZCBhIGNvbmN1
cnJlbnQgcmVhZC1tb2RpZnktd3JpdGUgb2YgdGhlIHNoYXJlZCBiaXRmaWVsZAp3b3JkIGNhbiB1
bmRvIHRoYXQgc3RvcmUuIFRoZSBjb2RlIGNoYW5nZSBsb29rcyBjb3JyZWN0LiBUaGUgY29tbWVu
dApiZWxvdyBpcyBvbmx5IGFib3V0IHRoZSBjb21taXQgbWVzc2FnZS4KCj4gaXJxX3N1c3BlbmRl
ZCBhbmQgaXJxX3JlcnVuIHNoYXJlIGEgd29yZCB3aXRoIGxpbmssIGF1dG9uZWdfY29tcGxldGUK
PiBhbmQgaW50ZXJydXB0cy4gcGh5X2ludGVycnVwdCgpIHNldHMgaXJxX3JlcnVuIHdpdGhvdXQg
cGh5ZGV2LT5sb2NrLAo+IHdoaWxlIG90aGVyIHBhdGhzIHdyaXRlIHRoZSB3b3JkIHVuZGVyIHRo
ZSBsb2NrIG9yIHdpdGhvdXQgaXQsIHNvIG9uZQo+IHJlYWQtbW9kaWZ5LXdyaXRlIGNhbiB1bmRv
IGFub3RoZXIuIEEgbG9zdCBpcnFfcmVydW4gbGVhdmVzIHRoZSBQSFkKPiBpbnRlcnJ1cHQgZGlz
YWJsZWQgYWZ0ZXIgcmVzdW1lLgoKW1NldmVyaXR5OiBMb3ddCkNvdWxkIHRoaXMgZGVzY3JpcHRp
b24gbmFtZSB0aGUgd3JpdGVycyB0aGF0IGFjdHVhbGx5IHJhY2Ugd2l0aApwaHlfaW50ZXJydXB0
KCk/CgpJbiB0aGUgYmFzZSB0cmVlLCBzdHJ1Y3QgcGh5X2RldmljZSBoYXMgZXZlcnkgYWRqYWNl
bnQgYml0ZmllbGQgZnJvbQppc19jNDUgdGhyb3VnaCBpcnFfcmVydW4gaW4gb25lIG1lbW9yeSBs
b2NhdGlvbi4gVGhhdCBpbmNsdWRlcwpzdXNwZW5kZWQsIHN1c3BlbmRlZF9ieV9tZGlvX2J1cyBh
bmQgd29sX2VuYWJsZWQuCgpsaW5rIGFuZCBhdXRvbmVnX2NvbXBsZXRlIGFyZSB1bmxpa2VseSB0
byBiZSB3cml0dGVuIGluIHRoaXMgd2luZG93LgptZGlvX2J1c19waHlfc3VzcGVuZCgpIGhhcyBh
bHJlYWR5IGNhbGxlZCBwaHlfc3RvcF9tYWNoaW5lKCkgYnkgdGhlbi4KClRoZSBzdG9yZXMgdGhh
dCBjYW4gb3ZlcmxhcCB3aXRoIHBoeV9pbnRlcnJ1cHQoKSBhcmUgaW4gdGhlIHN1c3BlbmQgcGF0
aAppdHNlbGYsIGFmdGVyIHN5bmNocm9uaXplX2lycSgpIGhhcyByZXR1cm5lZCBhbmQgdGhlIGxp
bmUgaXMgc3RpbGwKZW5hYmxlZDoKCmRyaXZlcnMvbmV0L3BoeS9waHlfZGV2aWNlLmM6bWRpb19i
dXNfcGh5X3N1c3BlbmQoKSB7CiAgICAuLi4KCWlmIChwaHlfaW50ZXJydXB0X2lzX3ZhbGlkKHBo
eWRldikpIHsKCQlwaHlkZXYtPmlycV9zdXNwZW5kZWQgPSAxOwoJCXN5bmNocm9uaXplX2lycShw
aHlkZXYtPmlycSk7Cgl9CiAgICAuLi4KCXBoeWRldi0+c3VzcGVuZGVkX2J5X21kaW9fYnVzID0g
MTsKCglyZXR1cm4gcGh5X3N1c3BlbmQocGh5ZGV2KTsKfQoKcGh5X3N1c3BlbmQoKSB0aGVuIHdy
aXRlcyBwaHlkZXYtPndvbF9lbmFibGVkIGFuZCBwaHlkZXYtPnN1c3BlbmRlZCB3aXRoCnBsYWlu
IHN0b3JlcywgYW5kIHBoeWRldi0+bG9jayBpcyBub3QgaGVsZCBmb3IgZWl0aGVyIG9mIHRoZW0u
CgpUaGUgcmFjZSBhbHNvIGdvZXMgdGhlIG90aGVyIHdheS4gSWYgdGhlIElSUSB0aHJlYWQncyBz
dGFsZSBzdG9yZSBvZgp0aGUgd29yZCBsYW5kcyBhZnRlciBzdXNwZW5kZWRfYnlfbWRpb19idXMg
PSAxLCB0aGVuCm1kaW9fYnVzX3BoeV9yZXN1bWUoKSB0YWtlcyB0aGlzIHBhdGg6CgoJaWYgKCFw
aHlkZXYtPnN1c3BlbmRlZF9ieV9tZGlvX2J1cykKCQlnb3RvIG5vX3Jlc3VtZTsKClRoYXQgc2tp
cHMgcGh5X2luaXRfaHcoKSBhbmQgcGh5X3Jlc3VtZSgpLCBzbyB0aGUgUEhZIGNvdWxkIHN0YXkg
cG93ZXJlZApkb3duIGFmdGVyIHN5c3RlbSByZXN1bWUuIFRoaXMgaXMgYSBkaWZmZXJlbnQgb3V0
Y29tZSBmcm9tIHRoZSBsb3N0CmlycV9yZXJ1biBjYXNlIHRoZSBtZXNzYWdlIGRlc2NyaWJlcy4K
CldoZXRoZXIgdGhlIHdob2xlIHdvcmQgb3Igb25seSBhIGJ5dGUgaXMgcmV3cml0dGVuIGRlcGVu
ZHMgb24gdGhlCmNvbXBpbGVyIGFuZCBhcmNoaXRlY3R1cmUuIGFybTY0IG9mdGVuIHVzZXMgMzIt
Yml0IGNvbnRhaW5lciBhY2Nlc3Nlcwpmb3IgdW5zaWduZWQgYml0ZmllbGRzLgoKVGhlIHBhdGNo
IGNsb3NlcyBib3RoIGRpcmVjdGlvbnMsIHNpbmNlIGlycV9zdXNwZW5kZWQgYW5kIGlycV9yZXJ1
biBubwpsb25nZXIgc2hhcmUgYSBtZW1vcnkgbG9jYXRpb24gd2l0aCB0aGUgb3RoZXIgYml0cy4g
V291bGQgaXQgaGVscApzdGFibGUgYmFja3BvcnRlcnMgaWYgdGhlIG1lc3NhZ2UgbmFtZWQgc3Vz
cGVuZGVkX2J5X21kaW9fYnVzIChhbmQKc3VzcGVuZGVkL3dvbF9lbmFibGVkIGluIHBoeV9zdXNw
ZW5kKCkpIGFzIHRoZSBjb25jdXJyZW50IHdyaXRlcnMsIGFuZAptZW50aW9uZWQgdGhhdCB0aGUg
UEhZIG1pZ2h0IG5vdCBiZSByZXN1bWVkPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vbmV0ZGV2LWFpLmJvdHMubGludXguZGV2L3Nhc2hpa28vIy9wYXRjaHNldC8yMDI2MTIwNy1i
NC1waHlsaWItbWFjLXBtLWlycS12My12MTEtMC01OTllODVkMzcwOTIlNDBpYXYubHYKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlw
IG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
