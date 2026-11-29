Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E508F606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 16:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wpfLZTlG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ydKQmlm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yaGLYcgYOdPIPxXKgSqJsGYiJO36Ml5A4bAY3XeGI5Q=; b=wpfLZTlGVNHmy0OYFDdYLg7ifG
	RI+CnUQRV/y7rRCTJJqj8QoX83gdoB08LmBa/Wz8Hg0qEhP2hn9nHvbs3Z81MxetdtIZuBOfx4OCS
	h9G0rEWpYpdhBLX/LgoyGkoN/586ll44RgX6TqLTRqtiveJdHYrwx3Pl0whAFPpzQx/u/TR7rBojC
	L+pfinpIMcCxg2g88wOjWUJvYE7b3o/Kd42SC47XJiX8xu24GU3vIY7eHLYfQtt+SkcsyIGZyMAkH
	/Cc0iXR/H+/puRkEjvKxnPinbWzMdJ098BYJNsoMkS4qjYfNqyuG1sZHqeBPegElMtkiktanWL39S
	t2nrCOlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhZ1-00000002Dau-26tz;
	Sun, 29 Nov 2026 16:15:43 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYh-00000002DWh-32ta;
	Sun, 29 Nov 2026 16:15:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=pZq5WuumVbj/TufMqFk5Nx6b7sqnvzvyiphQ+ZrHxPI=; b=ydKQmlm3VEQ2kmQ0kIpn/Donaf
	fxy6Wt+frKGS7ZhOUAAIuXhR45qfs9uLg/dljacTxgKdVNbEIBfNwvfAFoN7Sc3x4qPfCc1HVOO8+
	Dv59DBf8ml/Gf+Uei8bc/1HjvHnBNvmwJg8L6p/21W69IPZiqh9N+hUXhpPGimwtFhi+wkMEzaIUn
	n15OLUVKjAnPovFliCeVHgYWteSiFGfrpiHSPaR+CeP6oCb1BIJCFDkTgGkSbKa0EnGfAHsUjgMXF
	h8V8hrnR90JyZzMureFhVU9CR1ANTyKme4C8Y/2mPRsKkR0wiUlxIXk/1TUrYShh3RUpl2Ptc9ixT
	O615VqCw==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org, Abduwaris Nurmemet <daabu@qq.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] pinctrl: rockchip: program RK3308 I/O domains before SDIO
 probes
Date: Sun, 29 Nov 2026 17:15:18 +0100
Message-ID: <sPFZ6cJGQt2ZffCsNlaHTw@sntech.de>
In-Reply-To: <tencent_17B4819AEC459370F0ED840B6B3CA378D206@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
 <tencent_17B4819AEC459370F0ED840B6B3CA378D206@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_081523_764009_E3CD09DE 
X-CRM114-Status: UNSURE (   9.85  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gU29ubnRhZywgMjkuIE5vdmVtYmVyIDIwMjYsIDA4OjE0OjAyIE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQWJkdXdhcmlzIE51cm1lbWV0Ogo+IFRoZSBSSzMzMDggU0RJ
TyBjb250cm9sbGVyIGlzIG9ubHkgcmVsaWFibGUgYXQgNTAgTUh6IHdoZW4gdGhlIEkvTwo+IGRv
bWFpbiBmZWVkaW5nIGl0cyBwaW5zIGlzIHN3aXRjaGVkIHRvIDEuOFYuICBUaGUgZ2VuZXJpYyBp
by1kb21haW4KPiBkcml2ZXIgcHJvYmVzIGFmdGVyIHRoZSBNTUMgY29udHJvbGxlcnMsIHdoaWNo
IGlzIHRvbyBsYXRlOiB0aGUgU0RJTwo+IGNhcmQgaXMgYWxyZWFkeSBiZWluZyBlbnVtZXJhdGVk
LCBzbyB0aGUgYnVzIGVpdGhlciBmYWlscyB3aXRoCj4gLTg0IG9yIHN0YXlzIGF0IGEgdmVyeSBs
b3cgY2xvY2suCj4gCj4gUHJvZ3JhbSB0aGUgZG9tYWluIHNlbGVjdGlvbiBmcm9tIHRoZSBwaW5j
dHJsIGRyaXZlciBpbnN0ZWFkLCB3aGljaAo+IHByb2JlcyBiZWZvcmUgdGhlIE1NQyBob3N0LiAg
Qm9hcmRzIG9wdCBpbiB3aXRoIGFuIGlvLTF2OC1kb21haW5zCj4gYml0bWFzayBwcm9wZXJ0eSBv
biB0aGUgcGluY3RybCBub2RlLCB3aGVyZSBlYWNoIHNldCBiaXQgbWFya3MgYW4gSS9PCj4gZG9t
YWluIHRoYXQgcnVucyBhdCAxLjhWLgo+IAo+IFRoaXMgZm9sbG93cyB0aGUgYXBwcm9hY2ggdXNl
ZCBmb3IgdGhlIFJvY2sgUGktUyBieSBCcmVudCBSb21hbi4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBB
YmR1d2FyaXMgTnVybWVtZXQgPGRhYWJ1QHFxLmNvbT4KCgp2MiBbMF0gc2VudCAyIGhvdXJzIGxh
dGVyLCBkcm9wcGVkIHRoaXMgcGF0Y2gKCgpbMF0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGlu
dXgtcm9ja2NoaXAvdGVuY2VudF84Q0JGMjZBRUUwQTMwOTc2RDY2OUM2RkYyNDNDMDM2NDU5MDdA
cXEuY29tLwoKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yb2NrY2hpcAo=
