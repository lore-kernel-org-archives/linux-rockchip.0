Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E80606A31C
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 21:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dQgYgHOU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xwSVUY7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3h+ofGipe2H0kAE7HGzBuaBlO7+Jpj3YMpUD+8/E9ZQ=; b=dQgYgHOUecLtYuDrxDJzsY7byj
	fwZwEqv18xmRcnwfITzzhbvRKK2TP0qGytIYJQObm+g8z5oOgjFVIFPBUoeRV7EcwDs7VsPWTNA7I
	jpEj9OT2XA3RACx4cRqatMRBeQEtjplW5Yx5VyVR4OFCptPvGq9fzRVJtexgmhQ8QpOldPBfQgnwc
	CFP+P3DVQ3a1q0Xkw0qkU1yh+Hif+qI/S8dbqAT+PitxoMX1k/yF4/gc5iIvf9t/NqMOsvjdO1nqG
	5fgtPiCHsYYGXW2S9Wc3vkghCcVCaXP7hRkhv/JHDY8RTbEgHXXn/52TmaJtP+U6tqEm0Pwr02YYh
	zA5R42AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagk2-00000007Z6T-1Uql;
	Mon, 07 Dec 2026 21:59:26 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagjZ-00000007Yub-2ZOk;
	Mon, 07 Dec 2026 21:59:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=arT2+HkFgFDO8XiEMY28Tkp0bn4pGXySukEIqDly7TA=; b=xwSVUY7wqcemlPrZsxY/A2+Kc9
	yVjf0dgHlK0IajW+QX8vsvcQolbS/egOQOwDI8QOaBMI1Gve5vj8eu/Mkny9kJX2BcNn76FXbtlpH
	x+AILBTR9FBIzKId5m0NMgnDwCaQVP4pQcx+YMGBJ6cM/9uRl+L3n2n3hUrJRt4F6Jesm3mILK9OR
	pcabhzdkmQX0dXVhdW534BWwuz19BLUXWJr1HvermbBBZMnqbiOOAgAIwC9heGJV5ni3SqQDERz12
	3qgU7dhiemT88xBxHbf8lY0oSruEAb9B/RFCUNU0o7PQT5wlT/Y9ht5UqLP8vBTd3E3o/cDN+UsBm
	2L0hBTWw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 1579567540@qq.com
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Cunhao Lu <1579567540@qq.com>
Subject: Re: [PATCH v2 2/2] thermal: rockchip: Add RK3572 support
Date: Mon, 07 Dec 2026 22:58:52 +0100
Message-ID: <xc07HWytR_yE7Z2AD0kHZw@sntech.de>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
 <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135900_492825_96C5A80B 
X-CRM114-Status: GOOD (  14.99  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMy4gRGV6ZW1iZXIgMjAyNiwgMDg6MTA6MjcgTWl0dGVsZXVyb3DDpGlz
Y2hlIE5vcm1hbHplaXQgc2NocmllYiBDdW5oYW8gTHUgdmlhIEI0IFJlbGF5Ogo+IEZyb206IEN1
bmhhbyBMdSA8MTU3OTU2NzU0MEBxcS5jb20+Cj4gCj4gQWRkIHN1cHBvcnQgZm9yIHRoZSBmaXZl
IFRTQURDIGNoYW5uZWxzIG9uIHRoZSBSSzM1NzI6IGNlbnRlciwgR1BVL05QVSwKPiBERFIsIGxp
dHRsZSBDUFUgY29yZXMgYW5kIGJpZyBDUFUgY29yZXMuCj4gCj4gU2lnbmVkLW9mZi1ieTogQ3Vu
aGFvIEx1IDwxNTc5NTY3NTQwQHFxLmNvbT4KClJldmlld2VkLWJ5OiBIZWlrbyBTdHVlYm5lciA8
aGVpa29Ac250ZWNoLmRlPgoKCj4gIGRyaXZlcnMvdGhlcm1hbC9yb2NrY2hpcF90aGVybWFsLmMg
fCAyOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAyOCBp
bnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGhlcm1hbC9yb2NrY2hpcF90
aGVybWFsLmMgYi9kcml2ZXJzL3RoZXJtYWwvcm9ja2NoaXBfdGhlcm1hbC5jCj4gaW5kZXggNWUz
MjcwMzk2MGJhLi5lNzYyZGFhYjViMDEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy90aGVybWFsL3Jv
Y2tjaGlwX3RoZXJtYWwuYwo+ICsrKyBiL2RyaXZlcnMvdGhlcm1hbC9yb2NrY2hpcF90aGVybWFs
LmMKPiBAQCAtMTMwMyw2ICsxMzAzLDMxIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgcm9ja2NoaXBf
dHNhZGNfY2hpcCByazM1NjhfdHNhZGNfZGF0YSA9IHsKPiAgCX0sCj4gIH07Cj4gIAo+ICtzdGF0
aWMgY29uc3Qgc3RydWN0IHJvY2tjaGlwX3RzYWRjX2NoaXAgcmszNTcyX3RzYWRjX2RhdGEgPSB7
Cj4gKwkvKiBjZW50ZXIsIGdwdV9ucHUsIGRkciwgbGl0dGxlX2NvcmUsIGJpZ19jb3JlICovCj4g
KwkuY2huX29mZnNldCA9IDAsCj4gKwkuY2huX251bSA9IDUsIC8qIGZpdmUgY2hhbm5lbHMgZm9y
IHRzYWRjICovCj4gKwkuZ3JmX3JlcXVpcmVkID0gZmFsc2UsCj4gKwkudHNodXRfbW9kZSA9IFRT
SFVUX01PREVfR1BJTywgLyogZGVmYXVsdCBUU0hVVCB2aWEgR1BJTyBnaXZlIFBNSUMgKi8KPiAr
CS50c2h1dF9wb2xhcml0eSA9IFRTSFVUX0xPV19BQ1RJVkUsIC8qIGRlZmF1bHQgVFNIVVQgTE9X
IEFDVElWRSAqLwo+ICsJLnRzaHV0X3RlbXAgPSA5NTAwMCwKPiArCS5pbml0aWFsaXplID0gcmtf
dHNhZGN2OF9pbml0aWFsaXplLAo+ICsJLmlycV9hY2sgPSBya190c2FkY3Y0X2lycV9hY2ssCj4g
KwkuY29udHJvbCA9IHJrX3RzYWRjdjRfY29udHJvbCwKPiArCS5nZXRfdGVtcCA9IHJrX3RzYWRj
djRfZ2V0X3RlbXAsCj4gKwkuc2V0X2FsYXJtX3RlbXAgPSBya190c2FkY3YzX2FsYXJtX3RlbXAs
Cj4gKwkuc2V0X3RzaHV0X3RlbXAgPSBya190c2FkY3YzX3RzaHV0X3RlbXAsCj4gKwkuc2V0X3Rz
aHV0X21vZGUgPSBya190c2FkY3Y0X3RzaHV0X21vZGUsCj4gKwkuZ2V0X3RyaW1fY29kZSA9IHJr
X3RzYWRjdjJfZ2V0X3RyaW1fY29kZSwKPiArCS50cmltX3Nsb3BlID0gOTIzLAo+ICsJLnRhYmxl
ID0gewo+ICsJCS5pZCA9IHJrMzU4OF9jb2RlX3RhYmxlLAo+ICsJCS5sZW5ndGggPSBBUlJBWV9T
SVpFKHJrMzU4OF9jb2RlX3RhYmxlKSwKPiArCQkuZGF0YV9tYXNrID0gVFNBRENWNF9EQVRBX01B
U0ssCj4gKwkJLm1vZGUgPSBBRENfSU5DUkVNRU5ULAo+ICsJfSwKPiArfTsKPiArCj4gIHN0YXRp
YyBjb25zdCBzdHJ1Y3Qgcm9ja2NoaXBfdHNhZGNfY2hpcCByazM1NzZfdHNhZGNfZGF0YSA9IHsK
PiAgCS8qIHRvcCwgYmlnX2NvcmUsIGxpdHRsZV9jb3JlLCBkZHIsIG5wdSwgZ3B1ICovCj4gIAku
Y2huX29mZnNldCA9IDAsCj4gQEAgLTEzODgsNiArMTQxMyw5IEBAIHN0YXRpYyBjb25zdCBzdHJ1
Y3Qgb2ZfZGV2aWNlX2lkIG9mX3JvY2tjaGlwX3RoZXJtYWxfbWF0Y2hbXSA9IHsKPiAgCQkuZGF0
YSA9ICh2b2lkICopJnJrMzU2OF90c2FkY19kYXRhLAo+ICAJfSwKPiAgCXsKPiArCQkuY29tcGF0
aWJsZSA9ICJyb2NrY2hpcCxyazM1NzItdHNhZGMiLAo+ICsJCS5kYXRhID0gJnJrMzU3Ml90c2Fk
Y19kYXRhLAo+ICsJfSwgewo+ICAJCS5jb21wYXRpYmxlID0gInJvY2tjaGlwLHJrMzU3Ni10c2Fk
YyIsCj4gIAkJLmRhdGEgPSAodm9pZCAqKSZyazM1NzZfdHNhZGNfZGF0YSwKPiAgCX0sCj4gCj4g
CgoKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2Nr
Y2hpcAo=
