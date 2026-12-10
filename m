Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EF4606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 01:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HViAgQ/v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=keeEy/UH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gGbLudZvhMmzD/lL57MqE9JvidqY+MieQLpMjW5vZbE=; b=HViAgQ/vvqR4tQ0nZnuIjD6HY1
	XI2UDOaXVZcvCfXb4udOYLHhDwK/D1Hwyv110madCrDXs3nowUVyew7HBDWdu0in929nTMD/JMKI4
	px7bR0OsGNNE4c6TfodL3Hrqg6uktrlYaFVEnNkfrzgNt0IqMRXz8+vhr50TJIKS1AkBHchAUNpwZ
	NBs7IqkQQv3AZ3pI1hE/UBFEtzusBifPdC2ql6ea74bPnLlYK5pk/BurCEITDWLv5musajaPorssv
	KaqPHJNA/EngMDso5j7uLwCvigtaek9qSKg+wFRqb0WfrvRznqNOJ9I8BQqCyUbT0mvp0puGM5QO4
	lHFKb+3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTAX-0000000DeU0-0Ms7;
	Thu, 10 Dec 2026 01:42:01 +0000
Received: from mail-m15579.qiye.163.com ([101.71.155.79])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTAT-0000000DeTP-3MVc
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 01:41:59 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 705f39562;
	Thu, 10 Dec 2026 09:41:51 +0800 (GMT+08:00)
Message-ID: <88b1fa1d-7ad3-4ad0-9cc1-06ce6b6166d8@rock-chips.com>
Date: Thu, 10 Dec 2026 09:41:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Koichiro Den <den@valinux.co.jp>, Heiko Stuebner <heiko@sntech.de>,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 5/5] arm64: dts: rockchip: Set refclk-mode in the ROCK 5B
 PCIe overlays
To: Niklas Cassel <cassel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-12-cassel@kernel.org>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261206222606.2922399-12-cassel@kernel.org>
X-HM-Tid: 0aa25d9d299003a4kunmf7ef9b2f112a3c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSx8ZVk8ZT0lDGB4eS0xDSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=keeEy/UHRDmK21DNQFmMqm0c4JZggmf4WnvOSsg4ocO533c0aFirU9itQ3NBOKSIAVlSeqQ/iH3X5EGpzKPnz9MRTyV74QFxq3hfPvxLrWmBfT6V2Zy8/Y3kU7bTiM3L/u5LvcIGiK/JUTFZJSm7Fvx6GBl/ktA17/TR52Zau0g=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ieMplnS5HrY39vxoqK7Zrfrvge0oZSjt4eirxOSm8ds=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_174158_334665_17898045 
X-CRM114-Status: GOOD (  13.85  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTmlrbGFzLAoK5ZyoIDIwMjYvMTIvMDcg5pif5pyf5LiAIDY6MjYsIE5pa2xhcyBDYXNzZWwg
5YaZ6YGTOgo+IEJvdGggb3ZlcmxheXMgY29uZmlndXJlIHRoZSBQQ0llM180TCBjb250cm9sbGVy
IGZvciBTUk5TLCBidXQgb25seSBmb3IKPiB0aGUgUEhZLCB1c2luZyB0aGUgdmVuZG9yIHNwZWNp
ZmljIHJvY2tjaGlwLHJ4LWNvbW1vbi1yZWZjbGstbW9kZQo+IHByb3BlcnR5LiBBbHNvIGRlc2Ny
aWJlIHRoZSBMaW5rIHdpdGggdGhlIGdlbmVyaWMgcmVmY2xrLW1vZGUgcHJvcGVydHksCj4gc28g
dGhhdCBlLmcuIHRoZSBTbG90IENsb2NrIENvbmZpZ3VyYXRpb24gYml0IGdldHMgY2xlYXJlZC4K
PiAKPiBLZWVwIHJvY2tjaGlwLHJ4LWNvbW1vbi1yZWZjbGstbW9kZSB1bnRpbCB0aGUgUEhZIGRy
aXZlciBjYW4gZGVyaXZlIHRoZQo+IHJlY2VpdmVyIG1vZGUgZnJvbSByZWZjbGstbW9kZS4KPiBy
CgpKdXN0IGFub3RoZXIgZmxhdyBJIG5vdGljZWQgZm9yIHBjaWUzMHBoeSBpbiBzdXBwb3J0aW5n
IFNSTlMuCkZvciB0aGlzIG1vZGUsIHRoZXJlIGlzIHR3byBjb21tb24gc3RydWN0dXJlcy4KCjEu
ICBSQzwtLSAxMDBNSHogZXh0ZXJuYWwgT1NDLCAgICAgd2hhdGV2ZXIgMTAwTUh6IHNvdXJjZSBm
b3IgRVAgLS0+IEVQCjIuICBSQzwtLSBpbnRlcm5hbCAxMDBNSHogZnJvbSBQTEwsd2hhdGV2ZXIg
MTAwTUh6IHNvdXJjZSBmb3IgRVAgLS0+IEVQCgpDdXJyZW50bHksIHJvY2tjaGlwLHJ4LWNvbW1v
bi1yZWZjbGstbW9kZSBvbmx5IGltcGxpZXMgc3RydWN0dXJlIDEuIEZvcgpzdHJ1Y3R1cmUgMiwg
cmVmX3VzZV9wYWQoYml0IDIpIG9mIFBDSUUzMFBIWV9HUkZfUEhZMF9DT042IGFuZApQQ0lFMzBQ
SFlfR1JGX1BIWTFfQ09ONiBzaG91bGQgYmUgc2V0IHRvIHplcm8uCgo+IFNpZ25lZC1vZmYtYnk6
IE5pa2xhcyBDYXNzZWwgPGNhc3NlbEBrZXJuZWwub3JnPgo+IC0tLQo+ICAgYXJjaC9hcm02NC9i
b290L2R0cy9yb2NrY2hpcC9yazM1ODgtcm9jay01Yi1wY2llLWVwLmR0c28gICB8IDEgKwo+ICAg
YXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtcm9jay01Yi1wY2llLXNybnMuZHRz
byB8IDQgKysrKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKPiAKPiBkaWZm
IC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtcm9jay01Yi1wY2ll
LWVwLmR0c28gYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1yb2NrLTViLXBj
aWUtZXAuZHRzbwo+IGluZGV4IGYyMjljYjQ5ZGE2OC4uOGUzZGY5OTRhNDBjIDEwMDY0NAo+IC0t
LSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXJvY2stNWItcGNpZS1lcC5k
dHNvCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtcm9jay01Yi1w
Y2llLWVwLmR0c28KPiBAQCAtMjAsNiArMjAsNyBAQCAmcGNpZTN4NCB7Cj4gICB9Owo+ICAgCj4g
ICAmcGNpZTN4NF9lcCB7Cj4gKwlyZWZjbGstbW9kZSA9ICJzcm5zIjsKPiAgIAl2cGNpZTN2My1z
dXBwbHkgPSA8JnZjYzN2M19wY2llMzA+Owo+ICAgCXN0YXR1cyA9ICJva2F5IjsKPiAgIH07Cj4g
ZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LXJvY2stNWIt
cGNpZS1zcm5zLmR0c28gYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1yb2Nr
LTViLXBjaWUtc3Jucy5kdHNvCj4gaW5kZXggMWEwZjFhZjY1YzQzLi5mMmE4MmEzMjMzMjIgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgtcm9jay01Yi1w
Y2llLXNybnMuZHRzbwo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4
LXJvY2stNWItcGNpZS1zcm5zLmR0c28KPiBAQCAtMTQsMyArMTQsNyBAQAo+ICAgJnBjaWUzMHBo
eSB7Cj4gICAJcm9ja2NoaXAscngtY29tbW9uLXJlZmNsay1tb2RlID0gPDAgMCAwIDA+Owo+ICAg
fTsKPiArCj4gKyZwY2llM3g0IHsKPiArCXJlZmNsay1tb2RlID0gInNybnMiOwo+ICt9OwoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tj
aGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
