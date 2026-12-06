Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA062606A332
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 08:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KKBxXVGX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOB2bcpd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0n328sZ4lwxZldAq0j5B94qZ8dt4ycbKn21ncRaf03E=; b=KKBxXVGXmK50B4LtjexdtvoqlA
	SgotuMQd0umvp/9A0oefyvhWDkVLOSvKTjF9Tmfp1sLtJHv25egc2anECv4Cj9MXyrBTGORqXBUhL
	wwo0ILS1b8V7vGCFr7LvmprGAbdzhUFbBShOl82hB8HQAmw0PZf7qVqmAMLIlTqo0JkwJ8gxFoLQW
	EUAf8ZGyXqJrB68Dt3AUfYc0IQlLc3L4HWfroSGVHGuOcNOezhUJri3/Jti2T0jaqi7eJKfFDlWKO
	2b3g5ePXrBDD0ocgLrVZWgYqq1oXmfEpJUcmG9QmtAp+OgfBSsJozt5xuQlGmD1P9Nlwbtm8if+Kr
	2P+CnLlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7hg-00000003Phy-17Gp;
	Sun, 06 Dec 2026 08:34:40 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7hc-00000003Pha-3yIt
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 08:34:38 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4fb5d96b3so31469037b3.1
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 00:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546074; cv=none;
        d=google.com; s=arc-20260327;
        b=dbFCHUyoBkwU1clhPKgh4dDrXJ6ns8o/nS3FqBXuC9DXte30Z3LChUS/B9E7svQQg0
         j9sOfYzdqz0Eca97yzCcHHBL7Mg0KzqPA5L/pcQBzF5UwjL5iVMk/PgyilyLJCjpdwkz
         r7TthPAF3wzuuHiQNvWnHJ39Z7I1qLTj4vUuoWw9MYmwbRLbRFCfPnvDrVuh6CgpdK3I
         mGLiqm+kIWeCYkkzg70el2Kvu/M0Ve4f44FWLbgfJ50e1miDQZnsGjtEee7FYWhrClCf
         MqdsrvYcnYCnHM6g3P0m7esfSXGEiQl00YFc6YDxSBj7i6wlbdXx/bX7yd4LuEFT+TT7
         zKTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
        fh=5vvZvevwzUhHkCNLpIzwAHaJM+mAagv0AwTAIH/juCQ=;
        b=o5O+gJoO7Wk29QJHG8PZY8wJjdEERoZYqQmM6GgwI1n1+//zV8XYqijTCSNtjMGSX/
         hpXLnVdY6n7NMI3lqmghxng9qDE8JPRVY8acDBY2tB017cfJceOUj/sCqZvgtlotrUcE
         jq/FTa3II4N9d1LJnhvet61m5RPyj14nc/jEbHRHTDCzvyklSBM0Upj5OpGOVp8mapAr
         4Sgjw5jD3ewycCvqzuUH8l+DpIhJLhzCzZ3MDAk1lfvd0gZtPdcCYHnjSwXSKtu/dfnS
         ezMUeNgIPX382Q4l4Y71SGzphcbuMKNGfhPzQPh7Eq4B60+RVpvN0fSiwDAwjYxZKyiW
         Wfqg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796546074; x=1797150874; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
        b=fOB2bcpd6jfVfrFemBfiRqPJ8AYo5bV9+u0omIHfHcBaTl2vAgoK/XSPnhByfeZnL+
         qjJcrx12VuzGt0dJTTSV+ZwQuEs4S/IPg1FWTA1kflR/nY+BehPiNvjP8K5XgRCnE46P
         ku0lVnQ3c7jyX6FKiLnJmbmDct22KJB56rSsLvYlOhb/eEFs3Y7SeqScofab+YMJQTpe
         iLz8SLqmDzT1xY/kb0+dc40msodBlqwRs6KxTFryeUQLK+T3s2Jhr/rwCey73+OZ5dOc
         D/roIDipg2iOTYouMzfbDK4shzKPgxns2lrJk4VZ4ieQxLeNCWBu6+XNF8pItvxoAc8y
         OYSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546074; x=1797150874;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
        b=fndVUvWHWNARM22OrMKjXfuSuSpNl96esX1TIjdFbMqu/nNEmrJbRXdxuLsJq8ynzX
         DP+Cacz8SnWj5LQ5aHQSR73LYwsAcrZWl5T/3rcVbiHm4mCCw/2bhefj5SmqjB9tF6x7
         RA0abIzj2K0DcBK4f9M+tdpPQfCM62Kqvxg16IDtsikNwS6ZSKI/RHvK3ECdP8jdHooO
         trPsrSz1bcSofS6Kil7B6orPV/697KkSYe4IhQeO4U0od1GCfxJfAkr02mQCtl0GF0xq
         r2RliaH4RBFrpj6srqbF4Ug0XpCILmeSLw1S8TJf80V0MwXN/BoZgCuHwIoaswMT69HQ
         J+iQ==
X-Forwarded-Encrypted: i=1; AL+hErG03ENEBEC+u1Mt7pDHBThLLiAc3nvFfzPMNSNHgVffoifN2UxguyQkvcjR3n3GbDJFJ/l8xCxjx2kevmYtXA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEDlxHnK8pdFtXyWkoDEokh9zyDIZ1yxvpUggEZvtiDTVaq6qHH
	5+Kc8A6wKpU9mZtUu1Ln1c3RnsH6KUWn+dpXFhh+AO29MrEkFoZSanYmh4lBtBwAxwlvzL8d9fq
	qyJzv2Jr5hNjsbJN8p/H3f97uot0kCMg=
X-Gm-Gg: AZFdTZftGOJZ/8Xlg4XmaFzxpYe5LQHbNooodJdJICsNqE5a4sdm4Cxd1HDyFgP0n0w
	acEfFfNdJ+7rIXSE+fBg3ei+aF6t2T7DVOBvmWssNrkR3C8x+UwCyKw2MWoufUoGf7sxG0afQKh
	Ho1E5SpUiwv5UGlCv2EuEHdDGZb9Ldzvz+5ZR+hZ045Snr6pCRMU6UujZvlWmOmJirXCKz47Dqy
	rGeeTO3DtQ8PU3hPANdbGEigUo2x5xvob3MCYr+Ag/UCYSAVKwvLZl7eBdLW7A2HbnH+awPEDXX
	PJTQy4CnD/Av7GR+MWxWZWbg6TqcmpQLzIcUocNIVK/xmG7DpvS9O2r70smeVxOJuCGoAqYWyN7
	O1tbBFRx3ZykwGU+rzhaG5nQKLEKiKt8T6DS1prEsI/C5TW0lt89KWmSZJkbx
X-Received: by 2002:a05:690c:9d:b0:8b4:c1ef:e027 with SMTP id
 00721157ae682-8b5f5d02d27mr45762857b3.9.1796546074576; Sun, 06 Dec 2026
 00:34:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com> <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net> <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
In-Reply-To: <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 17:34:23 +0900
X-Gm-Features: Aa3M54pYZoKLSuyaZ_jgfLG1TFS6837Yg9lJ7V2arGFo1U3EGSOY7-NAaC-Ujbg
Message-ID: <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: phasta@kernel.org
Cc: Tvrtko Ursulin <tursulin@ursulin.net>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	Oded Gabbay <ogabbay@kernel.org>, Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_003437_072281_773D2CD8 
X-CRM114-Status: GOOD (  41.58  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGhpbGlwcCwgVHZydGtvLAoKCkJlZm9yZSBhbnN3ZXJpbmcgaW5saW5lLCBoZXJlIGlzIGhv
dyBJIHNlZSB0aGUgcHJvYmxlbS4gUGxlYXNlIGNvcnJlY3QKbWUgd2hlcmUgSSdtIHdyb25nLgoK
SW4gc2hvcnQ6IHRoZSBlbnRpdHktdG8tc2NoZWR1bGVyIHN0ZXAgaGFzIGRybV9zY2hlZF9waWNr
X2Jlc3QoKSwKYW5kIEkgdGhpbmsgdGhlIGpvYi10by1lbnRpdHkgc3RlcCBuZWVkcyB0aGUgc2Ft
ZSBraW5kIG9mIHNlbGVjdGlvbi4KCjEuIFdoeSB0aGlzIG5lZWQgaXMgbmV3CgotIEdQVXMgc28g
ZmFyOiB0aGUgaGFyZHdhcmUgc3ByZWFkcyB0aGUgd29ya2xvYWQgb2Ygb25lIGpvYiBvdmVyIGl0
cwogIGNvcmVzLCBvciBmaXJtd2FyZSBhc3NpZ25zIHRoZSBqb2JzLiBTbyB0aGUgc29mdHdhcmUg
YWJzdHJhY3Rpb24KICBjb3VsZCBiZSBhcyBzaW1wbGUgYXMgb25lIEZJRk8gcGVyIGNsaWVudCAo
dGhlIGVudGl0eSkgZmVlZGluZyBvbmUKICBzY2hlZHVsZXIuCgotIE5QVXMgbGlrZSByb2NrZXQ6
IHRoZXJlIGFyZSBOIGNvcmVzIGFuZCBub3RoaW5nIGluIGZyb250IG9mIHRoZW0KICB0aGF0IGRp
c3RyaWJ1dGVzIGpvYnMuIE9uZSBqb2IgcnVucyBvbiBvbmUgY29yZS4gU28gc29mdHdhcmUgaGFz
IHRvCiAgc3ByZWFkIHRoZSBqb2JzIG9mIG9uZSBjbGllbnQgb3ZlciB0aGUgTiBjb3JlcywgYW5k
IG9uZSBGSUZPIGNhbid0CiAgZG8gdGhhdC4KCjIuIFdoYXQgZm9sbG93cyBmcm9tIGFuIGVudGl0
eSBiZWluZyBhIEZJRk8KClRoZSBqb2JzIG9mIG9uZSBlbnRpdHkgcnVuIG9uZSBhZnRlciB0aGUg
b3RoZXIuIEZvciBleGFtcGxlLCAzCmluZGVwZW5kZW50IGpvYnMgaW4gb25lIGVudGl0eSBzdGls
bCBydW4gb25lIGF0IGEgdGltZSwgZXZlbiB3aXRoIDMKaWRsZSBjb3Jlcy4KCi0+IE9uZSBlbnRp
dHkgcGVyIGNvcmUgaXMgbmVlZGVkLCBiZWNhdXNlIGpvYnMgdGhhdCBzaG91bGQgcnVuIGluCiAg
IHBhcmFsbGVsIG11c3QgYmUgaW4gZGlmZmVyZW50IGVudGl0aWVzLgoKLT4gRWFjaCBqb2IgdGhl
biBuZWVkcyBhbiBlbnRpdHkgcGlja2VkIGZvciBpdC4gcGlja19iZXN0KCkgY2FuJ3QgZG8KICAg
dGhpczogaXQgYXR0YWNoZXMgYW4gZW50aXR5IHRvIGEgc2NoZWR1bGVyLCBhbmQgcHV0dGluZyBh
IGpvYiBpbnRvCiAgIGFuIGVudGl0eSBoYXBwZW5zIGJlZm9yZSB0aGF0LgoKLT4gVGhlIGVudGl0
eS10by1zY2hlZHVsZXIgbWFwcGluZyBjYW4gdGhlbiBiZSBmaXhlZCAxOjEuIE9uY2UgdGhlIGpv
YnMKICAgYXJlIHNwcmVhZCBvdmVyIHRoZSBlbnRpdGllcywgd2hhdCBydW5zIGluIHBhcmFsbGVs
IGlzIGRlY2lkZWQsIGFuZAogICBub3RoaW5nIGlzIGxlZnQgdG8gcGljay4KClR2cnRrbywgeW91
IHN1Z2dlc3RlZCBnaXZpbmcgYWxsIHNjaGVkdWxlcnMgdG8gYWxsIGVudGl0aWVzIGFuZCBsZXR0
aW5nCmRybV9zY2hlZF9waWNrX2Jlc3QoKSBzcHJlYWQgdGhlbS4KVGhlIGFib3ZlIGlzIHdoeSBJ
IGtlcHQgdGhlbSBmaXhlZCBpbnN0ZWFkLgoKCgpPbiBUaHUsIERlYyAzLCAyMDI2IGF0IDY6MDni
gK9QTSBQaGlsaXBwIFN0YW5uZXIgPHBoYXN0YUBtYWlsYm94Lm9yZz4gd3JvdGU6Cgo+IE9uIFRo
dSwgMjAyNi0xMi0wMyBhdCAxMzoxMiArMDkwMCwgR3lleW91bmcgQmFlayB3cm90ZToKPiA+ID4g
PiBJbiBnZW5lcmFsLCB0aGUgcHJvYmxlbSB3aXRoIHdoeSBhIHNpbmdsZSBlbnRpdHkgZG9lcyBu
b3Qgd29yayByZWFsbHkgaXMKPiA+ID4gPiB0aGF0IGRybV9zY2hlZF9lbnRpdHlfc2VsZWN0X3Jx
KCkgaGFzIHRoaXMgYXJ0aWZpY2lhbCBjb3VwbGluZwo+ID4gPiA+IHByZXZlbnRpbmcgcnVuIHF1
ZXVlIC8gc2NoZWR1bGVyIGNoYW5nZXMgd2hpbGUgdGhlcmUgYXJlIHF1ZXVlZCBvcgo+ID4gPiA+
IGFjdGl2ZSBqb2JzIGluIHRoZSBlbnRpdHkuIEluIHRoZSBpZGVhbCB3b3JsZCBpdCBzaG91bGQg
d29yay4KPiA+ID4KPiA+ID4gU2NyYXRjaCB0aGlzLCBJIGdvdCBjb25mdXNlZCBkdWUgY29udGV4
dCBzd2l0Y2hpbmcuIE9uZSBlbnRpdHkgc2hvdWxkbid0Cj4gPiA+IGV4ZWN1dGUgaW4gcGFyYWxs
ZWwgdG8gaXRzZWxmIGlzIGZ1bmRhbWVudGFsLgo+ID4KPiA+IFllcy4gU28gYW4gZW50aXR5IGFs
b25lIGNhbid0IHJ1biBqb2JzIHRoYXQgZG9uJ3QgZGVwZW5kIG9uIGVhY2ggb3RoZXIKPiA+IGNv
bmN1cnJlbnRseSBvbiB0aGUgY29yZXMgb2YgaGFyZHdhcmUgbGlrZSByb2NrZXQuCj4gPgo+ID4g
SSB0aGluayBkcm1fc2NoZWQgbmVlZHMgYSBuZXcgcXVldWUgb2JqZWN0LCBzZXBhcmF0ZSBmcm9t
IHRoZSBlbnRpdHksCj4gPiB0aGF0IG9yZGVycyBqb2JzIG9ubHkgYnkgdGhlaXIgZGVwZW5kZW5j
aWVzOgo+ID4KPiA+IC0gQW4gZW50aXR5IG9yZGVycyBpdHMgam9icyBpbiB0d28gd2F5czoKPiA+
ICAgMS4gdGhlIGRlcGVuZGVuY3kgZmVuY2VzIG9mIGVhY2ggam9iCj4gPiAgIDIuIHRoZSBvcmRl
ciBpbiB3aGljaCB0aGUgam9icyB3ZXJlIHF1ZXVlZAo+Cj4gSSBkb24ndCB0aGluayB0aGF0J3Mg
YSBmb3JtYWxseSBjb3JyZWN0IGRlc2NyaXB0aW9uLiBqb2JzIHdpdGhpbiBhbgo+IGVudGl0eSBh
cmUgYWx3YXlzIG9yZGVyZWQgYXMgRklGTywgaGVuY2UgcG9pbnQgMiBmcm9tIHlvdXIgbGlzdC4K
Pgo+IERlcGVuZGVuY3kgZmVuY2VzIG1lcmVseSBkZXRlcm1pbmUgd2hpY2ggZW50aXR5IGlzIHJ1
bm5hYmxlLgoKUmlnaHQsIEkgd2FzIHdyb25nLiBUaGUgZGVwZW5kZW5jeSBmZW5jZXMgb25seSBk
ZWNpZGUgd2hldGhlciB0aGUgaGVhZApqb2IgY2FuIGdvLCBhbmQgdGhlIG9yZGVyIGlzIEZJRk8g
b25seS4gVGhlIHN1bW1hcnkgYWJvdmUgc3RhcnRzIGZyb20KdGhpcy4KCj4gPgo+ID4gLSBUaGUg
cHJvYmxlbSBpcyAyLiBCZWNhdXNlIG9mIGl0LCBhIGpvYiB3YWl0cyBmb3IgdGhlIGpvYiBxdWV1
ZWQgYmVmb3JlCj4gPiAgIGl0IGV2ZW4gd2l0aG91dCBhIGRlcGVuZGVuY3ksIHNvIHJvY2tldCBo
YWQgdG8gd29yayBhcm91bmQgaXQgd2l0aCBvbmUKPiA+ICAgZW50aXR5IHBlciBjb3JlLgo+Cj4g
Q2FuIHlvdSBlbGFib3JhdGUgYSBiaXQgbW9yZSBob3cgeW91ciBoYXJkd2FyZSB3b3Jrcy4gU28g
d2hhdCBvdGhlcgo+IGRyaXZlcnMgY2FsbCB0aGVpciByaW5nLCBmb3IgeW91IGNvbnNpc3RzIG9m
IG11bHRpcGxlIGNvcmVzLCBhbmQgZWFjaAo+IGNvcmUgY2FuIHByb2Nlc3MgMSBqb2IgaW4gcGFy
YWxsZWw/CgpUbyBiZSBleGFjdCwgdGhlcmUgaXMgb25lIHJpbmcgKGRybV9ncHVfc2NoZWR1bGVy
KSBwZXIgY29yZS4KQSBjb3JlIHJ1bnMgb25lIGpvYiBhdCBhIHRpbWUsIGFuZCB0aGUgY29yZXMg
cnVuIGluIHBhcmFsbGVsLgpObyBoYXJkd2FyZSBvciBmaXJtd2FyZSBpbiBmcm9udCBvZiB0aGUg
Y29yZXMgZGlzdHJpYnV0ZXMgam9icy4KCj4gSWYgbXkgZGVzY3JpcHRpb24gYWJvdmUgaXMgY29y
cmVjdCwgdGhlbiBpdCB3b3VsZCBzZWVtIHRoYXQgaGF2aW5nIG9uZQo+IGVudGl0eSBwZXIgY29y
ZSBpcyB0aGUgcmlnaHQgdGhpbmcgdG8gZG8uIE9yIGRvIHRoZXkgdGhlbiBub3QgbWF0Y2ggdGhl
Cj4gdXNlcihzcGFjZSkgcXVldWVzPwoKQWdyZWVkLCBvbmUgZW50aXR5IHBlciBjb3JlIGlzIHJp
Z2h0LgoKVGhleSBkb24ndCBtYXRjaCB0aGUgdXNlcnNwYWNlIHF1ZXVlcyAxOjEuIHJvY2tldCBo
YXMgbm8gcXVldWUgb2JqZWN0OwpvbmUgZmQgaXMgb25lIHN1Ym1pc3Npb24gcGF0aC4gVGhhdCBs
ZWF2ZXMgdHdvIHdheXMgdG8gc3ByZWFkIHRoZSBqb2JzCm92ZXIgdGhlIGVudGl0aWVzOgoKMS4g
RXhwb3NlIG9uZSBxdWV1ZSBwZXIgY29yZSB0byB1c2Vyc3BhY2UsIGFuZCB1c2Vyc3BhY2UgcGlj
a3MgYSBxdWV1ZQpmb3IgZWFjaCBqb2IuCjIuIFVzZXJzcGFjZSBzdWJtaXRzIHRvIG9uZSBwYXRo
LCBhbmQgdGhlIGtlcm5lbCBzcHJlYWRzIHRoZSBqb2JzLgoKVGhlIHByb2JsZW0gd2l0aCAxIGlz
IHRoYXQgdXNlcnNwYWNlIGNhbid0IGtub3cgd2hpY2ggY29yZSBpcyBpZGxlLiBUaGUKY29yZXMg
YXJlIHNoYXJlZCBieSBzZXZlcmFsIHByb2Nlc3NlcywgYW5kIG9ubHkgdGhlIGtlcm5lbCBzZWVz
IGFsbCBvZgp0aGUgbG9hZC4KClNvIEkgdGhpbmsgMiBpcyB0aGUgcmlnaHQgYWJzdHJhY3Rpb246
IHVzZXJzcGFjZSBvbmx5IHN1Ym1pdHMgam9icywgYW5kCnRoZSBrZXJuZWwgZGVjaWRlcyB3aGlj
aCBjb3JlIHJ1bnMgdGhlbS4gVGhlIHBhdGNoIEkgc2VudCBkb2VzIHRoaXMuCgo+ID4gLSAxIGNh
biBleHByZXNzIDI6IGlmIGVhY2ggam9iIGRlcGVuZHMgb24gdGhlIHByZXZpb3VzIG9uZSwgd2Ug
Z2V0IDIuCj4gPiAgIFNvIGFuIGludGVyZmFjZSB0aGF0IG9yZGVycyBqb2JzIGJ5IDEgYWxvbmUg
aXMgdGhlIG1vcmUgZ2VuZXJhbCBvbmUuCj4gPgo+ID4gSSBhbHNvIHRoaW5rIGRybV9zY2hlZCBz
aG91bGQgcHJvdmlkZSB0aGlzLCBhcyBvdGhlciBtdWx0aS1jb3JlCj4gPiBhY2NlbGVyYXRvcnMg
bmVlZCB0aGUgc2FtZSAoZS5nLiB0aGUgdGhhbWVzIGRyaXZlcikuIEkgb25seSBkaWQgaXQgaW4K
PiA+IHJvY2tldCB0byBzdGFydCBzbWFsbC4KPiA+Cj4gPiBQbGVhc2UgbGV0IG1lIGtub3cgaWYg
SSBnb3QgYW55dGhpbmcgd3Jvbmcgc28gZmFyLiBPdGhlcndpc2UgSSdsbCBzZW5kCj4gPiBhbiBS
RkMuCj4KPiBkcm1fc2NoZWQgaXMgdW5mb3J0dW5hdGVseSBub3QgYSB2ZXJ5IHN0YWJsZSBjb2Rl
IGJhc2UsIHNvIGlmIHdlIGNhbgo+IGF2b2lkIGEgYmlnIHJld29yayBjb21wbGV0ZWx5IHJlLWNv
bmNlcHR1YWxpemluZyB0aGUgY29uY2VwdCBvZiBhbgo+IGVudGl0eSwgdGhhdCB3b3VsZCBiZSBr
aW5kIG9mIG5pY2UgOigKCkFncmVlZCwgSSBkb24ndCB3YW50IHRvIHRvdWNoIGVudGl0aWVzIG9y
IHJ1bi1xdWV1ZXMuCldoYXQgSSBoYXZlIGluIG1pbmQgbm93IGlzIGEgc21hbGwgbGF5ZXIgb24g
dG9wIG9mIGVudGl0aWVzLAp3aGljaCBob2xkcyBvbmUgZW50aXR5IHBlciBjb3JlIGFuZCBwaWNr
cyBvbmUgZm9yIGVhY2ggam9iLgoKVG8gc3VtIHVwOgp0aGUgcGF0Y2ggSSBzZW50IGltcGxlbWVu
dHMgdGhlIGpvYi10by1lbnRpdHkgc2VsZWN0aW9uIGluc2lkZSByb2NrZXQuCk90aGVyIE4tY29y
ZSBoYXJkd2FyZSB3aXRoIG5vdGhpbmcgZGlzdHJpYnV0aW5nIGpvYnMKbmVlZHMgdGhlIHNhbWUg
bG9naWMsIHNvIEkgdGhpbmsgaXQgaXMgYmV0dGVyIHBsYWNlZCBpbiBkcm1fc2NoZWQuCgpJZiBu
b3RoaW5nIGFib3ZlIGlzIHdyb25nLCBJJ2xsIHNlbmQgYW4gUkZDIGluIHRoaXMgZGlyZWN0aW9u
LgoKLS0gClRoYW5rcywKR3lleW91bmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hp
cEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcm9ja2NoaXAK
