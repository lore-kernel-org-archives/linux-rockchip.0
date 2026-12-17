Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CED8606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 12:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCCoUPYD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=TedgaaKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HuTEovOWy2uKMQ5A+0wBhzBxLiDXpX36DeVrbV/3Qqw=; b=sCCoUPYDFTqKqz9EMKh70s1GCn
	BnTTycY2ISv+wDxL6ryW4GDYIYdN9R3am53T+n3JUPeb6wF2Lg+YoUC5C58OunQxeBrBi0ZyikMWx
	LzklkzGeOocK3F4C1TGKkwmDbQ08R2CGFTpEwmTD3cL+NcGb2Hk7N8C0nyuS8dwnC/lmiTWJND6ME
	drCe+tXnXG/GjDX8PEIuTKsYTOcWQM2ZsxrUJly2Vs385uIsAdq/Va/Uwkrc30DhejLlMENpYChBB
	14bNTgi+6QS5T+PtHH2Hd3Q9FATTltcDTKoQGj+Jd41MOWg3/R1D3wRF/VRf7ICn8HgkoaubYqYyj
	zYzsK+XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeALv-0000000Ggok-48r9;
	Thu, 17 Dec 2026 12:12:55 +0000
Received: from mail-m158246.netease.com ([47.251.158.246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeALo-0000000Ggo3-1OWx
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 12:12:53 +0000
Received: from [172.16.12.221] (gyproxy-mailtls4-entmail-gy2-virt39.gy.ntes [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714ea3a3b;
	Thu, 17 Dec 2026 20:12:37 +0800 (GMT+08:00)
Message-ID: <33c983a7-27a8-4384-af1a-7e90a73cf85c@rock-chips.com>
Date: Thu, 17 Dec 2026 20:12:36 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
To: Shawn Lin <shawn.lin@rock-chips.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 Niklas Cassel <cassel@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
From: Ja Mozart <zhangtao.ma@rock-chips.com>
In-Reply-To: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
X-HM-Tid: 0aa283eb2a9409d9kunm2fb6d2c03f8e09
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB0ZVhgfGBlLTR1ISkhIQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=TedgaaKn4VUldDkTHush4QBu8C0pgpdjmkadDNU2/hBJ4y2swMOYTs52Mmr+Pxub5Hl8mw8c30vvHdBGSCty9ZSfXopGNOYObU8fO/6J3Gp4gnFyZytD+RJC02b1MJgKi6X30rslFKeOHrqPS3OMv+uVH8Jg8NnLMMZ+qOvo9r0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=JQUXkD/K9Zmt3fOx+A7P3eLGE3/o7cQ/K/Ol0qQmXqA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041251_376187_36CAF589 
X-CRM114-Status: GOOD (  20.75  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkswqBTaGF3bgoK5ZyoIDIwMjYvMTIvMTcgMTk6MzQsIFNoYXduIExpbiDlhpnpgZM6Cj4gQWNj
b3JkaW5nIHRvIHRoZSBTeW5vcHN5cyBEV0MgUENJZSBkYXRhYm9vaywgc2VjdGlvbiAzLjEuMSAi
QnVzIGFuZAo+IERldmljZSBOdW1iZXIiOgo+Cj4gICAgRm9yIERvd25zdHJlYW0gUG9ydHMsIHlv
dSBtdXN0IGNvbmZpZ3VyZSB0aGUgYnVzIGFuZCBkZXZpY2UgbnVtYmVyCj4gICAgdXNpbmcgdGhl
IGFwcF9idXNfbnVtIGFuZCBhcHBfZGV2X251bSBpbnB1dCBzaWduYWxzIHRvIHNldCB0aGUgYnVz
Cj4gICAgYW5kIGRldmljZSBudW1iZXIgcmVzcGVjdGl2ZWx5LCBpbiB0aGUgUmVxdWVzdGVyIElE
LiAgVGhlCj4gICAgUExfQVBQX0JVU19ERVZfTlVNX1NUQVRVUyByZWdpc3RlciByZWZsZWN0cyB0
aGUgdmFsdWUgb2YgdGhlIGJ1cyBhbmQKPiAgICBkZXZpY2UgbnVtYmVyIGNvbmZpZ3VyZWQgYnkg
eW91ciBhcHBsaWNhdGlvbi4KPgo+IFRoZSBSQyBwb3J0J3MgUmVxdWVzdGVyIElEIGNvbWVzIGZy
b20gUENJRV9DTElFTlRfUE9SVF9CREYgKGFwcF9idXNfZGV2Cj4gYW5kIGFwcF9kZXZfbnVtKSwg
d2hpY2ggcmVzZXRzIHRvIGJ1cyAwIGFuZCBkZXZpY2UgMC4gIElmIHRoZSByb290IGJ1cwo+IGlz
IGFzc2lnbmVkIGEgbm9uLXplcm8gYnVzIG51bWJlciwgdGhlIHBvcnQncyBSZXF1ZXN0ZXIgSUQg
bm8gbG9uZ2VyCj4gbWF0Y2hlcyB0aGUgQkRGIG9mIHRoZSByb290IGJ1cy4KPgo+IFByb2dyYW0g
UENJRV9DTElFTlRfUE9SVF9CREYgd2l0aCB0aGUgcm9vdCBidXMgbnVtYmVyIHRha2VuIGZyb20g
dGhlCj4gRFQgYnVzLXJhbmdlIHJlc291cmNlIGJlZm9yZSBzdGFydGluZyB0aGUgbGluazsgdGhl
IGRldmljZSBudW1iZXIKPiBzdGF5cyBhdCBpdHMgcmVzZXQgdmFsdWUgMC4gIFRoZSByZWdpc3Rl
cidzIHVwcGVyIDE2IGJpdHMgYXJlIHBlci1iaXQKPiB3cml0ZSBlbmFibGVzLCBoYW5kbGVkIGJ5
IEZJRUxEX1BSRVBfV00xNigpLgo+Cj4gRml4ZXM6IDBlODk4ZWI4ZGY0ZSAoIlBDSTogcm9ja2No
aXAtZHdjOiBBZGQgUm9ja2NoaXAgUkszNTZYIGhvc3QgY29udHJvbGxlciBkcml2ZXIiKQo+IFNp
Z25lZC1vZmYtYnk6IFNoYXduIExpbiA8c2hhd24ubGluQHJvY2stY2hpcHMuY29tPgo+IC0tLQo+
Cj4gQ2hhbmdlcyBpbiB2MjoKPiAtIE9ubHkgcGFzcyBidXMgbnVtYmVyIGFzIHdlIGhhcmRjb2Rl
IHRoZSBkZXYgbnVtYmVyLgo+IC0gQWRkIGZpeGVzIHRhZyAoU2FzaGlrbykKCgpJIHRlc3RlZCB0
aGlzIHBhdGNoIG9uIGFuIFJLMzU4OCBFVkIxMiBib2FyZCB3aXRoIHRoZSBQQ0llCgpyb290IGJ1
cyBudW1iZXIgc2V0IHRvIDB4MjAgaW4gdGhlIGRldmljZSB0cmVlLgoKQWZ0ZXIgYXBwbHlpbmcg
dGhpcyBwYXRjaCwgSSB2ZXJpZmllZCB0aGF0IGJpdHMgWzE1OjhdIG9mCgpQQ0lFX0NMSUVOVF9Q
T1JUX0JERiAoMHhmZTE1MDI4MCkgcmVhZCBiYWNrIGFzIDB4MjAsCgptYXRjaGluZyB0aGUgcm9v
dCBidXMgbnVtYmVyLgoKClJldmlld2VkLWJ5OiBKYSBNb3phcnQgPHpoYW5ndGFvLm1hQHJvY2st
Y2hpcHMuY29tPgpUZXN0ZWQtYnk6IEphIE1vemFydMKgPHpoYW5ndGFvLm1hQHJvY2stY2hpcHMu
Y29tPgoKCj4KPiAgIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUtZHctcm9ja2NoaXAu
YyB8IDIxICsrKysrKysrKysrKysrKysrKysKPiAgIDEgZmlsZSBjaGFuZ2VkLCAyMSBpbnNlcnRp
b25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1k
dy1yb2NrY2hpcC5jIGIvZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kdy1yb2NrY2hp
cC5jCj4gaW5kZXggYTUzNjRjNTFhNTI2Li4wNjUzMDgyNDk0NWMgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kdy1yb2NrY2hpcC5jCj4gKysrIGIvZHJpdmVy
cy9wY2kvY29udHJvbGxlci9kd2MvcGNpZS1kdy1yb2NrY2hpcC5jCj4gQEAgLTgxLDYgKzgxLDEw
IEBACj4gICAjZGVmaW5lIFBDSUVfQ0xJRU5UX01TR19HRU4JCTB4MzQKPiAgICNkZWZpbmUgIFBN
RV9UVVJOX09GRgkJCUZJRUxEX1BSRVBfV00xNihCSVQoNCksIDEpCj4gICAKPiArLyogUG9ydCBS
ZXF1ZXN0ZXIgSUQgKEJERikgUmVnaXN0ZXIgKi8KPiArI2RlZmluZSBQQ0lFX0NMSUVOVF9QT1JU
X0JERgkJMHgyODAKPiArI2RlZmluZSAgUENJRV9DTElFTlRfQkRGX0JVU19NQVNLCUdFTk1BU0so
MTUsIDgpCj4gKwo+ICAgLyogUkFTREVTIFRCQSBpbmZvcm1hdGlvbiAqLwo+ICAgI2RlZmluZSBQ
Q0lFX0NMSUVOVF9DRE1fUkFTREVTX1RCQV9JTkZPX0NNTgkweDE1NAo+ICAgI2RlZmluZSAgUENJ
RV9DTElFTlRfQ0RNX1JBU0RFU19UQkFfTDFfMQlCSVQoNCkKPiBAQCAtMTQ5LDYgKzE1MywxMyBA
QCBzdGF0aWMgdm9pZCByb2NrY2hpcF9wY2llX3dyaXRlbF9hcGIoc3RydWN0IHJvY2tjaGlwX3Bj
aWUgKnJvY2tjaGlwLCB1MzIgdmFsLAo+ICAgCXdyaXRlbF9yZWxheGVkKHZhbCwgcm9ja2NoaXAt
PmFwYl9iYXNlICsgcmVnKTsKPiAgIH0KPiAgIAo+ICtzdGF0aWMgdm9pZCByb2NrY2hpcF9wY2ll
X3NldF9wb3J0X2JkZihzdHJ1Y3Qgcm9ja2NoaXBfcGNpZSAqcm9ja2NoaXAsIHU4IGJ1cykKPiAr
ewo+ICsJcm9ja2NoaXBfcGNpZV93cml0ZWxfYXBiKHJvY2tjaGlwLAo+ICsJCQkJIEZJRUxEX1BS
RVBfV00xNihQQ0lFX0NMSUVOVF9CREZfQlVTX01BU0ssIGJ1cyksCj4gKwkJCQkgUENJRV9DTElF
TlRfUE9SVF9CREYpOwo+ICt9Cj4gKwo+ICAgc3RhdGljIHZvaWQgcm9ja2NoaXBfcGNpZV9pbnR4
X2hhbmRsZXIoc3RydWN0IGlycV9kZXNjICpkZXNjKQo+ICAgewo+ICAgCXN0cnVjdCBpcnFfY2hp
cCAqY2hpcCA9IGlycV9kZXNjX2dldF9jaGlwKGRlc2MpOwo+IEBAIC00NDUsOSArNDU2LDE5IEBA
IHN0YXRpYyB2b2lkIHJvY2tjaGlwX3BjaWVfc3RvcF9saW5rKHN0cnVjdCBkd19wY2llICpwY2kp
Cj4gICBzdGF0aWMgaW50IHJvY2tjaGlwX3BjaWVfaG9zdF9pbml0KHN0cnVjdCBkd19wY2llX3Jw
ICpwcCkKPiAgIHsKPiAgIAlzdHJ1Y3QgZHdfcGNpZSAqcGNpID0gdG9fZHdfcGNpZV9mcm9tX3Bw
KHBwKTsKPiArCXN0cnVjdCByb2NrY2hpcF9wY2llICpyb2NrY2hpcCA9IHRvX3JvY2tjaGlwX3Bj
aWUocGNpKTsKPiArCXN0cnVjdCByZXNvdXJjZV9lbnRyeSAqYnVzOwo+ICsJdTggYnVzX251bSA9
IDA7Cj4gICAKPiAgIAlwY2ktPmRiaV9iYXNlMiA9IHBjaS0+ZGJpX2Jhc2UgKyBQQ0lFX1RZUEUw
X0hEUl9EQkkyX09GRlNFVDsKPiAgIAo+ICsJLyogQ29uZmlndXJlIHRoZSBSQyBwb3J0IFJlcXVl
c3RlciBJRCBmcm9tIHRoZSByb290IGJ1cyBudW1iZXIgKi8KPiArCWJ1cyA9IHJlc291cmNlX2xp
c3RfZmlyc3RfdHlwZSgmcHAtPmJyaWRnZS0+d2luZG93cywgSU9SRVNPVVJDRV9CVVMpOwo+ICsJ
aWYgKGJ1cykKPiArCQlidXNfbnVtID0gKHU4KWJ1cy0+cmVzLT5zdGFydDsKPiArCj4gKwlyb2Nr
Y2hpcF9wY2llX3NldF9wb3J0X2JkZihyb2NrY2hpcCwgYnVzX251bSk7Cj4gKwo+ICAgCXJvY2tj
aGlwX3BjaWVfY29uZmlndXJlX2wxc3MocGNpKTsKPiAgIAlyb2NrY2hpcF9wY2llX2VuYWJsZV9s
MHMocGNpKTsKPiAgIAlwcC0+YnJpZGdlLT5yZXNldF9yb290X3BvcnQgPSByb2NrY2hpcF9wY2ll
X3JjX3Jlc2V0X3Jvb3RfcG9ydDsKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcm9ja2NoaXAK
