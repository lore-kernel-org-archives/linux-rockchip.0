Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783D9606A32E
	for <linux-rockchip@archiver.kernel.org>; Sun, 29 Nov 2026 16:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OKMnwAXf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=IDjUkv8t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b2JeclxjzISPgeRsDoz4GclDX3R8eNkbxCtCNsNX1Q0=; b=OKMnwAXfycBsTYuglxeNDKM4ko
	Ns60cJtMvycPf/8XU/zC9glBoE23AnncLYoR4eiyiR5tbgb+x4mX14Xq2EnQsOwp8cf805azTbid9
	lDViOf9Jjq/y6sEoLK3+QuOdxj94hY68R2uYEBonZrSg+v4EuHzSCapVC57xjiJeBpqwtOXakAvac
	fGVHxoE3rMI7yU06MSGezNCWG4sV9MXgCm9CtC4HPUbf/qUhjwB/bh1JKIdS69DS+RfGpi32pYeHC
	nyb6GkFUNxCkCwseLUvMQC8+FuTfLrg5XU5mAFTrOFC+O4ndcL2XsI/RErMkAeZS/R4dbi1hwtFXd
	dSxRmNvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiAv-00000002Gt3-0ZPa;
	Sun, 29 Nov 2026 16:54:53 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiAt-00000002GsC-0UWB;
	Sun, 29 Nov 2026 16:54:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=zV16NxxNtVOwmiqfXutQLchwAEIXfi/lWXDeZxU4bmg=; b=IDjUkv8tL4iXd823rkkgbWsrYH
	r3Y5LRHH4yHrVsb5tmaHLwKu2YgGtdrAPfeME3l/0FEc9t6BDxYYuLr6zGC2t6mVHt30b8ey56NgU
	OWZJfF5jZzRTdeZGjzv6aKCWW9ZbipF6EqI85Y2l6wFLITZXu3IwxTGDjk9p2dTMo6R26iSwqXfWd
	BSN9SRVviYfAbeBejmkdW0NEXqXJvnDPczxJka4cDNdRL0plQJpRvpZXX3zBUlgmAGj1RqUUNWV0A
	xXH019c2qOp81ZOCyApXlcWVN27I2Sl9K+G9l3q3mcgX+wOJJ7PyuU9VD0kTkEWrtdpOxKzXc7LLG
	ADhhOvPA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, ricardo@pardini.net
Cc: Lucas Tanure <tanure@linux.com>, linux-phy@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>,
 stable@vger.kernel.org, Sebastian Reichel <sebastian.reichel@collabora.com>,
 Ricardo Pardini <ricardo@pardini.net>
Subject: Re: [PATCH v2] phy: rockchip: naneng-combphy: fix RK3588 SATA pipe_con1
 register offset
Date: Sun, 29 Nov 2026 17:54:45 +0100
Message-ID: <i-wwXwYMQ-qNwLCAxm5RIw@sntech.de>
In-Reply-To: <20261115-rk3588-combphy-sata2-6g-v2-1-778e0e8011fe@pardini.net>
References: <20261115-rk3588-combphy-sata2-6g-v2-1-778e0e8011fe@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_085451_159072_E83EFE83 
X-CRM114-Status: GOOD (  13.18  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gU29ubnRhZywgMTUuIE5vdmVtYmVyIDIwMjYsIDE2OjQ4OjExIE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgUmljYXJkbyBQYXJkaW5pIHZpYSBCNCBSZWxheToKPiBGcm9t
OiBZaWZlbmcgWmhhbyA8eWlmZW5nLnpoYW9Acm9jay1jaGlwcy5jb20+Cj4gCj4gT24gUkszNTg4
LCB0aGUgc2F0YTIgUEhZIHNwZWVkIGlzIHNlbGVjdGVkIGJ5IHNhdGEyX3BoeV9zcGRtb2RlIGlu
Cj4gUEhQX0dSRl9QSFBfQ09OMVsxOjBdIChvZmZzZXQgMHgwMDA0KSwgd2l0aCBzYXRhMl9waHlf
cnhfZXJyIGluIGJpdCAyLgo+IHJrMzU4OF9jb21icGh5X2dyZmNmZ3MgaGFzIHBpcGVfY29uMV9m
b3Jfc2F0YSBhdCBvZmZzZXQgMHgwMDAwIHRob3VnaCwKPiBzbyB0aGUgdmFsdWUgMHgyICg2LjAg
R2IvcywgcnhfZXJyIGNsZWFyZWQpIGVuZHMgdXAgaW4gUEhQX0dSRl9QSFBfQ09OMAo+IGFuZCBD
T04xIGlzIG5ldmVyIHdyaXR0ZW4uCj4gCj4gVGhpcyBsZWF2ZXMgc2F0YTIgYXQgaXRzIDEuNSBH
Yi9zIHJlc2V0IHZhbHVlLCBzbyB0aGUgbGluayBvbmx5IHRyYWlucwo+IGF0IDEuNSBHYi9zLCBl
dmVuIHdpdGggYSA2IEdiL3MgY2FwYWJsZSBkaXNrIGFuZCBubyBTQ29udHJvbCBzcGVlZAo+IGxp
bWl0LiBzYXRhMCBhbmQgc2F0YTEgYXJlIG5vdCBhZmZlY3RlZDogdGhlaXIgc3BlZWQgZmllbGRz
IGFyZSBpbgo+IFBIUF9HUkZfUEhQX0NPTjAgYW5kIGFyZSBzZXQgYnkgcGlwZV9jb24wX2Zvcl9z
YXRhLgo+IAo+IFRoZSBtaXNwbGFjZWQgd3JpdGUgYWxzbyBsYW5kcyBpbiBQSFBfR1JGX1BIUF9D
T04wWzI6MF0sIHdoaWNoIGFyZSB0aGUKPiBQQ0llIGxpbmsgcmVzZXQgZ3JhbnQgYml0cywgYW5k
IHR1cm5zIG9uIHRoZSBvbmUgZm9yIHBjaWUzeDIgd2hlbmV2ZXIgYQo+IGNvbWJwaHkgaXMgcHV0
IGluIFNBVEEgbW9kZS4gTm8gZWZmZWN0IGZyb20gdGhhdCBpcyBrbm93biwgYnV0IHRoaXMKPiBz
dG9wcyBpdCB0b28uCj4gCj4gVGhlIHJlZ2lzdGVyIGxheW91dCBpcyBkZXNjcmliZWQgaW4gdGhl
IFJLMzU4OCBUUk0gVjEuMCBQYXJ0MSwgc2VjdGlvbgo+IDYuMTcgIlBIUF9HUkYgUmVnaXN0ZXIg
RGVzY3JpcHRpb24iLgo+IAo+IFRlc3RlZCB3aXRoIGFuIG1TQVRBIFNTRCBvbiBzYXRhMiAoY29t
YnBoeTJfcHN1KS4gQmVmb3JlOgo+IAo+ICAgYXRhMjogU0FUQSBsaW5rIHVwIDEuNSBHYnBzIChT
U3RhdHVzIDExMyBTQ29udHJvbCAzMDApCj4gICBUaW1pbmcgT19ESVJFQ1QgZGlzayByZWFkczog
Mzc0IE1CIGluIDMuMDEgc2Vjb25kcyA9IDEyNC40NSBNQi9zZWMKPiAKPiBBZnRlcjoKPiAKPiAg
IGF0YTI6IFNBVEEgbGluayB1cCA2LjAgR2JwcyAoU1N0YXR1cyAxMzMgU0NvbnRyb2wgMzAwKQo+
ICAgVGltaW5nIE9fRElSRUNUIGRpc2sgcmVhZHM6IDEyNjYgTUIgaW4gMy4wMCBzZWNvbmRzID0g
NDIxLjc4IE1CL3NlYwo+IAo+IEZpeGVzOiBhMDNjNDQyNzcyNTMgKCJwaHk6IHJvY2tjaGlwOiBB
ZGQgbmFuZW5nIGNvbWJvIHBoeSBzdXBwb3J0IGZvciBSSzM1ODgiKQo+IENjOiBzdGFibGVAdmdl
ci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogWWlmZW5nIFpoYW8gPHlpZmVuZy56aGFvQHJv
Y2stY2hpcHMuY29tPgo+IFtyZXdyaXRlIGNvbW1pdCBtZXNzYWdlXQo+IFJldmlld2VkLWJ5OiBT
ZWJhc3RpYW4gUmVpY2hlbCA8c2ViYXN0aWFuLnJlaWNoZWxAY29sbGFib3JhLmNvbT4KPiBTaWdu
ZWQtb2ZmLWJ5OiBSaWNhcmRvIFBhcmRpbmkgPHJpY2FyZG9AcGFyZGluaS5uZXQ+CgpSZXZpZXdl
ZC1ieTogSGVpa28gU3R1ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
