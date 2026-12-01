Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4034B606A334
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 09:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eoWOGTpN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ReWLpxoM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zJnzbsMAl7I0WtdHNql258ZzbX2VZyirOSJQr8IKdcQ=; b=eoWOGTpNjQt9t36PEa/qs5HPeZ
	E7lS/zqWPG1vYfdZl7JIEVekp7dE8ithN6aLSy6xRoABS3h+TRPJ5rEEM2gX4XKA9po4FK3b6YK7D
	zskwUtusWQSYZIkzPPyrhQ5/KaPza7g8uZaGmVuL92u/m9Trpaj8Ap40ferDvkZptjG+9VpirOQLR
	frQKFcO0EALzO6HHJCfa4RBTHQcoyC7jIrVHcebnMweGrtCiIRgh84Xf1IuZrpnYiDamFTiolBB2s
	/8GOXCWrFMJhMZioB2byO1AjWMlQKz6fMjUGkP2foHoNfiZM1mQjPy1UhMsI5muWDVrPbunen6Xtb
	3KjFmutA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKVw-00000007GUe-37IG;
	Tue, 01 Dec 2026 09:51:08 +0000
Received: from mail-m83235.xmail.ntesmail.com ([156.224.83.235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKVs-00000007GQU-2lue;
	Tue, 01 Dec 2026 09:51:07 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56aab6f55;
	Tue, 1 Dec 2026 17:50:55 +0800 (GMT+08:00)
Message-ID: <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
Date: Tue, 1 Dec 2026 17:50:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Alexey Charkov <alchark@flipper.net>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com>
X-HM-Tid: 0aa23103b23203a4kunmee5e4233102361a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGk4dHlZJQhpLSk0dGk
	pISk1WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ReWLpxoMduJHXkfAa5SeDRMX8ooJHR65kTwBI2en359fzJ8mQw3MCicUBd5KN7XkW5Nqj30wV4/qp4EFZY6eQYibvOAcf+AFao4dD9jQEoJzmkaKw25cdRHKQRejb00aZusBC2sQOOBMTeHY/BldoCWcJxJRUHTqojiF4LnDZOU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=oX8SU9UvL166qdm03/iekn+xRbQpcXOzvyDl8oCgEvM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015105_384175_944CA8F3 
X-CRM114-Status: GOOD (  24.41  )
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

5ZyoIDIwMjYvMTEvMTMg5pif5pyf5LqUIDE2OjQ2LCBBbGV4ZXkgQ2hhcmtvdiDlhpnpgZM6Cj4g
SGkgU2hhd24sCj4gCj4gT24gV2VkLCBEZWMgMjQsIDIwMjUgYXQgMTE6MTDigK9BTSBTaGF3biBM
aW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4+Cj4+IEFsbCB0aGUgbG93ZXIg
NCBiaXRzIHNob3VsZCBiZSBjaGVja2VkIHdoaWNoIHNob3dzIHRoZSBtcGxseF9zdGF0ZS4KPj4K
Pj4gU2lnbmVkLW9mZi1ieTogU2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+Cj4+
IC0tLQo+Pgo+PiAgIGRyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zbnBzLXBjaWUz
LmMgfCAyICstCj4+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9u
KC0pCj4+Cj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAt
c25wcy1wY2llMy5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNucHMtcGNp
ZTMuYwo+PiBpbmRleCBmNWE1ZDBhZi4uNmNjMzhlMyAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9w
aHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNucHMtcGNpZTMuYwo+PiArKysgYi9kcml2ZXJzL3Bo
eS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc25wcy1wY2llMy5jCj4+IEBAIC00Myw3ICs0Myw3IEBA
Cj4+ICAgI2RlZmluZSBSSzM1ODhfUENJRTNQSFlfR1JGX1BIWTBfTE4xX0NPTjEgICAgICAweDEx
MDQKPj4gICAjZGVmaW5lIFJLMzU4OF9QQ0lFM1BIWV9HUkZfUEhZMV9MTjBfQ09OMSAgICAgIDB4
MjAwNAo+PiAgICNkZWZpbmUgUkszNTg4X1BDSUUzUEhZX0dSRl9QSFkxX0xOMV9DT04xICAgICAg
MHgyMTA0Cj4+IC0jZGVmaW5lIFJLMzU4OF9TUkFNX0lOSVRfRE9ORShyZWcpICAgICAgICAgICAg
IChyZWcgJiBCSVQoMCkpCj4+ICsjZGVmaW5lIFJLMzU4OF9TUkFNX0lOSVRfRE9ORShyZWcpICAg
ICAgICAgICAgICAoKHJlZyAmIDB4ZikgPT0gMHhmKQo+IAo+IFRoaXMgYnJlYWtzIFBDSWUzeDQg
b24gbXkgUmFkeGEgUk9DSyA1Qiwgd2hpY2ggdGhlbiBjYW5ub3QgZmluZCBpdHMKPiBOVk1lIHJv
b3QgZmlsZXN5c3RlbS4gU2ViYXN0aWFuJ3Mgcm9ja2NoaXAtZGV2ZWwgYnJhbmNoIGNhcnJpZXMg
dGhpcwo+IHNlcmllcywgYW5kIGtlcm5lbHMgYnVpbHQgZnJvbSBpdCBmYWlsIHdpdGg6Cj4gCj4g
ICAgcGh5IHBoeS1mZWU4MDAwMC5waHkuMTM6IGxvY2sgZmFpbGVkIDB4NywgY2hlY2sgaW5wdXQg
cmVmY2xrIGFuZCBwb3dlciBzdXBwbHkKPiAgICByb2NrY2hpcC1kdy1wY2llIGE0MDAwMDAwMC5w
Y2llOiBwaHkgbG9jayBmYWlsZWQKPiAgICByb2NrY2hpcC1kdy1wY2llIGE0MDAwMDAwMC5wY2ll
OiBwcm9iZSB3aXRoIGRyaXZlciByb2NrY2hpcC1kdy1wY2llCj4gZmFpbGVkIHdpdGggZXJyb3Ig
LTExMAo+IAo+IFRoZSBSSzM1ODggVFJNIChWMS4wLCBQYXJ0IDEpIGRlc2NyaWJlcyBQQ0llM1BI
WV9HUkZfUEhZezAsMX1fU1RBVFVTMQo+IGFzIGZvbGxvd3M6Cj4gCj4gICAgYml0IDAgICAgIHNy
YW1faW5pdF9kb25lCj4gICAgYml0IDEgICAgIHBjc19wd3JfZW4gICAgIChyZXNldCB2YWx1ZSAx
KQo+ICAgIGJpdCAyICAgICBwbWFfcHdyX2VuICAgICAocmVzZXQgdmFsdWUgMSkKPiAgICBiaXQg
MyAgICAgbXBsbGFfc3RhdGUKPiAgICBiaXRzIDU6NCAgcmVzZXJ2ZWQKPiAgICBiaXQgNiAgICAg
bXBsbGJfc3RhdGUKPiAKPiBTbyB0aGUgbG93ZXIgZm91ciBiaXRzIGFyZSBub3QgYWxsIFBMTCBz
dGF0ZXM6IGJpdHMgMSBhbmQgMiBhcmUgcG93ZXIKPiBzd2l0Y2ggZW5hYmxlcywgYW5kIHRoZSBv
bmx5IFBMTCBhbW9uZyB0aGVtIGlzIE1QTExBLCB3aGlsZSBNUExMQiBpcwo+IGJpdCA2Lgo+IAo+
IE9uIHRoaXMgYm9hcmQgTVBMTEEgaXMgb2ZmIGV2ZW4gb24gYSB3b3JraW5nIGxpbmsuIFdpdGgg
dGhpcyBwYXRjaAo+IHJldmVydGVkLCBQSFkwX1NUQVRVUzEgYW5kIFBIWTFfU1RBVFVTMSBib3Ro
IHJlYWQgMHg0NyBvbmNlIHRoZSBsaW5rCj4gaGFzIHRyYWluZWQgYXQgOCBHVC9zIHg0OiBTUkFN
IGluaXRpYWxpc2VkLCBNUExMQiBydW5uaW5nLCBNUExMQSBvZmYuCj4gV2hlbiB0aGUgY2hlY2sg
ZmFpbHMgdGhleSByZWFkIDB4Nywgc28gbmVpdGhlciBQTEwgaXMgcnVubmluZyB5ZXQgYXQKPiB0
aGF0IHBvaW50LCBhbmQgY2hlY2tpbmcgZm9yIE1QTExCIGluc3RlYWQgd291bGQgZmFpbCB0b28u
CgoKU29ycnkgZm9yIGxhdGUgcmVzcG9uc2UuIG1wbGxhIGlzIGZvciBHZW4xIGFuZCBHZW4yLCBh
bmQgbXBsbGIgaXMgZm9yCkdlbjMuIFNvIHlvdSBvYnNlcnZlZCBtcGxsYSBvZmYgb24gYSB3b3Jr
aW5nIGxpbmsgYmVjYXVzZSB0aGUgbGluawppcyBpbiBHZW4zLiBPdGhlcndpc2UsIGluIEdlbjEg
b3IgR2VuMiBsaW5rLCBtcGxsYSBzaG91bGQgd29yayBpbnN0ZWFkCm9mIG1wbGxiLiBTbyBiZWZv
cmUgaW5pdGlhbGl6aW5nIGxpbmssIG1wbGxhIHNob3VsZCBiZSBjaGVja2VkIGluIApnZW5lcmFs
LiBDb3VsZCBtcGxsYV9zdGF0ZSA9IDEgaWYgd2UgYWxsb3cgbW9yZSB0aW1lb3V0IGhlcmUsIG9y
IGl0Cm5ldmVyIGhhcHBlbmVkPwoKCgo+IFJldmVydGluZyBvbmx5IHRoaXMgcGF0Y2gsIHdpdGgg
dGhlIHJlc3Qgb2YgdGhlIHNlcmllcyBhcHBsaWVkCj4gKHJvY2tjaGlwLWRldmVsIGF0IGQ3NDM2
MzQ2ZmMzMSwgdjcuNC1yYzIpLCBicmluZ3MgUENJZTN4NCBhbmQgdGhlCj4gTlZNZSBiYWNrLgo+
IAo+IFdoYXQgaXMgdGhlIGNoZWNrIG1lYW50IHRvIGNhdGNoPyBJZiBpdCBpcyBQTEwgbG9jaywg
d2hpY2ggYml0cywgYW5kCj4gYXQgd2hhdCBwb2ludCwgd291bGQgYmUgcmlnaHQgZm9yIGEgbGlu
ayB0aGF0IHJ1bnMgb24gTVBMTEI/Cj4gT3RoZXJ3aXNlLCBzcmFtX2luaXRfZG9uZSAoYml0IDAp
IGFsb25lIGxvb2tzIGxpa2UgdGhlIHJpZ2h0IGNvbmRpdGlvbgo+IGhlcmUuCj4gCj4gQmVzdCBy
ZWdhcmRzLAo+IEFsZXhleQo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcm9ja2NoaXAK
