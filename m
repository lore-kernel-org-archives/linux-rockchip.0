Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7304460A2603
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 10:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f0XW9R7K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=AOZea/jz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LKR9q00l1BZsWsygPvwqfZ61Wk4cV3KxuG0GlBnzHzY=; b=f0XW9R7K0SXTP+/MSPSUWp+FGl
	1JK/5pw8eEBp4ZHPk0euZqTXfXe6yV8+xYhvODLf6IbPdep891XVbI5HodzHDCgaO7CdvshqZP6Uf
	426YjyXgVX/z9sHGM5zmD6emrnvE61T6BMgShu4+n8lKvxvIhTbLWQ8+IoWUA0PGxCYe+eSP0v+24
	9wgHOjfbWeoJmpKdjVULIOfAUa92uBnHpZKPk7ju7opSHgenYgCsOTybpug3E3md8ZFyu5Elp10El
	GoMyVd8n/OiYrW7NlDb7jJtP7E6/MpU4pMohybeJfWGbCjKMawFQKZHbeoZpcPsYxRHXg+i/9qY0l
	ppTI7p3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm2U-0000000DLPz-0ZWi;
	Wed, 16 Dec 2026 10:15:14 +0000
Received: from carlos102.mail.rambler.ru ([81.19.78.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm2R-0000000DLOC-0V32;
	Wed, 16 Dec 2026 10:15:13 +0000
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos102.mail.rambler.ru (Postfix) with ESMTPA id D05A633059A0;
	Wed, 16 Dec 2026 13:15:03 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1797416104; bh=lMyaBeJmB6mxBs5Cp0LrRp6WC1CeDqXqt1Dhe9jgKXo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AOZea/jzC0ceOijiHvaXfplnSWEBckDWQiPXfU5Sk9HXwugRNU5G/otTpQY/pQh5c
	 DV7lkj5kJCX4e4Gu9YXcpSTyZVbHdZE3nO+BA3qaD8c965xBxMPpvZ9/pSxdRErbOO
	 iV+z0NYxL91ScYy1U2H/Urf4+amwisX77mr8Z7Ds=
Message-ID: <26f99fad-d71c-4389-bb1d-a46a860d8072@rambler.ru>
Date: Wed, 16 Dec 2026 13:15:02 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: rockchip: rkcif: fix yuv422 packed capture support
 for rk3588
To: Michael Riesch <michael.riesch@collabora.com>,
 Gerald Loacker <gerald.loacker@wolfvision.net>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Collabora Kernel Team <kernel@collabora.com>,
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@kernel.org
References: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
Content-Language: en-US
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
In-Reply-To: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021511_890853_CBD2A425 
X-CRM114-Status: GOOD (  18.34  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFlbCwgR2VyYWxkLAoKVGhhbmsgeW91IGZvciB0aGUgcGF0Y2ghIEkgdGVzdGVkIGl0
IG9uIGFuIFJLMzU2OC1iYXNlZCBib2FyZCB3aXRoIGFuCkFEVjcyODAtTSAoTUlQSSBDU0ktMiBZ
VVY0MjIgOC1iaXQpIHNvdXJjZS4KClVuZm9ydHVuYXRlbHksIHRoaXMgcGF0Y2ggaW50cm9kdWNl
cyBhIHJlZ3Jlc3Npb24gb24gUkszNTY4OiB3aGlsZSBmcmFtZXMKYXJlIHN0aWxsIGJlaW5nIGNh
cHR1cmVkLCBvbmx5IHRoZSBsZWZ0IGhhbGYgb2YgZWFjaCBmcmFtZSBpcyBmaWxsZWQgYnkgRE1B
CmFuZCB0aGUgcmlnaHQgaGFsZiByZW1haW5zIGVtcHR5IChncmVlbiBpbiBZVVYpLgoKVGhlIHJl
YXNvbiBpcyBpbiBya2NpZl9taXBpX3N0YXJ0X3N0cmVhbWluZygpOgoKIMKgIMKgIGlmIChhY3Rp
dmVfb3V0X2ZtdC0+bWlwaS50eXBlID09IFJLQ0lGX01JUElfVFlQRV9SQVc4KQogwqAgwqAgwqAg
wqAgY3RybDEgPSBSS0NJRl9YWV9DT09SRCh3aWR0aCAqIChhY3RpdmVfb3V0X2ZtdC0+ZGVwdGgg
LyA4KSwgCmhlaWdodCk7CiDCoCDCoCBlbHNlCiDCoCDCoCDCoCDCoCBjdHJsMSA9IFJLQ0lGX1hZ
X0NPT1JEKHdpZHRoLCBoZWlnaHQpOwoKT24gUkszNTg4LCBzZXR0aW5nIFBBUlNFKDB4NCkgYW5k
IFdSRERSKDB4MikgaW4gTUlQSV9DVFJMMCBtYWtlcyBoYXJkd2FyZQp0cmVhdCBDVFJMMSB3aWR0
aCBpbiBwaXhlbHMuIEhvd2V2ZXIsIG9uIFJLMzU2OCwgcmtjaWZfcmszNTY4X21pcGlfY3RybDAo
KQpoYXMgbm8gc3BlY2lhbCBoYW5kbGluZyBmb3IgUktDSUZfTUlQSV9UWVBFX1lVVjQyMl9QQUNL
RVQgKGl0IGZhbGxzIGJhY2sKdG8gV1JERFIoMHgwKSwgaS5lLiByYXcgYnl0ZSBtb2RlKSwgc28g
UkszNTY4IE1JUElfQ1RSTDEgc3RpbGwgZXhwZWN0cyB0aGUKbGluZSB3aWR0aCBpbiBieXRlcyAo
d2lkdGggKiAyIGZvciBZVVY0MjIgOC1iaXQpLiBXaXRoIC50eXBlIGNoYW5nZWQgZnJvbQpSS0NJ
Rl9NSVBJX1RZUEVfUkFXOCB0byBSS0NJRl9NSVBJX1RZUEVfWVVWNDIyX1BBQ0tFVCwgQ1RSTDEg
Z2V0cyBwcm9ncmFtbWVkCndpdGggYHdpZHRoYCBpbnN0ZWFkIG9mIGB3aWR0aCAqIDJgLCB0cnVu
Y2F0aW5nIGV2ZXJ5IGxpbmUgaW4gaGFsZi4KCkFsc28sIG9uIFJLMzU2OCwgTUlQSV9DVFJMMCBo
YXMgUkszNTY4X01JUElfQ1RSTDBfVVZfU1dBUF9FTiAoQklUKDcpKSB3aGljaApjYW4gc3dhcCBV
L1YgYnl0ZXMgKGUuZy4gVVlWWSA8LT4gVllVWSBvciBZVVlWIDwtPiBZVllVKSwgdGhvdWdoIGl0
IGNhbm5vdApkbyBmdWxsIFkvQyBieXRlLXN3YXBwaW5nIGxpa2UgUkszNTg4LgoKQ291bGQgeW91
IHBsZWFzZSBrZWVwIHRoZSBieXRlLXdpZHRoIGNhbGN1bGF0aW9uIGluIENUUkwxIGZvciBSSzM1
NjggKG9yCmhhbmRsZSBSS0NJRl9NSVBJX1RZUEVfWVVWNDIyX1BBQ0tFVCBhcHByb3ByaWF0ZWx5
IGZvciBSSzM1NjgpPyBJIHdpbGwgYmUKaGFwcHkgdG8gdGVzdCB2MiBvbiBSSzM1NjguCgpCZXN0
IHJlZ2FyZHMsCkFsZXggQS4gTWloYXlsb3YKCjE1LjEyLjIwMjYgMTc6MzYsIE1pY2hhZWwgUmll
c2NoINC/0LjRiNC10YI6Cj4gRnJvbTogR2VyYWxkIExvYWNrZXIgPGdlcmFsZC5sb2Fja2VyQHdv
bGZ2aXNpb24ubmV0Pgo+Cj4gQWxsIHRoZSBZVVY0MjIgcGFja2VkIGZvcm1hdHMgKFlVWVYvVVlW
WS9ZVllVL1ZZVVkpIGFyZSBpbmNvcnJlY3RseSBtYXBwZWQKPiB0byBSS0NJRl9NSVBJX1RZUEVf
UkFXOCwgcmVzdWx0aW5nIGluIGNvcnJ1cHRlZCBkYXRhLgo+Cj4gSW50cm9kdWNlIGEgWVVWNDIy
IHBhY2tldCB0eXBlIGFuZCBhbiBlbnVtIHRoYXQgcmVwcmVzZW50cyB0aGUgb3JkZXIgb2YgdGhl
Cj4gY29tcG9uZW50cywgYW5kIGZpeCB0aGUgZGVmaW5pdGlvbiBvZiB0aGUgTUlQSSBjYXB0dXJl
IGZvcm1hdHMuIFRoZSBZVVYKPiBpbnB1dCBvcmRlciBpcyBrbm93biB0byBiZSBVWVZZIGFzIHBl
ciBNSVBJIENTSS0yIHN0YW5kYXJkIChkYXRhIHR5cGUKPiAweDFFKS4gVGhlbiwgaW1wbGVtZW50
IHRoZSBjb3JyZWN0IENUUkwwIHJlZ2lzdGVyIGNvbnRlbnQgZ2VuZXJhdGlvbiBmb3IKPiB0aGUg
UkszNTg4Lgo+Cj4gRml4ZXM6IDIxNzUzMjNmZGY4MiAoIm1lZGlhOiByb2NrY2hpcDogcmtjaWY6
IGFkZCBzdXBwb3J0IGZvciByazM1ODggdmljYXAgbWlwaSBjYXB0dXJlIikKPiBDYzogc3RhYmxl
QGtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBHZXJhbGQgTG9hY2tlciA8Z2VyYWxkLmxvYWNr
ZXJAd29sZnZpc2lvbi5uZXQ+Cj4gW2NsZWFuZWQgdXAgZm9yIHN1Ym1pc3Npb25dCj4gU2lnbmVk
LW9mZi1ieTogTWljaGFlbCBSaWVzY2ggPG1pY2hhZWwucmllc2NoQGNvbGxhYm9yYS5jb20+Cj4g
LS0tCj4gVGVzdGVkIG9uIGEgY3VzdG9tIFJLMzU4OCBib2FyZCB3aXRoIGEgTG9udGl1bSBMVDY5
MTFHWEQgRFAtdG8tQ1NJMiBicmlkZ2UKPiBhcyBjb21wYW5pb24gY2hpcC4KPiAtLS0KPiAgIC4u
Li9wbGF0Zm9ybS9yb2NrY2hpcC9ya2NpZi9ya2NpZi1jYXB0dXJlLW1pcGkuYyAgICAgfCAyMCAr
KysrKysrKysrKysrKysrLS0tLQo+ICAgZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9yb2NrY2hpcC9y
a2NpZi9ya2NpZi1jb21tb24uaCB8ICA5ICsrKysrKysrKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCAy
NSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+Cj4gLi4uCj4KPiAtLS0KPiBiYXNlLWNv
bW1pdDogZmUzOWI1ZjA1MDA0ODlkZDhlZTM4YmE0YWQxNDljZTNkMDgxZjRmYQo+IGJhc2UtdHJl
ZTogaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2xpbnV4LW1lZGlhL21lZGlhLWNvbW1p
dHRlcnMuZ2l0IG5leHQKPiBjaGFuZ2UtaWQ6IDIwMjYxMjE1LXJrY2lmLXl1djQyMi1mYzBmZjRm
ZDRiNWEKPgo+IEJlc3QgcmVnYXJkcywKPiAtLQo+IE1pY2hhZWwgUmllc2NoIDxtaWNoYWVsLnJp
ZXNjaEBjb2xsYWJvcmEuY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1yb2NrY2hpcAo=
