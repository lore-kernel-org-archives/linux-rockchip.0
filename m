Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52900606A32D
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 01:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KC4RQosS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkzbUK0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p1aDQVedZn2YNf2War4VJVaB1cw4gxG9OiH8PCpAzOY=; b=KC4RQosS6AeInOMGF4SV+pokBS
	7i0/c5pUP7QXPbdJQ/GTops+0OBQi0Lkl7Fn9l9hGxgHf46QKxTgyVYQu/n9KG+Olvi8bMpwbQClG
	CDBjF+ibKxARDrBZMWPRRDb8BUEgquYCTmFmgdXV9YYtVa+iCESpdipOnXthwRyPelKqZvc/lI0D4
	3cKu3V8HDIu1FCTSEWmcB4wAZGk0miLz9UnhowYOUTP39y82WBEc/J5rzAbew2y7n44JHRIbP8LRq
	rb4uGXB6a1bXudZX75drERpaMeLZC3+aJ71rwGNfkziUHU0qD2RTpM7gNX9H9lUhmcl8KEaoV4ygH
	x86mAzag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaX-0000000Db7g-0H1I;
	Thu, 10 Dec 2026 01:04:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaS-0000000Db5I-1hO9;
	Thu, 10 Dec 2026 01:04:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C36943760;
	Thu, 10 Dec 2026 01:04:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FF01F00A12;
	Thu, 10 Dec 2026 01:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864684;
	bh=qU2FZAs7jNmhjwhloAeK9+qwk2/XUUpJoQb1sK3i8/4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GkzbUK0G7vSp8MP1Kd/9ZAgiPeSTQIhkp2F0THS53lBxx1roqg+8g84TrWXKsiQsT
	 lQnlNC867ilx36ZnEIU7dVI3j54helkPdpsb64JzSAiBK1SJ5MQnLSB3qEaoH8Jb9H
	 Zamroxk0LVqTa0op+GHal+9mtvOarO5mUmSTSv8kcLh/uhfQkkPwpRC2Txzm0B5ZSQ
	 Z+WBSfW12aZkUq97lQUpLYP9AeAE9hBbBvWruP8U1PfP114yRnE3B0MG2pvvUCHQ8s
	 QczGuGKzKaVtfhT4iXYh+SM4QpWmhyL1Fq3w8MxbaYemEVv5Hag46T8Oy5q7JQfopo
	 o5cZaBy2Y36FQ==
Subject: Re: [PATCH net-next v11 3/5] net: phy: stop postponing PHY interrupts
 when phy_suspend() fails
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
Date: Thu, 10 Dec 2026 01:04:42 +0000
Message-ID: <179686468219.3148.2414302734350991211@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-3-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-3-599e85d37092@iav.lv>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUocykgdG8gY29uc2lkZXIuCgpDcml0aWNhbDogMCDCtyBIaWdoOiAw
IMK3IE1lZGl1bTogMSDCtyBMb3c6IDAKCklmIHlvdSBiZWxpZXZlIG5vbmUgb2YgdGhlIGlzc3Vl
cyBhcmUgbGVnaXRpbWF0ZSwgcGxlYXNlIHJlcGx5IHRvIGVhY2gKaXNzdWUgb2YgTWVkaXVtIHNl
dmVyaXR5IG9yIGhpZ2hlciBhbmQgZXhwbGFpbiB3aHkgdGhlIEFJIGlzIHdyb25nLgpJZiBhbnkg
b2YgdGhlbSBhcmUgbGVnaXRpbWF0ZSBhbmQgeW91IHBsYW4gdG8gcmVzcGluLCBwbGVhc2UgbGV0
IHBhdGNod29yawprbm93IGJ5IGluY2x1ZGluZyAicHctYm90OiBjciIgYXMgYSBzZXBhcmF0ZSBs
aW5lIGF0IHRoZSBlbmQgb2YgeW91ciByZXBseQoob25lIHN1Y2ggcmVwbHkgcGVyIHNlcmllcyBp
cyBlbm91Z2gpLgoKLSBbTWVkaXVtXSBUaGUgbmV3IGVycm9yIHBhdGggaW4gbWRpb19idXNfcGh5
X3N1c3BlbmQoKQogIChkcml2ZXJzL25ldC9waHkvcGh5X2RldmljZS5jLCB0aGUgYGlmIChyZXQp
YCBicmFuY2ggYWZ0ZXIgYHJldCA94oCmCgotLQoKbmV0OiBwaHk6IHN0b3AgcG9zdHBvbmluZyBQ
SFkgaW50ZXJydXB0cyB3aGVuIHBoeV9zdXNwZW5kKCkgZmFpbHMKClRoaXMgcGF0Y2ggY2hhbmdl
cyBtZGlvX2J1c19waHlfc3VzcGVuZCgpIHNvIHRoYXQgYSBwaHlfc3VzcGVuZCgpIGZhaWx1cmUK
aXMgaGFuZGxlZC4gT24gZmFpbHVyZSBpdCB1bmRvZXMgdGhlIGludGVycnVwdCBwb3N0cG9uaW5n
IGFuZCByZXN0YXJ0cyB0aGUKc3RhdGUgbWFjaGluZSwgc2luY2UgdGhlIFBNIGNvcmUgd2lsbCBu
b3QgY2FsbCB0aGUgcmVzdW1lIGNhbGxiYWNrLiBJdCBhbHNvCnNldHMgc3VzcGVuZGVkX2J5X21k
aW9fYnVzIG9ubHkgYWZ0ZXIgcGh5X3N1c3BlbmQoKSBzdWNjZWVkcy4KCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbmV0L3BoeS9waHlfZGV2aWNlLmMgYi9kcml2ZXJzL25ldC9waHkvcGh5X2Rldmlj
ZS5jCj4gaW5kZXggYTYwODkxMGEyZWI2Mi4uY2E5YjdiYzRlMDZhOSAxMDA2NDQKPiAtLS0gYS9k
cml2ZXJzL25ldC9waHkvcGh5X2RldmljZS5jCj4gKysrIGIvZHJpdmVycy9uZXQvcGh5L3BoeV9k
ZXZpY2UuYwoKWyAuLi4gXQoKPiBAQCAtMzg1LDkgKzM4NiwyMCBAQCBzdGF0aWMgX19tYXliZV91
bnVzZWQgaW50IG1kaW9fYnVzX3BoeV9zdXNwZW5kKHN0cnVjdCBkZXZpY2UgKmRldikKPiAgCWlm
ICghbWRpb19idXNfcGh5X21heV9zdXNwZW5kKHBoeWRldikpCj4gIAkJcmV0dXJuIDA7Cj4gIAo+
ICsJcmV0ID0gcGh5X3N1c3BlbmQocGh5ZGV2KTsKPiArCWlmIChyZXQpIHsKPiArCQkvKiBUaGUg
UE0gY29yZSBza2lwcyB0aGUgcmVzdW1lIGNhbGxiYWNrIG9mIGEgZGV2aWNlIHdob3NlCj4gKwkJ
ICogc3VzcGVuZCBjYWxsYmFjayBmYWlsZWQuCj4gKwkJICovCj4gKwkJbWRpb19idXNfcGh5X3Jl
c3VtZV9pcnEocGh5ZGV2KTsKPiArCQlpZiAocGh5X3VzZXNfc3RhdGVfbWFjaGluZShwaHlkZXYp
KQo+ICsJCQlwaHlfc3RhcnRfbWFjaGluZShwaHlkZXYpOwo+ICsJCXJldHVybiByZXQ7Cj4gKwl9
CgpbU2V2ZXJpdHk6IE1lZGl1bV0KVGhpcyBmYWlsdXJlIHBhdGggcmVzdG9yZXMgcGh5bGliJ3Mg
c29mdHdhcmUgc3RhdGUuIERvZXMgaXQgYWxzbyBuZWVkIHRvCnVuZG8gaGFyZHdhcmUgY2hhbmdl
cyB0aGF0IHRoZSBkcml2ZXIncyAtPnN1c3BlbmQoKSBtYWRlIGJlZm9yZSBpdCBmYWlsZWQ/CgpT
aW5jZSBtZGlvX2J1c19waHlfcmVzdW1lKCkgd2lsbCBub3QgcnVuLCBub3RoaW5nIGhlcmUgY2Fs
bHMKcGh5X2luaXRfaHcoKSwgd2hpY2ggcmUtcnVucyBjb25maWdfaW50ciwgb3IgX19waHlfcmVz
dW1lKCksIHdoaWNoIGNhbGxzCmRydi0+cmVzdW1lLgoKVGFrZSBkcDgzODY3IGFzIGFuIGV4YW1w
bGU6Cgpkcml2ZXJzL25ldC9waHkvZHA4Mzg2Ny5jOmRwODM4Njdfc3VzcGVuZCgpIHsKCS8qIERp
c2FibGUgUEhZIEludGVycnVwdHMgKi8KCWlmIChwaHlfaW50ZXJydXB0X2lzX3ZhbGlkKHBoeWRl
dikpIHsKCQlwaHlkZXYtPmludGVycnVwdHMgPSBQSFlfSU5URVJSVVBUX0RJU0FCTEVEOwoJCWRw
ODM4NjdfY29uZmlnX2ludHIocGh5ZGV2KTsKCX0KCglyZXR1cm4gZ2VucGh5X3N1c3BlbmQocGh5
ZGV2KTsKfQoKZHA4Mzg2N19jb25maWdfaW50cigpIHdyaXRlcyBNSUNSID0gMCwgd2hpY2ggbWFz
a3MgZXZlcnkgUEhZIGludGVycnVwdApzb3VyY2UuIGdlbnBoeV9zdXNwZW5kKCkgdGhlbiBkb2Vz
OgoKCXJldHVybiBwaHlfc2V0X2JpdHMocGh5ZGV2LCBNSUlfQk1DUiwgQk1DUl9QRE9XTik7CgpT
dXBwb3NlIHRoYXQgTURJTyByZWFkLW1vZGlmeS13cml0ZSBmYWlscy4gVGhlbiBwaHlfc3VzcGVu
ZCgpIHJldHVybnMgdGhlCmVycm9yLCBhbmQgdGhlIG5ldyBicmFuY2ggdW5tYXNrcyB0aGUgaG9z
dCBJUlEgYW5kIHJlc3RhcnRzIHRoZSBzdGF0ZQptYWNoaW5lIGluIGludGVycnVwdCBtb2RlLiBU
aGUgUEhZJ3Mgb3duIGludGVycnVwdCBtYXNrIHN0YXlzIGFsbC1vZmYsIGFuZApwaHlkZXYtPmlu
dGVycnVwdHMgc3RheXMgUEhZX0lOVEVSUlVQVF9ESVNBQkxFRC4KCldvdWxkIGxpbmsgdXAvZG93
biBldmVudHMgdGhlbiBiZSBsb3N0IGFmdGVyIHRoZSBmaXJzdCBzdGF0ZSBtYWNoaW5lIHBhc3Ms
CnVudGlsIGFuIGlmZG93bi9pZnVwIGNhbGxzIHBoeV9zdGFydCgpLT5fX3BoeV9yZXN1bWUoKS0+
ZHA4Mzg2N19yZXN1bWUoKT8KCkJlZm9yZSB0aGlzIHBhdGNoIHRoZSBQSFkgd2FzIGFsc28gdW51
c2FibGUgYWZ0ZXIgYSBmYWlsZWQgc3VzcGVuZCwgc28KdGhpcyBpcyBub3QgYSBuZXcgYnJlYWth
Z2UuIFRoZSAtRUJVU1kgV29MIHJldHVybiBmcm9tIHBoeV9zdXNwZW5kKCkKaGFwcGVucyBiZWZv
cmUgZHJ2LT5zdXNwZW5kIHJ1bnMsIGFuZCB0aGlzIGNoYW5nZSBmdWxseSBoYW5kbGVzIGl0LiBU
aGUKZ2FwIGlzIG9ubHkgZm9yIGRyaXZlcnMgd2hvc2UgLT5zdXNwZW5kKCkgY2hhbmdlcyBzZXZl
cmFsIHJlZ2lzdGVycyBhbmQKZmFpbHMgcGFydHdheSB0aHJvdWdoLgoKV291bGQgaXQgbWFrZSBz
ZW5zZSBmb3IgdGhpcyBicmFuY2ggdG8gYWxzbyByZWluaXRpYWxpemUgdGhlIFBIWSwgZm9yCmV4
YW1wbGUgdGhyb3VnaCBwaHlfaW5pdF9odygpIGFuZCBwaHlfcmVzdW1lKCksIG9yIHNob3VsZCBk
cml2ZXJzIGJlCmV4cGVjdGVkIHRvIHJvbGwgYmFjayB0aGVpciBvd24gcGFydGlhbCBjaGFuZ2Vz
IG9uIGZhaWx1cmU/Cgo+ICsKPiAgCXBoeWRldi0+c3VzcGVuZGVkX2J5X21kaW9fYnVzID0gMTsK
PiAgCj4gLQlyZXR1cm4gcGh5X3N1c3BlbmQocGh5ZGV2KTsKPiArCXJldHVybiAwOwo+ICB9Cgot
LSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5saW51eC5kZXYv
c2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjA3LWI0LXBoeWxpYi1tYWMtcG0taXJxLXYzLXYxMS0w
LTU5OWU4NWQzNzA5MiU0MGlhdi5sdgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlw
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yb2NrY2hpcAo=
