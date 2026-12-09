Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD2606A32D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 14:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08OrEd06;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=gPAmLsN0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q7m5lK8ez9CyJVC1nanGax7lLgB2eJbtaJG5ZIpnIzE=; b=08OrEd062JkQv9neslMcI83Uqm
	hvbW7V51qWLWMJRda2T+JRoOwFAA2fUHaxqwcQvE+ZK/eninsANp8GhDebHCwECtiDuIqtNK6utC6
	oQxZUTIaIZqbPuW/3ySyGjGsDA+OhE6iZnCS/uE0vaA83EjdYo/HGj/RYMc+114U5ccy0G2S0+Acp
	Nne9utywLe8GvoD7uhjL+V8RGBX7b6VtSQ/KjVNfXY5pQFSSJ8hTMhukp+7cV8M8Sxn48qNAFBnhP
	wQa4yuRFcVVoKSmoCJ/CnIAyzuIyLzkMhXWeTsPD9tWdjueTG5DwnMqxL9m62e8Kt+PAYmrtKnhnk
	+AD3eY1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIRp-0000000CE3v-1bcB;
	Wed, 09 Dec 2026 14:15:09 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIRm-0000000CE2q-2XKt
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 14:15:08 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c527383d51eso167380266b.0
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 06:15:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825703; cv=none;
        d=google.com; s=arc-20260327;
        b=VvBCq/0kTMHJUCCDeg4SG+Nvglz8nh8pHVy6yfpK3IygCtmCkVBoRHydpizqGSh+7R
         Hj676x/WWezeGw/ANiGghSuGyYT+8zXzGEzbkH9Gbzo/wbYcUct556ULmsmfxhb24vsT
         ulcXjXPKzy/Mj0kg2HObJTIf+HWO5zdNVMzTNyoif6L7aadkfajcpQYhOfolKgqanOVl
         KC+I41lIYVjbChZgHQ4J+kNbynd7ihx+KoiKhKYbs+hQFCumL4I4IgYRx7LnFN5P5tVs
         TuYynVIMLpbmLBjiAw5M4Ddqwdt/U3WdtAB7PJSAxbcgPoFf3IWkiZLOTpPcwjp9/Gsm
         XvOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        fh=F9cJyEIrwYNDQ4AV3WnVx5+gziUsK+U94bcC1S16BYE=;
        b=k5rUQwALLYW+nY3DUD9r9EI51J+cfECqZ0uL+u496sfSulpheiRisgMC+2hGl1HUQp
         pUGdMlur4i8uT4LkAsomRblUGNibsRpsPd+XGC9MzEzS9gkk5wkF734SzDEQadnr/G02
         T3rTUd7jK2rYwbRFl428+baiPmGUKTPDl403tQ0tNf7Bdk0NeiGf8PWxQ1pGwhYQm/53
         f/+2oh1H3c4E/lzwXp5w1Di+ciSE9fFzJV9kAzCrZMXGR8IBf0SRb9bEBqOT2Yzyjy2f
         +ov6a/fRTo7lEQnR9FzZxuKNC9zz7TjJxrhPznJlQjV8YskqQNp31RngvSTjmRByrOXT
         Nh5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796825703; x=1797430503; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=gPAmLsN0/2szFI5Bju0IwWuhig6PJ5iLebSGuCYs9nCwYaWc6eIhou4z46U8xLXnjI
         b6tmxTFDHgyt6r5RFSS3Gbd0ZWzOsF71EYsYGz4S5XW3xOo31utsyvBTKzlhId6MIi5a
         Yag7s1JsFZB8AV0ERlJt/ppemM5vyuVPFIfdOkXb+3+6BbK+AIE4lHjytiyeXeZ9jt46
         dt5fx0P5YsQXiZVuBDIXSSOrNv5HbHPcPWszcfrgDtThnoLN9O4ALTOSv3n1ic+aB32P
         jjqCiwuQwOYBeR2xSPAjjS3Gpyldnc0+TVzKlBSagel0UnRBFW3BmBnDTMBxH+/N7Fht
         eaQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825703; x=1797430503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJ8+UjIh3VsPDTLnD/h/S6sCdM2mn2f7xnc/HJHCnNs=;
        b=fFVNK+pH7RZzcdBgZx512jEvshziMTYTH8IHrU4z/CK5Z4FdZBNqMVAp794yuE1HVv
         cxIULY5ZBoVr4aHhJ/KwmMNynUpQZsGqFCyvQa2etvc8+5i0y/D+g5dW/oZE6j8T/h98
         pwxK+vFeqSe2gstBEMQ1HyDP8fo+CjQYjbynMfX5pBqA8QtYdOxrn5LoAmR1pCKDbqYj
         VFUi1j1ymkQAf207LZbuKCGUZrOnXn5l9Sy/CkoufwykFVTScIur4/CsR+Mn8Cu9Szgt
         Wm2B/ibz2+jbq7oRy11VTP2i5chlN3Wp5chNoNwUp9JCpCxTYlztr3/lRBgu+Coz+fzl
         WyoQ==
X-Forwarded-Encrypted: i=1; AL+hErH143Do3iXZ/qeDNIL6gsGOm7A/SSbrmGmTaztoQq3C59iKQnpL1u6hEDXgJaNUHHjLL0bj3mt6TzqxduuARg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/kJYRiAATGBZrF3mELu/CN3C9PyzAXoWo0BJucHTEa2ymbyW4L
	7hmP2rhGxLTOwcqzQ719LHQn+Qoi0GIKOtACW65Cdc6AKVcVkCN/jtwJCzgwG+PRsdxn08MXvtk
	lXExGR4v3S/4PmkSYKdycspdP/4iGp6nDLI0gvNwAKQ==
X-Gm-Gg: AZFdTZevL1O3Y/W1qv6/bJxE5NVsuM/zFlXc+8HH9grdTDzVerimSgDltfYBekG/wW3
	11ywGrE0Vn49hxqJJSmzC2UngbfSk4WJX7k/Jx3ixyoBoUUWOS/S3c3jIZWNd/8h4ScGQr9h5Kt
	WJnyc38SoJqq00iC1mQB8IqSNosad5Xg2PAFJXmLxnLpSoR0npnvHAYwvNECdlQp69Hp1ETBnGu
	Zrx5nqh+w10s3b/GhIkKIFVrbR9bBUd5zzriJCmTAndM5TbEstqVOD0pi1NRvgApwBJZKnEVM+w
	ePZ68n7/UTOW4+CkDvn7AmSf2QRzVu5FG0WzVxdcVbOh6SXGYYctrdYPd6monyMIz5Ft+lM1b+Q
	+/A6otTznmvpxGmn8mzp17aGVO/wp882nqyDe2YEPGnu0iZZUw2TJHdXwB+8YuuNheX0LEA==
X-Received: by 2002:a17:906:261a:b0:c4c:9abd:7373 with SMTP id
 a640c23a62f3a-c55770c5d8bmr300556166b.33.1796825702988; Wed, 09 Dec 2026
 06:15:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net> <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
In-Reply-To: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 9 Dec 2026 18:14:51 +0400
X-Gm-Features: Aa3M54of9sFUxbX1vFMv5s3G_yQtKJwhxCryslZI2wdLY9RW5jTFjwEwmXApaSs
Message-ID: <CAKTNdwF7QKfU34QmBvm9Yendab9U0eoetqfO2KbhX9Uh7op3hA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_061506_685909_6EB926FD 
X-CRM114-Status: GOOD (  18.54  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWF4aW1lLAoKT24gV2VkLCBEZWMgOSwgMjAyNiBhdCA1OjUy4oCvUE0gTWF4aW1lIENoZXZh
bGxpZXIKPG1heGltZS5jaGV2YWxsaWVyQGJvb3RsaW4uY29tPiB3cm90ZToKPgo+IEhpIEFsZXhl
eSwKPgo+IE9uIDEyLzkvMjYgMTI6MDcsIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gQ2xvc2Ug
YSBydW5uaW5nIGludGVyZmFjZSBvbiBzaHV0ZG93biwgc28gdGhhdCB0aGUgR01BQyBzdG9wcyBp
dHMKPiA+IHJlY2VpdmUgRE1BIGJlZm9yZSBrZXhlYyBoYW5kcyBpdHMgbWVtb3J5IHRvIHRoZSBu
ZXh0IGtlcm5lbC4gRG8gaXQgaW4KPiA+IHRoZSBnbHVlIGRyaXZlciwgYXMgaXQgbGFja3MgYSAu
c2h1dGRvd24gY2FsbGJhY2sgYW5kIG5vdGhpbmcgZWxzZSBvbgo+ID4gdGhlIHBsYXRmb3JtIGJ1
cyBzdG9wcyB0aGUgY29udHJvbGxlcjogcmVjZWl2ZWQgZnJhbWVzIG90aGVyd2lzZSBrZWVwCj4g
PiBsYW5kaW5nIGluIGJ1ZmZlcnMgdGhlIG9sZCBrZXJuZWwgaGFkIHBvc3RlZCwgdW50aWwgdGhl
IG5leHQga2VybmVsCj4gPiBwcm9iZXMgdGhlIEdNQUMgYW5kIHJlc2V0cyBpdC4KPiA+Cj4gPiBE
b24ndCByZWx5IG9uIHVzZXJzcGFjZSB0YWtpbmcgdGhlIGludGVyZmFjZSBkb3duIGZpcnN0LCBh
cyBrZXhlYy10b29scwo+ID4gZG9lcyBieSBkZWZhdWx0IGJ1dCBub3Qgd2l0aCAtLW5vLWlmZG93
biwgbm9yIGFuIGluaXRyYW1mcyBsb2FkZXIgdGhhdAo+ID4gaXNzdWVzIHRoZSBrZXhlYyBzeXNj
YWxscyBpdHNlbGY6IG9uIGFuIFJLMzU3NiBib2FyZCB3aXRoIHRoZSBsaW5rIHVwCj4gPiBhbmQg
TEFOIHRyYWZmaWMgZmxvd2luZywgdGhlIG5leHQga2VybmVsIHRoZW4gZmFpbHMgdG8gdW5wYWNr
IGl0cwo+ID4gaW5pdHJhbWZzICgiWlNURC1jb21wcmVzc2VkIGRhdGEgaXMgY29ycnVwdCIpIG9y
IG9vcHNlcyBsYXRlciwgd2l0aAo+ID4gZnJhbWVzIHNlbnQgYWZ0ZXIgdGhlIGhhbmRvdmVyIGZv
dW5kIGluIGl0cyBtZW1vcnkuCj4KPiBJJ20gd29uZGVyaW5nIGlmIHdlIHNob3VsZCBnZW5lcmFs
aXplIHRoYXQgZm9yIG90aGVyIHBsYXRmb3JtIGdsdWVzCj4gaW4gc3RtbWFjLCB0aGlzIGlzIGdl
bmVyaWMgZW5vdWdoIHRvIGNvbnNpZGVyIHB1dHRpbmcgdGhhdCBpbnRvCj4gc3RtbWFjX3BsYXRm
b3JtLmMuIExldCdzIGxlYXZlIHRoZSBvdGhlciBidXMgdHlwZXMgYWxvbmUsIGR3bWFjLW1vdG9y
Y29tbQo+IGRvZXMgaXRzIG93biB0aGluZyBmb3IgZXhhbXBsZSwgYnV0IGl0J3Mgb24gUENJLgo+
Cj4gc3VuOGkgaGFzIGEgc2h1dGRvd24sIGl0IHdvdWxkIGNhbGwgdGhlIG5ldyBoZWxwZXIgKyBk
byBpdHMgb3duIHNodXRkb3duCj4gdGhpbmcuCj4KPiBDYW4geW91IGltcGxlbWVudCBpdCB0aGF0
IHdheSA/CgpTdXJlLCBsZXQgbWUgZ2l2ZSBpdCBhIHNob3QuIEkgY2FuIG9ubHkgdGVzdCB0aGUg
Um9ja2NoaXAgcGFydCB0aG91Z2ggOikKCkJlc3QgcmVnYXJkcywKQWxleGV5CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWls
aW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
