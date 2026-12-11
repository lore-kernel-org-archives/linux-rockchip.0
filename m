Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1597606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 09:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0KudA4wg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=jS3bWHzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iEhDIHschrUe/YYe6QMcOWLvNM+FugNqufpqPIlEGGM=; b=0KudA4wgYdwvO/u8dTKUvungPJ
	mwzNFopPz20y2xCczguZnbQc8H+qwFde48EOQ4/b5bcl1bgVtdb/BDk4eS9zypledvSSpwBJwyRi0
	ELhW3vvE8o1WPpvja09emkb5gDvACE6UqqLgaAz2dmXyGAJWo9xNdAnXI0J45ZN/xm3tZgO41S9Hr
	nLASKNjgRsquCBYvNPu8kNYN+HJdFzUCfWnbPnAVcHX5/8t3ptj2N1nb9ARUGa/4fYCIZ/p5Bri8X
	S9RLYrjynUvXiRJwhKOEBJvFEpM7hPXha5Zi11Oi5As1v1IyA1HKAbFM635aF3NA+vw0cz7RkcHmh
	4fDy6gQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe3-000000009Sb-42PG;
	Fri, 11 Dec 2026 09:10:27 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwe0-000000009QH-2th6
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 09:10:27 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c55d67e5a29so65867766b.3
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=K/EQKB+eAZBKGIBc1R77c48CGgQeedGiWO1y20k/aIMvmOMZyCm8sITno5OCOZvO1I
         th1+oYOT/z6EUPYpCVzuZG6tZtHkM0+mN2M0K7xrYda+33EhTCKgqPFU6aIrpflcx/pk
         LEM7UXINJBg5HogXPtifo+VWL+DlySpO24rMmZCSOWl7mLNbuQjirvGp6O4V6FaFFOoR
         Jkakso6kvq/gX2Z4jSXIJG0i7qO2m+V1m6KHiZyM2IZ0JwYTI9K+9srY+b9im2pEhSk6
         Qx/JyY9/L7GwSCnZApG0Zu8VtGUaJ21MeK9CNoqY2jN+1SplZamG1Hhji8Xu2mRs3+vY
         9K5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=hH6X4GJIBrB5acowfodbsJJUj+s2cqwM7dgsxIbODgE=;
        b=XMTTVmz0Yz+fczG/DWC2TYbiL5bIkJBOODfUS7V1G58sGJ35AqaCGhqd+gdEGfPWCo
         gqTQ0DujpqKpu/VpY7uetmmYRN1awsBafqgtFkw8fD9G4vBzL9t6Wl7fTYwP+XurIoFG
         NvodlkL3PnPa2AUgiqH8kj0CtnWtsZXPOxbhcS8JO61McdlF8DJWYatPB2GYgeeUE5Tf
         b+4xtgRTecGLSoOGN0gq8SWtcibzQBsUn6Y+eetu57BCuu03+IQGEa8MxN8r4W+r/LJJ
         7tDKLSRjjssTKMbUcPtLR1A4vLRl7IAHqxTNSx+E1dLCBTwMiehXO2iZaSQOVVYoKzbo
         zMFQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=jS3bWHzs/q2/zV8+9AKGRqqu3Fp2G/LUNyasBFElu1XXQG21kyGcFZ1YbjfP+VI8kn
         AReW2caLfSNAVuRTDzn2SGJcHr3BM/xG8ORojIgnI2Ww3K4bvlxR1/y+e36YmeN1sWrn
         rkfNgm9zC9tnXjy/mfJOioB8ST+XP4QJHP/JJZATozKfC6jLqMXTQ553ftdTjLPvZCkK
         V3qV7IumPX5OL3ivsRFC+UoOIcb1UpsYQwR9O41Kf3qAAOhjpe5a3UjrPdKTuwIQQsJg
         Pyy7wwyN0vkyvV7QVZSd+F1roQ19nL7J2mMaGM5wppDKX7IPHaBk6DDkDJsmXpOibpgL
         13uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=PTj8VoVjUJzv15ANwfos2g2Zl+1gujulaPsax6RUbquy4BBwcpwh3GKc5+bTJBS3Ti
         WIVnsj13dfhs9hbeb97UBpvfAc4bJfNW3qICZkOcLOWIcb/5p5q0t6UkZpzVFkLa32fD
         XkbcpBrn5slRZL80OAL9RdX4WA0Jy9aMFphCTChxweMQw2zp80LbXEjQxoBvB/8p1Spq
         gqrxQyiGt1irP6QKR5ZFOkstCpzjMBMgctF4Jg5OqGyeoF073qMQfxygRy4HNjzp9Wo9
         DevVHS9QwrvuJeljneL2A0XXPory05oXveiqXeKfv0thSXV084quk+Sh/3WU0WRT3GvL
         p3Gg==
X-Forwarded-Encrypted: i=1; AL+hErFmYT+YMJtaT/HDrmORG2PnpmweqFJ6Sf0tjyydROZUcqOlZhfBkUyTqfUSTWEdp+0QfMVW9x5zVDR8t4chTQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHw82fRxndEN6CbbBz4QimsTKFsW2pEx/G6uYEkL/FaPbjzIhVE
	IuKEvRINQZsx9Pk7DONJzHDgYephw8ERv598rnsoMTOxjVk8tlM1TIrjXJ5i42lCRkFD8QdOfX2
	gkLqZ2IrdxP79OGr+HfWu0fNjcRyHFa+6cVJZqLINVg==
X-Gm-Gg: AZFdTZdzJ4inlS74prfQleBcmJ5rLC8ci1mkdalFEdBC3HZg++lh0dTF6PmJ/wOZPh0
	U67rn3nf0c1H18e7J+ESuP4HfhSeU4kYXsVEC9SSGUxdyipJwNhtukngF6rHXj2PZwzONk4ql/V
	xkaB1hZQKQojJbu3ldbXdCd7vR9aAolaUFjAfY7YfHLObuYx+fCNr076oM5FvWKFuCrjGkd58Pg
	HXaMsmporC0+tGMfVLn5HLieMQlO3QCDxefFoa7MN1XaSTFSf/FvYyZ5yBUM/zZSk/R2lbXAUx0
	1LqJ/Xe2gZmdx33jjIWsD83Rmq49dwXWBJW6Rs3JFEwurU0ZJsTuh53wXzzZ3nI7xJDEGBYTxX2
	AD+Ky/JiIRwcbr45WOGOL+uXg2IEVg/9vEeJD1Xo3ZVM3oaDTzHIKccfoR/2f5Giw+GmNC3vjha
	Yl+osckkYIuKvdQGw=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011024_759971_186F70A0 
X-CRM114-Status: GOOD (  24.43  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWF4aW1lLAoKT24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgMTI6NDnigK9QTSBNYXhpbWUgQ2hl
dmFsbGllcgo8bWF4aW1lLmNoZXZhbGxpZXJAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gSGkgQWxl
eGV5LAo+Cj4gT24gMTIvMTAvMjYgMDk6NDIsIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gQ2xv
c2UgYSBydW5uaW5nIGludGVyZmFjZSBvbiBzaHV0ZG93biwgc28gdGhhdCB0aGUgRE1BIHN0b3Bz
IGJlZm9yZQo+ID4ga2V4ZWMgaGFuZHMgaXRzIG1lbW9yeSB0byB0aGUgbmV4dCBrZXJuZWwuIERv
IGl0IGluIGEgaGVscGVyIHNoYXJlZCBieQo+ID4gdGhlIHBsYXRmb3JtIGdsdWUgZHJpdmVycywg
YXMgbm9uZSBvZiB0aGVtIGJ1dCBkd21hYy1zdW44aSBoYXMgYQo+ID4gLnNodXRkb3duIGNhbGxi
YWNrIGFuZCBub3RoaW5nIGVsc2Ugb24gdGhlIHBsYXRmb3JtIGJ1cyBzdG9wcyB0aGUKPiA+IGNv
bnRyb2xsZXI6IHJlY2VpdmVkIGZyYW1lcyBvdGhlcndpc2Uga2VlcCBsYW5kaW5nIGluIGJ1ZmZl
cnMgdGhlIG9sZAo+ID4ga2VybmVsIGhhZCBwb3N0ZWQsIHVudGlsIHRoZSBuZXh0IGtlcm5lbCBw
cm9iZXMgdGhlIGRldmljZSBhbmQgcmVzZXRzCj4gPiBpdC4gTGVhdmUgdGhlIFBDSSBnbHVlIGRy
aXZlcnMgYWxvbmUsIGFzIHRoZSBQQ0kgY29yZSBjbGVhcnMgYnVzCj4gPiBtYXN0ZXJpbmcgYWhl
YWQgb2Yga2V4ZWMuCj4gPgo+ID4gRG9uJ3QgcmVseSBvbiB1c2Vyc3BhY2UgdGFraW5nIHRoZSBp
bnRlcmZhY2UgZG93biBmaXJzdCwgYXMga2V4ZWMtdG9vbHMKPiA+IGRvZXMgYnkgZGVmYXVsdCBi
dXQgbm90IHdpdGggLS1uby1pZmRvd24sIG5vciBhbiBpbml0cmFtZnMgbG9hZGVyIHRoYXQKPiA+
IGlzc3VlcyB0aGUga2V4ZWMgc3lzY2FsbHMgaXRzZWxmOiBvbiBhbiBSSzM1NzYgYm9hcmQgd2l0
aCB0aGUgbGluayB1cAo+ID4gYW5kIExBTiB0cmFmZmljIGZsb3dpbmcsIHRoZSBuZXh0IGtlcm5l
bCB0aGVuIGZhaWxzIHRvIHVucGFjayBpdHMKPiA+IGluaXRyYW1mcyAoIlpTVEQtY29tcHJlc3Nl
ZCBkYXRhIGlzIGNvcnJ1cHQiKSBvciBvb3BzZXMgbGF0ZXIsIHdpdGgKPiA+IGZyYW1lcyBzZW50
IGFmdGVyIHRoZSBoYW5kb3ZlciBmb3VuZCBpbiBpdHMgbWVtb3J5Lgo+ID4KPiA+IExlYXZlIGFu
IGludGVyZmFjZSBhcm1lZCBmb3IgV2FrZS1vbi1MQU4gYWxvbmUgb24gcG93ZXItb2ZmLCBhcyBj
bG9zaW5nCj4gPiBpdCBkZXRhY2hlcyB0aGUgUEhZIGFuZCBhc3NlcnRzIGl0cyByZXNldCwgd2hp
bGUgYSBydW5uaW5nIERNQSBpcwo+ID4gaGFybWxlc3Mgb25jZSB0aGUgcG93ZXIgaXMgY3V0Lgo+
ID4KPiA+IEhvb2sgdGhlIGhlbHBlciB1cCBpbiBldmVyeSBwbGF0Zm9ybSBnbHVlIGRyaXZlciwg
YW5kIGNhbGwgaXQgZnJvbSB0aGUKPiA+IGR3bWFjLXN1bjhpIHNodXRkb3duIGNhbGxiYWNrIGFo
ZWFkIG9mIHRoZSBQSFkgcG93ZXItZG93biB0aGVyZSwgd2hpY2gKPiA+IGxlYXZlcyB0aGUgRE1B
IHJ1bm5pbmcuCj4gPgo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiA+IEZpeGVzOiA0
N2RkN2E1NDBiOGEgKCJuZXQ6IGFkZCBzdXBwb3J0IGZvciBTVE1pY3JvZWxlY3Ryb25pY3MgRXRo
ZXJuZXQgY29udHJvbGxlcnMuIikKPiA+IFN1Z2dlc3RlZC1ieTogTWF4aW1lIENoZXZhbGxpZXIg
PG1heGltZS5jaGV2YWxsaWVyQGJvb3RsaW4uY29tPgo+ID4gU2lnbmVkLW9mZi1ieTogQWxleGV5
IENoYXJrb3YgPGFsY2hhcmtAZmxpcHBlci5uZXQ+Cj4KPiBUaGF0J3MgYmV0dGVyLCB0aGFua3Mu
Cj4KPiBIb3dldmVyIEkgdGhpbmsgd2Ugc2hvdWxkIHNwbGl0IHRoYXQgOgo+Cj4gIC0gU2VuZCB0
byAtbmV0IHRoZSBuZXcgaGVscGVyICsgcm9ja2NoaXAgdXNpbmcgaXQsIGFzIGl0J3MgdGhlIG9u
ZQo+ICAgIHlvdSd2ZSB0ZXN0ZWQgb24uCj4KPiAgLSBBbGwgdGhlIG90aGVyIGdsdWUgY29udmVy
c2lvbnMgc2hvdWxkIGdvIHRvIG5ldC1uZXh0IGluIGEgc2VwYXJhdGUKPiAgICBwYXRjaCAob25j
ZSB0aGlzIG9uZSBpcyBtZXJnZWQgaW4gbmV0LCB0aGVuIG5ldCBtZXJnZWQgaW50byBuZXQtbmV4
dCkuCj4KPiAgICBXZSBjYW4ndCB0ZXN0IG9uIGFsbCB0aGVzZSBhbmQgaGF2aW5nIGFsbCBvZiB0
aGF0IGluIG9uZQo+ICAgIHBhdGNoIHdpbGwgbWFrZSBhIHBvdGVudGlhbCByZXZlcnQgYnJlYWsg
UksgYWdhaW4uCgpTb3VuZHMgZ29vZCwgd2lsbCBkby4gVGhlcmUgYXJlIGFsc28gc29tZSB2YWxp
ZCBzdWdnZXN0aW9ucyBmcm9tClNhc2hpa28sIHNvIEknbGwgcmVzZW5kIHYzIGZvciAtbmV0IHdp
dGggdGhvc2UgZm9sZGVkIGluLCBhbmQgdGhlbgpmb2xsb3cgdXAgd2l0aCBub24tUksgcGxhdGZv
cm1zIHNlcGFyYXRlbHkuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0
CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
