Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AA8606A329
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HpnnY7Tn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=cGhxC2xE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ST3UvSV/mg4xtJgjs5c0VpHA49Gfy42HOKqJyb3+wuE=; b=HpnnY7TnnkdWgf6hPcWGTX0QMH
	e7KO+K++LdZpwvLNAnBDdwLAWP1FMK9904ot3Eu2twGZSK/xIcb5OQHWcbAUEfvOZdMHHdkIefTk+
	Aq+bgtv5/0QlEhIEf+puGgaT5fnivzl5h5Ca7ebkxZLaZgz4dUMnuy4ZoE8+MlIhlxZIleMzaqudR
	nvxTiI/zZkPz27cIdT6UA9ueai8EstyMwyhSlSCfheNQ17J1IgdbDsMPWFPODJocN8EJlYzfrCmHD
	qmAgdHnxXB7xHpWO7O/WjvR2S+jmWFIZpv8i9ryIJrSin5fng8a9JhPjBtguIG9hy2o66/lI0L6MV
	j3F3A60Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM66-00000007bfI-0cze;
	Tue, 01 Dec 2026 11:32:34 +0000
Received: from mail-m1602365373.xmail.ntesmail.com ([160.236.53.73])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM63-00000007beP-2w73;
	Tue, 01 Dec 2026 11:32:33 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56adb7a77;
	Tue, 1 Dec 2026 19:32:27 +0800 (GMT+08:00)
Message-ID: <cd9700fa-82b5-40be-ac70-d8b6be0114de@rock-chips.com>
Date: Tue, 1 Dec 2026 19:32:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Alexey Charkov <alchark@flipper.net>
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com>
 <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
 <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
X-HM-Tid: 0aa23160a53c03a4kunm3351260fc24b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhlPVk0dGR9PSRhKSE8dSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=cGhxC2xEIeQuGoTvWtGg225AkhUu2B0dgOYQz2nQRPUCO8oMarDxXVzO0Bh4Oit2YaBU4lWeLrCYMMAF43naQTwHNtTc2LyUnqLzuzBdsIHubgrafFUS2mljqUs0fYGpZr/Zhfe7o4T1wW31iU6F+FP1gUUxHlIGTfT8dhIb4Ko=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=7q9vH2TII2TyU8klzwEZM9hKSyDfK8LKcY6oyE68FQE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033232_021475_734C2DB0 
X-CRM114-Status: GOOD (  23.03  )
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

5ZyoIDIwMjYvMTIvMDEg5pif5pyf5LqMIDE4OjQ3LCBBbGV4ZXkgQ2hhcmtvdiDlhpnpgZM6Cj4g
SGkgU2hhd24sCj4gCj4gT24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxOjUx4oCvUE0gU2hhd24gTGlu
IDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+IHdyb3RlOgo+Pgo+PiDlnKggMjAyNi8xMS8xMyDm
mJ/mnJ/kupQgMTY6NDYsIEFsZXhleSBDaGFya292IOWGmemBkzoKPj4+IEhpIFNoYXduLAo+Pj4K
Pj4+IE9uIFdlZCwgRGVjIDI0LCAyMDI1IGF0IDExOjEw4oCvQU0gU2hhd24gTGluIDxzaGF3bi5s
aW5Acm9jay1jaGlwcy5jb20+IHdyb3RlOgo+Pj4+Cj4+Pj4gQWxsIHRoZSBsb3dlciA0IGJpdHMg
c2hvdWxkIGJlIGNoZWNrZWQgd2hpY2ggc2hvd3MgdGhlIG1wbGx4X3N0YXRlLgo+Pj4+Cj4+Pj4g
U2lnbmVkLW9mZi1ieTogU2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+Cj4+Pj4g
LS0tCj4+Pj4KPj4+PiAgICBkcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc25wcy1w
Y2llMy5jIHwgMiArLQo+Pj4+ICAgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQo+Pj4+Cj4+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3Bo
eS1yb2NrY2hpcC1zbnBzLXBjaWUzLmMgYi9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2No
aXAtc25wcy1wY2llMy5jCj4+Pj4gaW5kZXggZjVhNWQwYWYuLjZjYzM4ZTMgMTAwNjQ0Cj4+Pj4g
LS0tIGEvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNucHMtcGNpZTMuYwo+Pj4+
ICsrKyBiL2RyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zbnBzLXBjaWUzLmMKPj4+
PiBAQCAtNDMsNyArNDMsNyBAQAo+Pj4+ICAgICNkZWZpbmUgUkszNTg4X1BDSUUzUEhZX0dSRl9Q
SFkwX0xOMV9DT04xICAgICAgMHgxMTA0Cj4+Pj4gICAgI2RlZmluZSBSSzM1ODhfUENJRTNQSFlf
R1JGX1BIWTFfTE4wX0NPTjEgICAgICAweDIwMDQKPj4+PiAgICAjZGVmaW5lIFJLMzU4OF9QQ0lF
M1BIWV9HUkZfUEhZMV9MTjFfQ09OMSAgICAgIDB4MjEwNAo+Pj4+IC0jZGVmaW5lIFJLMzU4OF9T
UkFNX0lOSVRfRE9ORShyZWcpICAgICAgICAgICAgIChyZWcgJiBCSVQoMCkpCj4+Pj4gKyNkZWZp
bmUgUkszNTg4X1NSQU1fSU5JVF9ET05FKHJlZykgICAgICAgICAgICAgICgocmVnICYgMHhmKSA9
PSAweGYpCj4+Pgo+Pj4gVGhpcyBicmVha3MgUENJZTN4NCBvbiBteSBSYWR4YSBST0NLIDVCLCB3
aGljaCB0aGVuIGNhbm5vdCBmaW5kIGl0cwo+Pj4gTlZNZSByb290IGZpbGVzeXN0ZW0uIFNlYmFz
dGlhbidzIHJvY2tjaGlwLWRldmVsIGJyYW5jaCBjYXJyaWVzIHRoaXMKPj4+IHNlcmllcywgYW5k
IGtlcm5lbHMgYnVpbHQgZnJvbSBpdCBmYWlsIHdpdGg6Cj4+Pgo+Pj4gICAgIHBoeSBwaHktZmVl
ODAwMDAucGh5LjEzOiBsb2NrIGZhaWxlZCAweDcsIGNoZWNrIGlucHV0IHJlZmNsayBhbmQgcG93
ZXIgc3VwcGx5Cj4+PiAgICAgcm9ja2NoaXAtZHctcGNpZSBhNDAwMDAwMDAucGNpZTogcGh5IGxv
Y2sgZmFpbGVkCj4+PiAgICAgcm9ja2NoaXAtZHctcGNpZSBhNDAwMDAwMDAucGNpZTogcHJvYmUg
d2l0aCBkcml2ZXIgcm9ja2NoaXAtZHctcGNpZQo+Pj4gZmFpbGVkIHdpdGggZXJyb3IgLTExMAo+
Pj4KPj4+IFRoZSBSSzM1ODggVFJNIChWMS4wLCBQYXJ0IDEpIGRlc2NyaWJlcyBQQ0llM1BIWV9H
UkZfUEhZezAsMX1fU1RBVFVTMQo+Pj4gYXMgZm9sbG93czoKPj4+Cj4+PiAgICAgYml0IDAgICAg
IHNyYW1faW5pdF9kb25lCj4+PiAgICAgYml0IDEgICAgIHBjc19wd3JfZW4gICAgIChyZXNldCB2
YWx1ZSAxKQo+Pj4gICAgIGJpdCAyICAgICBwbWFfcHdyX2VuICAgICAocmVzZXQgdmFsdWUgMSkK
Pj4+ICAgICBiaXQgMyAgICAgbXBsbGFfc3RhdGUKPj4+ICAgICBiaXRzIDU6NCAgcmVzZXJ2ZWQK
Pj4+ICAgICBiaXQgNiAgICAgbXBsbGJfc3RhdGUKPj4+Cj4+PiBTbyB0aGUgbG93ZXIgZm91ciBi
aXRzIGFyZSBub3QgYWxsIFBMTCBzdGF0ZXM6IGJpdHMgMSBhbmQgMiBhcmUgcG93ZXIKPj4+IHN3
aXRjaCBlbmFibGVzLCBhbmQgdGhlIG9ubHkgUExMIGFtb25nIHRoZW0gaXMgTVBMTEEsIHdoaWxl
IE1QTExCIGlzCj4+PiBiaXQgNi4KPj4+Cj4+PiBPbiB0aGlzIGJvYXJkIE1QTExBIGlzIG9mZiBl
dmVuIG9uIGEgd29ya2luZyBsaW5rLiBXaXRoIHRoaXMgcGF0Y2gKPj4+IHJldmVydGVkLCBQSFkw
X1NUQVRVUzEgYW5kIFBIWTFfU1RBVFVTMSBib3RoIHJlYWQgMHg0NyBvbmNlIHRoZSBsaW5rCj4+
PiBoYXMgdHJhaW5lZCBhdCA4IEdUL3MgeDQ6IFNSQU0gaW5pdGlhbGlzZWQsIE1QTExCIHJ1bm5p
bmcsIE1QTExBIG9mZi4KPj4+IFdoZW4gdGhlIGNoZWNrIGZhaWxzIHRoZXkgcmVhZCAweDcsIHNv
IG5laXRoZXIgUExMIGlzIHJ1bm5pbmcgeWV0IGF0Cj4+PiB0aGF0IHBvaW50LCBhbmQgY2hlY2tp
bmcgZm9yIE1QTExCIGluc3RlYWQgd291bGQgZmFpbCB0b28uCj4+Cj4+Cj4+IFNvcnJ5IGZvciBs
YXRlIHJlc3BvbnNlLiBtcGxsYSBpcyBmb3IgR2VuMSBhbmQgR2VuMiwgYW5kIG1wbGxiIGlzIGZv
cgo+PiBHZW4zLiBTbyB5b3Ugb2JzZXJ2ZWQgbXBsbGEgb2ZmIG9uIGEgd29ya2luZyBsaW5rIGJl
Y2F1c2UgdGhlIGxpbmsKPj4gaXMgaW4gR2VuMy4gT3RoZXJ3aXNlLCBpbiBHZW4xIG9yIEdlbjIg
bGluaywgbXBsbGEgc2hvdWxkIHdvcmsgaW5zdGVhZAo+PiBvZiBtcGxsYi4gU28gYmVmb3JlIGlu
aXRpYWxpemluZyBsaW5rLCBtcGxsYSBzaG91bGQgYmUgY2hlY2tlZCBpbgo+PiBnZW5lcmFsLiBD
b3VsZCBtcGxsYV9zdGF0ZSA9IDEgaWYgd2UgYWxsb3cgbW9yZSB0aW1lb3V0IGhlcmUsIG9yIGl0
Cj4+IG5ldmVyIGhhcHBlbmVkPwo+IAo+IE1QTExBIG5ldmVyIHNldHMgaW4gdGhlIGNhbGlicmF0
ZSB3aW5kb3c6IHBvbGxpbmcgUEhZezAsMX1fU1RBVFVTMSBmb3IKPiAycyB0aGVyZSByZWFkcyAw
eDA3IHRocm91Z2hvdXQuIEl0IGNvbWVzIHVwIGFib3V0IDFtcyBhZnRlciBjYWxpYnJhdGUKPiBy
ZXR1cm5zLCB3aGVuIHJvY2tjaGlwX3BjaWVfcHJvYmUoKSBnb2VzIG9uIHRvCj4gcm9ja2NoaXBf
cGNpZV9jbGtfaW5pdCgpIGFuZCB0aGUgUkMgc2V0dXAuIER1cmluZyB0cmFpbmluZyBib3RoIFBM
THMKPiBhcmUgYnJpZWZseSBvbiAoMHg0ZiksIHRoZW4gTVBMTEEgb25seSAoMHgwZikgZm9yIGFi
b3V0IDEwMCBtcywgdGhlbgo+IE1QTExCIG9ubHkgKDB4NDcpIG9uY2UgdGhlIGxpbmsgcmVhY2hl
cyBHZW4zIHg0Lgo+IAo+IFRoZSBCU1Aga2VybmVsIGVuYWJsZXMgdGhlIGNvbnRyb2xsZXIgY2xv
Y2tzIGJlZm9yZSBwaHlfaW5pdCgpIGFuZAo+IHBoeV9jYWxpYnJhdGUoKSwgd2hpbGUgcGF0Y2gg
MS81IGNhbGxzIHBoeV9jYWxpYnJhdGUoKSBiZWZvcmUKPiByb2NrY2hpcF9wY2llX2Nsa19pbml0
KCkuIElzIHRoYXQgd2h5IE1QTExBIGlzIHNldCBpbiB0aGUgdmVuZG9yCj4ga2VybmVsIGJ1dCBu
b3QgaGVyZT8KCkFGQUlUQywgbXBsbGEgb25seSBuZWVkIDEwME1IeiByZWZjbGsgaW5wdXQsIHdo
aWNoIHNob3VsZCBiZSByZWFkeQpiZWZvcmUgcGh5IGluaXQuIFlvdSBjb3VsZCBoYXZhIGEgdHJ5
IHRoYXQgbW92aW5nLCBvdGhlcndpc2UsIEkgY291bGQKdHJ5IHRvIG1vZGlmeSB0aGUgdmVuZG9y
IGtlcm5lbCB0byBzZWUgaXQgbWFrZXMgYW55IGRpZmZlcmVudCB0aGUgbmV4dAp3ZWVrLgoKPiAK
PiBCZXN0IHJlZ2FyZHMsCj4gQWxleGV5Cj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
