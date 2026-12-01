Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC24606A322
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0HeZD24;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=h62EuWi5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CPrHErBDdMb+fAWXLFw8vV3NiyrFC0pl7VCn67gKyAs=; b=G0HeZD24itUx7S78zcI3CdTLNj
	EJ6Dx54ru+fBd44l9+QbhKOCwKElFAVKZ+eohvG6gwXsGv3d2OcY5sF7/lfGdK46epBPqXajjpLZ+
	75Z64OZ1ZMy578MzI4L1yGKcSGDXTSB+G2EaxuDBtJuom57s9YWo3EODDL34/gxYYYYfTJ1yy4efc
	YDgdp5OmqFipfKsQQde51LGnXD/Qte+YgA1aaSF4QTXp+74qjYd334OcJL0oXbLJk6fQgiq9vHpnh
	hPNzaG0WpXDPWjwQ9Wu3mdF3AiF4wPNsk7t5KZUwqT5KGDWVy+SLfqNd5dv5PtvuneeT+yhC7D2BF
	0B29XfRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMy-00000008TEG-28md;
	Tue, 01 Dec 2026 15:02:12 +0000
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMt-00000008TAe-09gV;
	Tue, 01 Dec 2026 15:02:10 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796137319; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lm/chbWzPzsp/4wYyuwVzkc5nB2cAxO3KuGKfgvOR9nqjRbprOf4NDa6YFRJdbA1Gn3/9tI50j9/V4fniBrzUcPaYcezRMOC7RfFm53PKKWr9Z+lKEpCffakW95ELtpkfL0YtlS+lLxOpm3CLflWnNha8Cpys3h8p1xB9N7TJ5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796137319; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LDN3q+g2db5nsQeAX54RyeenFS0QpTJ6ME5QS8mUzDM=; 
	b=AnqI31l4Wee0GBBqnAJrCNSO11xt88PjMAn0qVGktlwrFDtlIc2xvZC/f/QwTtopXGPHtIlTNYbZNUReRmXE2P6kcye6v/ujGRI0PjND5IxFy8ayFcNjxnvEt9WNIJ0RoNy+SdE56ezShYFLloNIMxT7zi6Zsn58Y22aBNl/m1E=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=h62EuWi5SOALjtcHNlCPqfEmYyybIjB6jJNYzmwVhhOCjNT3KNsyQn0w7YpEd/q4Yl8f9C5O9JlePXO71J6n7Hb9BavaEGmUmOnlVH2JG2z14+rD3yrRZ+kGQL9ifgwNQpD9FcUCMmrYo936HrXVRZ4X6rcAOV56GYhLM4KlXoA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=LDN3q+g2db5nsQeAX54RyeenFS0QpTJ6ME5QS8mUzDM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796137315715389.57474457209366;
	Tue, 1 Dec 2026 07:01:55 -0800 (PST)
Message-ID: <11818069-341b-44df-8810-7c539c7e4c85@collabora.com>
Date: Tue, 1 Dec 2026 16:01:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: verisilicon: av1: Fix the reference scale register
 order
To: aiyengar1990@gmail.com, Nicolas Dufresne
 <nicolas.dufresne@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-av1-ref-scale-v1-1-f0a1002cd279@gmail.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <20261201-av1-ref-scale-v1-1-f0a1002cd279@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070208_906875_9946BE5E 
X-CRM114-Status: GOOD (  13.93  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CkxlIDAxLzEyLzIwMjYgw6AgMDg6MjgsIEFydW4gSXllbmdhciB2aWEgQjQgUmVsYXkgYSDDqWNy
aXTCoDoKPiBGcm9tOiBBcnVuIEl5ZW5nYXIgPGFpeWVuZ2FyMTk5MEBnbWFpbC5jb20+Cj4KPiBU
aGUgaG9yaXpvbnRhbCBzY2FsZSBmaWVsZCBpcyBiaXRzIDE2LTMxIGFuZCB0aGUgdmVydGljYWwg
b25lIGJpdHMgMC0xNS4KPiBUaGUgZHJpdmVyIHdyb3RlIHRoZSB3aWR0aCByYXRpbyBpbnRvIHRo
ZSB2ZXJ0aWNhbCBmaWVsZCBhbmQgdGhlIGhlaWdodAo+IHJhdGlvIGludG8gdGhlIGhvcml6b250
YWwgb25lLCBzbyByZWZlcmVuY2VzIHdob3NlIHdpZHRoIGFuZCBoZWlnaHQKPiByYXRpb3MgZGlm
ZmVyIHdlcmUgc2NhbGVkIHdpdGggdGhlIHdyb25nIGZhY3RvcnMuCj4KPiBGaXhlczogNzI3YTQw
MDY4NmEyICgibWVkaWE6IHZlcmlzaWxpY29uOiBBZGQgUm9ja2NoaXAgQVYxIGRlY29kZXIiKQo+
IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogQXJ1biBJeWVuZ2Fy
IDxhaXllbmdhcjE5OTBAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IEJlbmphbWluIEdhaWduYXJk
IDxiZW5qYW1pbi5nYWlnbmFyZEBjb2xsYWJvcmEuY29tPgoKPiAtLS0KPiBUZXN0ZWQgb24gUksz
NTg4IHdpdGggZml2ZSBsaWJhb20gc3RyZWFtcyB3aG9zZSByZWZlcmVuY2VzIHNjYWxlCj4gZGlm
ZmVyZW50bHkgaW4geCBhbmQgeTogYml0LWV4YWN0IHdpdGggbGliZGF2MWQsIHdyb25nIGJlZm9y
ZS4KPgo+IERldmVsb3BlZCB3aXRoIENsYXVkZSAoQW50aHJvcGljKSwgd2hpY2ggd3JvdGUgdGhl
IGNvZGUgYW5kIHRoZSBjb21taXQKPiBtZXNzYWdlLiBJIHJldmlld2VkIGV2ZXJ5IGNoYW5nZS4K
PiAtLS0KPiAgIC4uLi92ZXJpc2lsaWNvbi9yb2NrY2hpcF92cHU5ODFfaHdfYXYxX2RlYy5jICAg
ICAgIHwgMjggKysrKysrKysrKystLS0tLS0tLS0tLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDE0IGlu
c2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVk
aWEvcGxhdGZvcm0vdmVyaXNpbGljb24vcm9ja2NoaXBfdnB1OTgxX2h3X2F2MV9kZWMuYyBiL2Ry
aXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vcm9ja2NoaXBfdnB1OTgxX2h3X2F2MV9k
ZWMuYwo+IGluZGV4IGYxNDNkZjk5Y2RiNS4uM2RjYmQ4MDk1OTM4IDEwMDY0NAo+IC0tLSBhL2Ry
aXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vcm9ja2NoaXBfdnB1OTgxX2h3X2F2MV9k
ZWMuYwo+ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vdmVyaXNpbGljb24vcm9ja2NoaXBf
dnB1OTgxX2h3X2F2MV9kZWMuYwo+IEBAIC04Niw0NCArODYsNDQgQEAgcm9ja2NoaXBfdnB1OTgx
X2F2MV9kZWNfc2V0X3JlZihzdHJ1Y3QgaGFudHJvX2N0eCAqY3R4LCBpbnQgcmVmLCBpbnQgaWR4
LAo+ICAgCWNhc2UgMDoKPiAgIAkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmMF9oZWln
aHQsIGhlaWdodCk7Cj4gICAJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjBfd2lkdGgs
IHdpZHRoKTsKPiAtCQloYW50cm9fcmVnX3dyaXRlKHZwdSwgJmF2MV9yZWYwX3Zlcl9zY2FsZSwg
c2NhbGVfd2lkdGgpOwo+IC0JCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjBfaG9yX3Nj
YWxlLCBzY2FsZV9oZWlnaHQpOwo+ICsJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjBf
aG9yX3NjYWxlLCBzY2FsZV93aWR0aCk7Cj4gKwkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFf
cmVmMF92ZXJfc2NhbGUsIHNjYWxlX2hlaWdodCk7Cj4gICAJCWJyZWFrOwo+ICAgCWNhc2UgMToK
PiAgIAkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmMV9oZWlnaHQsIGhlaWdodCk7Cj4g
ICAJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjFfd2lkdGgsIHdpZHRoKTsKPiAtCQlo
YW50cm9fcmVnX3dyaXRlKHZwdSwgJmF2MV9yZWYxX3Zlcl9zY2FsZSwgc2NhbGVfd2lkdGgpOwo+
IC0JCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjFfaG9yX3NjYWxlLCBzY2FsZV9oZWln
aHQpOwo+ICsJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjFfaG9yX3NjYWxlLCBzY2Fs
ZV93aWR0aCk7Cj4gKwkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmMV92ZXJfc2NhbGUs
IHNjYWxlX2hlaWdodCk7Cj4gICAJCWJyZWFrOwo+ICAgCWNhc2UgMjoKPiAgIAkJaGFudHJvX3Jl
Z193cml0ZSh2cHUsICZhdjFfcmVmMl9oZWlnaHQsIGhlaWdodCk7Cj4gICAJCWhhbnRyb19yZWdf
d3JpdGUodnB1LCAmYXYxX3JlZjJfd2lkdGgsIHdpZHRoKTsKPiAtCQloYW50cm9fcmVnX3dyaXRl
KHZwdSwgJmF2MV9yZWYyX3Zlcl9zY2FsZSwgc2NhbGVfd2lkdGgpOwo+IC0JCWhhbnRyb19yZWdf
d3JpdGUodnB1LCAmYXYxX3JlZjJfaG9yX3NjYWxlLCBzY2FsZV9oZWlnaHQpOwo+ICsJCWhhbnRy
b19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjJfaG9yX3NjYWxlLCBzY2FsZV93aWR0aCk7Cj4gKwkJ
aGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmMl92ZXJfc2NhbGUsIHNjYWxlX2hlaWdodCk7
Cj4gICAJCWJyZWFrOwo+ICAgCWNhc2UgMzoKPiAgIAkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZh
djFfcmVmM19oZWlnaHQsIGhlaWdodCk7Cj4gICAJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYx
X3JlZjNfd2lkdGgsIHdpZHRoKTsKPiAtCQloYW50cm9fcmVnX3dyaXRlKHZwdSwgJmF2MV9yZWYz
X3Zlcl9zY2FsZSwgc2NhbGVfd2lkdGgpOwo+IC0JCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYx
X3JlZjNfaG9yX3NjYWxlLCBzY2FsZV9oZWlnaHQpOwo+ICsJCWhhbnRyb19yZWdfd3JpdGUodnB1
LCAmYXYxX3JlZjNfaG9yX3NjYWxlLCBzY2FsZV93aWR0aCk7Cj4gKwkJaGFudHJvX3JlZ193cml0
ZSh2cHUsICZhdjFfcmVmM192ZXJfc2NhbGUsIHNjYWxlX2hlaWdodCk7Cj4gICAJCWJyZWFrOwo+
ICAgCWNhc2UgNDoKPiAgIAkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmNF9oZWlnaHQs
IGhlaWdodCk7Cj4gICAJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjRfd2lkdGgsIHdp
ZHRoKTsKPiAtCQloYW50cm9fcmVnX3dyaXRlKHZwdSwgJmF2MV9yZWY0X3Zlcl9zY2FsZSwgc2Nh
bGVfd2lkdGgpOwo+IC0JCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjRfaG9yX3NjYWxl
LCBzY2FsZV9oZWlnaHQpOwo+ICsJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjRfaG9y
X3NjYWxlLCBzY2FsZV93aWR0aCk7Cj4gKwkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVm
NF92ZXJfc2NhbGUsIHNjYWxlX2hlaWdodCk7Cj4gICAJCWJyZWFrOwo+ICAgCWNhc2UgNToKPiAg
IAkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmNV9oZWlnaHQsIGhlaWdodCk7Cj4gICAJ
CWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjVfd2lkdGgsIHdpZHRoKTsKPiAtCQloYW50
cm9fcmVnX3dyaXRlKHZwdSwgJmF2MV9yZWY1X3Zlcl9zY2FsZSwgc2NhbGVfd2lkdGgpOwo+IC0J
CWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjVfaG9yX3NjYWxlLCBzY2FsZV9oZWlnaHQp
Owo+ICsJCWhhbnRyb19yZWdfd3JpdGUodnB1LCAmYXYxX3JlZjVfaG9yX3NjYWxlLCBzY2FsZV93
aWR0aCk7Cj4gKwkJaGFudHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmNV92ZXJfc2NhbGUsIHNj
YWxlX2hlaWdodCk7Cj4gICAJCWJyZWFrOwo+ICAgCWNhc2UgNjoKPiAgIAkJaGFudHJvX3JlZ193
cml0ZSh2cHUsICZhdjFfcmVmNl9oZWlnaHQsIGhlaWdodCk7Cj4gICAJCWhhbnRyb19yZWdfd3Jp
dGUodnB1LCAmYXYxX3JlZjZfd2lkdGgsIHdpZHRoKTsKPiAtCQloYW50cm9fcmVnX3dyaXRlKHZw
dSwgJmF2MV9yZWY2X3Zlcl9zY2FsZSwgc2NhbGVfd2lkdGgpOwo+IC0JCWhhbnRyb19yZWdfd3Jp
dGUodnB1LCAmYXYxX3JlZjZfaG9yX3NjYWxlLCBzY2FsZV9oZWlnaHQpOwo+ICsJCWhhbnRyb19y
ZWdfd3JpdGUodnB1LCAmYXYxX3JlZjZfaG9yX3NjYWxlLCBzY2FsZV93aWR0aCk7Cj4gKwkJaGFu
dHJvX3JlZ193cml0ZSh2cHUsICZhdjFfcmVmNl92ZXJfc2NhbGUsIHNjYWxlX2hlaWdodCk7Cj4g
ICAJCWJyZWFrOwo+ICAgCWRlZmF1bHQ6Cj4gICAJCXByX3dhcm4oIkFWMSBpbnZhbGlkIHJlZmVy
ZW5jZSBmcmFtZSBpbmRleFxuIik7Cj4KPiAtLS0KPiBiYXNlLWNvbW1pdDogOTVjMTg5YjI2ZWZi
MDcyNTc4ODhjY2Y5ZDg3M2E1YzM2NmFhZmJjNgo+IGNoYW5nZS1pZDogMjAyNjEyMDEtYXYxLXJl
Zi1zY2FsZS0zZDI0MGYwMWI2ZGIKPgo+IEJlc3QgcmVnYXJkcywKPiAtLQo+IEFydW4gSXllbmdh
ciA8YWl5ZW5nYXIxOTkwQGdtYWlsLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2Nr
Y2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
