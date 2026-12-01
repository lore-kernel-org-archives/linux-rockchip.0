Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F0B606A325
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 09:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIlgdbMw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=FIgNSHfn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xSl+GOsXwp7J3+QDd1bEkQvWbsCLTOxfOxPD83+S1Io=; b=bIlgdbMwXUwp7YbVaV2dtDcdzl
	8r2vT5rBNDvsO2epabDpX0KfwHzkmWEUI7uy6r42ag09i8oSXt87/VVAljHYX6NIQDV8V5+gLhB46
	bL0lCqU5zV/xS+4AORKoyPqgXdp2oOOx/pwsiIcXs+uKSF1zUfDVGr+3iGsYm27Ykb69pCVUkpir/
	VNEJUY6HgBd7wtzGv9tJQeJonS3r8z2zyd1pmp7lcQ+poNR7cLpH6yExYJsLqBwwYsv6jpTB12U+v
	f2bKsi086VSZ4hjVPuOIl0/pM4xMqLCdRKXnyo5zvlmPv3IKhokTvVz74Zyk6YCxuc97OvW17yFLD
	cn0e5pPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKUV-00000007G5y-2gRc;
	Tue, 01 Dec 2026 09:49:39 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKUT-00000007G51-2e4i;
	Tue, 01 Dec 2026 09:49:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ry9FMVKInZ5jUquUUryKAZe4JAALmRbwnVLQ6cz/Z04=; b=FIgNSHfnBq4HO8AFPdKVp9suDo
	1lJinyabMnTbbXPI53M6KZv9mOc+MCwxv/4EfgDEeAdD14pr50b++EIo2M4xV0EGQDbly4TuDWXIP
	KQesS4utYolILcHur25KCZjBbK1G8XCqsqNmoPrjCKchGyr7OAkRI8O4g1pgWXDWef1syEQUmlqjP
	knCrtW302LoCKu6Wx3rxvGB5+Fk/Z5CsCM9xfEPIx9WgPHW5TTs/QZVsJ4HR+NYTxuz59KOZBCBNf
	uYRlnNOPPZ03vEJHYakQJv/gGOMIZ2Dacw3vUYIfWaM2gt3x7QMLVCtnapG1cYlLOXNKUVy6zBplq
	NdGieFog==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Tobias Merkens <tobias@merkens.bayern>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-mmc@vger.kernel.org, Tobias Merkens <tobias@merkens.bayern>
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi
 R2S
Date: Tue, 01 Dec 2026 10:49:34 +0100
Message-ID: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
In-Reply-To: <010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com>
References: <20261130174550.2304-1-tobias@merkens.bayern>
 <010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014937_666019_65EAE0E6 
X-CRM114-Status: GOOD (  22.34  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVG9iaWFzLAoKQW0gTW9udGFnLCAzMC4gTm92ZW1iZXIgMjAyNiwgMTg6NDY6MjAgTWl0dGVs
ZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBUb2JpYXMgTWVya2VuczoKPiBPbiBhIE5h
bm9QaSBSMlMgd2l0aCBhIFVIUy1JIFNEIGNhcmQgaW4gU0RSMTA0IG1vZGUsIHRoZSBib2FyZCBo
YW5ncwo+IGFmdGVyIGEgcmVib290IHVudGlsIHRoZSBwb3dlciBpcyByZW1vdmVkLiBBZnRlciB0
aGUgcmVib290IG9ubHkgdGhlIFNZUwo+IExFRCBsaWdodHMgdXAsIGFuZCB0aGUgYm9hcmQgZG9l
cyBub3QgYW5zd2VyIG9uIHRoZSBuZXR3b3JrLgo+IAo+IFRoZSBjYXVzZSBpcyBub3QgY29uZmly
bWVkLCBidXQgdGhlIGxpa2VseSBleHBsYW5hdGlvbiBpcyB0aGF0IHRoZSBjYXJkCj4gaXMgc3Rp
bGwgaW4gMS44ViBzaWduYWxsaW5nIHdoZW4gdGhlIFNvQyBpcyByZXNldC4gVGhlIGJvb3QgUk9N
IGFuZAo+IFUtQm9vdCB0aGVuIGNhbm5vdCByZWFkIHRoZSBjYXJkLCBiZWNhdXNlIHRoZXkgY29t
bXVuaWNhdGUgd2l0aCBpdCBhdAo+IDMuM1YuCj4gCj4gQ29tbWl0IDNjNmY5OGI2ZTY0ZSAoIm1t
YzogY29yZTogQWRkIHBvd2VyLW9mZi1kZWxheS11cyBzdXBwb3J0IikgbWFrZXMKPiB0aGUgZGVs
YXkgYWZ0ZXIgc3dpdGNoaW5nIG9mZiB0aGUgY2FyZCBzdXBwbHkgY29uZmlndXJhYmxlLCBhbmQg
aXRzCj4gZGVmYXVsdCBpcyAxIG1zLiBTZXQgdGhlIGRlbGF5IHRvIDEwIG1zIHNvIHRoYXQgdGhl
IGNhcmQgaGFzIHRpbWUgdG8KPiBkaXNjaGFyZ2UgYmVmb3JlIHRoZSBTb0MgaXMgcmVzZXQuIFRo
aXMga2VlcHMgdGhlIFVIUyBtb2RlcyBvZiB0aGUgY2FyZAo+IGVuYWJsZWQuCj4gCj4gT24gb25l
IGJvYXJkIHdpdGggb25lIGNhcmQsIGV2ZXJ5IHJlYm9vdCBoYW5ncyB3aXRoIHRoZSBkZWZhdWx0
IGRlbGF5LAo+IGJ1dCBldmVyeSB0ZXN0ZWQgcmVib290IHN1Y2NlZWRzIHdpdGggYSBkZWxheSBv
ZiAxLjUgbXMgb3IgbG9uZ2VyLiBUaGUKPiAxMCBtcyBpcyBhYm91dCBzZXZlbiB0aW1lcyB0aGUg
c2hvcnRlc3Qgc2V0dGluZyB0aGF0IHdvcmtlZC4KPiAKPiBUaGUgZGV2aWNldHJlZSBjaGFuZ2Ug
YW5kIHRoaXMgY2hhbmdlbG9nIHdlcmUgd3JpdHRlbiB3aXRoIGFuIEFJCj4gYXNzaXN0YW50IChD
bGF1ZGUsIGNsYXVkZS1zb25uZXQtNS01KS4gVGhlIHN1Ym1pdHRlciByZXZpZXdlZCBib3RoLgo+
IAo+IFNpZ25lZC1vZmYtYnk6IFRvYmlhcyBNZXJrZW5zIDx0b2JpYXNAbWVya2Vucy5iYXllcm4+
CgpGb3IgdGhhdCBiaXQgb2YgY2hhbmdlc2V0LCB0aGlzIGNvbW1pdCBtZXNzYWdlIGlzIHdheSB0
b28gbG9uZy4KUGxlYXNlIHRyeSB0byB3cml0ZSB0aGlzIHlvdXJzZWxmIC0gd2F5IG11Y2ggc2hv
cnRlci4KCkFsc28geW91ciBtYWlsZXIgbWFuZ2xlcyBtZXNzYWdlLWlkcywgYnJlYWtpbmcgdGhy
ZWFkaW5nIGFuZCBvbmUtcGF0Y2gKbWVzc2FnZXMgZG9uJ3QgbmVlZCBhIGNvdmVyLWxldHRlci4K
Cj4gLS0tCj4gIGFyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzI4LW5hbm9waS1yMnMu
ZHRzaSB8IDQgKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCj4gCj4gZGlm
ZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzI4LW5hbm9waS1yMnMu
ZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszMzI4LW5hbm9waS1yMnMuZHRz
aQo+IGluZGV4IDMwOGU1MjYuLmNjNTNhM2YgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290
L2R0cy9yb2NrY2hpcC9yazMzMjgtbmFub3BpLXIycy5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9i
b290L2R0cy9yb2NrY2hpcC9yazMzMjgtbmFub3BpLXIycy5kdHNpCj4gQEAgLTI3LDMgKzI3LDcg
QEAKPiAgCQl9Owo+ICAJfTsKPiAgfTsKPiArCj4gKyZzZG1tYyB7Cj4gKwlwb3dlci1vZmYtZGVs
YXktdXMgPSA8MTAwMDA+Owo+ICt9Owo+IAoKaWYgdGhpcyBpcyBuZWVkZWQgdG8gZGlzY2hhcmdl
IGNhcmRzIHRvIHN1cnZpdmUgcmVib290cywgc29tZWhvdyBwYXJ0IG9mCm1lIHRoaW5ncyBpZiB0
aGF0IGlzIG1vcmUgYSBwcm9wZXJ0eSBmb3IgdGhlIHJrMzMyOC5kdHNpLCBpbnN0ZWFkIG9mIGxh
dGVyCmhhdmluZyBkb3plbnMgb2Ygb2YgcGF0Y2hlcyBmb3IgZWFjaCBib2FyZCwgYWZ0ZXIgbW9y
ZSBwZW9wbGUgYWN0dWFsbHkKZGlzY292ZXIgdGhlIGlzc3VlIGFuZCBwb3NzaWJsZSBmaXguCgpB
ZnRlcmFsbCBtb3N0IGJvYXJkcyBmb2xsb3cgdGhlIHJlZmVyZW5jZSBkZXNpZ24gYW5kIDEwbXMg
b24gcmVib290Cihwcm9iYWJseSkgZG9uJ3QgcmVhbGx5IG1hdHRlciB0aGF0IG11Y2guCgoKSGVp
a28KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2Nr
Y2hpcAo=
