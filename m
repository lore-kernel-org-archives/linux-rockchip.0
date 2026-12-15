Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12BE606A32C
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 11:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAsPD1ie;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/LBimF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cIoYvLJDPNGC+mmX08+4MlEayv+MBwGkIRZva07DP+A=; b=aAsPD1ieGV8c3KhS8JbxcJ1TnM
	//Ed+nOv17a23UoZSzN0HwZ3pE0jju0VMMrTGFYMVLf6arhuah+sztwqVeOu92iuCaUA6ekY74Wac
	B4VMdeTc6QC1owLo0AwiJ4fguOOOiNKZbme1Vw4eqgihndQgXbnV9L9b5B1agCzFOxarJVeUqpqBb
	raMBtBbmrfwAh8EzC59m/nK6hOCfEET68dbL7D3YRMWu75h6PxC6AivWod7Y2Bh5ifa2VkOJEYoJO
	4i1J6V40cWRR5YzmasPBwf4WAh5SE7IDyy2K48px8y9ACDX92pBWQcI/c/eZsku3+jP2TrCnRheY3
	/oewWhXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQcy-0000000AJwz-424d;
	Tue, 15 Dec 2026 11:23:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQcx-0000000AJwn-0poG
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 11:23:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C979B4519B
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 11:23:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9561F01569
	for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 11:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333806;
	bh=yy4tkluEA7h+pf60h4rmUTuKbexdNykwWQ1Cw82W4QE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=B/LBimF2Tm6KSq67u1Hv9o+mfzrAKf4LzSItaBqouzsyzsUnrYi2EhR1Fbsy+N+0e
	 zWdH5CchhTJ3TFCL3ngYrdz8C7CAFvO1rcjP6HLqKVpXz/0CU+ZjdvyrmjnAuMKi/y
	 JAh2r3PdOAsj+dvoxyBPCu17G6qmT3W5HHsJAghoA+f8Iq5sT+zcIB6sgSg3t7muV7
	 KNYSz4O8OmpAwFCZiN4dMjuFVfsWLQFOnziVIO+SDdG7QAe6jQfXo9xxp2zyNy5bHz
	 bfnTAmzFToiu37pV0WAKMQvgCidUn/nX2oLfn51ce+SVbsdY6l0gB48ghNACMkzJZ3
	 irTffUHBYUxUQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so5519731fa.0
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 03:23:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZPVtcJBmIc/twuorKOR96ULSMB2pvJW+WX9yGGM74mZbB1/gnLbF8+qlIkZz4+1g8Bk0ZV+LJvUHvM9N9HQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uE3qpVG+x+ZcfjxDzzRP9Om2NEDYqPQaMEan9YF8dnlK/G1QK2D
	BPrvBYUVv8un85gs5LnPmdrpUEnteJFzXmeMbIuVA3sevQAEYtxIuOfjRDY6tZXybMp7ww8qg+Z
	XRoNPDBX0QpeMCiJo0u6DfVZJWAQ0Vfs=
X-Received: by 2002:a05:651c:1468:b0:3ae:6450:ba8a with SMTP id
 38308e7fff4ca-3b4c208b6aamr23992291fa.10.1797333805081; Tue, 15 Dec 2026
 03:23:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
In-Reply-To: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:23:12 +0800
X-Gmail-Original-Message-ID: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
X-Gm-Features: Aa3M54rc_seKgWI3yTBM6FOHdrFp7D5gjOxcaI9c7sTJk5tWsxmYHZcTFjFtP0U
Message-ID: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgNzoxN+KAr1BNIEZyZWltdXQgRGllbmVyIDxmLmRpZW5l
ckBwZW5ndXRyb25peC5kZT4gd3JvdGU6Cj4KPiBSZW1vdmUgdGhlIERNQSBwcm9wZXJ0aWVzIGlu
aGVyaXRlZCBmcm9tIHRoZSBTb0MgZGV2aWNlIHRyZWUKPiB0byBhdm9pZCB1bm5lY2Vzc2FyeSBE
TUEgc2V0dXAgZm9yIHRoZSBkZXNpZ25hdGVkIHNlcmlhbCBjb25zb2xlLgo+Cj4gVUFSVDIgaXMg
cm91dGVkIHRvIHRoZSBkZWJ1ZyBVQVJUIHBpbnMgb24gdGhlIEdQSU8gaGVhZGVyIG9mCj4gdGhl
c2UgYm9hcmRzIGFuZCBzZWxlY3RlZCBhcyB0aGUgc2VyaWFsIGNvbnNvbGUgdmlhIHRoZQo+IHN0
ZG91dC1wYXRoIHByb3BlcnR5IGluIHRoZSBjaG9zZW4gbm9kZS4KPgo+IFRoZSA4MjUwIGRyaXZl
ciBkZWxpYmVyYXRlbHkgZGlzYWJsZXMgRE1BIGZvciBrZXJuZWwgY29uc29sZQo+IHBvcnRzLCBy
ZXN1bHRpbmcgaW4gdGhlIGZvbGxvd2luZyB3YXJuaW5nIGR1cmluZyBib290IG9uIHRoZQo+IFJP
Q0sgNVQ6Cj4KPiAgIGR3LWFwYi11YXJ0IGZlYjUwMDAwLnNlcmlhbDogZm9yYmlkIERNQSBmb3Ig
a2VybmVsIGNvbnNvbGUKCllvdSBhcmUgcHVzaGluZyB0aGUgb3BlcmF0aW5nIHN5c3RlbSdzIGRl
Y2lzaW9uIGludG8gdGhlIGRldmljZSB0cmVlLgpEb2Vzbid0IHNlZW0gcmlnaHQuCgoKQ2hlbll1
Cgo+IFNpZ25lZC1vZmYtYnk6IEZyZWltdXQgRGllbmVyIDxmLmRpZW5lckBwZW5ndXRyb25peC5k
ZT4KPiAtLS0KPiBXaGlsZSBVQVJUMiBpcyBkZXNpZ25hdGVkIGFzIHRoZSBzZXJpYWwgY29uc29s
ZSBpbiB0aGUgYm9hcmQKPiBkZXZpY2UgdHJlZSwgaXQgY2FuIGFsc28gYmUgcmVwdXJwb3NlZCBh
cyBhIHJlZ3VsYXIgVUFSVCwgaW4KPiB3aGljaCBjYXNlIHRoZSBETUEgcHJvcGVydGllcyB3b3Vs
ZCBuZWVkIHRvIGJlIHJlc3RvcmVkIHRvCj4gbWFrZSB1c2Ugb2YgRE1BLgo+Cj4gSXMgdGhlIGRl
c2lnbmF0ZWQgdXNlIG9mIFVBUlQyIHN1ZmZpY2llbnQganVzdGlmaWNhdGlvbiBmb3IKPiByZW1v
dmluZyBpdHMgRE1BIHByb3BlcnRpZXMgYXQgYm9hcmQgbGV2ZWwsIG9yIHNob3VsZCB0aGVzZQo+
IHJlc291cmNlcyByZW1haW4gZGVzY3JpYmVkIHJlZ2FyZGxlc3Mgb2YgaXRzIGludGVuZGVkIHVz
ZT8KPgo+IEF2b2lkaW5nIHRoZSB3YXJuaW5nIHJlcXVpcmVzIHRoZSBzZXBhcmF0ZWx5IHN1Ym1p
dHRlZCA4MjUwX2R3Cj4gcGF0Y2ggWzFdLCB3aGljaCBpcyBjdXJyZW50bHkgdW5kZXIgcmV2aWV3
Lgo+Cj4gVGVzdGVkIG9uIHRoZSBST0NLIDVUIHdpdGggYm90aCBwYXRjaGVzIGFwcGxpZWQuCj4K
PiBbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIxNC04MjUwX2R3LXNraXAtdW5k
ZXNjcmliZWQtZG1hLXYxLTEtNjU1N2I2ZGQ2NjE3QHBlbmd1dHJvbml4LmRlLwo+IC0tLQo+ICBh
cmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1yb2NrLTViLTVicC01dC5kdHNpIHwg
NiArKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdp
dCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXJvY2stNWItNWJwLTV0LmR0
c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1yb2NrLTViLTVicC01dC5k
dHNpCj4gaW5kZXggYjhkOTA5MzZmYzIwLi40NDc3MGIyYjZiMzcgMTAwNjQ0Cj4gLS0tIGEvYXJj
aC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtcm9jay01Yi01YnAtNXQuZHRzaQo+ICsr
KyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXJvY2stNWItNWJwLTV0LmR0
c2kKPiBAQCAtMTAxMyw2ICsxMDEzLDEyIEBAICZ1MnBoeTNfaG9zdCB7Cj4gICAgICAgICBzdGF0
dXMgPSAib2theSI7Cj4gIH07Cj4KPiArJnVhcnQyIHsKPiArICAgICAgIC8qIERpc2FibGUgRE1B
IGZvciB0aGUgZGVmYXVsdCBzZXJpYWwgY29uc29sZSAqLwo+ICsgICAgICAgL2RlbGV0ZS1wcm9w
ZXJ0eS8gZG1hczsKPiArICAgICAgIC9kZWxldGUtcHJvcGVydHkvIGRtYS1uYW1lczsKPiArfTsK
PiArCj4gICZ1c2JkcF9waHkwIHsKPiAgICAgICAgIG1vZGUtc3dpdGNoOwo+ICAgICAgICAgb3Jp
ZW50YXRpb24tc3dpdGNoOwo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IDY2MjhlN2Q0YzZiMjVjOGQx
OGYxMzQ1ZTNhMjBkMjE4MjlhYWU3ZTQKPiBjaGFuZ2UtaWQ6IDIwMjYxMjEwLXJvY2s1eC1yZW1v
dmUtdWFydC1mcm9tLWNvbnNvbGUtODdhZmZjZjRiMTI1Cj4KPiBCZXN0IHJlZ2FyZHMsCj4gLS0K
PiBGcmVpbXV0IERpZW5lciA8Zi5kaWVuZXJAcGVuZ3V0cm9uaXguZGU+Cj4KPgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFp
bGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
