Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AB5606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UyQWY6mG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=MdrtHhLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/PNNRMLnzM5+UtC/X7GGSZv5t1L0pHY1DQBN2rMFCXs=; b=UyQWY6mGr6lwSGa8N+9ntSshsW
	ZzEjE8PwsIm0ZfeXdQQpnwh/WpJDOmzbxGmQXeyPZtj7IQpmPyu+XFecOpbolCz9unR/MdevCzaoB
	xJCxXNnTK0pdG4qV5/EPNbipsgwxT4v+r2hisA9DNm7iJfVPtdD0IIVDc1dat56YIdNTM41kSHCbN
	ZhvzcXxMP06T1CJc3bC6JyJqGfbtg+74P3xef8/jrVVIWkgQwovFTbxasWMQZMNdOHJaunbccaGJU
	piwHeV1eKfrMcXvMXTTqvfQDKdC4UruqU9WgUWqmSgZJ+F1tIHwE43JXPBAoLKxSMOm1zKNW49hWE
	uzFX2r9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzNg-00000000e9X-0IE7;
	Fri, 11 Dec 2026 12:05:44 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzNe-00000000e8R-0wqN
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 12:05:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=QRCf78ZqHrRx+RmW8fP6Ur8dHJF7mgpQnGcBunM3ZoA=; b=MdrtHhLUbMvEQSsZj12C0Gum+F
	IPD24ueZ2BdHRe1nt7wWGKixXH23wNXPwJM3Ul3dg3ASnoEgxJU/bj8Am/ONOTIld4M0D/2gn+TfG
	+8UhOaFifpl+k8SawdmUT7E/VtSzPTdhnQy7A+CT2uG9fCafrcksJFRsOvB0tg/IhaCo0h0yP5dID
	0dZs9zUG08Qtt59ly+gcWU+DGH5g1KCHb6gI7BYBv/EDleObD27gDRh4/mJgWJvMc0VJKyC9I9fdc
	3JPkPR2goOHfVd5MxypHMYyAHx+4D1nHC2tQ9d1/fiB91Lj5SOvZh4hzuWdlPHvP0ECwi3NPvrgx7
	fMG1gC7g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 "Sally A.haj" <sallysocial-int@yahoo.com>,
 Tobias Schramm <t.schramm@manjaro.org>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to power off
 completely since v7.3.6
Date: Fri, 11 Dec 2026 13:05:34 +0100
Message-ID: <8HbMsgVVQ-up0D36Q2AbZA@sntech.de>
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_040542_439761_E0F5AC53 
X-CRM114-Status: GOOD (  16.49  )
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpBbSBGcmVpdGFnLCAxMS4gRGV6ZW1iZXIgMjAyNiwgMDc6MjE6MjggTWl0dGVsZXVyb3DD
pGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBTYWxseSBBLmhhajoKPiBBZnRlciB1cGdyYWRpbmcg
ZnJvbSBMaW51eCA3LjMuNSB0byA3LjMuNiBvbiBhIFBpbmU2NCBQaW5lYm9vayBQcm8KPiAoUksz
Mzk5ICsgUks4MDggUE1JQyksIGBwb3dlcm9mZmAgbm8gbG9uZ2VyIHBvd2VycyB0aGUgaGFyZHdh
cmUgb2ZmCj4gY29tcGxldGVseS4KClRoaXMgaXMgbW9yZSBvZiBhIGdhdGhlcmluZyBvZiBpbmZv
cywgd2hlcmUgSSBzdGVwcGVkIHRocm91Z2ggdGhlIGNvZGUgdG8Kc2VlIHdoYXQgaGFwcGVucyB3
aGVyZToKCi0gVGhlIHBpbmVib29rIHBybyB3YXMgYWRkZWQgYmFjayBpbiAyMDIwIFswXSB3aXRo
IHRoZQogIHN5c3RlbS1wb3dlci1jb250cm9sbGVyIHByb3BlcnR5IGFscmVhZHkgaW4gcGxhY2UK
LSBJIGFzc3VtZSBwb3dlci1vZmYgd29ya2VkIGF0IHRoYXQgcG9pbnQKCi0gQmFjayB0aGVuIHRo
ZSBtZmQvcms4MDguYyB3YXMgc3RpbGwgdXNpbmcgdGhlIHBtX3Bvd2VyX29mZiBmdW5jdGlvbgog
IHBvaW50ZXIsIGl0IHdhcyAib25seSIgY29udmVydGVkIHRvIHRoZSBzeXNfb2ZmX2hhbmRsZXIg
aW4gMjAyMyBbMV0KLSB0aGUgcG1fcG93ZXJfb2ZmIGNhbGxiYWNrIGNvbnZlcnRzIHRvIHN5c19v
ZmZfaGFuZGxlciBpbiB0aGUKICBTWVNfT0ZGX01PREVfUE9XRVJfT0ZGICsgU1lTX09GRl9QUklP
X0RFRkFVTFQgc3RhZ2VzIFsyXQoKU28gdGhlIG9ubHkgZGlmZmVyZW5jZSBpcyB0aGUgU1lTX09G
Rl9QUklPLWxldmVsIHJpZ2h0IG5vdywgYmV0d2Vlbgp3b3JraW5nIGluIHRoZSBiZWdpbm5pbmcg
YW5kIG5vdC13b3JraW5nIG5vdyBpdCBzZWVtcy4KClNhZGx5IEkgZG9uJ3QgaGF2ZSBhIFBpbmVi
b29rIFBybyBteXNlbGYgdG8gc2VlIHdoYXQncyB1cCwgc28ga2VybmVsCmxvZ3Mgd291bGQgZGVm
aW5pdGx5IGJlIGFwcHJlY2lhdGVkLgoKSWRlYWxseSBhbHNvIHRoZSBvbmVzIGZyb20gc2h1dGRv
d24gaXRzZWxmLCBidXQgSSBkb24ndCBrbm93IGlmIHlvdQpoYXZlIGEgc2VyaWFsIGNvbnNvbGUg
b24geW91ciBkZXZpY2UuCgoKSGVpa28KCgpbMF0gaHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIv
c2NtL2xpbnV4L2tlcm5lbC9naXQvdG9ydmFsZHMvbGludXguZ2l0L2NvbW1pdC8/aWQ9NWE2NTUw
NWE2OTg4NDQzYjIxMWQzYmYzZjViYjViNzk5MDdjMzNiOQpbMV0gaHR0cHM6Ly9naXQua2VybmVs
Lm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvdG9ydmFsZHMvbGludXguZ2l0L2NvbW1pdC8/
aWQ9NGZlYzhhNWE4NWM0OTU4NTEwMDcwODRlNjMyYjdmM2Y4N2NiN2JkYgpbMl0gaHR0cHM6Ly9n
aXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvdG9ydmFsZHMvbGludXguZ2l0
L3RyZWUva2VybmVsL3JlYm9vdC5jP2lkPTRmZWM4YTVhODVjNDk1ODUxMDA3MDg0ZTYzMmI3ZjNm
ODdjYjdiZGIjbjY1MAoKPiBTeW1wdG9tczoKPiAtIFVzZXJzcGFjZSBzaHV0ZG93biAoc3lzdGVt
ZCkgY29tcGxldGVzIGNsZWFubHkgaW4gfjQgc2Vjb25kcyBhbmQgdGhlCj4gICBkaXNwbGF5IHR1
cm5zIG9mZi4KPiAtIEhvd2V2ZXIsIHRoZSBib2FyZCByZW1haW5zIHBhcnRpYWxseSBwb3dlcmVk
OiBmYWludCBlbGVjdHJpY2FsL2NvaWwKPiAgIG5vaXNlIGlzIGF1ZGlibGUgZnJvbSB0aGUgdW5k
ZXJzaWRlIG9mIHRoZSBsYXB0b3AsIGFuZCBsZWF2aW5nIHRoZQo+ICAgbGFwdG9wIHBvd2VyZWQg
b2ZmIGZvciAyLTMgZGF5cyBkcmFpbnMgdGhlIGJhdHRlcnkgdG8gMCUgKG9ic2VydmVkCj4gICB0
d2ljZTogMzMlIC0+IDAlIG92ZXIgNzJoLCBhbmQgMjIlIC0+IDAlIG92ZXIgNjRoKS4KPiAtIEJv
b3RpbmcgYmFjayBpbnRvIDcuMy41IGFuZCBydW5uaW5nIGBwb3dlcm9mZmAgcG93ZXJzIHRoZSBs
YXB0b3Agb2ZmCj4gICBjb21wbGV0ZWx5IChjb21wbGV0ZWx5IHNpbGVudCkuCj4gCj4gSGFyZHdh
cmUgJiBlbnZpcm9ubWVudDoKPiAtIERldmljZTogUGluZTY0IFBpbmVib29rIFBybyAocmszMzk5
LXBpbmVib29rLXByby5kdGIpCj4gLSBQTUlDOiBSb2NrY2hpcCBSSzgwOCBvbiBpMmMwIChpMmNA
ZmYzYzAwMDAvcG1pY0AxYiwgc3lzdGVtLXBvd2VyLQo+IGNvbnRyb2xsZXIpCj4gLSBTdG9yYWdl
OiBOVk1lIFNTRCAoQklXSU4gQ0U0MzBUNUQxMDAtNTEyRyBvbiBSSzMzOTkgUENJZSkKPiAtIEJv
b3Q6IFVFRkkgKyBHUlVCIChEZWJpYW4gZm9ya3kvc2lkIGFybTY0KQo+IC0gTGFzdCBrbm93biBn
b29kOiA3LjMuNSAoRGViaWFuIGxpbnV4LWltYWdlLTcuMy41K2RlYjE0LWFybTY0IDcuMy41LTEp
Cj4gLSBGaXJzdCBrbm93biBiYWQ6IDcuMy42IChEZWJpYW4gbGludXgtaW1hZ2UtNy4zLjYrZGVi
MTQtYXJtNjQgNy4zLjYtMSkKPiAKPiBTdXNwZWN0ZWQgY29tbWl0Ogo+IEJldHdlZW4gNy4zLjUg
YW5kIDcuMy42LCB0aGUgb25seSByazh4eCAvIHJrMzM5OSBwb3dlcm9mZiBjaGFuZ2UgaXM6Cj4g
ICAxMjgxMTViNTIwYzYgKCJtZmQ6IHJrOHh4OiBSZWdpc3RlciBwb3dlcm9mZiBoYW5kbGVyIGlu
IGF0b21pYwo+IHBoYXNlIikKPiAgIChiYWNrcG9ydGVkIHRvIDcuMy42IGFzIDcyNWI0YmE2ZTU5
MikKPiAKPiBJbiA3LjMuNSwgcms4MDhfcG93ZXJfb2ZmKCkgd2FzIHJlZ2lzdGVyZWQgaW4KPiBT
WVNfT0ZGX01PREVfUE9XRVJfT0ZGX1BSRVBBUkUgKGJlZm9yZSBzeXNjb3JlX3NodXRkb3duKCkg
YW5kCj4gbG9jYWxfaXJxX2Rpc2FibGUoKSksIGFuZCBjdXQgcG93ZXIgY2xlYW5seSBvbiB0aGlz
IFJLMzM5OS9SSzgwOCBib2FyZC4KPiBJbiA3LjMuNiwgcmVnaXN0ZXJpbmcgaXQgaW4gU1lTX09G
Rl9NT0RFX1BPV0VSX09GRiAoYXRvbWljIHBoYXNlLCB1c2luZwo+IGkyYy1yazN4IHBvbGxpbmcg
YWZ0ZXIgc3lzY29yZV9zaHV0ZG93bigpIC8gbG9jYWxfaXJxX2Rpc2FibGUoKSkgZmFpbHMKPiB0
byBwb3dlciBvZmYgdGhlIFJLODA4IHJhaWxzIG9uIFBpbmVib29rIFByby4KPiAKPiAjcmVnemJv
dCBpbnRyb2R1Y2VkOiAxMjgxMTViNTIwYzZiNjFhZmJmZmQwMTgwOWNmYzNlOGNiYjc4NTE2Cj4g
Cj4gSGFwcHkgdG8gdGVzdCBwYXRjaGVzIG9yIGNvbGxlY3QgYWRkaXRpb25hbCBkZWJ1ZyBvdXRw
dXQgKGUuZy4gY29uc29sZQo+IGxvZ3Mgd2l0aCBgcXVpZXRgIHJlbW92ZWQpIGlmIGhlbHBmdWwu
Cj4gCj4gVGhhbmtzLAo+IFNhbGx5Cj4gCgoKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
