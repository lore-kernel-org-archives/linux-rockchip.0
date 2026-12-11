Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61265606A327
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 13:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ENdbJ4LR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=CRRER59T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=25tM4j1G1Yvs4oLv2r+1hiHNSZXsKM4gu7gjnczT9QM=; b=ENdbJ4LRl+LR00HCHfzSuvq7dV
	Dm04m48EuO2XhvFrCY8cOuy6uNLQSxABpSzA/8Cf/4l31tDoDh2UvE8baFd/EYaxZO/Xe6+JD/5KJ
	Yfr42u4/TqOAI4cyb0BGbTWWgcCE6UYM6uXvTxPvotJdfpPak9aq5+Eb4ooxKuiDEmPK1S+6ynRHG
	HwEDxX/uncfxYmKvhIb3VI00sB9SXO+10SwBHMPOFEglojk8/RVEHHXBjv4M+WXsHTdTIQZMam4h4
	EOi1C/0c7yBIDVKwfnHPcjggw18WtRZbJf9IZxTE9yv9AzUcOp9DGZfGou67Inysw/EoGYpA83qGR
	i08/ZD9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0U0-00000000mXV-3gEd;
	Fri, 11 Dec 2026 13:16:20 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Ty-00000000mWz-0KR6
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 13:16:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=t/GrU9puP/9a5sF07WkP5ZVTJViyogwQ5JawxSAhmWU=; b=CRRER59T5onTraG1P19CHBLBSp
	eqYUH80zHNniyCJxsIfNAYcMGj4Pe+OVmWUIY2XHuAHtHdQCu2480vj4MBNRdvTDriGm0oVp0pqe3
	IXwPoBCg0+C/zzC6X0QGosEzkbUBVx9DDtowq0FeMj6V/CRYY7aTGUTP2rtcSU5EmXuRW84QkEInO
	BEjw0umrwf7tl9AgYdPmhZN9QA4YjihfEIpqivpxhklEmz0DyYxDYhA9anNM85bnxS6BbXlOSgoGP
	cBBy3XX8JCBLCJDoMDaTO6HjkD03gyh/pBetLHnP30/i5KDkiUwJIYTRO+OOElnQW+DREgCxmCJbV
	Cb8H0dLA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Sally A.haj" <sallysocial-int@yahoo.com>,
 Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org, Pavel Skripkin <paskripkin@gmail.com>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to power off
 completely since v7.3.6
Date: Fri, 11 Dec 2026 14:16:08 +0100
Message-ID: <iZCzGkjaSiudy7SiA4MsyQ@sntech.de>
In-Reply-To: <3f537a73-0167-4343-a000-24eeb77c2890@leemhuis.info>
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
 <3f537a73-0167-4343-a000-24eeb77c2890@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_051618_146375_154F96E5 
X-CRM114-Status: GOOD (  15.41  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGV5IFRvcnN0ZW4sCgpBbSBGcmVpdGFnLCAxMS4gRGV6ZW1iZXIgMjAyNiwgMTM6MjE6MjQgTWl0
dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBUaG9yc3RlbiBMZWVtaHVpczoKPiBP
biAxMi8xMS8yNiAwNzoyMSwgU2FsbHkgQS5oYWogd3JvdGU6Cj4gPiAKPiA+IEFmdGVyIHVwZ3Jh
ZGluZyBmcm9tIExpbnV4IDcuMy41IHRvIDcuMy42IG9uIGEgUGluZTY0IFBpbmVib29rIFBybwo+
ID4gKFJLMzM5OSArIFJLODA4IFBNSUMpLCBgcG93ZXJvZmZgIG5vIGxvbmdlciBwb3dlcnMgdGhl
IGhhcmR3YXJlIG9mZgo+ID4gY29tcGxldGVseS4KPiA+IAo+ID4gU3ltcHRvbXM6Cj4gPiAtIFVz
ZXJzcGFjZSBzaHV0ZG93biAoc3lzdGVtZCkgY29tcGxldGVzIGNsZWFubHkgaW4gfjQgc2Vjb25k
cyBhbmQgdGhlCj4gPiAgIGRpc3BsYXkgdHVybnMgb2ZmLgo+ID4gLSBIb3dldmVyLCB0aGUgYm9h
cmQgcmVtYWlucyBwYXJ0aWFsbHkgcG93ZXJlZDogZmFpbnQgZWxlY3RyaWNhbC9jb2lsCj4gPiAg
IG5vaXNlIGlzIGF1ZGlibGUgZnJvbSB0aGUgdW5kZXJzaWRlIG9mIHRoZSBsYXB0b3AsIGFuZCBs
ZWF2aW5nIHRoZQo+ID4gICBsYXB0b3AgcG93ZXJlZCBvZmYgZm9yIDItMyBkYXlzIGRyYWlucyB0
aGUgYmF0dGVyeSB0byAwJSAob2JzZXJ2ZWQKPiA+ICAgdHdpY2U6IDMzJSAtPiAwJSBvdmVyIDcy
aCwgYW5kIDIyJSAtPiAwJSBvdmVyIDY0aCkuCj4gPiAtIEJvb3RpbmcgYmFjayBpbnRvIDcuMy41
IGFuZCBydW5uaW5nIGBwb3dlcm9mZmAgcG93ZXJzIHRoZSBsYXB0b3Agb2ZmCj4gPiAgIGNvbXBs
ZXRlbHkgKGNvbXBsZXRlbHkgc2lsZW50KS4KPiA+IAo+ID4gSGFyZHdhcmUgJiBlbnZpcm9ubWVu
dDoKPiA+IC0gRGV2aWNlOiBQaW5lNjQgUGluZWJvb2sgUHJvIChyazMzOTktcGluZWJvb2stcHJv
LmR0YikKPiA+IC0gUE1JQzogUm9ja2NoaXAgUks4MDggb24gaTJjMCAoaTJjQGZmM2MwMDAwL3Bt
aWNAMWIsIHN5c3RlbS1wb3dlci0KPiA+IGNvbnRyb2xsZXIpCj4gPiAtIFN0b3JhZ2U6IE5WTWUg
U1NEIChCSVdJTiBDRTQzMFQ1RDEwMC01MTJHIG9uIFJLMzM5OSBQQ0llKQo+ID4gLSBCb290OiBV
RUZJICsgR1JVQiAoRGViaWFuIGZvcmt5L3NpZCBhcm02NCkKPiA+IC0gTGFzdCBrbm93biBnb29k
OiA3LjMuNSAoRGViaWFuIGxpbnV4LWltYWdlLTcuMy41K2RlYjE0LWFybTY0IDcuMy41LTEpCj4g
PiAtIEZpcnN0IGtub3duIGJhZDogNy4zLjYgKERlYmlhbiBsaW51eC1pbWFnZS03LjMuNitkZWIx
NC1hcm02NCA3LjMuNi0xKQo+ID4gCj4gPiBTdXNwZWN0ZWQgY29tbWl0Ogo+ID4gQmV0d2VlbiA3
LjMuNSBhbmQgNy4zLjYsIHRoZSBvbmx5IHJrOHh4IC8gcmszMzk5IHBvd2Vyb2ZmIGNoYW5nZSBp
czoKPiA+ICAgMTI4MTE1YjUyMGM2ICgibWZkOiByazh4eDogUmVnaXN0ZXIgcG93ZXJvZmYgaGFu
ZGxlciBpbiBhdG9taWMKPiA+IHBoYXNlIikKPiA+ICAgKGJhY2twb3J0ZWQgdG8gNy4zLjYgYXMg
NzI1YjRiYTZlNTkyKQo+IAo+IE5vdCBteSBhcmVhIG9mIGV4cGVydGlzZSwgYnV0IEZXSVc6IFBh
dmVsIChub3cgQ0NlZCkgc3VibWl0dGVkIGEgZml4IGZvcgo+IDEyODExNWI1MjBjNiwgYnV0IHRo
YXQgd2FzIG5vdCBhcHBsaWVkIHlldCBhbnl3aGVyZSBhZmFpY3MgLS0gYW5kIEknbQo+IHdvbmRl
cmluZyBpZiBpdCBtaWdodCBiZSByZWxhdGVkLgo+IAo+IFtQQVRDSF0gbWZkL3JrOHh4OiBmaXgg
c2xlZXAgZHVyaW5nIFJDVSByZWFkIHNpZGUgY3JpdGljYWwgc2VjdGlvbgo+IGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2FsbC8yMDI2MTAyOTE5MjIyMy40NjIzNjctMS1wYXNrcmlwa2luQGdtYWls
LmNvbS8KCnRoZSB3aG9sZSByazh4eCBwb3dlcm9mZiB0aGluZyBpcyBhIG5ldmVyZW5kaW5nIHNh
Z2EgOy0pIC4KCkFuZCB3ZSdyZSBzb3J0LW9mZiBnb2luZyBiZXR3ZWVuIGJhZDEgYW5kIGJhZDIg
LgpFaXRoZXIgU1BJIGhvbGxlcmluZyBhYm91dCAgdGhlIHNsZWVwLCBkZXZpY2VzIG5vdCBwb3dl
cmluZyBvZmYgaW4gdGhlCnByZXBhcmUtc3RhZ2UgLSBhbmQgc2VlbWluZ2x5IG5vdyBkZXZpY2Vz
IGNhdXNpbmcgaXNzdWVzIGluIHRoZSBjb3JyZWN0CnNodXRkb3duIHN0YWdlIDotUyAuCgpBZnRl
ciB3YWl0aW5nIGZvciAyIHllYXJzIGZvciBzb21lb25lIHRvIHR1cm4gdXAsIEkgYml0IHRoZSBi
dWxsZXQgYW5kCmRpZCBmaXggdGhlIHVuZGVybHlpbmcgU1BJIGlzc3VlIGluIHRpbWUgZm9yIDcu
NSBbMF0gdGhvdWdoIGF0IGxlYXN0LgoKClNvIGF0IGxlYXN0IHRoZSB3aG9sZSBzbGVlcCB0b3Bp
YyBzaG91bGQgZ28gYXdheS4KQnV0IGl0IHNlZW1zIHdlIGhhdmUgYW5vdGhlciBpc3N1ZSBub3cu
CgpIZWlrbwoKWzBdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTExOTEzNTgwOC4y
Mzc3ODQ5LTEtaGVpa29Ac250ZWNoLmRlLwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9j
a2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
