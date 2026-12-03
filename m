Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0981A606A336
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 04:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iAWJ1Pdn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFBYiXY1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JIAx4E3ickLVge5qCY81XQjEUu9j5f5Msz52kcGvgXU=; b=iAWJ1PdnncuFV4C6cSbq3b99oa
	nGi+YAAhNvsvwVrFCrCTvF+k1ubXfNxR7h4TlTpQMYHSVMLD56RVpDA3rMxxByHrmUXH0RjMVzLFd
	mwlwR1ktovKdkqKCBQEJWaIlWfoU1saNMSFKaZrKQ+n725l9IlsI7bDa7hHpXKJwXVhepTBsTGfJV
	pTKVpls7cWP80QlPqVS4x2SbFUjKUYU2GJkLQYfCrdGt4JviPV5Wh5fN7h8yMzUTxLy+EFnkq7yof
	iHgaJt7eYlvS3nbzLxBHP7PYb2SN4beN+FveTOZexjJWSyZUUlnMU9n4qRp11oqxW9XILNhnRiS8W
	rH/Aq4gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyBu-0000000DUMI-4AqF;
	Thu, 03 Dec 2026 04:13:06 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyBj-0000000DULH-3Bec
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 04:12:57 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b4cd576f2aso101343937b3.0
        for <linux-rockchip@lists.infradead.org>; Wed, 02 Dec 2026 20:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271174; cv=none;
        d=google.com; s=arc-20260327;
        b=iNffPz3QDGN+4k3oTvOOZLhrGeOkcJBQLp0cXbpAN0UI7WgRWd2+ikKCqoepQ304W3
         hqmxyRMPqJs72pxReiqa4JgXAyw5+bImHhGL4+7WJPfAc7jw4fH/3AfJ49qL3axDY60a
         C4TfiXfXWiAjtoQUue22rgi/6lmb/gqcPmR/MnZ5zoW5b5pR/eau+VsY3Ro2SjzOCEmw
         PxGiWeape2Nz/U2eJ2ZxVBmp9oQUhPKiYt9vGZsO0+WlaJqVIVbBvJGR7WjBGuRn/qqE
         Id33gkmBkNRgefXubdlU/RBnufCufUvV73hFf9CU+APkltEy//Qm0CerfmbKnyC3XGMO
         gp+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
        fh=J89MTqZOBvH06Fa0EdWS+Jskgw6JxFSQCt6dD3YDvPA=;
        b=If0Rp6dV6pbexZvn+cvANplKwf97W9qw1pKeaaY/ZEonhrdZiRIA0N8PedMXDF1H7F
         6fUAYYpfhub1XkYDLryMwQoJ4wuru+6LIi9khrZMWQDino5+cuiDW71FwX25zVm21w4g
         JpKMTqDMpzy1v8Lu80Cg6iZS8p0GJ7+3op575u6Ryfkagvdp+Ylbz/3rBJCDA3RkQ5+8
         /oWwHIBb4kTNa4Uuvl9x4A+owiXvF/6nhXH2rxPvkk1JPCYTRMVZMrQutAFktXKQWpoG
         APb38rOjl49DXZ5xyD89qNmWpgx8idWwf0j1NzcpjSgnWFK8OnzphPLJ60M/fXsBfTdd
         onSA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271174; x=1796875974; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
        b=CFBYiXY1PWFMdzMzBNBxVKppqsQVZ1ZLnusrUZrOC1ej8KkCVPhOa1/KZ/olFN1BRD
         7e5mOFhd8reoBmS7cizGGO2Po32AyLYFRyvoutmkwCy6fvYzI6hXyIM77NWyL2GCBqsx
         WZpKQkXUCYileonb++TdA5dRvQXvEXu8KZzwk43oou23DwRTdw/VTCVwYRvFnKxNdAfB
         C3lkGIAIUpo5g9xvv2PBMJl/tF1K8Pn4OsxO+T00/A/+cfrW/NY3WKThplLoyIemCyyt
         HtlvsMjGb29T1Yagenqsq56FF0+KPP4GiF5baGhltwlDLk6uKD6MxxnVzwbl9AXXX5wd
         y79w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271174; x=1796875974;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7NbEdvodsIqX8R87znW8QJaE4bw4IBd33Ad+5yzbXI=;
        b=ACIpnqhfJS3mkuCnKhy77+Zjendu9DVElD2QS2y7mUW7dw+lgQroL4KxUVf03EAuDv
         3S4wG6SQCfgrCmdohRU91A2kaTDzoNJ4LwJ6jCwpgWKeN981ItSg7CcZrBnU7cfhV6TY
         i1FB3PNgrGWSXRRWltL2VAuZv6T6whlQMzjLb0TKzO6zHXatgee4faHCcrUj0cOwdE+r
         FxJ569mSIQFuPyAq/xjTWwU1SXZlWpCN+dWxI8R0dtNP9l7XDEwlff3LOuWRm8oDz6WR
         KbGYFXu/cgaenLlxktywfeSopA8C96llvniN+TJLn7RmhslCLgT4PI7TPONJ3l23YNsa
         a12Q==
X-Forwarded-Encrypted: i=1; AL+hErFn/tTDX2HapRtFLlPIux1rWQ31fmD7rgUOnGDLf7u9Pawg9uooyrqJwKL/RcV8nbekAz0DZALbgxok+nK48A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+qgLt8ZgY82z3Ju3/D6lm3pC9b5iZp8JpHRVgRsrbyyHx5x6MX
	ASos5uUubyyK7CazlfCmEu9DqvE+IayuA9FdSZxEG7xr/esnZjTlFYQzGXqZQmrTK5PZTBrmbrK
	7ed8d6XyUhBxpU05sXi/e29i2F1KpLyY=
X-Gm-Gg: AZFdTZeNUTRElmCxsFhARGXSQr7RXI4aYVgsI3ipSAi1W1+ortqKulcugynb/YczthO
	MvmMTYyoFgrrrjnbvNTJydF4AqnZPfOm0DoVoFeoSLZ+zFRGtCP1jnjk7WW10UiZHMbEZgmFLmm
	JPXTsMNvzcEOEmXkmt8uIDZH6Txv4PUM2UpgXvJ/utZmVG+g5ErFuXRMtb/ssfxA1n3S7Wnljvy
	02JEg9AEtbXHV4meoEo3itwsyr4sSN2N4RZ7Ga8LUzeH9nLTSn2x9LtlY5+ZZtbrxE6/lj9yyku
	5cs21mM9+WMFegdDqnY2tCgd4l0EN8/K762bKT8Ub5fN8jWSYOak6M6yIv8QNSHA7+ITUXlEwCt
	VRnzUH2j4aWSXNAi88v6Qo5opsWQCwfRhURVnqC0CRmybfe9CiH+mUrvKAyM=
X-Received: by 2002:a05:690e:1c1b:b0:67d:b425:fb83 with SMTP id
 956f58d0204a3-67df43ce37dmr20008098d50.33.1796271174594; Wed, 02 Dec 2026
 20:12:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com> <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
In-Reply-To: <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 3 Dec 2026 13:12:42 +0900
X-Gm-Features: Aa3M54rwF9ZW0O5Dgo9GjVj_bRRMY_agEJuppIcdPpRvH-RTmBiXX7Qm4DME5-0
Message-ID: <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_201255_808191_79CDB08A 
X-CRM114-Status: GOOD (  17.58  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVHZydGtvLAoKT24gVGh1LCBEZWMgMywgMjAyNiBhdCAyOjI34oCvQU0gVHZydGtvIFVyc3Vs
aW4gPHR1cnN1bGluQHVyc3VsaW4ubmV0PiB3cm90ZToKPiA+IFN0cmljdGx5IHNwZWFraW5nIHlv
dSBjb3VsZCBnaXZlIGFsbCBzY2hlZHVsZXJzIHRvIGFsbCBlbnRpdGllcywgcmlnaHQ/Cj4gPiBF
eGlzdGluZyBzY2hlZC0+c2NvcmUgdHJhY2tpbmcgKnNob3VsZCogbWFrZSBzdXJlIGRpZmZlcmVu
dCBlbnRpdGllcwo+ID4gc3VibWl0dGluZyBpbiB0dXJuIGdldCBhc3NpZ24gZGlmZmVyZW50IHNj
aGVkdWxlcnMgdmlhCj4gPiBkcm1fc2NoZWRfcGlja19iZXN0KCkuCj4gPgo+ID4gV2l0aCB0aGF0
IEkgYW0gbm90IHN1cmUgeW91IHdvdWxkIG5lZWQgdG8gY29tcGxpY2F0ZSB0aGluZ3Mgd2l0aCBv
d24KPiA+IHNjaGVkIHNlbGVjdGlvbiBsb2dpYyAtIHNvdW5kcyBsaWtlIGl0IGlzIHBhcnRseSBp
bXBsZW1lbnRpbmcgZGlmZmVyZW50Cj4gPiBkcm1fc2NoZWRfcGlja19iZXN0KCkuCgpJIHRoaW5r
IGRybV9zY2hlZF9waWNrX2Jlc3QoKSBjYW4gcmVwbGFjZSB0aGUgcGFydCB0aGF0IHBpY2tzIHRo
ZQpjb3JlLiBJJ2xsIGxvb2sgaW50byBpdCwgdGhhbmtzLgoKPiA+IEluIGdlbmVyYWwsIHRoZSBw
cm9ibGVtIHdpdGggd2h5IGEgc2luZ2xlIGVudGl0eSBkb2VzIG5vdCB3b3JrIHJlYWxseSBpcwo+
ID4gdGhhdCBkcm1fc2NoZWRfZW50aXR5X3NlbGVjdF9ycSgpIGhhcyB0aGlzIGFydGlmaWNpYWwg
Y291cGxpbmcKPiA+IHByZXZlbnRpbmcgcnVuIHF1ZXVlIC8gc2NoZWR1bGVyIGNoYW5nZXMgd2hp
bGUgdGhlcmUgYXJlIHF1ZXVlZCBvcgo+ID4gYWN0aXZlIGpvYnMgaW4gdGhlIGVudGl0eS4gSW4g
dGhlIGlkZWFsIHdvcmxkIGl0IHNob3VsZCB3b3JrLgo+Cj4gU2NyYXRjaCB0aGlzLCBJIGdvdCBj
b25mdXNlZCBkdWUgY29udGV4dCBzd2l0Y2hpbmcuIE9uZSBlbnRpdHkgc2hvdWxkbid0Cj4gZXhl
Y3V0ZSBpbiBwYXJhbGxlbCB0byBpdHNlbGYgaXMgZnVuZGFtZW50YWwuCgpZZXMuIFNvIGFuIGVu
dGl0eSBhbG9uZSBjYW4ndCBydW4gam9icyB0aGF0IGRvbid0IGRlcGVuZCBvbiBlYWNoIG90aGVy
CmNvbmN1cnJlbnRseSBvbiB0aGUgY29yZXMgb2YgaGFyZHdhcmUgbGlrZSByb2NrZXQuCgpJIHRo
aW5rIGRybV9zY2hlZCBuZWVkcyBhIG5ldyBxdWV1ZSBvYmplY3QsIHNlcGFyYXRlIGZyb20gdGhl
IGVudGl0eSwKdGhhdCBvcmRlcnMgam9icyBvbmx5IGJ5IHRoZWlyIGRlcGVuZGVuY2llczoKCi0g
QW4gZW50aXR5IG9yZGVycyBpdHMgam9icyBpbiB0d28gd2F5czoKICAxLiB0aGUgZGVwZW5kZW5j
eSBmZW5jZXMgb2YgZWFjaCBqb2IKICAyLiB0aGUgb3JkZXIgaW4gd2hpY2ggdGhlIGpvYnMgd2Vy
ZSBxdWV1ZWQKCi0gVGhlIHByb2JsZW0gaXMgMi4gQmVjYXVzZSBvZiBpdCwgYSBqb2Igd2FpdHMg
Zm9yIHRoZSBqb2IgcXVldWVkIGJlZm9yZQogIGl0IGV2ZW4gd2l0aG91dCBhIGRlcGVuZGVuY3ks
IHNvIHJvY2tldCBoYWQgdG8gd29yayBhcm91bmQgaXQgd2l0aCBvbmUKICBlbnRpdHkgcGVyIGNv
cmUuCgotIDEgY2FuIGV4cHJlc3MgMjogaWYgZWFjaCBqb2IgZGVwZW5kcyBvbiB0aGUgcHJldmlv
dXMgb25lLCB3ZSBnZXQgMi4KICBTbyBhbiBpbnRlcmZhY2UgdGhhdCBvcmRlcnMgam9icyBieSAx
IGFsb25lIGlzIHRoZSBtb3JlIGdlbmVyYWwgb25lLgoKSSBhbHNvIHRoaW5rIGRybV9zY2hlZCBz
aG91bGQgcHJvdmlkZSB0aGlzLCBhcyBvdGhlciBtdWx0aS1jb3JlCmFjY2VsZXJhdG9ycyBuZWVk
IHRoZSBzYW1lIChlLmcuIHRoZSB0aGFtZXMgZHJpdmVyKS4gSSBvbmx5IGRpZCBpdCBpbgpyb2Nr
ZXQgdG8gc3RhcnQgc21hbGwuCgpQbGVhc2UgbGV0IG1lIGtub3cgaWYgSSBnb3QgYW55dGhpbmcg
d3Jvbmcgc28gZmFyLiBPdGhlcndpc2UgSSdsbCBzZW5kCmFuIFJGQy4KCi0tIApUaGFua3MsCkd5
ZXlvdW5nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJv
Y2tjaGlwCg==
