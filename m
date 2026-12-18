Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3B9606A32E
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 13:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h5Ms7/DR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=UEphRBK+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w9mNu3sU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2uOIgqHGkhM4J9fp4AOQyFvy1pegQctHNNjjPoAjPPI=; b=h5Ms7/DRgCSo8loTgQ/MgK0b3Y
	ylHxDNY7pSxGi8yUb5vmZ9ce8IwnqHaHy+7ND4H0b6WD+p5tpX2LIC70XKqj3PsiRVSClmcZ7JaDH
	jfW5c6mmTTKNkXO3v6f+cwbLEnQK585sJ5lK6FHPgU4p28hhwQTxK7IWz4cP/whXmTYP39I5hREfj
	sqT6N3WAitgJ6Qd59Dx+ncxLzJ45IIRjMI802FeRJ6AyiIiJwLV1EsCDA4rxXwOSubiSbYTPqH5C2
	50VjQx8myOY7qfLCapr2JNurBtyVSBxthcI9GYkrgSYALSN9vmFobO32K4WD4htH5mh/OmBKYnptb
	7Fvfsvhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY1J-00000002b0A-0mVs;
	Fri, 18 Dec 2026 13:29:13 +0000
Received: from fout-a8-smtp.messagingengine.com ([103.168.172.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY1G-00000002ayw-1H0A
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 13:29:12 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 6338FEC028C
	for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 08:29:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 08:29:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797600544;
	 x=1797686944; bh=2O+u2Nne+t93rmdZoSUq4dAmVOX63YJ1oEbmSj2qAEM=; b=
	UEphRBK+dbSeVPgZw80ACl197ZqkUkOcZ/NwdXDQ/2mXRpxnKwogFz0vQ7jJYMEh
	G/o9ohjR984RTv53U0P6d2xyjp1jaVkmTJgUYBGfB1gRrskO1+lzDrGCFDvXLYw+
	q2egKQQ3QdyqFCibmMsiRrljeu5fYtxT1fKyad/Mqk8f2XqAWQCgnSXyHf/1sh0m
	LmeukziZVM4pXptLmCeMloSPFXohSql4nvo9rZw8O2sPsxucFxWh6ISh8/G+oiRE
	lGlg6Ui+KcXQ6cM5Y0nvb62xyowCF1EqH/wAeT9zlaSJh9KPPeR9qAsxMPdGYuce
	ZKKflMK/DT9wNCAns1MzQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797600544; x=
	1797686944; bh=2O+u2Nne+t93rmdZoSUq4dAmVOX63YJ1oEbmSj2qAEM=; b=w
	9mNu3sUU5urbyXhWf2Ul/PFIQJc94pz3pFHytn5Dl4wG6lc/77fv+4RcXfoj+qRu
	WKxovaRcv4iUxh01rvPDuTdF26s0vdJMqURwf0OxQcCEx84mNspkw8bZVEQofAvF
	rQKhJTknmGDqJMOpCskO3EE3WPyaNt7ijUetH+0BefAuPQuqgOtoD4OS4fhK9o19
	BJgnsV4aEYp82havuvRXZIsX8M9uq+cwUAnwyjT0Gj5+ezZthdBTQ5JMfdNcqjm8
	AOX/Ik6wRiY5xeO/meiNf2Tr/dF2LduXKa3bldvgy8tDzlIiu7+7cju+SmybDgHv
	KZYWRjbzyL6e8p/Mc8UFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797600544; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:woeXggnpzGhrRZA7x27YLeS85NapY1/EpnAv7HtZ7DEVBbK
	6wgPg8/m7fylnU6FfvZj0lben9X+Y+o1xPOuNf2QKx0cyRFmKmkS1WeR4Rg306fw
	XJjTYjBE2R2aYcY0uGoFoaXSNbkqTnZ7LixzhUHJxUU3QrKKUQKwIGrr/2+eXYe1
	18xIfAIfvYeyG8qp+9aLC4hqbrho2ZlD9HB2VY7s/KklCXlrMn63B4tF5yl5NpqV
	DQiOLOYdVHYOwLZ+XaD8tIjZtX/cRiiWbX/i/uiy+xAh+pVhV+12imDg7dmCAdg7
	mARAhBbazUGfytL+J35IrMAbDR02AkoUlOB0gsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kinc9vk9G9o+NX6n+QsGi1WI1uhntffPtgrD4V2LxGM=:bWsZ3Y5fBeY/1HhHZOmPlKATZs5oEBtb6jSZLlLn7tg=;
X-ME-Sender: <xms:HzUlazrR0x3vm_iQHtJHjtu2nZNMlyNbrPyO8X6UEpL8krb3h0z75Q>
    <xme:HzUla-GkTGJuxUqehCrQR_UILBBOaxO7xBhP_WgqDnULYIh2WQXDbLIldfDTSIHxO
    f-QJGR-BQqIBgYchDI8Gb1oOQjCQewY0DE7cG4_zGrsx_VuMqwanwd0>
X-ME-Received: <xmr:HzUla__JEzXXSVOc-FDUl8roruXXVdyLtslXzya_FLx7_Zjbx0UturdNwgFdG9bWgA0T9YIvtZklsMi_IisLonU1M_fRSDA>
X-ME-Proxy-Cause: dmFkZTFXTT5tsP3lF+s3YpWYtgHIoHMU+ZH2rUjZIZzwbFL5lQw4dkndLFKWIvP+XKnRce
    Fd1OXuGFGO3f8BdG5WAcryDRPSneUMuuI1xaC2x8YKVt6xTcr41Q2NlJbyPlcdiqfmQ6h5
    WYobtne42/T1Qn2kySeEvFcdCByYDKghZn0nNwlEM9iB8ve5wO7o7clR5aAPkMGAtwGBb+
    c41zmwl2qon1tpmGMCXILp9MamWSMmx+DkgxgG+vrL2UmLnpgq2lFKykvXKuwyhX5hJlhn
    +gz/4RnnCfuqZs4rWQ+gN9ujRDAI/vU4uoI/QejBf62E7BXta4LgvMzXXpvRZp8x37eka9
    AmOnW7cxQwDyMl5eQ3V+fGTHYc/Xk7PuAZPG6Zgj1z+0pOJl2bBn0RuK7zTgu44HhE9boT
    kkwE5d/kaagcyPVXzVZDt2/oEPL6bD8ct9NKXc6oACD2yuADIApqAJ+yRpUBDrIqYJQzvx
    Y5k1Ryc24tvmB20htsgnOSRD0AJ8J4Ad/YYQUi0K1zGF3uCt6W13J14eSVFVf8ke17LEUT
    l+f4If7gHFUW4ibeBe63oV5LNy4s+zWmnxIdRKydiVyPEUBhMdYF0SbZT1XOhB5lAv+asz
    krQeH83+QlPkb/Yz5UONc3Wq8g0YXJEVvOaXuxxVkcbbIqV9mzl75o/6OyRg
X-ME-Proxy: <xmx:HzUlazTrjRAA7VYuJ06oMwVu5jlTMapGa178d5-_AI3bXooOOtusIQ>
    <xmx:HzUla8rnWJS4OW_LNyMEvX_ZY8Ct_2FzoZHM60qbENUDCUZODv0Iyw>
    <xmx:HzUla4OMBZh34EjBncfS_ak3HEA9zKqspqLNzoWXIo46UUVkIOhi8A>
    <xmx:HzUla6wNsO32Lw3-hoJtFvzjSYi4qtwtrria2vImUv8vhDbkL-ligA>
    <xmx:IDUla_ueIgTdNoKfnyVoMrEjPAdfgT7zP4TWFYtwbZGoXc-BIF9nAo8z>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 08:29:03 -0500 (EST)
Date: Fri, 18 Dec 2026 14:29:00 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Keke Li <keke.li@amlogic.com>,
	Dafna Hirschfeld <dafna@fastmail.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/7] media: rppx1: Drop max_size param from
 rppx1_params()
Message-ID: <20261218132900.GJ1104229@ragnatech.se>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-1-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218-v4l2-isp-resume-v2-1-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052910_597521_2F496B63 
X-CRM114-Status: GOOD (  25.57  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGFuaWVsLAoKVGhhbmtzIGZvciB5b3VyIHdvcmsuCgpPbiAyMDI2LTEyLTE4IDA5OjI2OjE4
ICswMDAwLCBEYW5pZWwgU2NhbGx5IHdyb3RlOgo+IFRoZSBtYXhpbXVtIHNpemUgb2YgdGhlIGJ1
ZmZlciBpcyBjdXJyZW50bHkgcGFzc2VkIGluIGZyb20gdGhlIGNhbGxlcgo+IGJ1dCBpcyBhdmFp
bGFibGUgaW4gcnBweDEtY29uZmlnLmguIEluY2x1ZGUgdGhlIGhlYWRlciBhbmQgZHJvcCB0aGUK
PiBwYXJhbWV0ZXIgZnJvbSB0aGUgZnVuY3Rpb24uCj4gCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVs
IFNjYWxseSA8ZGFuLnNjYWxseUBpZGVhc29uYm9hcmQuY29tPgo+IC0tLQo+IAo+IEkgaG9wZSB0
aGlzIGNoYW5nZSBpcyBvazsgSSdtIG5vdCBmYW1pbGlhciB3aXRoIGZ1dHVyZSBwbGFucyBmb3Ig
dGhlCj4gbGlicmFyeSBkcml2ZXIsIGJ1dCBpdCBsb29rcyBsaWtlIHRoZSBwYXJhbWV0ZXJzIG1h
eCBzaXplIHNob3VsZCBiZQo+IHRoZSBzYW1lIGZvciBhbnkgdXNlciBvZiB0aGUgbGlicmFyeSBh
bmQgdGhhdCBub3QgcGFyYW1ldGlzaW5nIGl0IGlzCj4gb2suCgpJIHRoaW5rIHNvIHRvbywKClJl
dmlld2VkLWJ5OiBOaWtsYXMgU8O2ZGVybHVuZCA8bmlrbGFzLnNvZGVybHVuZCtyZW5lc2FzQHJh
Z25hdGVjaC5zZT4KCj4gCj4gLS0tCj4gCj4gQ2hhbmdlcyBpbiB2MjoKPiAKPiAJLSBOb25lCj4g
LS0tCj4gIGRyaXZlcnMvbWVkaWEvcGxhdGZvcm0vZHJlYW1jaGlwL3JwcHgxL3JwcF9wYXJhbXMu
YyB8IDcgKysrKystLQo+ICBkcml2ZXJzL21lZGlhL3BsYXRmb3JtL3JlbmVzYXMvcmNhci1pc3Av
Y29yZS1pby5jICAgfCAzICstLQo+ICBpbmNsdWRlL21lZGlhL3JwcHgxLmggICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgfCAyICstCj4gIDMgZmlsZXMgY2hhbmdlZCwgNyBpbnNlcnRpb25z
KCspLCA1IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRm
b3JtL2RyZWFtY2hpcC9ycHB4MS9ycHBfcGFyYW1zLmMgYi9kcml2ZXJzL21lZGlhL3BsYXRmb3Jt
L2RyZWFtY2hpcC9ycHB4MS9ycHBfcGFyYW1zLmMKPiBpbmRleCA0NGIwYzJlNjczYjc3Mjc3MWE3
OTQxZWU1OTRlNDU5MzI1MWJmNDU0Li5lOGQyN2NlZjg4MzJhZjI0NzU3OWIzOWFlYzE1Y2JmMmI2
N2YwOWE0IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vZHJlYW1jaGlwL3Jw
cHgxL3JwcF9wYXJhbXMuYwo+ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vZHJlYW1jaGlw
L3JwcHgxL3JwcF9wYXJhbXMuYwo+IEBAIC01LDYgKzUsOCBAQAo+ICAgKiBDb3B5cmlnaHQgKEMp
IDIwMjYgUmFnbmF0ZWNoIEFCCj4gICAqLwo+ICAKPiArI2luY2x1ZGUgPGxpbnV4L21lZGlhL2Ry
ZWFtY2hpcC9ycHB4MS1jb25maWcuaD4KPiArCj4gICNpbmNsdWRlIDxtZWRpYS92NGwyLWlzcC5o
Pgo+ICAjaW5jbHVkZSA8bWVkaWEvdmlkZW9idWYyLXY0bDIuaD4KPiAgCj4gQEAgLTM3LDcgKzM5
LDcgQEAgcnBweDFfZXh0X3BhcmFtc19ibG9ja3NfaW5mb1tdID0gewo+ICAJUlBQWDFfUEFSQU1T
X0JMT0NLX0lORk8oR0FfTVYsIGdhKSwKPiAgfTsKPiAgCj4gLWludCBycHB4MV9wYXJhbXMoc3Ry
dWN0IHJwcHgxICpycHAsIHN0cnVjdCB2YjJfYnVmZmVyICp2Yiwgc2l6ZV90IG1heF9zaXplLAo+
ICtpbnQgcnBweDFfcGFyYW1zKHN0cnVjdCBycHB4MSAqcnBwLCBzdHJ1Y3QgdmIyX2J1ZmZlciAq
dmIsCj4gIAkJIHJwcHgxX3JlZ193cml0ZSB3cml0ZSwgdm9pZCAqcHJpdikKPiAgewo+ICAJc3Ry
dWN0IHZiMl92NGwyX2J1ZmZlciAqdmJ1ZiA9IHRvX3ZiMl92NGwyX2J1ZmZlcih2Yik7Cj4gQEAg
LTQ1LDcgKzQ3LDggQEAgaW50IHJwcHgxX3BhcmFtcyhzdHJ1Y3QgcnBweDEgKnJwcCwgc3RydWN0
IHZiMl9idWZmZXIgKnZiLCBzaXplX3QgbWF4X3NpemUsCj4gIAlzaXplX3QgYmxvY2tfb2Zmc2V0
Owo+ICAJaW50IHJldDsKPiAgCj4gLQlyZXQgPSB2NGwyX2lzcF9wYXJhbXNfdmFsaWRhdGVfYnVm
ZmVyX3NpemUocnBwLT5kZXYsIHZiLCBtYXhfc2l6ZSk7Cj4gKwlyZXQgPSB2NGwyX2lzcF9wYXJh
bXNfdmFsaWRhdGVfYnVmZmVyX3NpemUocnBwLT5kZXYsIHZiLAo+ICsJCQkJdjRsMl9pc3BfYnVm
ZmVyX3NpemUoUlBQWDFfUEFSQU1TX01BWF9TSVpFKSk7Cj4gIAlpZiAocmV0KQo+ICAJCXJldHVy
biByZXQ7Cj4gIAo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3JlbmVzYXMv
cmNhci1pc3AvY29yZS1pby5jIGIvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9yZW5lc2FzL3JjYXIt
aXNwL2NvcmUtaW8uYwo+IGluZGV4IGI2MGI5MWY0M2Q0MmRlZWQxNmM4ZmViMzUyNmJiYjc3YTQz
YjViOTYuLjVlZWE4YzcyMWEyNWEwMWNjNmMwMWFiNDlmZWYwMDFhZTIwNjVhNmIgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9yZW5lc2FzL3JjYXItaXNwL2NvcmUtaW8uYwo+
ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcmVuZXNhcy9yY2FyLWlzcC9jb3JlLWlvLmMK
PiBAQCAtNTM2LDggKzUzNiw3IEBAIHN0YXRpYyBpbnQgcmlzcF9pb19wYXJhbXNfYnVmZmVyX3By
ZXBhcmUoc3RydWN0IHZiMl9idWZmZXIgKnZiKQo+ICAJZGVzYy5jb3VudCA9IDA7Cj4gIAo+ICAJ
LyogRmlsbCBwYXJhbXMgYm9keS4gKi8KPiAtCXJldCA9IHJwcHgxX3BhcmFtcyhpby0+Y29yZS0+
cnBwLCB2YiwgaW8tPmZvcm1hdC5mbXQubWV0YS5idWZmZXJzaXplLAo+IC0JCQkgICByaXNwX2Nv
bmZfZG1hX3ByZXBhcmUsICZkZXNjKTsKPiArCXJldCA9IHJwcHgxX3BhcmFtcyhpby0+Y29yZS0+
cnBwLCB2YiwgcmlzcF9jb25mX2RtYV9wcmVwYXJlLCAmZGVzYyk7Cj4gIAlpZiAocmV0KQo+ICAJ
CXJldHVybiByZXQ7Cj4gIAo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL21lZGlhL3JwcHgxLmggYi9p
bmNsdWRlL21lZGlhL3JwcHgxLmgKPiBpbmRleCAyZTc2MTA0NmRiMzg0YThkZDE3YjFjNjZiYjYy
YzVhYzE0ZGVjOWE5Li5iYjVmOTFmMzE3NGRmNWUyOTk4OGE0ZWMzZmIxZDI5ZjlkYjAxY2E2IDEw
MDY0NAo+IC0tLSBhL2luY2x1ZGUvbWVkaWEvcnBweDEuaAo+ICsrKyBiL2luY2x1ZGUvbWVkaWEv
cnBweDEuaAo+IEBAIC0yOCw3ICsyOCw3IEBAIGludCBycHB4MV9zdG9wKHN0cnVjdCBycHB4MSAq
cnBwKTsKPiAgYm9vbCBycHB4MV9pbnRlcnJ1cHQoc3RydWN0IHJwcHgxICpycHAsIHUzMiAqaXNj
KTsKPiAgCj4gIHR5cGVkZWYgaW50ICgqcnBweDFfcmVnX3dyaXRlKSh2b2lkICpwcml2LCB1MzIg
b2Zmc2V0LCB1MzIgdmFsdWUpOwo+IC1pbnQgcnBweDFfcGFyYW1zKHN0cnVjdCBycHB4MSAqcnBw
LCBzdHJ1Y3QgdmIyX2J1ZmZlciAqdmIsIHNpemVfdCBtYXhfc2l6ZSwKPiAraW50IHJwcHgxX3Bh
cmFtcyhzdHJ1Y3QgcnBweDEgKnJwcCwgc3RydWN0IHZiMl9idWZmZXIgKnZiLAo+ICAJCSBycHB4
MV9yZWdfd3JpdGUgd3JpdGUsIHZvaWQgKnByaXYpOwo+ICAKPiAgdm9pZCBycHB4MV9zdGF0c19m
aWxsX2lzcihzdHJ1Y3QgcnBweDEgKnJwcCwgdTMyIGlzYywgdm9pZCAqYnVmKTsKPiAKPiAtLSAK
PiAyLjQzLjAKPiAKCi0tIApLaW5kIFJlZ2FyZHMsCk5pa2xhcyBTw7ZkZXJsdW5kCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBt
YWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
