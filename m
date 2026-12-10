Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3C5606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 06:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CQOtg2ss;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RPGPQCyG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8R4DLddwSzEpp1dQV/sCVqGK6TvChM4PFMAEa+ycVl8=; b=CQOtg2ssbUABkU4ZZ/1nQkkKzd
	WlFg9nmlDxmHgGT8YuEgh1lV/Cdre7T+e21/Rs9ZSIq58ToXbyQM/J97gurF6Y4R5rAP+1AJM6n7R
	1nCIT3jiCiNaELAkQ3rpZbKuLp5yQ5/tagQ6sUvmzI5Q12sn06EpG2+QeteudUVU5UW3OFNQQwRJg
	h65DbibWS+034LJ7LWJzC73IESZ2tBJ5EcDrYJGPWp3HDDl0W2Xw+lBiffB7E4z2WP23oeG2FVz8I
	R6wpgbK6l0kyWCWyGAby+/Zb3HmA0SmfyBLkrRTcnOWCJDF1SAU3M+c9slJh/FCZlvoe8y4mNGyDX
	IUWrtnrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXeB-0000000DxxT-48mF;
	Thu, 10 Dec 2026 06:28:55 +0000
Received: from mail-m49248.qiye.163.com ([45.254.49.248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXe7-0000000Dxx6-2pkq
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 06:28:54 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7069375ba;
	Thu, 10 Dec 2026 14:28:47 +0800 (GMT+08:00)
Message-ID: <412547ed-2ac6-4aa9-937c-ff2a27c7d654@rock-chips.com>
Date: Thu, 10 Dec 2026 14:28:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 0/2] Manage the PCIe supplies with pwrctrl
To: Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261029024006.3483210-1-shawn.lin@rock-chips.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261029024006.3483210-1-shawn.lin@rock-chips.com>
X-HM-Tid: 0aa25ea3de6d03a4kunme000263f141e20
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGE4eVkJCT0pOGE8eQkIYHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=RPGPQCyGskwBEH6IESiNOOPic66wE1LF6P6VRc4zFYsGk+MgQEfYDElTHY3d+/JLjr7mcurTMM8fi/2ujIp6KH3R3ySeClnDW6CuYggYqYjGBR+ZeqHXpeOiPquBw5VWSR66W2FBcIY6S7n6vZvzPHVCZHjkh/UcRuLu1fpsfnA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=TxzQNZz1bXbi5kkkDmuTTuw8upe3AWbHs46SN4bD17M=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_222852_289793_F15978B2 
X-CRM114-Status: GOOD (  17.35  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTAvMjkg5pif5pyf5ZubIDEwOjQwLCBTaGF3biBMaW4g5YaZ6YGTOgo+IAo+IFRo
ZSBSb2NrY2hpcCBQQ0llIGhvc3QgY29udHJvbGxlciBkZXNjcmliZXMgYSBzaW5nbGUgdnBjaWUz
djMgc3VwcGx5IG9uCj4gdGhlIGNvbnRyb2xsZXIgbm9kZSB0byBwb3dlciB3aGF0ZXZlciBpcyBw
bHVnZ2VkIGludG8gdGhlIHNsb3QuIFRoYXQgaXMKPiBlbm91Z2ggZm9yIGEgYm9hcmQgdGhhdCBv
bmx5IGV2ZXIgaGFzIG9uZSBkZXZpY2UgdGhlcmUsIGJ1dCBpdCBjYW5ub3QKPiBleHByZXNzIHBl
ci1kZXZpY2Ugc3VwcGxpZXMsIGFuZCBpdCBkb2VzIG5vdCBmaXQgYm9hcmRzIHdoZXJlIHRoZSBz
bG90Cj4gcG93ZXIgaXMgb3duZWQgYnkgYSBzZXBhcmF0ZSBwb3dlciBzZXF1ZW5jaW5nIG9yIHN3
aXRjaCBkZXZpY2UuCj4gCj4gVGhpcyBzZXJpZXMgc3dpdGNoZXMgdGhlIHBjaWUtZHctcm9ja2No
aXAgZHJpdmVyIHRvIHRoZSBnZW5lcmljIFBDSQo+IHB3cmN0cmwgZnJhbWV3b3JrLCB3aGljaCBs
ZXRzIHRoZSBzdXBwbGllcyBvZiB0aGUgZGV2aWNlcyBiZWxvdyBhIGhvc3QKPiBjb250cm9sbGVy
IGJlIGRlc2NyaWJlZCBpbiB0aGVpciBvd24gRFQgbm9kZXMgYW5kIGJlIGVuYWJsZWQgYmVmb3Jl
IHRoZQo+IFBIWSBpcyBpbml0aWFsaXplZC4KPiAKPiBQYXRjaCAxIG1ha2VzIHRoZSBkcml2ZXIg
Y3JlYXRlIGFuZCBwb3dlciBvbiB0aGUgcHdyY3RybCBkZXZpY2VzIGJlbG93Cj4gdGhlIGNvbnRy
b2xsZXIgYWhlYWQgb2YgdGhlIFBIWSBpbml0LiBUaGUgY29udHJvbGxlciBsZXZlbCB2cGNpZTN2
MyBzdXBwbHkKPiBpcyBrZXB0IGZvciBiYWNrd2FyZCBjb21wYXRpYmlsaXR5LCBzbyBleGlzdGlu
ZyBib2FyZHMga2VlcCB3b3JraW5nIHVuY2hhbmdlZC4KPiAKPiBQYXRjaCAyIG1vdmVzIHRoZSBz
dXBwbHkgb2YgdGhlIFJLMzU4OCBFVkIxIHNsb3QgaW50byBhIGNoaWxkIG5vZGUgdGhhdAo+IGRl
c2NyaWJlcyB0aGUgc2xvdCBhcyBhIFBDSSBicmlkZ2UuCj4gCgpQaW5nLi4uIDopCgo+IAo+IENo
YW5nZXMgaW4gdjI6Cj4gLSBTZWxlY3QgUENJX1BXUkNUUkxfR0VORVJJQyBmcm9tIFBDSUVfUk9D
S0NISVBfRFcsIHNvIHRoYXQgdGhlCj4gICAgYnVpbHQtaW4gY29udHJvbGxlciBkcml2ZXIgY2Fu
bm90IGVuZCB1cCB3aXRoIHVuZGVmaW5lZAo+ICAgIHBjaV9wd3JjdHJsXyogcmVmZXJlbmNlcyB3
aGVuIHRoZSBwd3JjdHJsIGNvcmUgaXMgYSBtb2R1bGUoc2FzaGlrbykKPiAtIERvIG5vdCBkZXN0
cm95IHRoZSBwd3JjdHJsIGRldmljZXMgb24gLUVQUk9CRV9ERUZFUiwgc28gdGhhdCB0aGUKPiAg
ICBkZWZlcnJlZCBjaGlsZCBkZXZpY2VzIGNhbiBzdGlsbCBiaW5kIGFuZCByZXRyaWdnZXIgdGhl
Cj4gICAgcHJvYmUoc2FzaGlrbykKPiAKPiBTaGF3biBMaW4gKDIpOgo+ICAgIFBDSTogZHctcm9j
a2NoaXA6IFBvd2VyIG9uIGRldmljZXMgYmVsb3cgdGhlIFJDIHVzaW5nIHB3cmN0cmwKPiAgICBh
cm02NDogZHRzOiByb2NrY2hpcDogcmszNTg4LWV2YjE6IGRlc2NyaWJlIHRoZSBQQ0llM3g0IHNs
b3Qgc3VwcGx5Cj4gCj4gICAuLi4vYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWV2YjEtdjEwLmR0
cyAgICAgfCAxNCArKysrKysrLQo+ICAgZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvS2NvbmZp
ZyAgICAgICAgICAgIHwgIDEgKwo+ICAgZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1k
dy1yb2NrY2hpcC5jIHwgMzIgKysrKysrKysrKysrKysrKy0tLQo+ICAgMyBmaWxlcyBjaGFuZ2Vk
LCA0MiBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQo+IAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlz
dApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
