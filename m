Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C72606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 14:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XQQmrKqw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=k8tURcH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CT+8ep/MwXo/TESXnhGXUPSSd84HB2GmMuecHIhHqJM=; b=XQQmrKqwYhGULVILGYcBJFn77f
	QC1hJjiz8e6FKrpTVVfrC7Mz7R8QvUxbDdkwlUPu6FtjF/LrpxD4IEVhlJupgnSXkZYoTJJL9VVct
	KS52nTSDigtF6hJtcupypeIY7zTXKmpJjjWm+PbeNGjIAagu5SdUVvBDyaC9uCNXFnPsSJ7Ye5HRh
	VudQkcjgcbj1045xOdpXaPX6Rj+PpqhwpWsDyEAt7Ebce+Y32yTWUGuYOCgkwSlAfRiWBJAqDIOsj
	4FYkPFdB802x84NFGBpiOIW0dVxGqFemFSq0Pyx2e/mOsTrg9K7n+jJ077z1/PhVqOQ2L7/DJhKnY
	g15P4yFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDSE-00000003g72-2jfH;
	Sun, 06 Dec 2026 14:43:06 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDSC-00000003g6O-1oVm;
	Sun, 06 Dec 2026 14:43:05 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796568176; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hDtBhk/Q8Zg+aAVSYJR0fCmEWiYeHl+eACrfPdtyl8Oythi3dL7ha2AIyXi2ipIGCUTkiEzDlfv4lhs1Pouq4nAXVQTcCAwpO6LYzz7LRlUZYlF4AEMBs3SL1oIl9jgG6ylo2mrjdwFoF9kLaRYWao1ZiC5sT1D2eGO/bshaTKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796568176; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2UcjLzZydRnGt3vEc/o+esIn0CM/yNJv/kpdqU37miQ=; 
	b=FQMoxinmtHk15+YLRQOXUBG7wq2jp8zhuG7ifKOBsYw3yRc0BAuGWLgjoyto0Hryg6gk6KfSDTqcLRRwWmFZjOlSCYKn+C1fiIcVlFy/3K/L0TqpWkZvOJQOYvkmJIJBFbtnphdIhBsxWlw1ejWZFbKTA3ds/CP7dNKGDCoNvWU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=k8tURcH3e3ijqzzKGrLfaFM1gQoMQosJ34fYJfR5JR7E8PnQB48zxqHUir1qVODyjTFRG/ygR3Ka7VmOfzHilt1p1uTiJS2G1EFG3ESCIp5g1+D3VoJBsa0N1a6jGhMwzSc7WL68lY5jvgA+W1tIEpNTttyo4u/StwBW3bGz4KA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=2UcjLzZydRnGt3vEc/o+esIn0CM/yNJv/kpdqU37miQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796568173655195.08523261636594;
	Sun, 6 Dec 2026 06:42:53 -0800 (PST)
Message-ID: <aa19d9be-5490-46df-89a6-b203fc38eb6a@collabora.com>
Date: Sun, 6 Dec 2026 15:42:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: verisilicon: av1: Set the monochrome flag
To: aiyengar1990@gmail.com, Nicolas Dufresne
 <nicolas.dufresne@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261205-av1-mono-flag-v1-1-ed0773444996@gmail.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <20261205-av1-mono-flag-v1-1-ed0773444996@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_064304_527140_074A6B85 
X-CRM114-Status: GOOD (  16.90  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkxlIDA1LzEyLzIwMjYgw6AgMTM6MTgsIEFydW4gSXllbmdhciB2aWEgQjQgUmVsYXkgYSDDqWNy
aXTCoDoKPiBGcm9tOiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFpbC5jb20+Cj4KPiBU
aGUgZGVjb2RlcidzIG1vbm9jaHJvbWUgZmxhZyBpcyBhbHdheXMgY2xlYXJlZCwgc28gYSA0OjA6
MCBzdHJlYW0gaXMKPiBwYXJzZWQgYXMgNDoyOjAgYW5kIGRlY29kZXMgdG8gZ2FyYmFnZS4gU2V0
IGl0IGZyb20gdGhlIHNlcXVlbmNlIGhlYWRlci4KPgo+IEZpeGVzOiA3MjdhNDAwNjg2YTIgKCJt
ZWRpYTogdmVyaXNpbGljb246IEFkZCBSb2NrY2hpcCBBVjEgZGVjb2RlciIpCj4gQ2M6IHN0YWJs
ZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2Fy
MTk5MEBnbWFpbC5jb20+CgpOYWNrLgpJZiB5b3Ugd2FudCB0byBpbXByb3ZlIG1vbm9jaHJvbWF0
aWMgc3VwcG9ydCB5b3Ugc2hvdWxkIGFkZCBhIGdyZXkgcGl4ZWwgZm9ybWF0CmJlZm9yZSBhbmQg
bWFrZSBzdXJlIHRoZSBkcml2ZXIgb25seSBlbnVtZXJhdGUgaXQgd2hlbiBWNEwyX0FWMV9TRVFV
RU5DRV9GTEFHX01PTk9fQ0hST01FCmlzIHNldC4KClJlZ2FyZHMsCkJlbmphbWluCgo+IC0tLQo+
IFRlc3RlZCBvbiBhbiBPcmFuZ2UgUGkgNSAoUkszNTg4Uykgd2l0aCBmbHVzdGVyIGF2MS0xLWI4
LTI0LW1vbm9jaHJvbWUKPiBhbmQgYXYxLTEtYjEwLTI0LW1vbm9jaHJvbWU6IGx1bWEgaXMgYml0
LWV4YWN0ICh3YXMgd3JvbmcpLiBUaGUgY2hyb21hCj4gcGxhbmVzIG9mIE5WMTIvUDAxMCBhcmUg
bm90IHdyaXR0ZW47IGEgR1JFWSBmb3JtYXQgZm9sbG93cyBzZXBhcmF0ZWx5Lgo+Cj4gRGV2ZWxv
cGVkIHdpdGggQ2xhdWRlIChBbnRocm9waWMpLCB3aGljaCB3cm90ZSB0aGUgY29kZSBhbmQgdGhl
IGNvbW1pdAo+IG1lc3NhZ2VzLiBJIHJldmlld2VkIGV2ZXJ5IGNoYW5nZS4KPiAtLS0KPiAgIGRy
aXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vcm9ja2NoaXBfdnB1OTgxX2h3X2F2MV9k
ZWMuYyB8IDMgKystCj4gICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNv
bi9yb2NrY2hpcF92cHU5ODFfaHdfYXYxX2RlYy5jIGIvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92
ZXJpc2lsaWNvbi9yb2NrY2hpcF92cHU5ODFfaHdfYXYxX2RlYy5jCj4gaW5kZXggZjE0M2RmOTlj
ZGI1Li42YzhjM2Y3ZGUyZGMgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS92
ZXJpc2lsaWNvbi9yb2NrY2hpcF92cHU5ODFfaHdfYXYxX2RlYy5jCj4gKysrIGIvZHJpdmVycy9t
ZWRpYS9wbGF0Zm9ybS92ZXJpc2lsaWNvbi9yb2NrY2hpcF92cHU5ODFfaHdfYXYxX2RlYy5jCj4g
QEAgLTEyNTksNyArMTI1OSw4IEBAIHN0YXRpYyB2b2lkIHJvY2tjaGlwX3ZwdTk4MV9hdjFfZGVj
X3NldF9wYXJhbWV0ZXJzKHN0cnVjdCBoYW50cm9fY3R4ICpjdHgpCj4gICAJCWhhbnRyb19yZWdf
d3JpdGUodnB1LCAmYXYxX2ZvcmNlX2ludGVyZ2VyX212LAo+ICAgCQkJCSAhIShjdHJscy0+ZnJh
bWUtPmZsYWdzICYgVjRMMl9BVjFfRlJBTUVfRkxBR19GT1JDRV9JTlRFR0VSX01WKSk7Cj4gICAK
PiAtCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX2JsYWNrd2hpdGVfZSwgMCk7Cj4gKwloYW50
cm9fcmVnX3dyaXRlKHZwdSwgJmF2MV9ibGFja3doaXRlX2UsCj4gKwkJCSAhIShjdHJscy0+c2Vx
dWVuY2UtPmZsYWdzICYgVjRMMl9BVjFfU0VRVUVOQ0VfRkxBR19NT05PX0NIUk9NRSkpOwo+ICAg
CWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX2RlbHRhX3FfcmVzX2xvZywgY3RybHMtPmZyYW1l
LT5xdWFudGl6YXRpb24uZGVsdGFfcV9yZXMpOwo+ICAgCWhhbnRyb19yZWdfd3JpdGUodnB1LCAm
YXYxX2RlbHRhX3FfcHJlc2VudCwKPiAgIAkJCSAhIShjdHJscy0+ZnJhbWUtPnF1YW50aXphdGlv
bi5mbGFncwo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IGZkNTY4ZTExMzljYzQzYjM5ZmFkMTEwODQ2
M2QxZjc2ODFkODJjZTIKPiBjaGFuZ2UtaWQ6IDIwMjYxMTMwLWF2MS1tb25vLWZsYWctZDZmNGEy
YTkyMWJlCj4KPiBCZXN0IHJlZ2FyZHMsCj4gLS0KPiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5
MEBnbWFpbC5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJvY2tjaGlwCg==
