Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EEE606A329
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 12:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xnBzUwaD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=1Fxl5bnW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2zoJVJXSUp4h7GOziu3Nw287+8WRWb6cHl7AUSeaJYg=; b=xnBzUwaDFbiRnrYhw6q+U3G4NX
	SFU1GwWRJXFfu1RBRlWsWJy79wVU1nHr2aqq3XAY44iviIyUkUv+tp2opu8aoo0JeSA3L+P/Dm2kC
	HWizHDTOQTIR5s29MCWf2nI6B3PQPEPR/OxJfmV1/odZkeG1pjmRyQlXFvg/vx41dQjd24UA7qATe
	0Q2NHWlXva2flNINV57sJgLXqenhxRBaeAchz1JhgOYLQsC5n/Mp1bUUEqYHpb3IOf5alS5JWsf+9
	L3/Qo7FROKBcbAQ+CQN7DBQGMlDvFJenzGWfPNG8MdTcW9o77ztG3umcaTaGMUiSlDGf0vtfEjJqC
	Ez+mBTOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMxg-00000007lmr-3zoh;
	Tue, 01 Dec 2026 12:27:56 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMxc-00000007lmK-19KF;
	Tue, 01 Dec 2026 12:27:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=rkPZN59no/NeGAesJJjwgWm6a9rlIii9b6JDu9QpUNg=; b=1Fxl5bnWe9WEXLqKjmBcOqjPdB
	nfTuIVwW9/uGl19rh/rY1WETcD4GWTanT8+qdlYvTPAkftN739CU3Ur0LNkZJnoiGASncIvUNxgr3
	pKpWQ0MYh+DJeWl9Wbm0O8uxWGs71APC7Z+MiuuxN85cB6f+ayAkOkrk3zQ3qbqmJ7yEFG1cIFg3F
	hfJNGWXayT7LpS1It41XTRstfxO5goQqCVSi8412SAQ9z/on4/s13Ce9oSw1s32zcy7T1ANwh1Lzf
	TxtKE5IdFwQqn6+5WSPDjCSyWQGe4444aLZnemUxXPm34HvwLjKPxXdStICiBpMWJVywQvC7r8LJv
	HKldEi0Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Tobias Merkens <tobias@merkens.bayern>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-mmc@vger.kernel.org
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi
 R2S
Date: Tue, 01 Dec 2026 13:27:49 +0100
Message-ID: <GoQZw9l_R8OZisfbH_rLmg@sntech.de>
In-Reply-To: <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
References: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
 <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_042752_331970_C24A8327 
X-CRM114-Status: UNSURE (   8.99  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGV5IFRvYmlhcywKCkFtIERpZW5zdGFnLCAxLiBEZXplbWJlciAyMDI2LCAxMTo1NToyOSBNaXR0
ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVpdCBzY2hyaWViIFRvYmlhcyBNZXJrZW5zOgo+IEhleSBI
ZWlrbywKPiAKPiBUaGFua3MgZm9yIHRoZSBxdWljayByZXNwb25zZS4KPiBJIGhhdmUgYSBsb29r
IGF0IG15IG1haWxlciBhbmQgYWxzbyB0cnlpbmcgdG8gZ2V0IGEgc2hvcnRlciBjb21taXQgTWVz
c2FnZSBieSBteSBzZWxmLiAKPiBUaGVuIGkgd291bGQgc3VibWl0IGEgcGF0Y2ggYWdhaW4gYnV0
IGZvciB0aGUgcmszMzI4LmR0c2kgCj4gCj4gc29ycnkgZm9yIHRoZSBpbmNvbnZlbmllbmNlLCBm
aXJzdCB0aW1lIGdldHRpbmcgYWxsIHRoaW5rcyB0b2dldGhlci4KCm5vIHdvcnJpZXMsIGV2ZXJ5
Ym9keSBzdGFydGVkIHNvbWV3aGVyZSAtIHRoZSBsZWFybmluZyBpcyB0aGUgaW1wb3J0YW50CnBh
cnQgOi0pIC4KClRoZSBtYWlsZXIgcHJvYmxlbSBpcyBkdWUgdG8gdGhlIGFtYXpvbiBtYWlsZXIg
bWFuZ2xpbmcgbWVzc2FnZS1pZHMuCgpJLmUuIHRoaXMgcGF0Y2ggaXRzZWxmIHNheXMgKHByb2Jh
Ymx5IGNvcnJlY3RseSkKSW4tUmVwbHktVG86IDwyMDI2MTEzMDE3NDU1MC4yMzA0LTEtdG9iaWFz
QG1lcmtlbnMuYmF5ZXJuPgoKd2hpbGUgYW1hem9uIG1hbmdsZWQgdGhlIG1lc3NhZ2UtaWQgb2Yg
dGhlIGNvdmVyLWxldHRlciB0bzoKTWVzc2FnZS1JRDogPDAxMDIwMWEyMmQ5MGNkYWUtN2QyMTBk
MjYtZWY4Yy00MzI2LWI2YTMtYzFiOWRiNWU1M2IzLTAwMDAwMEBldS13ZXN0LTEuYW1hem9uc2Vz
LmNvbT4KCmhlbmNlIHRocmVhZGluZyBicmVha3MuCgpiNCBbMF0gaGFzIGEgd2ViLXN1Ym1pc3Np
b24gdGhpbmd5LCB3aGljaCBwcmV2ZW50cyB0aGF0IG1hbmdsaW5nIGFsdG9nZXRoZXIuCgoKSGVp
a28KCgoKClswXSBodHRwczovL2I0LmRvY3Mua2VybmVsLm9yZy9lbi9sYXRlc3QvY29udHJpYnV0
b3Ivc2VuZC5odG1sCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcm9ja2NoaXAK
