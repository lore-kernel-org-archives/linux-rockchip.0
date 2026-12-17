Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C0B606A32E
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 18:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nX/5Snbd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCuQLz4z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Lu+s0goc5mnVTdo5WwyTyqEvdU8PPXK7IlvVt9pYOQ=; b=nX/5SnbdSCQIPKAcYmkUzDK8gI
	ZsRQgTYPkjLEdgRkM8yjZxUEBPyzTED08xJ2pLgzEWPv1oAlgzLsJhIzKDOeO+6erIfXnbgNTt+Yd
	qNa6Yy4kwX3zfRBqgP2PPTm3aOFgsxBVlaLpViFjVLKS1Uh6C9Q67a1rwW69BN/QKkDkMSBghqBWc
	PT21eVCxcFzw+PP4Y2epWN7lbFUQG8l4Xff/bnFxjIP6RDLUZ5JXRSncz6cCZT+nmlP3cZAVuxVbC
	P4TN4VLVaKMO2DiQgEl4Cg56ETKgwdBW68O8PnnnaR/9ngzopjVATEXyMpnTx07DV3lLCvBPF9qgX
	ztu2RgYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG2V-000000003jv-3o1X;
	Thu, 17 Dec 2026 18:17:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG2C-000000003ZU-2W3j;
	Thu, 17 Dec 2026 18:17:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 853766175C;
	Thu, 17 Dec 2026 18:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316231F000DB;
	Thu, 17 Dec 2026 18:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531415;
	bh=CNSCCqEOClEHRKUTUmXWb7DPjVQdrdLj98lS6hZ8Aq8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RCuQLz4zcnXxbKCP5R7iws43oR180/znhLcrRdFJazvhJJH3ubuoBCARr8ol5rct3
	 2lUUy9InnfDcSMS6HNhBTIm/0yOtG4zzES5ExKgWfLjEvVq9gKSPwWyKQvUvmfKBFx
	 U57ogYu4ZgS9MmBhMnogLiOrdksfdyiewvpvZznOMcEYy71J5UBcTNxramnASlbNlM
	 fGLsw3FT2UylbscDCxFKEMiZirbTYd8USnZhU5hKeZNTevAVzcXxVOtvnJoM+iFtpZ
	 XaXEmi9LNZR0O9BLZeMt7/tBhqFWutpilEBCmowKufPYj6lZkBgD06SpE0YZMHZMf/
	 WqAVPJ6ZUat9w==
Subject: Re: [PATCH RESEND net v10 10/10] can: rockchip_canfd: serialize
 timecounter timestamp conversion
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:53 +0000
Message-ID: <179753141375.3144.9802801215053634027@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
X-sashiko-severity: Low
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
bW9yZSBzZXZlcmUKaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hlcyBvZiB0aGlzIHNlcmllcy4gVGhp
cyBtYWlsIGlzIG9ubHkgYW4gRllJLCBpbiBjYXNlCnlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5p
dCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4uCgpMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3Mg
Zm9yIHlvdXIgY29uc2lkZXJhdGlvbjoKCi0gW0xvd10gVGhlIHBhdGNoIGNhcnJpZXMgYEZpeGVz
OiA0ZTFhMThiYWIxMjRgIGFuZCBhIHBsYWluIGBDYzoKICBzdGFibGVAdmdlci5rZXJuZWwub3Jn
YCwgYnV0IGl0IGNhbm5vdCBidWlsZCBvciB3b3JrIG9uIHRvcCBvZuKApgoKLS0KCmNhbjogcm9j
a2NoaXBfY2FuZmQ6IHNlcmlhbGl6ZSB0aW1lY291bnRlciB0aW1lc3RhbXAgY29udmVyc2lvbgoK
VGhpcyBwYXRjaCB0YWtlcyB0aW1lc3RhbXBfbG9jayBhcm91bmQgdGltZWNvdW50ZXJfY3ljMnRp
bWUoKSBpbgpya2NhbmZkX3NrYl9zZXRfdGltZXN0YW1wKCkuIFRoZSB0aW1lc3RhbXAgd29ya2Vy
J3MgdGltZWNvdW50ZXJfcmVhZCgpCmNhbiB0aGVuIG5vIGxvbmdlciByYWNlIHdpdGggdGhlIFJY
LCBUWCBjb21wbGV0aW9uIGFuZCBlcnJvci1mcmFtZQpjb252ZXJzaW9ucy4gSXQgYWxzbyB1cGRh
dGVzIHRoZSBjb21tZW50IG9uIHRpbWVzdGFtcF9sb2NrIGluIHN0cnVjdApya2NhbmZkX3ByaXYu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9jYW4vcm9ja2NoaXAvcm9ja2NoaXBfY2FuZmQt
dGltZXN0YW1wLmMgYi9kcml2ZXJzL25ldC9jYW4vcm9ja2NoaXAvcm9ja2NoaXBfY2FuZmQtdGlt
ZXN0YW1wLmMKPiBpbmRleCA3YzdiOTUzNDNhYThiLi43NmQ1MjJlZTk3MmU3IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvbmV0L2Nhbi9yb2NrY2hpcC9yb2NrY2hpcF9jYW5mZC10aW1lc3RhbXAuYwo+
ICsrKyBiL2RyaXZlcnMvbmV0L2Nhbi9yb2NrY2hpcC9yb2NrY2hpcF9jYW5mZC10aW1lc3RhbXAu
Ywo+IEBAIC0xNSwxMyArMTUsMTYgQEAgc3RhdGljIHU2NCBya2NhbmZkX3RpbWVzdGFtcF9yZWFk
KHN0cnVjdCBjeWNsZWNvdW50ZXIgKmNjKQo+ICAJcmV0dXJuIHJrY2FuZmRfZ2V0X3RpbWVzdGFt
cChwcml2KTsKPiAgfQo+ICAKPiAtdm9pZCBya2NhbmZkX3NrYl9zZXRfdGltZXN0YW1wKGNvbnN0
IHN0cnVjdCBya2NhbmZkX3ByaXYgKnByaXYsCj4gK3ZvaWQgcmtjYW5mZF9za2Jfc2V0X3RpbWVz
dGFtcChzdHJ1Y3QgcmtjYW5mZF9wcml2ICpwcml2LAo+ICAJCQkgICAgICAgc3RydWN0IHNrX2J1
ZmYgKnNrYiwgY29uc3QgdTMyIHRpbWVzdGFtcCkKPiAgewo+ICAJc3RydWN0IHNrYl9zaGFyZWRf
aHd0c3RhbXBzICpod3RzdGFtcHMgPSBza2JfaHd0c3RhbXBzKHNrYik7Cj4gKwl1bnNpZ25lZCBs
b25nIGZsYWdzOwo+ICAJdTY0IG5zOwo+ICAKPiArCXNwaW5fbG9ja19pcnFzYXZlKCZwcml2LT50
aW1lc3RhbXBfbG9jaywgZmxhZ3MpOwo+ICAJbnMgPSB0aW1lY291bnRlcl9jeWMydGltZSgmcHJp
di0+dGMsIHRpbWVzdGFtcCk7Cj4gKwlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZwcml2LT50aW1l
c3RhbXBfbG9jaywgZmxhZ3MpOwoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGlzIHBhdGNoIGJlIGJh
Y2twb3J0ZWQgb24gdG9wIG9mIDRlMWExOGJhYjEyNCBhbG9uZSwgYXMgdGhlIHRhZ3MKc3VnZ2Vz
dD8KClRoZSBjb21taXQgbWVzc2FnZSBoYXM6CgogICAgRml4ZXM6IDRlMWExOGJhYjEyNCAoImNh
bjogcm9ja2NoaXBfY2FuZmQ6IGFkZCBoYXJkd2FyZSB0aW1lc3RhbXBpbmcgc3VwcG9ydCIpCiAg
ICBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwoKSG93ZXZlciwgNGUxYTE4YmFiMTI0IGRvZXMg
bm90IGhhdmUgcHJpdi0+dGltZXN0YW1wX2xvY2suIFRoZSBmaWVsZCwKaXRzIHNwaW5fbG9ja19p
bml0KCkgaW4gcmtjYW5mZF90aW1lc3RhbXBfd29ya19pbml0KCksIGFuZCB0aGUgbG9ja2luZwph
cm91bmQgdGltZWNvdW50ZXJfcmVhZCgpIGluIHJrY2FuZmRfdGltZXN0YW1wX3dvcmsoKSBhbGwg
Y29tZSBmcm9tIHRoZQpwcmV2aW91cyBwYXRjaCBpbiB0aGlzIHNlcmllcywgImNhbjogcm9ja2No
aXBfY2FuZmQ6IHByZXZlbnQgdGltZXN0YW1wCndvcmsgZnJvbSByZWFybWluZyBhZnRlciBidXMt
b2ZmIi4gU28gZG9lcyB0aGUgbG9ja2luZyBhcm91bmQKdGltZWNvdW50ZXJfaW5pdCgpIGluIHJr
Y2FuZmRfdGltZXN0YW1wX3N0YXJ0KCkuCgpXaXRob3V0IHRoYXQgcGF0Y2gsIGEgYmFja3BvcnQg
d291bGQgbm90IGJ1aWxkIGJlY2F1c2UKcHJpdi0+dGltZXN0YW1wX2xvY2sgaXMgdW5kZWZpbmVk
LiBJZiBzb21lb25lIGZpeGVkIHRoZSBidWlsZCBieSBqdXN0CmFkZGluZyB0aGUgbG9jaywgdGhl
IHdvcmtlciB3b3VsZCBzdGlsbCBuZXZlciB0YWtlIGl0LCBzbyB0aGUgcmFjZQp3b3VsZCByZW1h
aW4uCgpUaGUgY29tbWl0IG1lc3NhZ2UgYWxzbyBzYXlzIHRoZSBjb252ZXJzaW9uIHVzZXMgInRo
ZSBzYW1lIGxvY2sgYXMKdGltZWNvdW50ZXJfcmVhZCgpIGFuZCB0aW1lY291bnRlcl9pbml0KCki
LiBUaGF0IGlzIG9ubHkgdHJ1ZSBvbmNlIHRoZQpwcmVyZXF1aXNpdGUgaXMgYXBwbGllZC4KClRo
ZSBwcmVyZXF1aXNpdGUgYWxzbyBjYXJyaWVzIENjOiBzdGFibGUgYW5kIHRoZSBzYW1lIEZpeGVz
IHRhZywgc28gYW4KaW4tb3JkZXIgc3RhYmxlIHBpY2t1cCB3b3VsZCBub3JtYWxseSBnZXQgYm90
aCBwYXRjaGVzLiBDb3VsZCB0aGUgc3RhYmxlCnRhZyByZWNvcmQgdGhlIGRlcGVuZGVuY3kgYW55
d2F5PyBPdGhlciBDQU4gc3RhYmxlIGZpeGVzIGRvIHRoaXMgd2l0aDoKCiAgICBDYzogc3RhYmxl
QHZnZXIua2VybmVsLm9yZyAjIGRlcGVuZHMgb24gImNhbjogcm9ja2NoaXBfY2FuZmQ6IHByZXZl
bnQgdGltZXN0YW1wIHdvcmsgZnJvbSByZWFybWluZyBhZnRlciBidXMtb2ZmIgoKPiAgCj4gIAlo
d3RzdGFtcHMtPmh3dHN0YW1wID0gbnNfdG9fa3RpbWUobnMpOwo+ICB9CgpbIC4uLiBdCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5saW51eC5kZXYvc2Fz
aGlrby8jL3BhdGNoc2V0LzIwMjYxMjE2LXJvY2tjaGlwLWNhbmZkLXJlc3RhcnQtY2xvc2UtdjEw
LTAtNTM0M2MxNjI0MWEyJTQwcXEuY29tCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
