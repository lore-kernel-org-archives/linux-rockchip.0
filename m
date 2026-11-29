Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B72606A337
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 16:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wk/KdyjT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=tbZ/lw8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fADrIWWyJIFUZABdVF828jtsV2om8mUcTW+nxK3usIw=; b=wk/KdyjTTSFPpacJcZpfPNdVKb
	adW91em1ghUdYXSK6mNsr+o6bCxAm/OuBdigQ6C9/F6N0ndfo2kHUAsxMDUf27+Ibnr1vBUjX39SU
	z7JGM2gbujpFWvk1+n4WOc7HIeCZ+p/QFEnp4SHsNgKQgwpxu++ch6/l5QcYagnfQ5vr14RcvIwFb
	kjPEUgN+L64kcNXL/wGxTvlbfBcnVFfnU0ovOGsYH1UeTE1oHxABH3WC5iCApVql5gzH5CWLGsXAy
	aNUHwG97L4xUBiIVDYQNffkXk25CCatKY7nZPZaK6WzTmI32sPDn5Gvae3hUnkMxN9oQZsFQnCCvn
	Et0FGJOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYV-00000002DUQ-3rZM;
	Sun, 29 Nov 2026 16:15:11 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhYS-00000002DSx-0ykv;
	Sun, 29 Nov 2026 16:15:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=rmGw+PzhsoKYlTnIKlMqyzV+aLvcqkb71fMjyb91xqM=; b=tbZ/lw8F+WO4X7La4YOcjLTMzp
	t839W1CT4dyUEraNxmQLvlkaGSBAS/1H5eiqigtFNYcB5uFyPDD/MXqvGN4Nh07GGx37qEQz8gijT
	DPxHfBmiazRL8g+YIAX36wIqfiRubfMVhA1WcvskH5JkmNBMMFaU1g8JIMQ45h3C6l+3xFANNrHw6
	5ysoMtGP8UBb4Yjxm05q7vKEJ6FxQ2qS1BmpnorXe8ylCZmclo2g1ftn4aTeDHWReEJkzDLMRWSME
	WlKC7toBMOqom+92UZkbxP8bgBmvv2fkMHedQP18MjSaVNDu8F6gxP5vI/2sUN9Ugnp7owuByI4CA
	bcINKzdw==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org, Abduwaris Nurmemet <daabu@qq.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: rockchip: document io-1v8-domains
Date: Sun, 29 Nov 2026 17:14:54 +0100
Message-ID: <xpo2DErXRhaLkAFzEYdQWg@sntech.de>
In-Reply-To: <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
References: <20261129071403.4890-1-daabu@qq.com>
 <tencent_9AD984A6BE60BE89025645C689A413032507@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_081508_320104_925B8743 
X-CRM114-Status: UNSURE (   6.67  )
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

QW0gU29ubnRhZywgMjkuIE5vdmVtYmVyIDIwMjYsIDA4OjE0OjAxIE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQWJkdXdhcmlzIE51cm1lbWV0Ogo+IEFkZCB0aGUgaW8tMXY4
LWRvbWFpbnMgYml0bWFzayBwcm9wZXJ0eS4gIEl0IHRlbGxzIHRoZSBwaW5jdHJsIGRyaXZlcgo+
IHdoaWNoIEkvTyBkb21haW5zIGFyZSBzdXBwbGllZCB3aXRoIDEuOFYgaW5zdGVhZCBvZiAzLjNW
Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IEFiZHV3YXJpcyBOdXJtZW1ldCA8ZGFhYnVAcXEuY29tPgoK
djIgWzBdIHNlbnQgMiBob3VycyBsYXRlciwgZHJvcHBlZCB0aGlzIHBhdGNoCgoKWzBdIGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJvY2tjaGlwL3RlbmNlbnRfOENCRjI2QUVFMEEzMDk3
NkQ2NjlDNkZGMjQzQzAzNjQ1OTA3QHFxLmNvbS8KCgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51
eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
