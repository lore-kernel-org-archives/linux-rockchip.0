Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647C4606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 04:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLhhCyrP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Un6MFaLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3XoBNDJQUoNDbpitHdyHgQUtjTHwZRO+rhLUWrrmVA=; b=uLhhCyrPKJW4ilWzpqb4kln7cs
	mlDWq6VRe6bfwEaIP7DvDZtmyi76hpP67jhn6K+jsupdCFkx0SeopzWS19kQK3Uuaj4i1ZP571NPC
	5vOmXMq38q8VjJOgNEqCKHWqo2PS7rbCQy3PwrIsAgVL6WfopbUkKcJLotKJjk1LcBY4gyuWYi1cw
	VGbMYCsO6/ut8xuiowYE4gxbF81zBNBmT3uM3BctNTkoDi2k25ZRy+ZotEr3Jj+PhIA+1VBgWjIaP
	7FTIDw82w1iBmhiHsFUQadnRIykTRuKEDbQnQcR8d+BXrNKblMPajt4cu8jMasTGUcyK3mmTnh6XV
	JGg5PpIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJZM-0000000GzG9-2k6K;
	Sat, 26 Dec 2026 04:39:48 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJZJ-0000000GzFT-0wTb
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 04:39:47 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c59da68672dso598301866b.3
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 20:39:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798259983; cv=none;
        d=google.com; s=arc-20260327;
        b=b+NK7OfQGgGS62x75khQFnoUTLSmfmeQDgBUT7m37Xna3FLARKb8jpFPF7KQut5rx0
         h+LxvXWoicQ1QTBjpEBVzr8YaT5r/ZHhkZ9lsRIk8oqmcg5xK4b6jywziBYdgLPLIKlk
         erek02xXRsgWOnyafDlFaPgNA44urTHaVHjGJyBe83HYwFVIeEn2ZrGMvkQzcsp2SOYo
         UR9ZJzuSmP6JJprL65KOBK9mrnZR+HUi1IErfCXIpu5nCRWNgoE1p+qJBf+CU1bKilb1
         FcRRb1UjkBpEE9Xpi5BP3NQnlfP4EEKWyRO1V62VaGal4P1LjYjrEPdJSO10Qehb+4dw
         Oucg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        fh=fhmDo7lS+ZZua04JM2wVdDxazR/Ied/ahGjtV/HcxhI=;
        b=C5YP6/CPHROcC5gnaQ7lcfycUJ8mZxRTDt10EgnKqWXKrFozEY3UzDAoDBW0+mC2ww
         pBIlhJPBN0egWFofcLmiWt4qd3glTppdKeiXrQh8TjNhG+DoGR639+vPdVFsMZ3c01Eh
         TQC9OpEw+khlx2XsWqixvH0uaKw7M3cA2qaFI1Oc+vjSc2gg5cbBlmPW+TRpETrKjiPN
         PQb0RHh5eHMnFfJv7YE8I34m5FL5S7ONRr53RH7hkvq44nuxtoTG3s5kF8seARZ08PpQ
         kJwjQGv7GNlUm+WIboazM2iwlQ0TOVv7Us4XFjtM4zO/Rs+v8PTD5O+vXsk++z7rKYgP
         eRxw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798259983; x=1798864783; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        b=Un6MFaLYeJAbRgiiYzOdbGIq0AnbU2jmVPD2QClSzIFsywMQkGtssCZeoKpmBASj1c
         V2VUg4AshIdRB+exNJYw1Vwxyi3p6Kg5QwkKQyFY3Dj0ZzQYpzLPynaIMT7zDxuhy1ys
         DQANAcHBwT6bXZV/Bzvm1WKXLTryWqOh8iXkrje+gfmfev+DoCtBpXHzygXDb/lkxYjh
         A8cnv24L1cJ7L2C+9wacvbD33iVCo3/JGF4OKCryiplqy+6VbpN6dRzcAdF0CDwcQzJk
         5GuXx1jsR3l30K2gySL6dBlUzzmKeFTc+nzHPpBh3Koira/E5RRr85V29eDvdeWu4v7o
         ChAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798259983; x=1798864783;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        b=AiXQw3nWulzqlXD2pGOHUrBiAmSN7Ymf7I8GKpCg+MBz458dtal5mzl0D6h1PQFKYN
         Bd+tCYzClIcsaD6R2b613IAWl0fLR1EXF+mvs61DGWyl4Sva9A2LKGLT2Q2w36OvUTgX
         oazB4Um1uMwVIM7LK+84Yyrj3I+LR8ov6SXvPwEEg8aWwYw5iWl1JrzuPCkLJTDqThNu
         jgvsFhHeSVVQPTxwk3nusx4vkHixdehcvnevH2d+ym5Jc8rbREaolFTdxFqbuwlVxRnS
         zlrubjwsx6Flv4nbJ3Zif7sMNVXzbJ1meqpyyg90mGOhzSIr6F6tNeehVNtFiYDM44Cz
         5mog==
X-Forwarded-Encrypted: i=1; AL+hErGcjjEFrkE4YN6dL00Rm0vg6Ssq9EybBnItj3jg33WsxUgJjOBTVca37Mch8rXTmkNLaz/lIkDrK0AlpxLrvQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFcofJOBdbdjGLjnf+YtSSaUqhyvg7lSo5Ozas4Q2FcXvFlnWk2
	tynIQGcmsW37QE/AeDoY2JRUAOSz4KWDjsIB3JWmWy7WacYM13ICcOlOHG+P2pLbX/tq5ObxuDU
	yw1ecpJbQT0nBE1RUM3+7WgPGyvIODMETqTKIXQtXSg==
X-Gm-Gg: AZFdTZdCoq7nBFD087FMi0dVVsTAumnQitBS4J+dSWyLBf25r6m14VteMLsGRGkcZg3
	H4wHYPxJJVtgrYb1/xcAfJ338dev2HtW6JhCu/hhI6UkgWMtIfElrTnp/DUhle25RpJZRt+VRYz
	UzzRlShtN17A0HydOQC69GFZ+Nv0k8yhbSN+CW4K+kONFKfehBPEc38/I+7cUPNrb3W7tlXZmMy
	4VZKPA26qHhq+Z/8pNrsXXEb8RWWHvo5iwTdFmWVqpxLjfIWDPQeBYk/SW8LAN/KDlmLwoCONwN
	QSX9LTVoW1sMizHkUvCL2MlSIz/IT5W0gQ8axCzHyI0hUhlAYp+ThCo6e7fF0j3/PQQLesIlYcP
	Mq+lubdrYBer0aP2/bjjHkTUrbbWseoybLAhXteAVYEZC6HNiZHvEMzwzpYBF1haWOiCjRZ0Jvx
	5zYpvaaUMxRJm4n4Y=
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c59ea934c87mr762695266b.45.1798259982834; Fri, 25 Dec 2026
 20:39:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn>
In-Reply-To: <ay8B7eWYmNs_wHuF@saturn>
From: Alexey Charkov <alchark@flipper.net>
Date: Sat, 26 Dec 2026 08:39:31 +0400
X-Gm-Features: Aa3M54p8TWG2E2HH8XDwoHAJfsb5TLZonfr53FbvddBUeckbL6uJCK-lKKYv4mY
Message-ID: <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Pnut@vip.qq.com, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_203945_293296_77748206 
X-CRM114-Status: GOOD (  20.14  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMjYsIDIwMjYgYXQgMzo1OeKAr0FNIFNlYmFzdGlhbiBSZWljaGVsCjxzZWJh
c3RpYW4ucmVpY2hlbEBjb2xsYWJvcmEuY29tPiB3cm90ZToKPgo+IEhpLAo+Cj4gT24gRnJpLCBE
ZWMgMjUsIDIwMjYgYXQgMDU6MDI6MTlBTSArMDgwMCwgUnVpcWkgTGl1IHZpYSBCNCBSZWxheSB3
cm90ZToKPiA+IEZyb206IFJ1aXFpIExpdSA8UG51dEB2aXAucXEuY29tPgo+ID4KPiA+IEFsbCBS
SzgwNiByZWd1bGF0b3JzIChEQ0RDMS0xMCwgTkxETzEtNSwgYW5kIFBMRE8xLTYpIHVzZSB3cml0
ZS1tYXNrZWQKPiA+IGVuYWJsZSByZWdpc3RlcnMgKFJLODA2X1BPV0VSX0VOMC4uNSksIHdoZXJl
IGJpdHMgWzc6NF0gYXJlCj4gPiBzZWxmLWNsZWFyaW5nIHdyaXRlLWVuYWJsZSBtYXNrIGJpdHMg
dGhhdCBhbHdheXMgcmVhZCBiYWNrIGFzIHplcm8gYW5kCj4gPiBiaXRzIFszOjBdIGhvbGQgdGhl
IGVuYWJsZSBzdGF0ZS4gQmVjYXVzZSBSSzgwNl9QT1dFUl9FTjAuLjUgYXJlIG1hcmtlZAo+ID4g
dm9sYXRpbGUgaW4gdGhlIFJLODA2IHJlZ21hcCBhbmQgUks4MDZfUkVHVUxBVE9SKCkgc2V0cyBi
b3RoCj4gPiBlbmFibGVfbWFzayBhbmQgZW5hYmxlX3ZhbCB0byBCSVQoY3RybF9iaXQpIHwgQklU
KDQgKyBjdHJsX2JpdCksCj4gPiByZWd1bGF0b3JfaXNfZW5hYmxlZF9yZWdtYXAoKSBjb21wYXJl
cyAodmFsICYgZW5hYmxlX21hc2spIGFnYWluc3QKPiA+IGVuYWJsZV92YWwgYW5kIHVuY29uZGl0
aW9uYWxseSByZXR1cm5zIDAuCj4gPgo+ID4gV2hpbGUgcms4MDZfb3BzX2RjZGMgYWxyZWFkeSB1
c2VzIHJrOHh4X2lzX2VuYWJsZWRfd21za19yZWdtYXAoKSwgYm90aAo+ID4gcms4MDZfb3BzX25s
ZG8gYW5kIHJrODA2X29wc19wbGRvIHdlcmUgd2lyZWQgdG8KPiA+IHJlZ3VsYXRvcl9pc19lbmFi
bGVkX3JlZ21hcCgpLiBBcyBhIHJlc3VsdCwgYWxsIFJLODA2IE5MRE8gYW5kIFBMRE8KPiA+IHJl
Z3VsYXRvcnMgYWx3YXlzIHJlcG9ydCBkaXNhYmxlZCwgd2hpY2ggYWxzbyBjYXVzZXMgdGhlIHJl
Z3VsYXRvciBjb3JlCj4gPiB0byBza2lwIHZvbHRhZ2UgcmFtcCBzZXR0bGluZyBkZWxheXMgaW4g
X3JlZ3VsYXRvcl9kb19zZXRfdm9sdGFnZSgpLAo+ID4gYnlwYXNzIHVudXNlZC1yZWd1bGF0b3Ig
Y2xlYW51cCBpbiByZWd1bGF0b3JfbGF0ZV9jbGVhbnVwKCksIGFuZCByZXR1cm4KPiA+IDAgZnJv
bSByZWd1bGF0b3JfaXNfZW5hYmxlZCgpLgo+ID4KPiA+IFN3aXRjaCByazgwNl9vcHNfbmxkbyBh
bmQgcms4MDZfb3BzX3BsZG8gdG8KPiA+IHJrOHh4X2lzX2VuYWJsZWRfd21za19yZWdtYXAoKSB0
byBtYXRjaCByazgwNl9vcHNfZGNkYy4KPiA+Cj4gPiBGaXhlczogZjk5MWEyMjBhNDQ3ICgicmVn
dWxhdG9yOiByazgwODogYWRkIHJrODA2IHN1cHBvcnQiKQo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtl
cm5lbC5vcmcKPiA+IFNpZ25lZC1vZmYtYnk6IFJ1aXFpIExpdSA8UG51dEB2aXAucXEuY29tPgo+
ID4gLS0tCj4gPiBUZXN0aW5nIChDb29sIFBpIENNNSBHZW5Cb29rIFJLMzU4OCwgNy4zLjEwLWVk
Z2UtcmVnMjMgY2FycnlpbmcgdGhpcwo+ID4gcGF0Y2ggYW5kIHRoZSBvcnRob2dvbmFsIHN1c3Bl
bmRfKl9zdGF0ZSBzeXNmcyBmaXgsIDIgYm9vdHM6Cj4gPiBpbml0aWFsIGJvb3QgKyB3YXJtIHJl
Ym9vdCwgc2FtcGxlZCBwYXN0IDMwcyByZWd1bGF0b3JfbGF0ZV9jbGVhbnVwKToKPiA+IC0gU3Rh
dGljIC8gY29tcGlsZToKPiA+ICAgKiBtYWtlIEFSQ0g9YXJtNjQgVz0xIGRyaXZlcnMvcmVndWxh
dG9yL3JrODA4LXJlZ3VsYXRvci5vOiAwIHdhcm5pbmdzLgo+ID4gICAqIHNjcmlwdHMvY2hlY2tw
YXRjaC5wbCAtLXN0cmljdDogMCBlcnJvcnMsIDAgd2FybmluZ3MsIDAgY2hlY2tzLgo+ID4gLSBS
RUQgKHVucGF0Y2hlZCA3LjMuMTAtZWRnZSwgc3RvY2sgRFRCKToKPiA+ICAgKiBBbGwgMTAvMTAg
Uks4MDYgRENEQ3MgKGRjZGMtcmVnMS4uMTApIHJlcG9ydCBzdGF0ZT1lbmFibGVkLgo+ID4gICAq
IEFsbCAxMS8xMSBSSzgwNiBMRE9zIChubGRvLXJlZzEuLjUsIHBsZG8tcmVnMS4uNikgZXJyb25l
b3VzbHkKPiA+ICAgICByZXBvcnQgc3RhdGU9ZGlzYWJsZWQgZGVzcGl0ZSByZWd1bGF0b3ItYWx3
YXlzLW9uIGFuZCBhY3RpdmUgdXNlcnMuCj4gPiAtIEdSRUVOIChwYXRjaGVkIDcuMy4xMC1lZGdl
LXJlZzIzLCBCb290IDEgKyBXYXJtIFJlYm9vdCAyKToKPiA+ICAgKiBBbGwgMTEvMTEgUks4MDYg
TERPcyAobmxkby1yZWcxLi41OiB2ZGRfMHY3NV9zMywgdmRkX2Rkcl9wbGxfczAsCj4gPiAgICAg
YXZkZF8wdjc1X3MwLCB2ZGRfMHY4NV9zMCwgdmRkXzB2NzVfczA7IHBsZG8tcmVnMS4uNjogYXZj
Y18xdjhfczAsCj4gPiAgICAgdmNjXzF2OF9zMCwgYXZkZF8xdjJfczAsIHZjY18zdjNfczAsIHZj
Y2lvX3NkX3MwLCBwbGRvNl9zMykgZmxpcAo+ID4gICAgIGRpc2FibGVkIC0+IGVuYWJsZWQgb24g
Ym90aCBib290czsgYWxsIDEwLzEwIERDRENzIHJlbWFpbiBlbmFibGVkLgo+ID4gICAqIFplcm8g
dW5leHBlY3RlZCByZWd1bGF0b3JfbGF0ZV9jbGVhbnVwKCkgZGlzYWJsZXMgKGFsbCAxMSBSSzgw
Ngo+ID4gICAgIExET3MgZGVjbGFyZSByZWd1bGF0b3ItYWx3YXlzLW9uIGluIHJrMzU4OC1jb29s
cGktY201LmR0c2kpLgo+ID4gICAqIEZ1bGwgc3Vic3lzdGVtIG5vbi1yZWdyZXNzaW9uIHN3ZWVw
IGFjcm9zcyBib3RoIGJvb3RzIChXaS1GaSwKPiA+ICAgICBCbHVldG9vdGgsIE5WTWUsIGVNTUMs
IGVEUC9iYWNrbGlnaHQgUFdNLCBQYW50aG9yIEdQVS9wYW52aywKPiA+ICAgICBFUzgzMTYgYXVk
aW8sIGkyYy1oaWQgdG91Y2hwYWQsIGN3MjAxNSBiYXR0ZXJ5LCBkYy1jaGFyZ2VyLCBsaWQKPiA+
ICAgICBHUElPLCBVU0IgaHVicyk6IDAgcmVncmVzc2lvbnMsIDAgZmFpbGVkIHVuaXRzLCAwIE9v
cHMvQlVHL1NFcnJvci4KPiA+Cj4gPiBUb29sLWFzc2lzdGVkIGRldmVsb3BtZW50IGRpc2Nsb3N1
cmUgKHBlcgo+ID4gRG9jdW1lbnRhdGlvbi9wcm9jZXNzL2dlbmVyYXRlZC1jb250ZW50LnJzdCk6
Cj4gPiAtIFJvb3QtY2F1c2UgYXVkaXQsIHBhdGNoIGF1dGhvcmluZywgc3RhdGljL2NvbXBpbGUg
dmFsaWRhdGlvbiwgYW5kCj4gPiAgIGxpdmUgUkszNTg4IGhhcmR3YXJlLWluLXRoZS1sb29wIHZl
cmlmaWNhdGlvbjogQW50aWdyYXZpdHkgQ0xJCj4gPiAgIChHZW1pbmkgTmVvbikuCj4gPiAtIElu
ZGVwZW5kZW50IGFkdmVyc2FyaWFsIGJpdC1tYXNrLCBjb2RlLCBhbmQgcmF3IEhJTCBsb2cgYXVk
aXQ6Cj4gPiAgIEFudGlncmF2aXR5IENMSSAoR2VtaW5pIENhcmJvbiwgSGlnaCkuCj4gPiAtLS0K
Pgo+IFJldmlld2VkLWJ5OiBTZWJhc3RpYW4gUmVpY2hlbCA8c2ViYXN0aWFuLnJlaWNoZWxAY29s
bGFib3JhLmNvbT4KPgo+IEZXSVcgdGhlIHVuaW50ZW5kZWQgYnlwYXNzIGZvciB1bnVzZWQtcmVn
dWxhdG9yIGNsZWFudXAgbWVhbnMgdGhhdAo+IHRoaXMgbWlnaHQgdW5jb3ZlciBzb21lIGJ1Z3Ms
IHNlZSBlLmcuOgo+Cj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcm9ja2NoaXAvMjAy
NjEyMjQtcmszNTc2LWhkbWktc3VwcGxpZXMtdjEtMC1kZTI2NzBjZjdlYjlAZmxpcHBlci5uZXQv
Cj4KPiBJdCBtaWdodCBiZSBhIGdvb2QgaWRlYSB0byBleHBsaWNpdGx5IG5vdCBiYWNrcG9ydCBp
dCB0byBzdGFibGUKPiBmb3IgdGhhdCByZWFzb24uCgpBZ3JlZWQ6IGJlZm9yZSB0aGUgYWZmZWN0
ZWQgYm9hcmRzIGdldCBmaXhlZCwgYXBwbHlpbmcgdGhpcyBjaGFuZ2UKd291bGQgbWFrZSB0aGVt
IHVudXNhYmxlLCBzbyBteSBzZXJpZXMgKG9yIHNvbWUgdmFyaWFudCBvZiBpdCkgbXVzdApsYW5k
IGZpcnN0LCBhbmQgYmFja3BvcnRpbmcgc2hvdWxkIHByb2JhYmx5IGJlIHNraXBwZWQgKHRoZQph
bHRlcm5hdGl2ZSBpcyB0cnlpbmcgdG8gbWFrZSBzdXJlIHRoYXQgRFQgYW5kIHRocmVlIGRpZmZl
cmVudApzdWJzeXN0ZW0gY2hhbmdlcyBsYW5kIGFzIG9uZSBibG9jaywgd2hpY2ggaXMgZnJhZ2ls
ZSkKCkZXSVcsIHRoaXMgUE1JQyBmaXggaXMgZXhhY3RseSB3aGF0IEkgZGlkIGxvY2FsbHksIGJ1
dCBub3RlIHRoYXQgbW9yZQpyazh4eCB2YXJpYW50cyBhcmUgYWZmZWN0ZWQgdGhlIHNhbWUgd2F5
LCBub3Qgb25seSByazgwNi4KCkJlc3QgcmVnYXJkcywKQWxleGV5CgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxp
c3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
