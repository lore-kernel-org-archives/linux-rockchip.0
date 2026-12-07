Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1671606A31D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 09:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDuvxdy2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VdX7Bxba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h3HYW2ccDnyThVBZ+L/DDUea1hm4L675ey+tPBuLXNA=; b=BDuvxdy2dTVBR91ul+4/e57N+A
	sLx5GxC79QC4pEIlZqMO4GFsv/0+ZzCQJgojeJoiaU1er3XNyebNo38CMuUdtKVuq1DiYa25Cjgfy
	wgHeL0jUm4eXEZTki/+3W3QDpbh0yvQUNVcLVyZDHnQRutsmwwEDp+PO/PpnnI/82QwUKBSG+6HLW
	OUSboJFaVZekHWPpBGxstdM6vy7XKuIRKXf5VKWlGgshSGDnAnRifIx9DbpomL/TQyGdIOALK1luR
	eZ0ifFhOvWxZzyzYn90y26IPP7rRFLQlOGSSngdVCZDYSyxu2zMwjRGI07e4FSDJiv/syF0aBNpH0
	ZIOldGaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVEO-000000057oi-2aTc;
	Mon, 07 Dec 2026 09:42:00 +0000
Received: from mail-m254121.xmail.ntesmail.com ([103.129.254.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVEL-000000057oK-26L8;
	Mon, 07 Dec 2026 09:41:59 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6ffdbc955;
	Mon, 7 Dec 2026 17:41:52 +0800 (GMT+08:00)
Message-ID: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Date: Mon, 7 Dec 2026 17:41:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: ricardo@pardini.net, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
X-HM-Tid: 0aa24fe1912c03a4kunm161e01bb356df2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSR1IVkkfGk8dHR1NQkJNGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VdX7Bxbax1Sh1hUC4vbDykHfmgAzOx0SDds6z4G9LTu+x3jstVJTiliZpqzEqsWVwvlD/PPNd/KbIQn8CHHmAVwMOmjRQvb9X8aC9NHLPq9eSSnGR9h7YGcXHjXjTpLcm5LpLm+CZPeXPiSMZ8Shs0XjJrUo/JNtCnUXtV/M8ac=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=zN2oufsgdrjsK5crWuMl6b2cZDb2oarIEBrjcu1kXyU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014158_074690_4C687E49 
X-CRM114-Status: UNSURE (   6.23  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTIvMDcg5pif5pyf5LiAIDE6MzgsIFJpY2FyZG8gUGFyZGluaSB2aWEgQjQgUmVs
YXkg5YaZ6YGTOgo+IEZyb206IFJpY2FyZG8gUGFyZGluaSA8cmljYXJkb0BwYXJkaW5pLm5ldD4K
PiAKCi4uLgoKPiArCj4gKyZzZGhjaSB7Cj4gKwlidXMtd2lkdGggPSA8OD47Cj4gKwluby1zZDsK
PiArCW5vLXNkaW87Cj4gKwlub24tcmVtb3ZhYmxlOwo+ICsJbW1jLWhzMjAwLTFfOHY7CgpUaGlz
IGlzIHJlZHVuZGFudCwgYXMgdGhlIHNkaGNpIGRyaXZlciBhbHJlYWR5IHJlYWRzIHRoZSBzdXBw
b3J0ZWQgYnVzCnNwZWVkcyBmcm9tIHRoZSBjYXBhYmlsaXR5IHJlZ2lzdGVyLCBleGNlcHQgZm9y
IEhTNDAwLgoKPiArCXN0YXR1cyA9ICJva2F5IjsKPiArfTsKPiArCj4gKyZzZG1tYyB7Cj4gKwli
cm9rZW4tY2Q7CgpubyBkZXRlY3QgcGluPwoKPiArCWJ1cy13aWR0aCA9IDw0PjsKPiArCWNhcC1z
ZC1oaWdoc3BlZWQ7Cj4gKwlkaXNhYmxlLXdwOwo+ICsJbWF4LWZyZXF1ZW5jeSA9IDwxNTAwMDAw
MDA+Owo+ICsJbm8tbW1jOwo+ICsJbm8tc2RpbzsKPiArCXNkLXVocy1zZHIxMDQ7Cj4gKwl2bW1j
LXN1cHBseSA9IDwmdmNjXzN2M19zZF9zMD47Cj4gKwl2cW1tYy1zdXBwbHkgPSA8JnZjY2lvX3Nk
X3MwPjsKPiArCXN0YXR1cyA9ICJva2F5IjsKPiArfTsKPiArCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QK
TGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
