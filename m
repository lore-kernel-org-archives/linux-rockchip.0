Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F42606A31C
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 16:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CGcuhbMU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pxGAcs4Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xtMlb/MmIPaTg4APJSjNjDE9JlxrtroNPTLYpq1hNzs=; b=CGcuhbMU4/d0+lv0gDdTuQfD14
	RhOQYsTTNoB9yDwMeYo7ZXMZxAQvBdjPx9FG/dZtHLmrPs8OcyIYXZByejJXuJt+9K2UJoP6yr13n
	4at6QuGdx737p/uBRepAuG5qMcdP9j+HfQOUbSkxL71RRfEk4MS6if5/LLjKll8E9wfVml2CZPlhl
	6j81+lmKL1EKoYwLU/aHYG+KYqfc/Cat+tZGJI3cT1Nim5n+YcUdKYL/DYOR+0A7vKZ8JWd8aB0mD
	80AjAaRh4LpaK4F46HisuOR6MrurSvMeiXQD4k0DtNEYi10JhO09A2Kj1eILKuLgWdlgbCh6Lh8uN
	igrEiSBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhyt-00000002GOV-2PIU;
	Sun, 29 Nov 2026 16:42:27 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhyq-00000002GNc-2YRj;
	Sun, 29 Nov 2026 16:42:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=8b6CeBG+LhAq9+RVoIYphAyGlJ8F9NUMWy4ZeOF5f9s=; b=pxGAcs4QromTjS9b4YT5Z6p1Z/
	hnDITyf+7Ytx6Kk60/FQVIaY+3r7v/2Bt8zlUog/QAocqmd85JSxUFp3l7FUPmIPlWwCahqqxNMuB
	VJ+kLjr8x5AuJaI7XSyzyqVaUeeiKtr+1dVvW2th/hWRv+K3ASKqXVuSGKu3h5ASIg09t2wERWBe8
	ikqDnGkyvveg8JFg7H2J58Kn81jSwwCTbObVnKl9epOFuSxbRMk7Shnd+0D2kCjndG8Cxl0XQpVZR
	HllGyu70piGaUI3dNiyIza/5u5WGToOIbG2zsF2POOAYae0AK72WVESHf1eUBnF6dQgnI87QypuCy
	s2GbE4IQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: lee@kernel.org, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Thomas Abraham <thomas.ab@samsung.com>,
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before registering
 notifier
Date: Sun, 29 Nov 2026 17:42:17 +0100
Message-ID: <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
In-Reply-To: <20261127192620.3443537-6-lee@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_084224_653488_8F8847F2 
X-CRM114-Status: GOOD (  18.55  )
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

QW0gRnJlaXRhZywgMjcuIE5vdmVtYmVyIDIwMjYsIDIwOjI1OjI5IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgTGVlIEpvbmVzOgo+IHJvY2tjaGlwX2Nsa19yZWdpc3Rlcl9j
cHVjbGsoKSByZWdpc3RlcnMgY3B1Y2xrLT5jbGtfbmIgYmVmb3JlCj4gYWxsb2NhdGluZyBjcHVj
bGstPnJhdGVfdGFibGUsIGFuZCBvbiBjbGtfcmVnaXN0ZXIoKSBmYWlsdXJlIGZyZWVzCj4gY3B1
Y2xrLT5yYXRlX3RhYmxlIGJlZm9yZSB1bnJlZ2lzdGVyaW5nIHRoZSBub3RpZmllci4gIEEgY29u
Y3VycmVudAo+IHBhcmVudCByYXRlIGNoYW5nZSBjYW4gdGhlcmVmb3JlIG9ic2VydmUgYSBOVUxM
IHJhdGVfdGFibGUgd2hpbGUKPiByYXRlX2NvdW50IGlzIGFscmVhZHkgbm9uLXplcm8sIG9yIGRl
cmVmZXJlbmNlIHRoZSBmcmVlZCByYXRlX3RhYmxlCj4gYmVmb3JlIGNsa19ub3RpZmllcl91bnJl
Z2lzdGVyKCkgY29tcGxldGVzLgo+IAo+IEFsbG9jYXRlIGFuZCBwb3B1bGF0ZSBjcHVjbGstPnJh
dGVfdGFibGUgYmVmb3JlIGNhbGxpbmcKPiBjbGtfbm90aWZpZXJfcmVnaXN0ZXIoKSwgYW5kIHJl
dmVyc2UgdGhlIGVycm9yLXBhdGggdGVhcmRvd24gc28gdGhlCj4gbm90aWZpZXIgaXMgdW5yZWdp
c3RlcmVkIGJlZm9yZSBjcHVjbGstPnJhdGVfdGFibGUgaXMgZnJlZWQuCj4gCj4gRml4ZXM6IGY2
ZmJhNWY2OTY3ZCAoImNsazogcm9ja2NoaXA6IGFkZCBuZXcgY2xvY2stdHlwZSBmb3IgdGhlIGNw
dWNsayIpCj4gQ2xvc2VzOiBodHRwczovL3Nhc2hpa28uZGV2LyMvYnVnL2xpbnV4LWMwZjE4Y2Y2
LTY5ZTItNGNjMy04YjJiLTdiMjUyNDVjY2QwNgo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3Jn
Cj4gU2lnbmVkLW9mZi1ieTogTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9yZz4KPiAtLS0KPiAgZHJp
dmVycy9jbGsvcm9ja2NoaXAvY2xrLWNwdS5jIHwgMjYgKysrKysrKysrKysrKy0tLS0tLS0tLS0t
LS0KPiAgMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQo+
IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9yb2NrY2hpcC9jbGstY3B1LmMgYi9kcml2ZXJz
L2Nsay9yb2NrY2hpcC9jbGstY3B1LmMKPiBpbmRleCBlYjZiOGI4NzhlNGQuLjI3ZDViNmY2OTg3
ZCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9yb2NrY2hpcC9jbGstY3B1LmMKPiArKysgYi9k
cml2ZXJzL2Nsay9yb2NrY2hpcC9jbGstY3B1LmMKPiBAQCAtMzYwLDM2ICszNjAsMzYgQEAgc3Ry
dWN0IGNsayAqcm9ja2NoaXBfY2xrX3JlZ2lzdGVyX2NwdWNsayhjb25zdCBjaGFyICpuYW1lLAo+
ICAJCWdvdG8gZnJlZV9hbHRfcGFyZW50Owo+ICAJfQo+ICAKPiAtCXJldCA9IGNsa19ub3RpZmll
cl9yZWdpc3RlcihjbGssICZjcHVjbGstPmNsa19uYik7Cj4gLQlpZiAocmV0KSB7Cj4gLQkJcHJf
ZXJyKCIlczogZmFpbGVkIHRvIHJlZ2lzdGVyIGNsb2NrIG5vdGlmaWVyIGZvciAlc1xuIiwKPiAt
CQkJCV9fZnVuY19fLCBuYW1lKTsKPiAtCQlnb3RvIGZyZWVfYWx0X3BhcmVudDsKPiAtCX0KPiAt
Cj4gIAlpZiAobnJhdGVzID4gMCkgewo+IC0JCWNwdWNsay0+cmF0ZV9jb3VudCA9IG5yYXRlczsK
PiAgCQljcHVjbGstPnJhdGVfdGFibGUgPSBrbWVtZHVwX2FycmF5KHJhdGVzLCBucmF0ZXMsIHNp
emVvZigqcmF0ZXMpLAo+ICAJCQkJCQkgICBHRlBfS0VSTkVMKTsKPiAgCQlpZiAoIWNwdWNsay0+
cmF0ZV90YWJsZSkgewo+ICAJCQlyZXQgPSAtRU5PTUVNOwo+IC0JCQlnb3RvIHVucmVnaXN0ZXJf
bm90aWZpZXI7Cj4gKwkJCWdvdG8gZnJlZV9hbHRfcGFyZW50Owo+ICAJCX0KPiArCQljcHVjbGst
PnJhdGVfY291bnQgPSBucmF0ZXM7Cj4gKwl9Cj4gKwo+ICsJcmV0ID0gY2xrX25vdGlmaWVyX3Jl
Z2lzdGVyKGNsaywgJmNwdWNsay0+Y2xrX25iKTsKPiArCWlmIChyZXQpIHsKPiArCQlwcl9lcnIo
IiVzOiBmYWlsZWQgdG8gcmVnaXN0ZXIgY2xvY2sgbm90aWZpZXIgZm9yICVzXG4iLAo+ICsJCSAg
ICAgICBfX2Z1bmNfXywgbmFtZSk7Cj4gKwkJZ290byBmcmVlX3JhdGVfdGFibGU7Cj4gIAl9Cj4g
IAo+ICAJY2NsayA9IGNsa19yZWdpc3RlcihOVUxMLCAmY3B1Y2xrLT5odyk7Cj4gIAlpZiAoSVNf
RVJSKGNjbGspKSB7Cj4gLQkJcHJfZXJyKCIlczogY291bGQgbm90IHJlZ2lzdGVyIGNwdWNsayAl
c1xuIiwgX19mdW5jX18sCW5hbWUpOwo+ICsJCXByX2VycigiJXM6IGNvdWxkIG5vdCByZWdpc3Rl
ciBjcHVjbGsgJXNcbiIsIF9fZnVuY19fLCBuYW1lKTsKPiAgCQlyZXQgPSBQVFJfRVJSKGNjbGsp
Owo+IC0JCWdvdG8gZnJlZV9yYXRlX3RhYmxlOwo+ICsJCWdvdG8gdW5yZWdpc3Rlcl9ub3RpZmll
cjsKPiAgCX0KPiAgCj4gIAlyZXR1cm4gY2NsazsKCm5vdGhpbmcgYWdhaW5zdCB0aGlzIHBhdGNo
LCBidXQgaXQncyBpbnRlcmVzdGluZyB0aGF0IHNhc2hpa28gZGlkIG5vdApub3RpY2UgdGhhdCBy
b2NrY2hpcF9jbGtfcmVnaXN0ZXJfY3B1Y2xrX211bHRpX3BsbCgpIGhhcyBhIHNpbWlsYXIKcGF0
dGVybj8KCihub3RpZmllciBiZWZvcmUgcmF0ZXQtdGFibGUgYW5kIHJhdGUtY291bnQgYmVmb3Jl
IGttZW1kdXApCgoKSGVpa28KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yb2NrY2hpcAo=
