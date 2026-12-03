Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB49606A33A
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 20:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3QsUFHFN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouJLADjQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BanOlLpeoRC7j0tBLo0XPNAoTr1DrK29f5GX7i24tt4=; b=3QsUFHFNQ/Mf7207fPr0HGURf9
	BKkxvKnLWb9IMOFSDkZY8vI6sbKUs5NX3sy7WG1SIjPqbfQiwy8LbRWUbBDaB2cSeQldgE+lWamdG
	KZ1s0akteAHJsxKtolv0sFGZPfJ0PxcADyLCtpWtNiaxVCe+X+VQH+9z8vfNEwOzD3N+MAifot2mi
	qP0evC77+SJ6xBJsyOS7+fkzR8duvw55UwtJ1NDepK2NAeTfUVLCP7Y6u1uzJkxgbeOLRYcAoQslZ
	NPQH5Yn9HE4WpS+Gwf5Lhg6km5OJCHyohnJsbTpi+1QkJGRgaNMjFtQ26ZKCwJ/bfNW1ZCZehX3gN
	TH19aWbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDSd-0000000FwEI-2iaN;
	Thu, 03 Dec 2026 20:31:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDSZ-0000000FwD6-1gSU;
	Thu, 03 Dec 2026 20:31:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77F1C60CD8;
	Thu,  3 Dec 2026 20:31:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5AA1F000C2;
	Thu,  3 Dec 2026 20:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329878;
	bh=Qxgn0cPJMdfDFyvhvrOGRRIDmLAVisVvS6N5Tmvinj0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ouJLADjQaZSsjEriw3sKl9TDmYROJsOTpkemfUClwozafcxhsT2L/G+AwquREp1jl
	 jMcCYgzbzjT1ZmBS8yITQ5g89s+oPaqTLyz+m1n0Kgq16BUVk9dzltHsabsHAhuSBZ
	 NDUZffqGLkTPUaoQ/R5sbqQkq7+Mn8yW6EvFUHGz+Mq6fzy+K8Axdy/jOvy45e++Gi
	 hn6KCJKud1xr1U3L+JUxREfcOqRgi8mZF6YRtzBLqs0OMqkKbUpWHKgGXCx/jkX7bR
	 YeqfBzJ79f0Oq/lTa+OVMjbPnmmIDdzUBe803FrmzZ6QkLZZxyKMgGC1dhSNX+KlJw
	 9UciZYq2lNYvw==
Subject: Re: [PATCH net v10 4/5] net: phy: run a postponed PHY interrupt
 handler directly on resume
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
Date: Thu, 03 Dec 2026 20:31:16 +0000
Message-ID: <179632987638.3146.11819698658112682145@kernel.org>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-4-2f938d473f17@iav.lv>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-4-2f938d473f17@iav.lv>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
bW9yZSBzZXZlcmUKaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hlcyBvZiB0aGlzIHNlcmllcy4gVGhp
cyBtYWlsIGlzIG9ubHkgYW4gRllJLCBpbiBjYXNlCnlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5p
dCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4uCgpMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3Mg
Zm9yIHlvdXIgY29uc2lkZXJhdGlvbjoKCi0gW0xvd10gSW4gbWRpb19idXNfcGh5X3Jlc3VtZV9p
cnEoKSAoZHJpdmVycy9uZXQvcGh5L3BoeV9kZXZpY2UuYyksIHRoZQogIGNvbW1lbnQgIkEgbmVz
dGVkIHRocmVhZGVkIGxpbmUgaGFzIG5vIHRocmVhZDsgd2UgcnVuIHRoZSBoYW5kbGVyIuKApgoK
LS0KCm5ldDogcGh5OiBydW4gYSBwb3N0cG9uZWQgUEhZIGludGVycnVwdCBoYW5kbGVyIGRpcmVj
dGx5IG9uIHJlc3VtZQoKV2hlbiBhIFBIWSBpbnRlcnJ1cHQgd2FzIHBvc3Rwb25lZCBkdXJpbmcg
c3VzcGVuZCwgdGhlIHJlc3VtZSBwYXRoIHVzZWQgdG8KcmVydW4gaXQgd2l0aCBpcnFfd2FrZV90
aHJlYWQoKS4gVGhpcyBwYXRjaCByZXBsYWNlcyB0aGF0IHdpdGggYSBkaXJlY3QKY2FsbCB0byB0
aGUgUEhZIGRyaXZlcidzIGhhbmRsZV9pbnRlcnJ1cHQoKSBmcm9tIG1kaW9fYnVzX3BoeV9yZXN1
bWVfaXJxKCksCm1hZGUgb25seSB3aGVuIHRoZSBQSFkgc3RpbGwgaGFzIGl0cyBpbnRlcnJ1cHQg
cmVxdWVzdGVkLiBBIG5ldwppcnFfcmVxdWVzdGVkIGZsYWcsIHByb3RlY3RlZCBieSBpcnFfcG1f
bG9jaywgdHJhY2tzIHdoZXRoZXIgdGhlIGludGVycnVwdAppcyByZXF1ZXN0ZWQuCgo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL25ldC9waHkvcGh5X2RldmljZS5jIGIvZHJpdmVycy9uZXQvcGh5L3Bo
eV9kZXZpY2UuYwo+IGluZGV4IDJkMjA1OGMyOWYzMDAuLjE2YjM5ODc5NDQ4NmYgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9uZXQvcGh5L3BoeV9kZXZpY2UuYwo+ICsrKyBiL2RyaXZlcnMvbmV0L3Bo
eS9waHlfZGV2aWNlLmMKPiBAQCAtMzU1LDEyICszNTUsMTkgQEAgc3RhdGljIF9fbWF5YmVfdW51
c2VkIHZvaWQgbWRpb19idXNfcGh5X3Jlc3VtZV9pcnEoc3RydWN0IHBoeV9kZXZpY2UgKnBoeWRl
dikKClsgLi4uIF0KCj4gIAlpZiAocGh5ZGV2LT5pcnFfcmVydW4pIHsKPiAgCQlwaHlkZXYtPmly
cV9yZXJ1biA9IGZhbHNlOwo+ICAJCWVuYWJsZV9pcnEocGh5ZGV2LT5pcnFfcmVydW5fbGluZSk7
Cj4gLQkJaWYgKHBoeWRldi0+aXJxID09IHBoeWRldi0+aXJxX3JlcnVuX2xpbmUpCj4gLQkJCWly
cV93YWtlX3RocmVhZChwaHlkZXYtPmlycSwgcGh5ZGV2KTsKPiArCQkvKiBBIG5lc3RlZCB0aHJl
YWRlZCBsaW5lIGhhcyBubyB0aHJlYWQ7IHdlIHJ1biB0aGUgaGFuZGxlciAqLwo+ICsJCWlmIChw
aHlkZXYtPmlycSA9PSBwaHlkZXYtPmlycV9yZXJ1bl9saW5lICYmCj4gKwkJICAgIHBoeWRldi0+
aXJxX3JlcXVlc3RlZCkgewo+ICsJCQltdXRleF9sb2NrKCZwaHlkZXYtPmxvY2spOwo+ICsJCQlw
aHlkZXYtPmRydi0+aGFuZGxlX2ludGVycnVwdChwaHlkZXYpOwo+ICsJCQltdXRleF91bmxvY2so
JnBoeWRldi0+bG9jayk7Cj4gKwkJfQoKW1NldmVyaXR5OiBMb3ddClRoaXMgaXNuJ3QgYSBidWcs
IGJ1dCBjb3VsZCB0aGlzIGNvbW1lbnQgYmUgcmV3b3JkZWQ/IEl0IHJlYWRzIGFzIGlmCnRoZSBk
aXJlY3QgY2FsbCBvbmx5IGhhcHBlbnMgZm9yIG5lc3RlZCB0aHJlYWRlZCBsaW5lcy4gVGhlIG9u
bHkKY29uZGl0aW9ucyBhcmU6CgogICAgcGh5ZGV2LT5pcnEgPT0gcGh5ZGV2LT5pcnFfcmVydW5f
bGluZSAmJiBwaHlkZXYtPmlycV9yZXF1ZXN0ZWQKCnNvIGlycV93YWtlX3RocmVhZCgpIGlzIG5v
dyBkcm9wcGVkIGZvciBldmVyeSBsaW5lIHR5cGUuIEEgbm9ybWFsCnRocmVhZGVkIFBIWSBsaW5l
LCB3aGljaCB1c2VkIHRvIHJlcnVuIGluIGl0cyBJUlEgdGhyZWFkLCBub3cgYWxzbwpydW5zIGhh
bmRsZV9pbnRlcnJ1cHQoKSBpbmxpbmUgaW4gdGhlIFBNIHJlc3VtZSBjYWxsYmFjay4gSXQgZG9l
cyBzbwp3aXRoIGlycV9wbV9sb2NrIGFuZCBwaHlkZXYtPmxvY2sgaGVsZCwgYW5kIHRoZSBpcnFy
ZXR1cm5fdCBpcwpkaXNjYXJkZWQuCgpUaGUgY29tbWl0IG1lc3NhZ2UgY292ZXJzIHRoZSBnZW5l
cmFsIGNoYW5nZS4gVGhlIHdvcnJ5IGlzIHRoYXQgYQpyZWFkZXIgb3IgYmFja3BvcnRlciB0YWtl
cyB0aGUgaW4tY29kZSBjb21tZW50IGFzIHRoZSBjb25kaXRpb24gZm9yCnRoZSBjYWxsLCB3aGVu
IGl0IGlzIHJlYWxseSB0aGUgcmVhc29uIHRoZSB0aHJlYWQgd2FrZSB3YXMgZHJvcHBlZC4KU29t
ZXRoaW5nIGxpa2UgIlJ1biB0aGUgaGFuZGxlciBkaXJlY3RseSwgc2luY2UgYSBuZXN0ZWQgdGhy
ZWFkZWQKbGluZSBoYXMgbm8gdGhyZWFkIHRvIHdha2UiIG1pZ2h0IGJlIGNsZWFyZXIuCgpPbmUg
cmVsYXRlZCBzaWRlIGVmZmVjdDogb24gYSBsZXZlbC10cmlnZ2VyZWQgbGluZSB0aGF0IGlzIHN0
aWxsCmFzc2VydGVkLCBlbmFibGVfaXJxKCkgY2FuIHdha2UgdGhlIElSUSB0aHJlYWQgd2hpbGUg
dGhpcyBkaXJlY3QKY2FsbCBhbHNvIHJ1bnMuIEJvdGggcGF0aHMgdGFrZSBwaHlkZXYtPmxvY2ss
IHNvIHRoZSBzZWNvbmQgcnVuCnNob3VsZCBqdXN0IGZpbmQgbm8gcGVuZGluZyBzdGF0dXMgYW5k
IHJldHVybiBJUlFfTk9ORS4KCj4gIAl9Cj4gIAltdXRleF91bmxvY2soJnBoeWRldi0+aXJxX3Bt
X2xvY2spOwo+ICB9CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWku
Ym90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjAyLWI0LXBoeWxpYi1tYWMt
cG0taXJxLXYzLXYxMC0wLTJmOTM4ZDQ3M2YxNyU0MGlhdi5sdgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0
CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
