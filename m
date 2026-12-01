Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1AA606A681
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 07:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MuWeKIEt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvW+FVut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2MNZ+o0/vZsWbzdF1t4QBAQQ9LxTSrYYya4F02pkN2Y=; b=MuWeKIEt+aaGQAydSqHPXFgJZ4
	bPd3KfwsB83wnQFVsjMVSo9qE86cBe1nIvaMauTZ04l9NWjrbXdSQHUBCkFsEC2I4luapCcmGphsx
	504SRN6C7XBycLdJIUcAdR8BpLKdHj+iyUp0pxqwJ7jA5+W0V6Vq+8cXIfd1MePCZR2ekY5Ul00iK
	8ae/BSeCj7ngOpnC9VRVlUwN29ZKTgY00SfIdcIEcq1yPvoNFcfL4HIy8GRkjleDND07MTrXllney
	0N3CjuNckHT/v7SU89EsdCbV5XyttEDgRsYG+NhDqOlaDb3YtZAmkNVB4KqGzYMawjAAerKjVqdrw
	8RPZ9G4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIKM-00000006uPE-3ux7;
	Tue, 01 Dec 2026 07:31:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIKA-00000006uLB-2XKt;
	Tue, 01 Dec 2026 07:30:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D32543528;
	Tue,  1 Dec 2026 07:30:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0AEA1F00897;
	Tue,  1 Dec 2026 07:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110250;
	bh=5XygkUa3/5sMz28ccXD1UVWOtmP5lfoiTDvsYj9xjHE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bvW+FVutZ/gvTqpQ/cCP7+mTUh3SdHwthektC+7BiMKfE9upR28gcvjZZtxYkNieT
	 VIPf6vJRJJXcs6KSTp+QC0oYM0eePur6/YLciWsZ749GKxwDIt69AIhqQc/l9ZWf34
	 wv0lDn1TbuXam5RlvUNPE0bYTwPCs3Xla/CYhendAVvcwXiu0YitEK+2HtrOvkOoSK
	 2NnvPGdjTaVArTHEw6V1FUGLVKi07a1aILJTMo5TVb2ckN3vmvMnvjoWKguijzQP/3
	 laUjB2GjkEePXZoNc8kh9onOmyn2RAYUycnUAWMjaF+DYzPO0g6gg/UTfe8bWdrAWi
	 02r8d0q2ED7Og==
Subject: Re: [PATCH net v9 3/5] net: phy: stop postponing PHY interrupts when
 phy_suspend() fails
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
Date: Tue, 01 Dec 2026 07:30:48 +0000
Message-ID: <179611024824.3146.12326645036576718233@kernel.org>
In-Reply-To: <20261130-b4-phylib-mac-pm-irq-v3-v9-3-7b9c3c9ac9f7@iav.lv>
References: <20261130-b4-phylib-mac-pm-irq-v3-v9-3-7b9c3c9ac9f7@iav.lv>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
cyBlbm91Z2gpLgoKLSBbTWVkaXVtXSBUaGUgbmV3IGZhaWx1cmUgYnJhbmNoIGluIG1kaW9fYnVz
X3BoeV9zdXNwZW5kKCkKICAoZHJpdmVycy9uZXQvcGh5L3BoeV9kZXZpY2UuYykgdW5kb2VzIG9u
bHkgdGhlIHBoeWxpYiBzaWRlIG9mIHRoZeKApgoKLS0KCm5ldDogcGh5OiBzdG9wIHBvc3Rwb25p
bmcgUEhZIGludGVycnVwdHMgd2hlbiBwaHlfc3VzcGVuZCgpIGZhaWxzCgpXaGVuIHBoeV9zdXNw
ZW5kKCkgZmFpbHMgaW4gbWRpb19idXNfcGh5X3N1c3BlbmQoKSwgdGhlIHBhdGNoIG5vdyB1bmRv
ZXMKdGhlIGludGVycnVwdCBwb3N0cG9uaW5nIGFuZCByZXN0YXJ0cyB0aGUgc3RhdGUgbWFjaGlu
ZS4gSXQgYWxzbyBzZXRzCnN1c3BlbmRlZF9ieV9tZGlvX2J1cyBvbmx5IG9uY2UgcGh5X3N1c3Bl
bmQoKSBoYXMgc3VjY2VlZGVkLiBUaGUgZXJyb3IKcGF0aHMgb2YgbWRpb19idXNfcGh5X3Jlc3Vt
ZSgpIGFyZSBsZWZ0IGFzIHRoZXkgd2VyZS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3Bo
eS9waHlfZGV2aWNlLmMgYi9kcml2ZXJzL25ldC9waHkvcGh5X2RldmljZS5jCj4gaW5kZXggZjJl
MjM3MGI0YmU3Yy4uMmQyMDU4YzI5ZjMwMCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL25ldC9waHkv
cGh5X2RldmljZS5jCj4gKysrIGIvZHJpdmVycy9uZXQvcGh5L3BoeV9kZXZpY2UuYwoKWyAuLi4g
XQoKPiBAQCAtMzg1LDkgKzM4NiwyMCBAQCBzdGF0aWMgX19tYXliZV91bnVzZWQgaW50IG1kaW9f
YnVzX3BoeV9zdXNwZW5kKHN0cnVjdCBkZXZpY2UgKmRldikKPiAgCWlmICghbWRpb19idXNfcGh5
X21heV9zdXNwZW5kKHBoeWRldikpCj4gIAkJcmV0dXJuIDA7Cj4gIAo+ICsJcmV0ID0gcGh5X3N1
c3BlbmQocGh5ZGV2KTsKPiArCWlmIChyZXQpIHsKPiArCQkvKiBUaGUgUE0gY29yZSBza2lwcyB0
aGUgcmVzdW1lIGNhbGxiYWNrIG9mIGEgZGV2aWNlIHdob3NlCj4gKwkJICogc3VzcGVuZCBjYWxs
YmFjayBmYWlsZWQuCj4gKwkJICovCj4gKwkJbWRpb19idXNfcGh5X3Jlc3VtZV9pcnEocGh5ZGV2
KTsKPiArCQlpZiAocGh5X3VzZXNfc3RhdGVfbWFjaGluZShwaHlkZXYpKQo+ICsJCQlwaHlfc3Rh
cnRfbWFjaGluZShwaHlkZXYpOwo+ICsJCXJldHVybiByZXQ7Cj4gKwl9CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KVGhpcyBicmFuY2ggdW5kb2VzIHRoZSBwaHlsaWIgc2lkZSBvZiB0aGUgc3VzcGVuZC4g
RG9lcyBpdCBhbHNvIHVuZG8gd2hhdApwaHlkcnYtPnN1c3BlbmQoKSBtYXkgaGF2ZSBkb25lIHRv
IHRoZSBoYXJkd2FyZSBiZWZvcmUgaXQgZmFpbGVkPwpwaHlfc3VzcGVuZCgpIGRvZXNuJ3Qgcm9s
bCBhbnl0aGluZyBiYWNrLiBPbiBlcnJvciBpdCBvbmx5IHNraXBzIHNldHRpbmcKcGh5ZGV2LT5z
dXNwZW5kZWQuCgpTb21lIFBIWSBkcml2ZXJzIG1hc2sgdGhlaXIgb3duIGludGVycnVwdCBzb3Vy
Y2VzIGZpcnN0IGFuZCB0aGVuIGRvIGEKcG93ZXItZG93biBNRElPIHdyaXRlIHRoYXQgY2FuIGZh
aWwuIEZvciBleGFtcGxlOgoKZHJpdmVycy9uZXQvcGh5L21hcnZlbGwtODhxMnh4eC5jOm12ODhx
Mnh4eF9zdXNwZW5kKCkgewoJLi4uCglpZiAocGh5X2ludGVycnVwdF9pc192YWxpZChwaHlkZXYp
KSB7CgkJcGh5ZGV2LT5pbnRlcnJ1cHRzID0gUEhZX0lOVEVSUlVQVF9ESVNBQkxFRDsKCQlyZXQg
PSBtdjg4cTJ4eHhfY29uZmlnX2ludHIocGh5ZGV2KTsKCQlpZiAocmV0KQoJCQlyZXR1cm4gcmV0
OwoJfQoKCXJldHVybiBwaHlfc2V0X2JpdHNfbW1kKHBoeWRldiwgTURJT19NTURfUE1BUE1ELCBN
RElPX0NUUkwxLAoJCQkJTURJT19DVFJMMV9MUE9XRVIpOwp9Cgprc3pwaHlfc3VzcGVuZCgpIGlu
IG1pY3JlbC5jIGZvbGxvd3MgdGhlIHNhbWUgcGF0dGVybiB0aHJvdWdoCmRydi0+Y29uZmlnX2lu
dHIoKSBhbmQgdGhlbiBrc3pwaHlfZ2VuZXJpY19zdXNwZW5kKCktPmdlbnBoeV9zdXNwZW5kKCku
ClNvIGRvZXMgZHA4Mzg2N19zdXNwZW5kKCksIHRocm91Z2ggZHA4Mzg2N19jb25maWdfaW50cigp
IGFuZCB0aGVuCmdlbnBoeV9zdXNwZW5kKCkuCgpTdXBwb3NlIHRoZSBmaW5hbCBwb3dlci1kb3du
IHdyaXRlIGZhaWxzLCBmb3IgZXhhbXBsZSB3aXRoIGFuIE1ESU8gdGltZW91dApvciAtRUlPLiBU
aGUgUEhZJ3MgaW50ZXJydXB0IGdlbmVyYXRpb24gaXMgdGhlbiBtYXNrZWQgaW4gaGFyZHdhcmUg
YW5kCnBoeWRldi0+aW50ZXJydXB0cyBpcyBzdGlsbCBQSFlfSU5URVJSVVBUX0RJU0FCTEVELiBP
bmx5IHRoZSBkcml2ZXJzJwpyZXN1bWUgY2FsbGJhY2tzLCBzdWNoIGFzIG12ODhxMnh4eF9yZXN1
bWUoKSBhbmQga3N6cGh5X3Jlc3VtZSgpLCB0dXJuIGl0CmJhY2sgb24uIFRoaXMgYnJhbmNoIGNh
bGxzIG5laXRoZXIgcGh5X3Jlc3VtZSgpIG5vciBwaHlfaW5pdF9odygpLgoKcGh5ZGV2LT5pcnEg
aXMgc3RpbGwgdmFsaWQsIHNvIHBoeV9wb2xsaW5nX21vZGUoKSByZXR1cm5zIGZhbHNlLiBBZnRl
ciB0aGUKcmVzdGFydGVkIHN0YXRlIG1hY2hpbmUgcnVucyBvbmNlLCBwaHlsaWIgd2FpdHMgZm9y
IFBIWSBpbnRlcnJ1cHRzIHRoZQpoYXJkd2FyZSBubyBsb25nZXIgZ2VuZXJhdGVzLiBXb3VsZCBs
aW5rIHVwL2Rvd24gY2hhbmdlcyB0aGVuIGJlIGxvc3QKdW50aWwgaWZkb3duL2lmdXAgb3IgdGhl
IG5leHQgc3VjY2Vzc2Z1bCBzdXNwZW5kL3Jlc3VtZSBjeWNsZT8KCldvdWxkIGNhbGxpbmcgcGh5
X3Jlc3VtZSgpIGhlcmUgaGVscD8gX19waHlfcmVzdW1lKCkgY2FsbHMKcGh5ZHJ2LT5yZXN1bWUo
KSB3aGV0aGVyIG9yIG5vdCBwaHlkZXYtPnN1c3BlbmRlZCBpcyBzZXQuIFRoZSBvdGhlciBvcHRp
b24Kd291bGQgYmUgZm9yIHRoZXNlIGRyaXZlcnMnIHN1c3BlbmQgY2FsbGJhY2tzIHRvIHVuZG8g
dGhlaXIgaW50ZXJydXB0Cm1hc2tpbmcgb24gZXJyb3IuCgo+ICsKPiAgCXBoeWRldi0+c3VzcGVu
ZGVkX2J5X21kaW9fYnVzID0gMTsKPiAgCj4gLQlyZXR1cm4gcGh5X3N1c3BlbmQocGh5ZGV2KTsK
PiArCXJldHVybiAwOwo+ICB9CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRk
ZXYtYWkuYm90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMTMwLWI0LXBoeWxp
Yi1tYWMtcG0taXJxLXYzLXY5LTAtN2I5YzNjOWFjOWY3JTQwaWF2Lmx2CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5n
IGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
