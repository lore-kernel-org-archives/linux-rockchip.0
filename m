Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B27606A322
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 12:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l0xCf3SD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=LhNbZv0j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oRmPWWf4W/WqBqyn9sTMHvYK0OpHkY+BI6dDBBxe/Mc=; b=l0xCf3SDyGMVNVn6xCyQ7if2FD
	/X7uQMrnrpe1gwo9aFRPX/X34o1qR7JEFLqZ8Me8ovGkFXh4fLLMp9x61R/qkyhYN9n7F2Vi5GUX/
	OXM9o81WG+89umnStPxY3RnZKgIn6dirvLwkFOe/r01USkO/thQSU72A/GmdIu/k7wWd4HGnXlg3D
	yA2FhgpuAt8G42gNiifaBxNv79meSwyQD3U6lwmllxITkzUmunX7SwjbUkcGF4jtsfmb3mTuXolXi
	mV2W/7ec4t+xRJpAokCENzo9TfYXeAHzfo0y41krLBkMSsFMgbiXUT0rOzOjpoeRVuM9XWiLPqtUd
	3ed60R8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSBR-00000000F7C-1Zpx;
	Fri, 04 Dec 2026 12:14:37 +0000
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSBP-00000000F6P-0XL1
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 12:14:36 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796386467; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BPgf4aEufvaUmUnDX89Hyp67L6l66JNfO0SJW7yboFCirEp/A4Zac4FFz/bO0oKhE9LbzfnmTHZ20wt5HP3xGc6FI4yjvf89BgXRaqYOvqQ4xVmjnKjALG8q9x+WKxpVQNiprIaECXNuK//KBuv0FiUWQX4jN9vALC0+i3sJwpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796386467; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SYO1m8dG/JTPYs/u7F0BbKSA5oQ6ucQcIe80asH3l00=; 
	b=exxyHJt9kgSkgJmHUWt+qp0wVuvA+vMcDzAzAK+OswVxpYr6rP+QWs4B9NJwPWMBDmw3mbHBtbmUIyk0Sx8bCQCViGJSP9C3UsxbRx1XnBA88iatV5dxDTJOsUnW1gUhQCiCAZbUzUarzG6mGLDfiMiociElJjYD0J8K6E4vUTo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=LhNbZv0j5+F35W1lM2hg4tsUW+EsrDcu6icoy95mogifsHzKGkjeGhutmPvmg8bhwOQ+NyVZt6EZvPFYBms+pXSfE8Pu7MIuDJEbvNbhIjL8WVtSFPqmwvQNthtF02pif/P3OnHX2F9kTfYlJNM6pI0PkIzjaJTGPKGk+hNdLYg=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=SYO1m8dG/JTPYs/u7F0BbKSA5oQ6ucQcIe80asH3l00=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796386464892587.6615686504001;
	Fri, 4 Dec 2026 04:14:24 -0800 (PST)
Message-ID: <21efedff-6370-4372-b295-1b3b93185f3c@collabora.com>
Date: Fri, 4 Dec 2026 13:14:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] media: verisilicon: AV1: Discard none supported
 profiles
To: nicolas.dufresne@collabora.com, p.zabel@pengutronix.de, mchehab@kernel.org
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, kernel@collabora.com
References: <20261204120909.118989-1-benjamin.gaignard@collabora.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <20261204120909.118989-1-benjamin.gaignard@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_041435_232717_A19CF7AC 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkxlIDA0LzEyLzIwMjYgw6AgMTM6MDksIEJlbmphbWluIEdhaWduYXJkIGEgw6ljcml0wqA6Cj4g
QVYxIGhhcmR3YXJlIGNhbiBvbmx5IGRlY29kZSBZVVY0MjAgcGl4ZWwgZm9ybWF0LiBUaGF0IG1l
YW5zCj4gdGhhdCBvbmx5IHByb2ZpbGUgMCBpcyBzdXBwb3J0ZWQuCj4gRGlzY2FyZCBhbGwgb3Ro
ZXIgcHJvZmlsZXMgd2hlbiByZWNlaXZpbmcgQVYxIHNlcXVlbmNlIGNvbnRyb2wgYW5kCj4gaW5m
b3JtIHVzZXJzcGFjZSBhYm91dCBoYXJkd2FyZSBjYXBhYmlsaXRpZXMuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBCZW5qYW1pbiBHYWlnbmFyZCA8YmVuamFtaW4uZ2FpZ25hcmRAY29sbGFib3JhLmNvbT4K
CmZvcmdldCB0aGlzIG9uZSB2MyBpcyB0aGUgY29ycmVjdCBwYXRjaC4KClNvcnJ5LApCZW5qYW1p
bgoKPiAtLS0KPiBjaGFuZ2VzIGluIHYyOgo+IC0gQWRkIGNvbnRyb2wgdG8gaW5mb3JtIHVzZXJz
cGFjZSBvZiB0aGUgaGFyZHdhcmUgY2FwYWJpbGl0aWVzLgo+Cj4gICBkcml2ZXJzL21lZGlhL3Bs
YXRmb3JtL3ZlcmlzaWxpY29uL2hhbnRyb19kcnYuYyB8IDEwICsrKysrKysrKy0KPiAgIDEgZmls
ZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3ZlcmlzaWxpY29uL2hhbnRyb19kcnYuYyBiL2RyaXZl
cnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vaGFudHJvX2Rydi5jCj4gaW5kZXggNTZjYjY3
ODQ2NTI2Yy4uYmY2ZWJhNjJlZDcwZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL21lZGlhL3BsYXRm
b3JtL3ZlcmlzaWxpY29uL2hhbnRyb19kcnYuYwo+ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZv
cm0vdmVyaXNpbGljb24vaGFudHJvX2Rydi5jCj4gQEAgLTMwNSw3ICszMDUsNyBAQCBzdGF0aWMg
aW50IGhhbnRyb190cnlfY3RybChzdHJ1Y3QgdjRsMl9jdHJsICpjdHJsKQo+ICAgCj4gICAJCWlm
IChzZXF1ZW5jZS0+Yml0X2RlcHRoICE9IDggJiYgc2VxdWVuY2UtPmJpdF9kZXB0aCAhPSAxMCkK
PiAgIAkJCXJldHVybiAtRUlOVkFMOwo+IC0JCWlmIChzZXF1ZW5jZS0+c2VxX3Byb2ZpbGUgIT0g
MCkKPiArCQlpZiAoc2VxdWVuY2UtPnNlcV9wcm9maWxlICE9IFY0TDJfTVBFR19WSURFT19BVjFf
UFJPRklMRV9NQUlOKQo+ICAgCQkJcmV0dXJuIC1FSU5WQUw7Cj4gICAJfQo+ICAgCj4gQEAgLTYx
NSw2ICs2MTUsMTQgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBoYW50cm9fY3RybCBjb250cm9sc1td
ID0gewo+ICAgCQkuY2ZnID0gewo+ICAgCQkJLmlkID0gVjRMMl9DSURfU1RBVEVMRVNTX0FWMV9G
SUxNX0dSQUlOLAo+ICAgCQl9LAo+ICsJfSwgewo+ICsJCS5jb2RlYyA9IEhBTlRST19BVjFfREVD
T0RFUiwKPiArCQkuY2ZnID0gewo+ICsJCQkuaWQgPSBWNEwyX0NJRF9NUEVHX1ZJREVPX0FWMV9Q
Uk9GSUxFLAo+ICsJCQkubWluID0gVjRMMl9NUEVHX1ZJREVPX0FWMV9QUk9GSUxFX01BSU4sCj4g
KwkJCS5kZWYgPSBWNEwyX01QRUdfVklERU9fQVYxX1BST0ZJTEVfTUFJTiwKPiArCQkJLm1heCA9
IFY0TDJfTVBFR19WSURFT19BVjFfUFJPRklMRV9NQUlOLAo+ICsJCX0sCj4gICAJfSwKPiAgIH07
Cj4gICAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9j
a2NoaXAK
