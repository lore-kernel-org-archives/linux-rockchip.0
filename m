Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3399C606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 00:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XgS6tiDd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=XhbZqMK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4/rcH/ny5xldllCXn+FBEmLQlQBOWs0pg0732tbEU9Y=; b=XgS6tiDdob0yfqq4B8l6CwOOOW
	ten74kKGPdd/osY8yOrPnRcu3ehUWoJVTwSAiJOl/6538atirL/0QfAm/IPKzjef7qJFzqLSQsVdl
	Jhq7fIoJsIC9IWDMohwOxsAs8drEbfuqkCiFfcE7mCoWOpEX8bUasDpcxpcvPGPglT3/XtihbJBV2
	G7KHbV6FiiATqTzNSxfGAa922lpGHY60H9tgsrJbxBunjRt1IcQAERU/pWLBJHC60j0WNWowlC26o
	RHtVbXRz0HGoVCzwRXl+i26Ie/v9lYFyjiDhYukO/jkGSCloF1uVtOEf1POx7XpShSEUA0c8IfGzd
	g4VsVdbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFUC-0000000GqKH-09ry;
	Sat, 26 Dec 2026 00:18:12 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFU7-0000000GqJe-3Ncr;
	Sat, 26 Dec 2026 00:18:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=UKY0uVQU95EkvrtwjnDLdAwo/ni3ZbM/aBRQScCI6xI=; b=XhbZqMK+ijssSxi4m6zX0S1Jhj
	8Pm79khVVYzZ6BdNg4b+dsXfcnuex3A5MXlPbwhWR5+Gs1y9F1jEFevbBdpWv0KdLElTPdePFMCI6
	BaUF6YVmylZIsFMTOnd8219dJXMA3Ppk63ElKtHWa3uUOBWSTlp09uHL2Hc7wJsAtVvZ9YTT0X8YI
	IGPY5n2EUUJUSdA814X6CfN6t8OWdSiAkZVbIDb0pLGnZLQQUUGO35BaYd/w6E4qrqj62n3GeXMw0
	vuL8rS1vy6tM05XgYP10bGn9JphROOIPTNNRuQ3ZHil3TyylhMs8LTF5O2S6N2E5CTpSISR2ccKrY
	Yajks9kg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Alexey Charkov <alchark@gmail.com>, Viktor Oreshkin <imselfish@stek29.rocks>,
 joachim.eastwood@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: pinctrl: rockchip: Add input-schmitt-disable
 property
Date: Sat, 26 Dec 2026 01:18:01 +0100
Message-ID: <l3S1JRg1RF6BPUXXjRsrBg@sntech.de>
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
 <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_161809_138793_2AC3C66A 
X-CRM114-Status: UNSURE (   6.49  )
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gU2Ftc3RhZywgMTIuIERlemVtYmVyIDIwMjYsIDE1OjI0OjU4IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgSm9hY2hpbSBFYXN0d29vZCB2aWEgQjQgUmVsYXk6Cj4gRnJv
bTogSm9hY2hpbSBFYXN0d29vZCA8am9hY2hpbS5lYXN0d29vZEBnbWFpbC5jb20+Cj4gCj4gUHJv
cGVydHkgaXMgYWxyZWFkeSBzdXBwb3J0ZWQgYnkgdGhlIFJvY2tjaGlwIHBpbmN0cmwgZHJpdmVy
Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IEpvYWNoaW0gRWFzdHdvb2QgPGpvYWNoaW0uZWFzdHdvb2RA
Z21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IEhlaWtvIFN0dWVibmVyIDxoZWlrb0BzbnRlY2guZGU+
CgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
