Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C43606A333
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 10:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rtcup3iE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=iTJP3JBV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0XGsXYskuoVdKmGqr3oT8TgYoH8h8H95ai4Grx3QiQE=; b=Rtcup3iEVGyxSGvKipJTfitzIe
	0HT8BKSDBRTLR+YBTRthhLbEu2r7y9bYYXhQhVJFxtQ4s8jq6/TVNe2a/3RcJBFpdaKIX/yD/Qu+I
	thQh84gjt4pF5NwwOAr/kHo/RdywXC0KthvX86+QVuGQQHMlP0zOXe6FLLLTRgk0TAkYaoE2Yi27K
	v8FmiFMsW/sI6yan0cotI+UrBF5ONaJs0tbdl4/ngUCWBxh10mjJXa0b8fVdzretJRFlo1XOtctyS
	9iUhz7s6EFrC7UspiH0q3mD07/zHKrVzde0ySyIjr8QykvLeMiRbZev3crdpBDMMFy8olGQ8fNEZT
	m09MDA7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQKP-0000000HVYG-0vxm;
	Fri, 04 Dec 2026 10:15:45 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQKH-0000000HVVp-2Oek;
	Fri, 04 Dec 2026 10:15:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=dP6lSN6jdyc0IbYY5WIYjMa9EHtLfJ2rrT5//9UVTIc=; b=iTJP3JBVn00YdoJbEAyzDsM7FZ
	CHy1P+xMexq+8xZH+li4fGAbTDlCH7y/KOUsEZHjTTnxa1rqLzE77RAimAoVTKC4swtEsPz2rOjnA
	rpYQsL0hwYCGIeIjXPyTlHTViDanL8lKtqkKUzHAC+cHLiOdrjNtsd50MJLWX2+HFl4lsDTP0josR
	4zhLlo1mhLaiZWLREO437kG3xLZHDAS3mfBnYB1HVNep+xpaQgc+bLHox8sXoAQLuYuD/i6SJFCtu
	OptOYUa+WS3Yc4IAFWJq5yzkHRIrt3YiscC5Cg4CmcQwwzDExhpQLkaIjVyzzMr40QsMvpegJTPTx
	659NSD8g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Thomas Abraham <thomas.ab@samsung.com>,
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before registering
 notifier
Date: Fri, 04 Dec 2026 11:15:32 +0100
Message-ID: <1_PSBflJTnmntnWQ9VtHNQ@sntech.de>
In-Reply-To: <010ICbrATgGeRZaQVEZmbA@sntech.de>
References: <20261127192620.3443537-1-lee@kernel.org>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
 <010ICbrATgGeRZaQVEZmbA@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_021537_632594_0130BD36 
X-CRM114-Status: GOOD (  15.52  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRnJlaXRhZywgNC4gRGV6ZW1iZXIgMjAyNiwgMTE6MTQ6MTAgTWl0dGVsZXVyb3DDpGlzY2hl
IE5vcm1hbHplaXQgc2NocmllYiBIZWlrbyBTdMO8Ym5lcjoKPiBIaSBKZXJvbWUsCj4gCj4gQW0g
TWl0dHdvY2gsIDIuIERlemVtYmVyIDIwMjYsIDIwOjAzOjQ4IE1pdHRlbGV1cm9ww6Rpc2NoZSBO
b3JtYWx6ZWl0IHNjaHJpZWIgSmVyb21lIEJydW5ldDoKPiA+IE9uIDIwMjYtMTEtMzAgMTQ6NTE6
MzgrMDA6MDAsIExlZSBKb25lcyB3cm90ZToKPiA+ID4gT24gU3VuLCAyOSBOb3YgMjAyNiwgSGVp
a28gU3R1ZWJuZXIgd3JvdGU6Cj4gPiA+IAo+ID4gPiA+IEFtIEZyZWl0YWcsIDI3LiBOb3ZlbWJl
ciAyMDI2LCAyMDoyNToyOSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVpdCBzY2hyaWViIExl
ZSBKb25lczoKPiA+ID4gPiAKPiA+ID4gPiBub3RoaW5nIGFnYWluc3QgdGhpcyBwYXRjaCwgYnV0
IGl0J3MgaW50ZXJlc3RpbmcgdGhhdCBzYXNoaWtvIGRpZCBub3QKPiA+ID4gPiBub3RpY2UgdGhh
dCByb2NrY2hpcF9jbGtfcmVnaXN0ZXJfY3B1Y2xrX211bHRpX3BsbCgpIGhhcyBhIHNpbWlsYXIK
PiA+ID4gPiBwYXR0ZXJuPwo+ID4gCj4gPiBUaG9zZSBhbmQgdGhlIG90aGVyIHByZS1leGlzdGlu
ZyBpc3N1ZXMgY2FuIGFkZHJlc3NlZCB3aXRoIGZvbGxvd3Vwcy4KPiA+IFRoZSByb2NrY2hpcCBj
aGFuZ2VzIGFyZSB0aGUgb25seSBvbmUgdGhhdCB3b3VsZCBub3JtYWxseSBnbyB0aHJvdWdoIGEg
c3VidHJlZS4KPiA+IAo+ID4gSGVpa28gZG8geW91IHByZWZlciB0byBoYW5kbGUgdGhlc2UgMiBj
aGFuZ2VzIHlvdXJzZWxmID8gaXQgbWlnaHQgYmUgYmVzdCBpZiB5b3UKPiA+IGhhdmUgb3RoZXIg
Y2hhbmdlcyBmb3IgdXMgaW4gdGhpcyBjeWNsZS4gT3RoZXJ3aXNlIEkgY2FuIHBpY2sgdGhpcyB1
cCBkaXJlY3RseS4KPiAKPiBZZWFoLCBJIGFncmVlIHdpdGggdGhhdCAoZm9sbG93IHVwIHBhdGNo
ZXMpIGFuZCBkbyBwbGFuIHRvIGFwcGx5IHRoaXMKPiBwYXRjaCBteXNlbGYsIGFzIHRoZXJlIGFy
ZSBtb3JlIGNsb2NrIGNoYW5nZXMgcGVuZGluZyB0b28uCgp0b28gbGF0ZSBpdCBzZWVtcyA6LSkK
KGp1c3Qgc2F3IHRoZSBhcHBsaWVkIG1lc3NhZ2UpCgpCdXQgSSBndWVzcyB0aGlzIGdvaW5nIGRp
cmVjdGx5IHRocm91Z2ggc2hvdWxkIGFsc28gYmUgZmluZSwgYXMgdGhlcmUKc2hvdWxkbid0IGJl
IGNvbmZsaWN0cyB3aXRoIG90aGVyIGNoYW5nZXMuCgoKSGVpa28KCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
