Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D76606A31A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 14:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeJenj+e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IHNpXBfU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=abM8G4EKQBwWEEIlptAee6SZEMKU1l/w6X4inup7hrg=; b=EeJenj+emarYoQpY1wM+Qb8YPj
	6sBxBQP5Uz5dGavRPYe7MeaF6y9eW05i1FAwjyaWgFoAZgPoQft6TNsLsZ1PgZIt29Y4tTH24PCrt
	Jm66bJL0g0np4SWH924PugcBRKCaG9kapD+vPyrU76+jM+aEOLN0Dg1N6HXEaoYezmibVM1/K32iq
	0hgru08NfltTeQwkQC1tPPjoX8bwbOI0tHh3JDG8jRtbb2kWVNXybJvQYGI6vmZBC8iV/qim353eC
	S7Vz/lkjXygcFaW8jjJUWA1lLn92mvoxzayGqoPvGdG6/guj33HJ8qAwuJm7LQLq8WcdVVWDEhsso
	lgQNfo+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfejT-00000008JzF-3XL1;
	Mon, 21 Dec 2026 14:51:23 +0000
Received: from mail-m1602365326.xmail.ntesmail.com ([160.236.53.26])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfejN-00000008JxW-2S0b;
	Mon, 21 Dec 2026 14:51:21 +0000
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b5b5ff3;
	Mon, 21 Dec 2026 22:51:13 +0800 (GMT+08:00)
Message-ID: <91b819d7-dcc8-4c2c-85c8-db6058648fe5@rock-chips.com>
Date: Mon, 21 Dec 2026 22:51:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Vinod Koul <vkoul@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Heiko Stuebner
 <heiko@sntech.de>, Niklas Cassel <cassel@kernel.org>,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
To: Manivannan Sadhasivam <mani@kernel.org>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <ayk1gZbpOxBW6bpg@debian>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <ayk1gZbpOxBW6bpg@debian>
X-HM-Tid: 0aa29915cf7303a4kunmca8082712b9d37
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUkdSlZMGR8aTEJPHU
	pPGEtWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=IHNpXBfU2/ZFXzTyfCp0nN/zGvxkCHvZeOaQqd/nxOKxHWUFR/GuQO/REIKITnvE7Kr3QhSCtNhAGNOcFKR5CKpaIOkNDumGbSv35XL2XV2lf9ZvI16G/uWxYcUhQ9bvOXcNBS5+5Qv47Myo0R4Z/vP0kLFvZWeB0QNlE4eN/is=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=0l/3Tt3b8i177teqWFZyPR9K5qRvU9YPQ2Wjx5p/j/I=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_065118_275682_4CC148D8 
X-CRM114-Status: GOOD (  13.51  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFuaQoK5ZyoIDIwMjYvMTIvMjEg5pif5pyf5LiAIDIyOjI1LCBNYW5pdmFubmFuIFNhZGhh
c2l2YW0g5YaZ6YGTOgo+IE9uIEZyaSwgRGVjIDExLCAyMDI2IGF0IDA0OjAzOjA4UE0gKzA4MDAs
IFNoYXduIExpbiB3cm90ZToKPj4KPj4gT24gUkszNTg4IGEgUENJZTMgUEhZIHBvcnQgdGFrZXMg
aXRzIHJlZmVyZW5jZSBjbG9jayBlaXRoZXIgZnJvbSB0aGUKPj4gZXh0ZXJuYWwgcmVmX3BhZF9j
bGsgb3IgZnJvbSB0aGUgaW50ZXJuYWwgcmVmX2FsdF9jbGsgZGVyaXZlZCBmcm9tIFBQTEwuCj4+
IEluIHNlcGFyYXRlLXJlZmVyZW5jZS1jbG9jayAoU1JOUykgbW9kZSwgYWxsb3cgYSBwb3J0IHRv
IHNlbGVjdCB0aGUKPj4gaW50ZXJuYWwgcmVmX2FsdF9jbGsgaW5zdGVhZCBvZiB0aGUgZXh0ZXJu
YWwgcGFkIGNsb2NrLgo+Pgo+IAo+IENhbid0IHlvdSByZXVzZSB0aGUgJ3JlZmNsay1tb2RlJyBw
cm9wZXJ0eSBbMV0/IElmIFNSSVMvU1JOUyBzZXR0aW5ncyBhcmUgbmVlZGVkCj4gb24gdGhlIFBI
WSBub2RlIGFsc28sIHdlIGNhbiBkZWZpbmUgaXQgaW4gYSBjb21tb24gYmluZGluZy4KPiAKCklu
IHRoZW9yeSwgeWVzLiBCdXQgdGhlcmUgYXJlIGEgY291cGxlIG9mIHByYWN0aWNhbCBjb25jZXJu
czoKCjEpIFRoaXMgUEhZIGRyaXZlciBhbHJlYWR5IGhhcyBpdHMgb3duIHJlZmNsayBzZXR0aW5n
cyBbMl0uIElmIHdlIG5vdwogICAgYWRkICdyZWZjbGstbW9kZScgdG8gdGhlIFBDSWUgc2lkZSwg
d2UnZCBlbmQgdXAgd2l0aCB0d28gcHJvcGVydGllcwogICAgZGVzY3JpYmluZyB0aGUgc2FtZSB0
aGluZyAtLSBzb21ldGhpbmcgSSBhbHJlYWR5IHJhaXNlZCBpbiBbM10uCgoyKSBJZiBJIHJlYWQg
eW91ciBzdWdnZXN0aW9uIGNvcnJlY3RseSwgdGhlIGlkZWEgaXMgdG8gbGV0IHRoZSBQSFkKICAg
IGRyaXZlciBob25vciAncmVmY2xrLW1vZGUnIGluIGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZwog
ICAgJ3JvY2tjaGlwLHJ4LWNvbW1vbi1yZWZjbGstbW9kZScsIGtlZXBpbmcgdGhlIERUQiBiYWNr
d2FyZAogICAgY29tcGF0aWJsZS4gVGhhdCBjb3VsZCB3b3JrLCBidXQgdGhlIGN1cnJlbnQgJ3Jl
ZmNsay1tb2RlJwogICAgaW1wbGVtZW50YXRpb24gc3RpbGwgZG9lc24ndCBkZXNjcmliZSB3aGVy
ZSB0aGUgc2VwYXJhdGUgY2xvY2sKICAgIGFjdHVhbGx5IGNvbWVzIGZyb20sIHNvIGl0IGRvZXNu
J3QgY292ZXIgdGhpcyB1c2UgY2FzZSB5ZXQuCgpTbyBJJ3ZlIENDZWQgTmlrbGFzIG9uIHRoaXMg
c2VyaWVzLCBzaW5jZSBoZSBpbnRyb2R1Y2VkIGJvdGgKJ3JvY2tjaGlwLHJ4LWNvbW1vbi1yZWZj
bGstbW9kZScgYW5kICdyZWZjbGstbW9kZScuIEknZCBsaWtlIHVzIHRvCmhhdmUgYSBmdWxsIGRp
c2N1c3Npb24gYW5kIHRha2UgYSBob2xpc3RpYyBsb29rIGF0IGJvdGggYmVmb3JlIHdlCnNldHRs
ZSBvbiBvbmUgYmluZGluZy4KCgpbMl0gCmh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xpbnV4
L3Y3LjQtcmM0L3NvdXJjZS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Jv
Y2tjaGlwLHBjaWUzLXBoeS55YW1sI0w2MCAKCgpbM10gCmh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2xpbnV4LXJvY2tjaGlwLzc3YTJmYTQ5LTg0MDQtNDQwOC1hMGNhLWM2ZjM1NDhkMzllOUByb2Nr
LWNoaXBzLmNvbS8KCj4gLSBNYW5pCj4gCj4gWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LXBjaS8yMDI2MTIwNjIyMjYwNi4yOTIyMzk5LTktY2Fzc2VsQGtlcm5lbC5vcmcvCj4gCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9j
a2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
