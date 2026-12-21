Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9C2606A332
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 11:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vifw2Vm0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1TzVo4VA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pzixDvwzrwypzRIK+SABjdWJJz+zse0rWorgGDO44k8=; b=Vifw2Vm0USIpRGaF1OgJekxd2m
	O95J2dx9ChVHtO9/W+tFZB16AQUVfuFG7xPaoy258hsQHWhzga9UbO9qMIFys4hzOUK8N8tCrCYJu
	Wn7Cfri1743sCE5Y/YuR8EUpSLK6sHuCn1zCpYZ4eP/jDvJZh0EjiDU0iBvDpl4v+pkrSxvNtufLY
	7lqY0rfdHCkR/iANUFzBWGwzlPE2JOMMYKW6KD2zQgeAW/12v6pDIRnL3mmMZc/hNv8CMMbjXP1zm
	IW0/nF1IsuemjbWnB0vwFMDrzyoShts+ZYCf6wltfsz+AnrQI5VdjthXqOufCb7Sn+ohIbLT/7gUP
	9NmOUEAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbIQ-00000007o6J-0Ki5;
	Mon, 21 Dec 2026 11:11:14 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbIM-00000007o57-2gnf
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 11:11:12 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c598d65ffddso335433666b.2
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 03:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851468; cv=none;
        d=google.com; s=arc-20260327;
        b=IM1FeB6Lh5y8L+WHEpdVTi6VWz6+CmxXDZuAyH3RRMY84Jl+lxAfO/9+Y8sJVwt0bY
         v6vA3ifjBOFf/Y4rxEg6Q4LJgyytDFLZ/O7NljkjiBk1HNwMzO06pLEu0hmDCs9CvqCv
         mWyQTKCeBtbV9cfwgj4/u/dSHkYORvRvpyBJK96nEJtAy8+WvZsqjMblHO9XIVHro71Z
         Nz2BKCSNcUAuvXICJuqSIYIBC4uDznNaGZWoFGdpnvMI1sKFDXludDoTisbsFXDxc79J
         Egm8xqiu9ZtEtcxOT5hNDOgNo8cQSxbaQCbXYs3/39DJ4wy1oxeCigk5RcIlc1e3YKk1
         q1rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        fh=/XC3Jo6Z869VDe/LKd9dDG2RzSlV3wHTzI9Wm5O0s6I=;
        b=lDvFfuhbf3cqAUvKiLuIcZ2NzNojyAzup17WF5kmNHuyENIT+AgOYSzvTHv066Umll
         vFnrCG6DbCfIevIWJiim7mS/4/2u64P+k84zi0t+EKvb5fSqLPcBjAJWqIqAoI0wLZ2G
         U8YsiSFzBHVyo6jLQLzKFS4hlE2dGl1fqfMWkIk+v9QSa/h3XWW1vmswUgScaESWS8C7
         vZIQBc4Hn2p1LsoKDkC4XVhl19RsFfpsKIUQ/Ltf214hxVqKuZFFxrKVFkfo3pqO4Bdo
         FKA9ihyGzfvDYh4aHuL8CTJGRRK4bBqvD75pGJ6WWpNb+pPuc17VBnmMTq/m6fGUDFWg
         5q3g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797851468; x=1798456268; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        b=1TzVo4VAkgK+O2rzCNPVO6xiYK15sr7u1P7um6qYhfxcUHFyJYAeGR1VXP8NPqe3Pq
         t4AT0dnPTvhWjo9vZoY17WLFXEFVvBVyF+Eyr7XB+OFqzUy3UQLpK+LmtxXH8AvYc0oc
         BOZVxBMrRz+HsOXiCu+E7/4rbNmVZBr86l7vzaklmBjNpeHhNp8M5gVjCXZUJL/h6SOg
         lfxFOTtwTDoF3W+1aL6GS27dRu8ppIecK2EOfKYW5fPpLCQn/FUOZho9LovOo4S10yK/
         alB/LvrwmCoPnPx0QsvkIcGgRBR1fjo0XkubYbRB7v5/gP9BVHQerOAshSVFErsU5vst
         wl3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851468; x=1798456268;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        b=hmQSH5Kd6wiSTIM5yT/XWZF/+xpQwOlG4KaRvBHQKVSeRddTQeNLCON+1m4765ui+Z
         Jf492D5rkLSFHAWLOPDYfrbakipI6CMt3wzhb4hqmV6UzMMVLXZoDLTFJu5xz7LNQ5YG
         Irs2VpoAx4b50bOPdwswqcPSnbj5nf/2H04T4qZmSN7QIJTXfV3mLcNBp8TgLzRR+tJi
         zMXO3g/8ognKTjKRvntjzk8RbD4dAWCa8BfxutEpAQJmCTdGWi+4CPraMlg/uari/n8E
         mJexYmWLs/RV8t4HDankuZjJ7d289bgXdoYqmrJm5nA7O6bG4ET4AV7rX7QPDJt2hI84
         JAMg==
X-Forwarded-Encrypted: i=1; AL+hErEg0EkI9C90pmmdwCaR4u7JE3hFjlEOj9d5UnzWLh0uiDAWn4XkeciOMaHwzaMM59wTIIcSkfPP9ecjXwNWsg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHNODasJjGnpGuVTVt8SeZhO/IMpsIpqILQbACyHdQGHaQ7sNRz
	GBkQox2sYbIk7uRqTL9vyyLt4ng06FCODXUCm+bcYiMQT4NpC91iiWVS/bPo8ujXAUUrFpvUS2Y
	KrRsiFMS4bqRpBW29/Nr7Ee40gHLlMglitUJ0AengEA==
X-Gm-Gg: AZFdTZf0xJYgCwYaAw33WKvV/C1KAdChlCh9VogvAv5U4ip7cQf/YxsP7uj93DpgHwm
	cIwFM++KikFYSU8pxiHNg1JCr8E61980vW+9AYc2K7oHQWoSE8Up2lqc0qBpuFqNGDhPimAnykR
	G64rfq/+qSOjx3+LPflT91ybr2RGyMUvnHWsHtA8ZvBbIcVfbBmfYN5CXxaJywA4L0QDoPy7CBc
	Bov3tTQydcZyYKxX5I64FaFj390qAXdp3+/rRYcz5W0BrnTldGAgo92iAClaiV48GwZFqkwdcLX
	xFUXYsXTYflAbcBxWIVTeVslyaJU/NKT98eaejZd2rkeMu+4g84AwhcHnfEi3zrTlCsSQR01mRp
	BmBiLyniPy59/+fidTMflPMYg2QAVQ4XFHQA61qz4hLuxDf9WavMANIqwYSNwceRg28QZmt1OX1
	E+2OUTv4gjWSIF
X-Received: by 2002:a17:907:2d23:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c599c684babmr378661266b.11.1797851468133; Mon, 21 Dec 2026
 03:11:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
 <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com> <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
In-Reply-To: <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 15:10:59 +0400
X-Gm-Features: Aa3M54rVfkq2oASlsvVRIL7f7EMjE2kfxU0zVrZTcQ6xO0sEc3AR1A8SA11Z7CY
Message-ID: <CAKTNdwHCM+xQ885XHnayRF1hm=J79migUtbrAb_PEVNFuKncDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_031110_747827_EAA6D08E 
X-CRM114-Status: GOOD (  24.60  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMjAsIDIwMjYgYXQgMTE6NDHigK9BTSBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNo
ZW5Acm9jay1jaGlwcy5jb20+IHdyb3RlOgo+Cj4gSGkgQWxleHksCj4KPiBPbiAxMi8yMC8yMDI2
IDEyOjI3IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPiA+IEhpIENoYW95aSwKPiA+Cj4gPiBP
biBTYXQsIERlYyAxOSwgMjAyNiBhdCAxMTozM+KAr0FNIENoYW95aSBDaGVuIDxrZXJuZWxAYWly
a3lpLmNvbT4gd3JvdGU6Cj4gPj4KPiA+PiBGcm9tOiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNoZW5A
cm9jay1jaGlwcy5jb20+Cj4gPj4KPiA+PiBBZGQgYSBnZXRfZGNsa19yYXRlKCkgb3BlcmF0aW9u
IHNvIGVhY2ggVk9QMiB2YXJpYW50IGNhbiBjYWxjdWxhdGUKPiA+PiBpdHMgZGNsayByYXRlIHNl
cGFyYXRlbHkgZnJvbSBzZXR1cF9pbnRmX211eCgpLgo+ID4+Cj4gPj4gU2lnbmVkLW9mZi1ieTog
Q2hhb3lpIENoZW4gPGNoYW95aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+ID4+IC0tLQo+ID4+ICBk
cml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuaCB8ICAyICsrCj4gPj4g
IGRyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF92b3AyX3JlZy5jIHwgNDQgKysrKysr
KysrKysrKysrKysrKysrKysrLS0tLQo+ID4+ICAyIGZpbGVzIGNoYW5nZWQsIDQxIGluc2VydGlv
bnMoKyksIDUgZGVsZXRpb25zKC0pCj4gPj4KPiA+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUv
ZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmggYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2No
aXAvcm9ja2NoaXBfZHJtX3ZvcDIuaAo+ID4+IGluZGV4IDFjMmQ3ZDk3YTZjMi4uYTI5MDk4OTZh
YjI4IDEwMDY0NAo+ID4+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9k
cm1fdm9wMi5oCj4gPj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2Ry
bV92b3AyLmgKPiA+PiBAQCAtMjcwLDYgKzI3MCw4IEBAIHN0cnVjdCB2b3AyX3ZpZGVvX3BvcnQg
ewo+ID4+ICAgKiBpbXBsZW1lbnQgdGhlIHByb3BlciBiZWhhdmlvdXIgb2YgZGlmZmVyZW50IHZh
cmlhbnRzLgo+ID4+ICAgKi8KPiA+PiAgc3RydWN0IHZvcDJfb3BzIHsKPiA+PiArICAgICAgIHVu
c2lnbmVkIGxvbmcgKCpnZXRfZGNsa19yYXRlKShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwg
aW50IGVwX2lkLAo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0
cnVjdCBkcm1fY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSk7Cj4gPj4gICAgICAgICB1bnNpZ25lZCBs
b25nICgqc2V0dXBfaW50Zl9tdXgpKHN0cnVjdCB2b3AyX3ZpZGVvX3BvcnQgKnZwLCBpbnQgZXBf
aWQsIHUzMiBwb2xmbGFncyk7Cj4gPj4gICAgICAgICB2b2lkICgqc2V0dXBfYmdfZGx5KShzdHJ1
Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCk7Cj4gPj4gICAgICAgICB2b2lkICgqc2V0dXBfb3Zlcmxh
eSkoc3RydWN0IHZvcDJfdmlkZW9fcG9ydCAqdnApOwo+ID4+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfdm9wMl9yZWcuYyBiL2RyaXZlcnMvZ3B1L2RybS9y
b2NrY2hpcC9yb2NrY2hpcF92b3AyX3JlZy5jCj4gPj4gaW5kZXggYzQ0NjQ4ZTFiYzBkLi5kMTdi
ZmE1NGI1MTYgMTAwNjQ0Cj4gPj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tj
aGlwX3ZvcDJfcmVnLmMKPiA+PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2No
aXBfdm9wMl9yZWcuYwo+ID4+IEBAIC0xNTY0LDEzICsxNTY0LDEzIEBAIHN0YXRpYyB1bnNpZ25l
ZCBsb25nIHJrMzU4OF9jYWxjX2RjbGsodW5zaWduZWQgbG9uZyBjaGlsZF9jbGssIHVuc2lnbmVk
IGxvbmcgbWF4Cj4gPj4gICAqIERTSTogbWlwaV9waXhjbGsgPD0gZGNsa19vdXQgPD0gZGNsa19j
b3JlCj4gPj4gICAqLwo+ID4+ICBzdGF0aWMgdW5zaWduZWQgbG9uZyByazM1ODhfY2FsY19jcnVf
Y2ZnKHN0cnVjdCB2b3AyX3ZpZGVvX3BvcnQgKnZwLCBpbnQgaWQsCj4gPj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2NydGNfc3RhdGUgKmNydGNf
c3RhdGUsCj4gPj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpbnQg
KmRjbGtfY29yZV9kaXYsIGludCAqZGNsa19vdXRfZGl2LAo+ID4+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgaW50ICppZl9waXhjbGtfZGl2LCBpbnQgKmlmX2RjbGtf
ZGl2KQo+ID4+ICB7Cj4gPj4gICAgICAgICBzdHJ1Y3Qgdm9wMiAqdm9wMiA9IHZwLT52b3AyOwo+
ID4+IC0gICAgICAgc3RydWN0IGRybV9jcnRjICpjcnRjID0gJnZwLT5jcnRjOwo+ID4+IC0gICAg
ICAgc3RydWN0IGRybV9kaXNwbGF5X21vZGUgKmFkanVzdGVkX21vZGUgPSAmY3J0Yy0+c3RhdGUt
PmFkanVzdGVkX21vZGU7Cj4gPj4gLSAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAq
dmNzdGF0ZSA9IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Yy0+c3RhdGUpOwo+ID4+ICsgICAg
ICAgc3RydWN0IGRybV9kaXNwbGF5X21vZGUgKmFkanVzdGVkX21vZGUgPSAmY3J0Y19zdGF0ZS0+
YWRqdXN0ZWRfbW9kZTsKPiA+PiArICAgICAgIHN0cnVjdCByb2NrY2hpcF9jcnRjX3N0YXRlICp2
Y3N0YXRlID0gdG9fcm9ja2NoaXBfY3J0Y19zdGF0ZShjcnRjX3N0YXRlKTsKPiA+PiAgICAgICAg
IGludCBvdXRwdXRfbW9kZSA9IHZjc3RhdGUtPm91dHB1dF9tb2RlOwo+ID4+ICAgICAgICAgdW5z
aWduZWQgbG9uZyB2X3BpeGNsayA9IGFkanVzdGVkX21vZGUtPmNydGNfY2xvY2sgKiAxMDAwTEw7
IC8qIHZpZGVvIHRpbWluZyBwaXhjbGsgKi8KPiA+PiAgICAgICAgIHVuc2lnbmVkIGxvbmcgZGNs
a19jb3JlX3JhdGUgPSB2X3BpeGNsayA+PiAyOwo+ID4+IEBAIC0xNjkyLDggKzE2OTIsOCBAQCBz
dGF0aWMgdW5zaWduZWQgbG9uZyByazM1ODhfc2V0X2ludGZfbXV4KHN0cnVjdCB2b3AyX3ZpZGVv
X3BvcnQgKnZwLCBpbnQgaWQsIHUzMgo+ID4+ICAgICAgICAgdW5zaWduZWQgbG9uZyBjbG9jazsK
PiA+PiAgICAgICAgIHUzMiBkaWUsIGRpcCwgZGl2LCB2cF9jbGtfZGl2LCB2YWw7Cj4gPj4KPiA+
PiAtICAgICAgIGNsb2NrID0gcmszNTg4X2NhbGNfY3J1X2NmZyh2cCwgaWQsICZkY2xrX2NvcmVf
ZGl2LCAmZGNsa19vdXRfZGl2LAo+ID4+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICZpZl9waXhjbGtfZGl2LCAmaWZfZGNsa19kaXYpOwo+ID4+ICsgICAgICAgY2xvY2sgPSBy
azM1ODhfY2FsY19jcnVfY2ZnKHZwLCBpZCwgdnAtPmNydGMuc3RhdGUsICZkY2xrX2NvcmVfZGl2
LAo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZkY2xrX291dF9kaXYs
ICZpZl9waXhjbGtfZGl2LCAmaWZfZGNsa19kaXYpOwo+ID4+ICAgICAgICAgaWYgKCFjbG9jaykK
PiA+PiAgICAgICAgICAgICAgICAgcmV0dXJuIDA7Cj4gPj4KPiA+PiBAQCAtMjQ4MywxOSArMjQ4
Myw1MyBAQCBzdGF0aWMgdm9pZCByazM1NzZfdm9wMl9zZXR1cF9iZ19kbHkoc3RydWN0IHZvcDJf
dmlkZW9fcG9ydCAqdnApCj4gPj4gICAgICAgICB2b3AyX3ZwX3dyaXRlKHZwLCBSSzM1NjhfVlBf
UFJFX1NDQU5fSFRJTUlORywgcHJlX3NjYW5fZGx5KTsKPiA+PiAgfQo+ID4+Cj4gPj4gK3N0YXRp
YyB1bnNpZ25lZCBsb25nIHJrMzU2OF9nZXRfZGNsa19yYXRlKHN0cnVjdCB2b3AyX3ZpZGVvX3Bv
cnQgKnZwLCBpbnQgZXBfaWQsCj4gPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgc3RydWN0IGRybV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKQo+ID4+ICt7Cj4gPj4g
KyAgICAgICByZXR1cm4gY3J0Y19zdGF0ZS0+YWRqdXN0ZWRfbW9kZS5jcnRjX2Nsb2NrICogMTAw
MExMOwo+ID4+ICt9Cj4gPj4gKwo+ID4+ICtzdGF0aWMgdW5zaWduZWQgbG9uZyByazM1NzZfZ2V0
X2RjbGtfcmF0ZShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwgaW50IGVwX2lkLAo+ID4+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0Y19z
dGF0ZSAqY3J0Y19zdGF0ZSkKPiA+PiArewo+ID4+ICsgICAgICAgc3RydWN0IGRybV9kaXNwbGF5
X21vZGUgKmFkanVzdGVkX21vZGUgPSAmY3J0Y19zdGF0ZS0+YWRqdXN0ZWRfbW9kZTsKPiA+PiAr
ICAgICAgIHN0cnVjdCByb2NrY2hpcF9jcnRjX3N0YXRlICp2Y3N0YXRlID0gdG9fcm9ja2NoaXBf
Y3J0Y19zdGF0ZShjcnRjX3N0YXRlKTsKPiA+PiArICAgICAgIGludCBkY2xrX2RpdjsKPiA+PiAr
Cj4gPj4gKyAgICAgICBpZiAodmNzdGF0ZS0+b3V0cHV0X21vZGUgPT0gUk9DS0NISVBfT1VUX01P
REVfWVVWNDIwIHx8Cj4gPj4gKyAgICAgICAgICAgYWRqdXN0ZWRfbW9kZS0+Y3J0Y19jbG9jayA+
IDYwMDAwMCkKPiA+PiArICAgICAgICAgICAgICAgZGNsa19kaXYgPSAyOwo+ID4+ICsgICAgICAg
ZWxzZQo+ID4+ICsgICAgICAgICAgICAgICBkY2xrX2RpdiA9IDE7Cj4gPgo+ID4gVGhpcyBsb29r
cyBsaWtlIGEgYmVoYXZpb3IgY2hhbmdlIG9uIFJLMzU3NiAtIHNob3VsZCBpdCBiZSBhIHNlcGFy
YXRlCj4gPiBwYXRjaCwgc28gdGhhdCB0aGlzIG9uZSBjYW4gc3RheSBhcyBhIHB1cmUgcmVmYWN0
b3I/Cj4gPgo+Cj4gT2ggcmVhbGx5PyBJIGp1c3QgY29weSB0aGVzZSBjb2RlIGZyb20gcmszNTc2
X3NldF9pbnRmX211eCgpLCBjb3VsZCB5b3UKPiBwbGVhc2UgcG9pbnQgb3V0IHdoZXJlIHRoZSBk
aWZmZXJlbmNlIGlzPwoKU29ycnksIG15IGJhZCwgaXQncyBwdXJlbHkgYWRkaXRpdmUsIHNvIG5v
IGJlaGF2aW9yIGRpZmZlcmVuY2UgaW4gdGhlCmV4aXN0aW5nIGZ1bmN0aW9uLiBJdCBtaWdodCBi
ZSB3b3J0aCByZXVzaW5nIHRoZSBuZXcgaGVscGVyIGluCnJrMzU3Nl9zZXRfaW50Zl9tdXggdGhv
dWdoLCB0byBlbnN1cmUgdGhhdCB0aGUgdHdvIGlkZW50aWNhbCBjaGVja3MKZG9uJ3QgZHJpZnQg
YXBhcnQuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJv
Y2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
