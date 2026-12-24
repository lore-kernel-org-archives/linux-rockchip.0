Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7B4606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 18:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WBKWjflX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=D+pA/q52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ButItT3I7xLQiT/IwIXBTXCq9cRPXCHWbvIOitU179o=; b=WBKWjflXO3/LhakYr8yf6CKLtj
	88b2ZQY9XQKc5Eltfme4nW6SKRJWxgQ8iVpPJMzMhVQ9sd3VQb7fzVs7TtRQTcka8YCxRvQ4wJLQw
	31lRlRVfbu/GM9I/yDxTkeC4AMyDeFw7mRkChg5hHO+Zx/+AuHj5aJtBlmN6JXSO6MdT41ljLiAes
	QWPFRHoz8L4ad8feZpfbppXthWyZ3wZSSjOzp7FEuQIFVgKUWtdX9oldn7ZMV6OIau7hAnm5zwYdP
	fn8ocml6GQlbwanT4MFsRQZczdqv1UrgL/VDSGGePo6uULx5IRYyNbiXmh6SPksebfe/VuTIngBzk
	tVk0CWJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnE7-0000000Fada-22tv;
	Thu, 24 Dec 2026 18:07:43 +0000
Received: from mx1.wiredblade.com ([162.216.242.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnE5-0000000FadB-28kV;
	Thu, 24 Dec 2026 18:07:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=KBxQIDk8P+9mJ86jRWteQDInLwh3OpHP/L+PMeJKxcQ=;
	b=D+pA/q52tsmJTakVJKQqlX5hEojXMuShdCUJgja8jqR9kO6a3YowBWHe7Kb7RL/WXjavHvBApk8We1sc0ZcLpJm9zAPM3vx58cer8RZ7h1Gt/tS1Wos4z5esXOSqnUyoaYrO2kNBgDAh9qA5xa5rff4sZjr22e5tFYZ25xf97FekLc3J8MB1lkO/QALVV+XKrWqnMmgC0UAjN7wur0YX5F1ApIDHNEix1hxaRISnsLuB9OGhTCY2ht1Svr
	rHAu2IcFcXd8KikZ2tQpxxLoFfllcCs081osy1ZeFw/gyvzPRlbz87+5vG+VoSbloqSrLDk/bXGTKjze2blO6JnzY7Xw==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=dxs+X3GoObNqqxIAPKKlcKtXHsTLF/4lBjwT3+WH94tlkW1+b7dY1FbVIu9R07CyEg1Ec9tHqsXtYtQdWC3Sh3qguXkqJoJBhafz2SGNOi0PJzvKBsy2ec9RVbaagBeTFzJryMW3Ca/6K4DtDbaHSVnVVx+CJYAOKcc8E8lgYuAjcOCTS0ujbiHytHKVYd4XNmwszg1qvBA7w6PIffYsxpz6rBgpK+rhPACKyFtqhNQxJEo2RMuNMXgjq4
	9etN4nNRRWKKl84lRFPEzCaF9fLLfFsXghQhHVD2Sx5Jwsu/1XULbfINJOegP3m4PF1qF/OcPvTBugFtAYBaQETdPVAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=KBxQIDk8P+9mJ86jRWteQDInLwh3OpHP/L+PMeJKxcQ=;
	b=iGLJ+5zlYSGPUawNp+RuQA2nfPDXhjeV9UIoXJVxgC5BzNzUOoAGtr8Bx/jICIRYeI2Fy3BYWZLCACLkSgYIaLN+iCDH7R1XefmtCWO+ll+vRWLH/VDbjPCCKWO1tSBRJpy5UQN/qg3VJ1lFeqiSOwfO1IVDUlo3nEROzJpotfzN5hBN0yhFdIZAkfQ504qfYK3jWaPtPnRJ6dFhUAq3/nqWtigTVqgU2ahD/UE/P5jgmMp3YSDms1y1Me
	oqXONc9LAC50TSEmU5cZCih5D0XeSWhCX9U+h4LuPpSP0Qr4C01MQ7wB4EAmXZZ1j0dTeQzolqCbvGSkvXwaGPEys9LQ==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 18:07:29 +0000
Date: Thu, 24 Dec 2026 20:07:25 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Coia Prant <coiaprant@gmail.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay1fXW46XXIouzGT@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT>
 <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
 <ay1cwSvy4QuLQ1nA@GRAPHRT>
 <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_100741_590427_6FF41371 
X-CRM114-Status: GOOD (  22.49  )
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTI1IDAyLjAwLjIzICsrMDgwMCwgQ29pYSBQcmFudCB3cm90ZToKPiBN
YXJpdXMgRGludSA8bWFyaXVzQHBzaWhvZXhwZXJ0LnJvPiDkuo4yMDI25bm0MTLmnIgyNeaXpeWR
qOS6lCAwMTo1NuWGmemBk++8mgo+ID4KPiA+ID4gVGhhbmtzIGZvciB0ZXN0aW5nIG9uIFJLMzI4
OC4KPiA+ID4KPiA+ID4gQWdyZWVkIHRoYXQgUkszMjg4IHNob3VsZG4ndCBidWlsZCBhIGRyaXZl
ciBpdCBjYW4gbmV2ZXIgdXNlLiBCdXQgZm9yIHRoaXMKPiA+ID4gcmVncmVzc2lvbiBmaXggSSdk
IGxpa2UgdG8ga2VlcCB0aGUgY2hhbmdlIG1pbmltYWw6IGp1c3QgZHJvcCB0aGUgc2VsZWN0LAo+
ID4gPiBzbyB3ZSBkb24ndCBwdWxsIFBNX0dFTkVSSUNfRE9NQUlOUyBpbnRvIFJLMzI4OCBjb25m
aWdzLgo+ID4gPgo+ID4gPiBUaGUgImRvbid0IGJ1aWxkIFBDU19YUENTX1JPQ0tDSElQIG9uIFJL
MzI4OCIgcGFydCBuZWVkcyBhIGNvbmRpdGlvbmFsCj4gPiA+IHNlbGVjdCBpbiBEV01BQ19ST0NL
Q0hJUCBwbHVzIGEgc3R1YiBmb3IgeHBjc19ya19jcmVhdGUoKSwgYW5kIHRoYXQgaXMgYQo+ID4g
PiBzZXBhcmF0ZSBuZXQtbmV4dCBwYXRjaCByYXRoZXIgdGhhbiBzb21ldGhpbmcgdG8gZm9sZCBp
bnRvIHRoZSBmaXguCj4gPiA+Cj4gPiA+IC0gQ29pYQo+ID4KPiA+IFJLMzI4OCAoYW5kIGFybXY3
IGluIGdlbmVyYWwpIGlzIHByYWN0aWNhbGx5IGFiYW5kb25lZC4gSWYgeW91IGRvbid0IGRvIGl0
Cj4gPiBub3csIGl0IHdpbGwgcmVtYWluIGxpa2UgdGhpcyBmb3JldmVyLiBJIGhvcGUgeW91IHJl
Y29uc2lkZXIuCj4gPiBUaGFuayB5b3UuCj4gPgo+ID4gTWFyaXVzCj4gCj4gSSBoZWFyIHlvdSwg
YW5kIEkgZG9uJ3Qgd2FudCB0aGlzIHRvIHNpdCBmb3JldmVyIGVpdGhlci4gQnV0IG5ldCBvbmx5
IHRha2VzCj4gZml4ZXMsIHNvIHRoaXMgcGF0Y2ggaGFzIHRvIHN0YXkgbWluaW1hbDogaXQganVz
dCBkcm9wcyB0aGUgc2VsZWN0IGFuZAo+IHN0b3BzIHB1bGxpbmcgUE1fR0VORVJJQ19ET01BSU5T
IGludG8gUkszMjg4IGNvbmZpZ3MuIFRoZSAiZG9uJ3QgYnVpbGQKPiBQQ1NfWFBDU19ST0NLQ0hJ
UCBvbiAzMi1iaXQgUm9ja2NoaXAiIGNsZWFudXAg4oCUIGNvbmRpdGlvbmFsIHNlbGVjdCBpbgo+
IERXTUFDX1JPQ0tDSElQIHBsdXMgYW4geHBjc19ya19jcmVhdGUoKSBzdHViIOKAlCBpcyBub3Qg
YSByZWdyZXNzaW9uIGZpeCBhbmQKPiBiZWxvbmdzIGluIG5ldC1uZXh0Lgo+IAo+IEknbSBub3Qg
cHVzaGluZyB0aGF0IHRvICJzb21lZGF5IiwgdGhvdWdoLiBJJ2xsIHNlbmQgdGhlIG5ldC1uZXh0
IHBhdGNoIGFzCj4gc29vbiBhcyB0aGlzIGZpeCBpcyBwaWNrZWQgdXAsIHdpdGggeW91IENjJ2Qs
IGRvaW5nIGV4YWN0bHkgd2hhdCB5b3UncmUKPiBhc2tpbmcgZm9yOiBrZWVwIFBDU19YUENTX1JP
Q0tDSElQIG9mZiBSSzMyODggKGUuZy4gcmVzdHJpY3QgaXQgdG8KPiBBUk02NCB8fCBDT01QSUxF
X1RFU1QsIG9yIGdhdGUgdGhlIHNlbGVjdCBpbiBEV01BQ19ST0NLQ0hJUCkgYW5kIGFkZCB0aGUK
PiBzdHViIHNvIERXTUFDIHN0aWxsIGJ1aWxkcy4KPiAKPiBBbHNvIG5vdGUgSGVpa28ncyBwb2lu
dCB0aGF0IHRoZSByZWFsIFJLMzI4OCBicmVha2FnZSBpcyBST0NLQ0hJUF9QTV9ET01BSU5TCj4g
ZGVwZW5kaW5nIG9uIEhBVkVfQVJNX1NNQ0NDX0RJU0NPVkVSWTsgaWYgdGhhdCBiZWNvbWVzCj4g
ImRlcGVuZHMgb24gSEFWRV9BUk1fU01DQ0NfRElTQ09WRVJZIGlmIEFSTTY0IiwgUkszMjg4IGdl
dHMgaXRzIGdlbnBkCj4gcHJvdmlkZXIgYmFjayBhbmQgdGhlIHBpY3R1cmUgY2hhbmdlcy4gRWl0
aGVyIHdheSwgdGhlICJkb24ndCBidWlsZCBhbgo+IFJLMzU2eC1vbmx5IGRyaXZlciBvbiBSSzMy
ODgiIGNsZWFudXAgaXMgd29ydGggZG9pbmcgYW5kIEknbGwgZG8gaXQgYXMgdGhlCj4gaW1tZWRp
YXRlIG5ldC1uZXh0IGZvbGxvdy11cC4KPiAKPiBJZiB5b3UncmUgd2lsbGluZyB0byB0ZXN0IHRo
YXQgdmVyc2lvbiBvbiB5b3VyIFRpbmtlcmJvYXJkLCB0aGF0IHdvdWxkIGhlbHAKPiBhIGxvdC4K
PiAKPiAtIENvaWEKCk9LLCBJIGxvb2sgZm9yd2FyZCB0byBpdC4KCk1hcml1cwoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
