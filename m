Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75860606A320
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 02:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DqpNFVBC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=d02eCT3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:Cc:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oQ/q1LA0bih8AlMFlHixoZFW1kqUQP0p+p1NeuL3icA=; b=DqpNFVBCyyFBYxwKq8PeT78RXE
	7RsHDOJzpPauBSe1NMjBlGB41dJhC+cndIvuwp06iTQ12IymXvKrH3jxa+QkXLik8/rwn13fzwdmt
	TH6n7l3pQHJ7X6rUEUNLfhyk+i1WaBguifimnLAWNWw6hQpN/XX/NZQ21mR4gS8/PrapAq1nHT9St
	wdVotz4eXFl7NyntJSqcs9Ri5tF0tUHDCz/qyTAjTtbXKByQs3P8vmBO4V+7DE7Ka4rKS6dUaUoci
	30xYcE80E0+DBkLwmrgvrG2h8kKGxC1LAkzQxx/cySKVoS1B4HB6k16G32T2dhs0pWKqB8/GERJ8t
	vKNfLjzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDW6-00000006JJF-0s5D;
	Tue, 01 Dec 2026 02:22:50 +0000
Received: from mail-m1098.netease.com ([154.81.10.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDW2-00000006JIr-1qMf
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 02:22:48 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 5698bc2bc;
	Tue, 1 Dec 2026 10:22:42 +0800 (GMT+08:00)
Message-ID: <613ac7d8-4bce-4764-9234-7686351200fb@rock-chips.com>
Date: Tue, 1 Dec 2026 10:22:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, Lee Jones <lee@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Shawn Lin <shawn.lin@linux.dev>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
 <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
 <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
 <A31CE74C-6AD3-4884-B0BB-F1D7726B283E@gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <A31CE74C-6AD3-4884-B0BB-F1D7726B283E@gmail.com>
X-HM-Tid: 0aa22f69587503a4kunm0b6b78fcfb3f89
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEtJVksaQkMZSEJDGUlKH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=d02eCT3p25LbBkTj7NFaRInbqqoU4s5QvHcMad8FzIsuOec4uiqZw+WBY2Gd7CXJcC9SukeG1gYFfeJzn4WxPENNAd1Mmrccr3VwwIfVJnFiUXZZFY0wrPLMsOPxCTEL770gtI0XGCvEaxNuCHVrpfmIuXHMbe/IoGrO/rR/Yas=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=iMKBLCO0Puc5KY5+I2XTsJFQ+PMurd6+Zp9Cl8fFxvQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182247_058184_49E0D2FC 
X-CRM114-Status: GOOD (  14.80  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYvMTEvMzAg5pif5pyf5LiAIDE5OjEyLCBGcmFuY2VzY28gU2F2ZXJpbyBQYXZvbmUg
5YaZ6YGTOgo+IEhpIFNoYXduLAo+IAo+PiBUaGUgQ1JDIGVycm9yIGNhc2UgbWF5IGNvbWUgZnJv
bSB0aGUgYWJvcnQgY29tbWFuZCB3aGljaCBkaWRuJ3QKPj4gZGlzYXJtIHRoZSB3YXRjaGRvZy4g
Q291bGQgeW91IGhlbHAgdGVzdCB0aGUgcGF0Y2ggYmVsb3c6Cj4+Cj4+IGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL2xpbnV4LW1tYy8yMDI2MTEyMzE5MTcwMy4xNzkyODMtMTItbGVlQGtlcm5lbC5v
cmcvCj4gCj4gVGVzdGVkIG9uIHRoZSBST0NLIDVCKzogcGxhaW4gdjcuNC1yYzQgYWdhaW5zdCB2
Ny40LXJjNCBwbHVzIHRoYXQKPiBwYXRjaCwgZml2ZSBib290cyBlYWNoLCBhbHRlcm5hdGluZy4K
PiAKPiAgIHY3LjQtcmM0ICAgICAgICAgICAiRGF0YSB0aW1lb3V0LCBzdGF0ZSAzIiBvbmNlIGlu
IDUgb2YgNSBib290cwo+ICAgdjcuNC1yYzQgKyBwYXRjaCAgICJEYXRhIHRpbWVvdXQsIHN0YXRl
IDMiIG9uY2UgaW4gNSBvZiA1IGJvb3RzCj4gCj4gVHVuaW5nIHN1Y2NlZWRlZCBpbiBhbGwgdGVu
IChwaGFzZSA1OSwgNjkgb3IgNzApLCAzNiB0byA3MCBtcyBhZnRlcgo+IHRoZSBzd2l0Y2ggdG8g
MTk4IE1Iei4gVGhlIHdhcm5pbmcgY29tZXMgMC40IHRvIDIuNSBtcyBiZWZvcmUgdGhlCj4gIlN1
Y2Nlc3NmdWxseSB0dW5lZCIgbGluZSwgYW5kIHRoZXJlIHdlcmUgbm8gb3RoZXIgbW1jIG1lc3Nh
Z2VzLiBTbwo+IHRoZSBwYXRjaCBkb2VzIG5vdCBjaGFuZ2UgdGhpcyB3YXJuaW5nIGhlcmUuCj4g
Cj4gVGhlIG1lc3NhZ2UgcG9pbnRzIHRoZSBzYW1lIHdheSBpbiBhbGwgdGVuIGJvb3RzLiBkd19t
bWMgcHJpbnRzICJEYXRhCj4gdGltZW91dCIgb25seSB3aGVuIHRoZSBkYXRhIGV2ZW50cyBhcmUg
dGhlIG9uZXMgYmVpbmcgd2F0Y2hlZCwgYW5kCj4gc3RhdGUgMyBpcyBTVEFURV9EQVRBX0JVU1ks
IHNvIHRoZSByZXF1ZXN0IGlzIHN0aWxsIG9wZW4gYW5kIHdhaXRpbmcKPiBmb3IgZGF0YS1vdmVy
LiAKCmRydG8gdGltZW91dCwgMTVtcywgaXMgc2FmZSBlbm91Z2ggZm9yIGp1c3Qgb25lIHRpbWUg
dHVuaW5nLiBTbyB0aGlzCm1hdGNoZXMgd2hhdCB5b3Ugc2F3IGhlcmUsIHRoZSByZXF1ZXN0aW5n
IHdhcyBzdGlsbCBnb2luZywgdGhlIE1JTlRTVAp3YXMgZW1wdHksIGFuZCB3YXRjaGRvZyBmaXJl
ZCBvdXQuIFRoZSBzYW1lIGV2ZW50IChhIHR1bmluZyBjb21tYW5kIGlzCmRlY2xhcmVkICJkYXRh
IHRpbWVvdXQiLCBEUlRPIGlzIHN5bnRoZXNpemVkLCB0aGUgdHJhbnNmZXIgZW5kcykgd2hpbGUK
aW4gU1RBVEVfREFUQV9CVVNZIHdpdGggYW4gZW1wdHkgTUlOVFNUUyBhbHJlYWR5IGV4aXN0ZWQg
YmVmb3JlIHRoZQpjZW50cmFsIHdhdGNoZG9nIHNlcmllcy4KClRoZSBvbGQgY29kZSBzeW50aGVz
aXplZCBEUlRPIG9uIHRoYXQgYnJhbmNoIHNpbGVudGx5IChubyBwcmludCkuIFRoZSAKc2VyaWVz
IChzdHJpY3RseSBzcGVha2luZywgZWMwZGIzNzEyMzZlIHdoaWNoIG1vdmVkIERUTyBvbnRvIHRo
ZSBjZW50cmFsCndhdGNoZG9nKSBvbmx5IGFkZGVkIGEgZGV2X3dhcm4sIHNvIGl0IGNoYW5nZWQg
YSBzaWxlbnQgcmVjb3ZlcnkgaW50byBhCnZpc2libGUgd2FybmluZy4KCnN0YXRpYyB2b2lkIGR3
X21jaV9kdG9fdGltZXIoc3RydWN0IHRpbWVyX2xpc3QgKnQpCnsKICAgICAgICAgLi4uCgogICAg
ICAgICBzd2l0Y2ggKGhvc3QtPnN0YXRlKSB7CiAgICAgICAgIGNhc2UgU1RBVEVfU0VORElOR19E
QVRBOgogICAgICAgICBjYXNlIFNUQVRFX0RBVEFfQlVTWToKICAgICAgICAgICAgICAgICBob3N0
LT5kYXRhX3N0YXR1cyA9IFNETU1DX0lOVF9EUlRPOwogICAgICAgICAgICAgICAgIHNldF9iaXQo
RVZFTlRfREFUQV9FUlJPUiwgJmhvc3QtPnBlbmRpbmdfZXZlbnRzKTsKICAgICAgICAgICAgICAg
ICBzZXRfYml0KEVWRU5UX0RBVEFfQ09NUExFVEUsICZob3N0LT5wZW5kaW5nX2V2ZW50cyk7CiAg
ICAgICAgICAgICAgICAgcXVldWVfd29yayhzeXN0ZW1fYmhfd3EsICZob3N0LT5iaF93b3JrKTsK
ICAgICAgICAgICAgICAgICBicmVhazsgLyogPC0gbm8gd2FybmluZzogRFJUTyBzeW50aGVzaXpl
ZCBzaWxlbnRseSAqLwoKICAgICAgICAgLi4uCn0KClNvIGJhc2NpbGx5LCBJIHN1Z2dlc3QgdG8g
Y2hhbmdlIHRoaXMgZGV2X3dhcm4gdG8gZGV2X2RiZy4KCgo+IEZyYW5jZXNjbwo+IAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlw
IG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
