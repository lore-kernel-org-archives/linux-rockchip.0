Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE6E606A333
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 17:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W6CUAmC0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=PsP9vLjW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9vLI1ASVYiundAttNoAZisCH6q1FE36hYG2ZtSBV/cw=; b=W6CUAmC0KRU4/AJrKXqeJF3ZdV
	V9F//fPVs7xmnhl/qB98HiC5fWU2DGFpPG9gigH0CPVcXyH2HnwD/EgYmn504eFG2uIybI05UTYRz
	a47jGYJU/CUifhFKXIa1Daenp8EzajMut3qTB88FG4W5+LHFUh7D333ON/DSPfuKDh8Njmz8STBiy
	wJwLAVso3oy9Ii/BrhBrdqAMNpxRmVev61k/1yk5Ql7TurgSc34KEeLWtjKTY7qoaCpG85tB2fqUk
	S+dgz/mrBADfzVJgQLB8Wcql6FkxMq99gJGVRCh86MYx0odyuM32O8qIM1XeuXRfPQsWc1l2yDORF
	UiruiYIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQDE-0000000Dw1j-3i2v;
	Wed, 23 Dec 2026 17:33:16 +0000
Received: from mx.pscan.uk ([51.195.150.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQDC-0000000Dw15-1YH6;
	Wed, 23 Dec 2026 17:33:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Cc;
	bh=bnfF9NGpXLz8/dvV095KTX75h7XPNk+C9sSQnGKmvvc=; b=PsP9vLjWPKeX+djTUC8OS7nKpP
	zdDpBIepIg5F9BqA/g+Pg9es7uN8J8e27TO5JXuSCSO/oZZTrC+fKW8YoFbchaTH3ttnG1ES/NHUH
	Stja2CDos37SruHKNXr70eFgyK/1oK15NQBjCt+/PpLnnqoQxpnU0Zl5SiVLN1HPK1KY=;
Received: from [2a00:23c8:5aa4:901:2011:13a3:8c88:a057]
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xgQCz-00000000Dol-3p2Y;
	Wed, 23 Dec 2026 17:33:01 +0000
Message-ID: <099a18c3-2fcd-4fa6-b3fe-17defee0e85f@tuxtab.com>
Date: Wed, 23 Dec 2026 17:32:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Heiko Stuebner <heiko@sntech.de>,
 Jagan Teki <jagan@edgeble.ai>, Jessica Zhang <jesszhan0024@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
References: <5cf7137f-7ff2-4476-b715-8d4ff0e23a99@tuxtab.com>
 <zLDeZOZ-Q8WcuO_e9__rhg@sntech.de>
 <80106852-1f82-4b0a-9ca1-11739d759a37@tuxtab.com>
 <20261223163938.75bda5aa@jic23-hlaptop>
Content-Language: en-GB
From: Philip Christian <dieselnutjob@tuxtab.com>
In-Reply-To: <20261223163938.75bda5aa@jic23-hlaptop>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_093314_644718_59FD58FB 
X-CRM114-Status: GOOD (  27.01  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgYWxsLCBsb29waW5nIHRoZSBsaXN0cyBiYWNrIGluIGFzIHJlcXVlc3RlZC4KCkZvciB2Miwg
Sm9uYXRoYW4gYXNrZWQgZm9yIHZkZC1zdXBwbHkgdG8gYmUgcmVxdWlyZWQgaW4gdGhlIG5ldwpt
ZW1zaWMsbXhjNDAwNSBiaW5kaW5nLiBUaGVyZSBhcmUgdHdvIGluLXRyZWUgdXNlcnM6LQoKICAt
IHB4MzAtcHAxNTE2LmR0c2kgKE1YQzQwMDUpOiBIZWlrbyBoYXMgY29uZmlybWVkIHRoZSBzdXBw
bHkgaXMKICAgIHZjY18xdjgsIHNvIHYyIHdpbGwgYWRkIGEgcGF0Y2ggZm9yIHRoYXQgYm9hcmQu
CgogIC0gcmszNTY2LWhpZ29sZS1mOHIuZHRzIChNWEM2NjU1LCBuZXcgaW4gdGhpcyBzZXJpZXMp
OiBJIGhhdmUgbm8KICAgIHNjaGVtYXRpY3MsIGFuZCB0aGUgdmVuZG9yIGRldmljZSB0cmVlIGdp
dmVzIG5vIHN1cHBseSBmb3IgdGhlCiAgICBzZW5zb3IsIHNvIEkgY2FuJ3Qgc2F5IGZvciBjZXJ0
YWluIHdoaWNoIHJhaWwgZmVlZHMgVkRELgoKV2hhdCBJIGNhbiBzaG93IGlzIHRoYXQgdGhlIHNl
bnNvcidzIEkyQyBidXMgcnVucyBhdCAxLjggVjotCgogIDEuIHRoZSB2ZW5kb3IgZGV2aWNlIHRy
ZWUgcHV0cyBJMkM1IG9uIEdQSU8zX0IzL0I0IChpMmM1bTAteGZlcik7CiAgMi4gdGhlIFJLMzU2
NiBkYXRhc2hlZXQgcHV0cyB0aG9zZSBwaW5zIGluIHRoZSBWQ0NJTzUgZG9tYWluOwogIDMuIHRo
ZSB2ZW5kb3IgZGV2aWNlIHRyZWUgYW5kIGJvb3QgbG9nIGdpdmUgVkNDSU81IGFzIHZjY18xdjgu
CgpUaGUgTVhDNjY1NSBkYXRhc2hlZXQgYWxsb3dzIGEgVkREIG9mIDEuNjItMy42IFYgYW5kIHJl
cXVpcmVzIHRoZQpJMkMgbGV2ZWwgdG8gYmUgbm8gaGlnaGVyIHRoYW4gVkRELiBUaGF0IGZpdHMg
ZWl0aGVyIDEuOCBWIG9yIDMuMyBWCmZvciBWREQuIEJvdGggY2FuZGlkYXRlIHJhaWxzIGFyZSBh
bHdheXMtb24uCgpGb3IgdGhlIEhpZ29sZSBGOFIsIEkgY2FuIHNlZSB0aHJlZSBvcHRpb25zOi0K
CiAgYSkgdmRkLXN1cHBseSA9IDwmdmNjXzF2OD4sIHdpdGggYSBjb21tZW50IHRoYXQgdGhpcyBp
cyBpbmZlcnJlZCBmcm9tCiAgICAgdGhlIGJ1cyB2b2x0YWdlLCBub3QgdGFrZW4gZnJvbSBzY2hl
bWF0aWNzOwogIGIpIEpvbmF0aGFuJ3Mgc3VnZ2VzdGlvbjogYSByZWd1bGF0b3ItZml4ZWQgbm9k
ZSwgd2l0aCBhIGNvbW1lbnQgdGhhdAogICAgIHRoZSByZWFsIHJhaWwgaXMgbm90IDEwMCUgY2Vy
dGFpbjsKICBjKSBrZWVwIHZkZC1zdXBwbHkgb3B0aW9uYWwgaW4gdGhlIGJpbmRpbmcuCgpXaGlj
aCB3b3VsZCBmb2xrcyBwcmVmZXI/IEkgbGVhbiB0b3dhcmRzIChhKSwgYmVjYXVzZSBpdCBwb2lu
dHMgYXQgYQpyZWFsIHJhaWwgb24gdGhlIGJvYXJkIHJhdGhlciB0aGFuIGEgbm9kZSB0aGF0IGRl
c2NyaWJlcyBubyBoYXJkd2FyZS4KSSdtIGhhcHB5IHRvIGRvIHdoaWNoZXZlciBtYWludGFpbmVy
cyB0aGluayBpcyByaWdodC4KClRvIGFkZHJlc3Mgc29tZSBvdGhlciBjb21tZW50cyBhYm91dCB0
aGUgc2VyaWVzIHRoYXQgSSBoYWRuJ3Qgc2lnbmVkIAp3aXRoIG15IGZ1bGwgbmFtZSwgSSdtIGhh
cHB5IHRvIGRvIHRoYXQgZm9yIFYyIHNvIHRoYXQgcHJvYmxlbSB3aWxsIGFsc28gCmdvIGF3YXku
CgpUaGFua3MsClBoaWxpcAoKT24gMjMvMTIvMjAyNiAxNjozOSwgSm9uYXRoYW4gQ2FtZXJvbiB3
cm90ZToKPiBPbiBUdWUsIDIyIERlYyAyMDI2IDE4OjMyOjE5ICswMDAwCj4gUGhpbGlwIENocmlz
dGlhbiA8ZGllc2VsbnV0am9iQHR1eHRhYi5jb20+IHdyb3RlOgo+IAo+PiBIaSBKb25hdGhhbiwK
Pj4KPj4gU28gbm93IEkgaGF2ZSBhIHNsaWdodGx5IGRpZmZlcmVudCBwcm9ibGVtLgo+Pgo+PiBB
cyBIZWlrbyBoYXMgcmVwbGllZCBiYWNrIGFib3V0IHB4MzAtcHAxNTE2LmR0c2ksIEkgY291bGQg
bm93IHNldAo+PiB2ZGQtc3VwcGx5IHRvIGJlIHJlcXVpcmVkIGluIG14YzQwMDUsIGFuZCB0aGVu
IHNldCB2ZGQtc3VwcGx5ID0KPj4gPCZ2Y2NfMXY4PiBpbiBweDMwLXBwMTUxNi5kdHNpIGFuZCBw
eDMwLXBwMTUxNiB3aWxsIHRoZW4gYmUgZmluZS4KPj4KPj4gQ29uY2VybmluZyB0aGUgSGlnb2xl
IEY4UiBJIGhhdmUgbm8gY2VydGFpbiB3YXkgdG8ga25vdyB3aGV0aGVyIHRoZQo+PiBhY2NlbGVy
b21ldGVyIGlzIHN1cHBsaWVkIDEuOCBvciAzLjNWIGJlY2F1c2UgdGhlIG9yaWdpbmFsIHZlbmRv
ciBEVEIKPj4gZG9lc24ndCBzcGVjaWZ5IGl0LiBUaGUgY2hpcCBkYXRhIHNoZWV0IHNheXMgTWlu
IDEuNjJWLCB0eXBpY2FsIDEuOFYgYW5kCj4+IG1heCAzLjZWLCBidXQgaXQgYWxzbyBzYXlzIHRo
YXQgdGhlIEkyQyBidXMgbXVzdCBub3QgYmUgYSBoaWdoZXIgdm9sdGFnZQo+PiB0aGFuIHRoZSBj
aGlwIHN1cHBseS4KPj4KPj4gSSBjYW4gb25seSBpbmZlciB0aGF0IGl0IHJ1bnMgZnJvbSAxLjhW
IGluIHRoZSBGOFIgYXMgd2VsbCBiZWNhdXNlOi0KPj4gMS4gdGhlIHZlbmRvciBEVEIgc2F5cyB0
aGF0IGl0IHVzZXMgcGlucyBHUElPM19CMy9CNCBmb3IgScKyQzUgKGkyYzVtMC14ZmVyKQo+PiAy
LiBBY2NvcmRpbmcgdG8gdGhlIFJLMzU2NiBkYXRhc2hlZXQgdGhvc2UgcGlucyBiZWxvbmcgdG8g
VkNDSU81Lgo+PiAzLiBUaGUgdmVuZG9yIERUQiBhbmQgYm9vdCBsb2cgc2F5cyB0aGF0IFZDQ0lP
NSBydW5zIGF0IDEuOCBWICh2Y2NfMXY4KS4KPj4KPj4gSXQncyB0aGUgYmVzdCB0aGF0IEkgY2Fu
IGRvIHdpdGhvdXQgc2NoZW1hdGljcyB3aGljaCBJIGRvbid0IGhhdmUuCj4+Cj4+IEFyZSB5b3Ug
aGFwcHkgZm9yIG1lIHRvIGFsc28gcHV0IHZkZC1zdXBwbHkgPSA8JnZjY18xdjg+IGluIHRoZSBI
aWdvbGUKPj4gRjhSIGR0c2kgYW5kIGRvY3VtZW50IGhvdyBJIGluZmVycmVkIHRoYXQ/Cj4gSWYg
aXQncyBhbHdheXMgb24sIG1heWJlIGFkZCBhIGZpeGVkIHBvd2VyIHN1cHBseSB0byB0aGUgZHQg
d2l0aCBhIG5vdGUKPiBzYXlpbmcgd2UgZG9uJ3Qga25vdyB3aGF0IGl0IGlzLgo+IAo+IEluIGdl
bmVyYWwga2VlcCB0aGlzIGRpc2N1c3Npb24gb24gbGlzdCByYXRoZXIgdGhhdCBwcml2YXRlLgo+
IFRoYXQgcHJvdmlkZXMgYWxsIHRoZSBjb250ZXh0IHRvIGFueW9uZSBlbHNlIHJldmlld2luZyB0
aGUgZHJpdmVyLgo+IAo+IEluIHRoaXMgcGFydGljdWxhciBjYXNlIHdlIHdvdWxkIHdhbnQgdGhl
IGRldmljZXRyZWUgbWFpbnRhaW5lcnMgdmlld3BvaW50Cj4gb24gaG93IHdlIHNob3VsZCByZXNv
bHZlIHRoaXMuCj4gCj4gVGhhbmtzLAo+IAo+IEpvbmF0aGFuCj4gCj4+Cj4+IHRoYW5rcywgUGhp
bGlwCj4+Cj4+IE9uIDIyLzEyLzIwMjYgMTQ6MDAsIEhlaWtvIFN0w7xibmVyIHdyb3RlOgo+Pj4g
SGkgUGhpbGlwLAo+Pj4KPj4+IEFtIERpZW5zdGFnLCAyMi4gRGV6ZW1iZXIgMjAyNiwgMTI6NDM6
MjEgTWl0dGVsZXVyb3DDpGlzY2hlIE5vcm1hbHplaXQgc2NocmllYiBQaGlsaXAgQ2hyaXN0aWFu
Ogo+Pj4+IEhlbGxvIEhlaWtvLAo+Pj4+Cj4+Pj4gQXBvbG9naWVzIGlmIHRoaXMgYXJyaXZlcyB0
d2ljZS4gSSBoYXZlIGhhZCBzb21lIG1haWwgcHJvYmxlbXMgKG15Cj4+Pj4gc2VydmVyIHNoYXJl
cyBhIHN1Ym5ldCB3aXRoIHNvbWVvbmUgZWxzZSdzIHRoYXQgZ290IGxpc3RlZCBieQo+Pj4+IFNw
YW1oYXVzKSwgc28gSSdtIG5vdCBzdXJlIG15IGVhcmxpZXIgbWVzc2FnZSByZWFjaGVkIHlvdS4K
Pj4+Pgo+Pj4+IEknbSBhbHNvIG5ldyB0byBzdWJtaXR0aW5nIGtlcm5lbCBwYXRjaGVzLCBzbyBw
bGVhc2UgYmVhciB3aXRoIG1lIGlmCj4+Pj4gSSBnZXQgdGhlIHByb2Nlc3Mgd3JvbmcuCj4+Pj4K
Pj4+PiBNeSBzZXJpZXMgbW92ZXMgbWVtc2ljLG14YzQwMDUgYW5kIG1lbXNpYyxteGM2NjU1IG91
dCBvZgo+Pj4+IHRyaXZpYWwtZGV2aWNlcy55YW1sIGludG8gYSBkZWRpY2F0ZWQgYmluZGluZwo+
Pj4+IChEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaWlvL2FjY2VsL21lbXNpYyxt
eGM0MDA1LnlhbWwpLCBhbmQKPj4+PiBmb3IgdjIgSm9uYXRoYW4gaGFzIGFza2VkIGZvciB2ZGQt
c3VwcGx5IHRvIGJlIHJlcXVpcmVkLgo+Pj4+Cj4+Pj4gYXJjaC9hcm02NC9ib290L2R0cy9yb2Nr
Y2hpcC9weDMwLXBwMTUxNi5kdHNpIGlzIHRoZSBvbmx5IG90aGVyIGluLXRyZWUKPj4+PiB1c2Vy
IChhY2NlbEAxNSksIGFuZCBpdCBoYXMgbm8gc3VwcGx5IHByb3BlcnR5LiBEbyB5b3UgaGFwcGVu
IHRvIGtub3cKPj4+PiB3aGljaCByZWd1bGF0b3IgZmVlZHMgdGhlIE1YQzQwMDUgVkREIHBpbiBv
biB0aGF0IGJvYXJkPwo+Pj4+Cj4+Pj4gSWYgeW91IGNhbiBjb25maXJtIHRoZSByYWlsLCBJJ2Qg
YmUgaGFwcHkgdG8gaW5jbHVkZSBhIHBhdGNoIGFkZGluZwo+Pj4+IHZkZC1zdXBwbHkgdG8gcHgz
MC1wcDE1MTYuZHRzaSwgc28gdGhhdCB0aGUgbmV3IGJpbmRpbmcgY2FuIHJlcXVpcmUgaXQKPj4+
PiB3aXRob3V0IGEgZHRic19jaGVjayByZWdyZXNzaW9uLgo+Pj4KPj4+IHZjY18xdjggaXMgdGhl
IGNvcnJlY3Qgc3VwcGx5ICBmb3IgdGhlIE1YQzQwMDUgb24gcHAxNTE2Lgo+Pj4gQW5kIHRoYW5r
cyBpbiBhZHZhbmNlIGZvciBpbmNsdWRpbmcgdGhhdCA6LSkKPj4+Cj4+Pgo+Pj4gSGVpa28KPj4+
Cj4+Pgo+Pj4gICAgCj4+Cj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yb2NrY2hpcAo=
