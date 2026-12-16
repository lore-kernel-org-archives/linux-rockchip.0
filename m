Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F41606A321
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 08:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sNRZg7es;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Y3fiHXmq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nSkIuTKM5NuPaExXHvTJQVjX3o1oFrNJyQvDBoof9HI=; b=sNRZg7es12LchME8HxCqAuD9pn
	kJ9Qf17EOfVGB01gIGFxAWkGCAW3D5FFlZYE4XJN0cJ+UjE6W6eOAj0Tm0fvcqvNoywZd/esqx2sp
	nh5QsisP9YzryEMIVOJWyG1WXbQa8inhmE366SK62taKWxjjwVcXPG1a78l95PAd7D3zomIimNVwb
	O1G3h1HxDcyZiKwaWjKL66REJ3q+3x+jlFi3PllhFbdWBw4vhBqJzICOT5Gqybwu70Zp5Y77eG8iy
	GcTUzEU2+1WbGQ8ODDyQJU/S/BtOJW31CXPBnrFdFrr7qPMiyAcYkIi5xEXllhxSQgqayDV18Sl43
	hOoRzpGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkaK-0000000Cyne-02RA;
	Wed, 16 Dec 2026 08:42:04 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkaI-0000000Cymz-0Lxl
	for linux-rockchip@lists.infradead.org;
	Wed, 16 Dec 2026 08:42:03 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c5588e01920so362451966b.0
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 00:42:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797410520; cv=none;
        d=google.com; s=arc-20260327;
        b=mz2oRRx5dTpGTLNku2VJgKz23EHSn3azbUnYNOZBcWOlstxm9NCNTFdZzXbU6lfOtF
         HSsk1KZmvbrt7lUaokwOk9fDG1SwKQu1/pdddmZzNY2zSt72dBtQfewZGRGGdWxQOs6j
         804syboaq9+CwJy/ZrTV1+MpGq2TuOxoYiQok9HyS0/uF67wIe3UU5KlZgIaTTreWGT/
         0QnJU8RzrLirsxKOSSou48c0jAPIre+ERaPcjqfvjM0+8pJdGZCpbLIT7kaNZppFPati
         88YVz2/TnZ90vnPIPb7EWgxXlrIkphwrdA1yDXuEBebn4DgrX4GLuzoIpQ6LV0yXuTzk
         nuIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        fh=+cL7E6qh23VNLyv8f+oeoSsKa7K0PB8CsUJR+XTyRyY=;
        b=ZIaleEABmQQilr8FXQiMXQ3g22M0ya9DfmMYgzaOlp5aI/gYSWR8hUEjaW8xMXuJAc
         Zw2zjgUEsffRkba3np4IpbDfR9mrHpKjOLPkx5XsHKphv+UweLlsiPQdIzHGXhb//K9C
         +NHKh2ge3ldAKSOPKxb9YbBt48eHPia5RAjEclfKu/Mx3Zk2uCFyIAaPJ4dvMIk1+HtW
         m5e7ibO0OhlBVRxvUr3ZpzRFBP1BGbB3MiJikXUbKbMXRWq1DVkzc9NUrpOoPQ1rkwQs
         2K09JD4tqmjvxZ/XR178WPOC3VQ9q55jkfL3NhsiwvAijgmG74hVbBD9pAKI7Bz7diyV
         I58A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797410520; x=1798015320; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        b=Y3fiHXmqOUFXDJ7WPPUuhdIpvhwHB49DN+BG3XEozr1qPXam796+g3QRDrZHaFwPJp
         XS/Ht3Gdbm/ByoasdPQXvv9Iut9S0B0HW0xIrklWqi36VCznaGtgqGKaXEqBOxbGmQwD
         ExbA1HKq0i5q41mKhvOtXoaH2oigJVwO0AAak9TiL1SXdRtu0nfyaci9VTrADwCClY0a
         2wnm1U4rkpNbkBN67AX5gwb0deRjFUF7J2uV0H8rplDENzLjjmH0nA6XzWCYSz36aqop
         1bTktSDB3ee/9+GFRt056w4xFzJ2JRfYfr5a+GABv+gIPHPWEBRylzVBJD8eWdn/1TRX
         Qtfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410520; x=1798015320;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        b=1Ln0NuK/iuLhT8FAEExNSJrN8ZqakiipcSrRXhOijI+mLOjBA3VDQ4RyLn2t0g+jSt
         HBMfEHwr9jMLvp77JuEL3cprLBYUUIZ3bFOZxi731Z6WU6WRJ2J7D4IR+UJwSJFGuyXb
         oZJX2K/oG0xMn7/JIjshF41GDrVCpnNaoM6KIscCPWVEOggXDzYqmD64pbTECWsKZpOV
         lfFNybf5HvF2MMqn7nmU9466idOuKu/v/1Whert0C/xDU2QT2y6V7/Pe4DxtKkwqQd/E
         kr1qKaYp7cosTEwBCYC/VE+OE0zmYEqCvjlb2pGgxcpxInKTQd+C+ulMvbvjxOztzg9c
         I8PA==
X-Forwarded-Encrypted: i=1; AL+hErGYpiHM/JOLLcKp9oaErME+ItZtXG2NfvC8cAvJjKLN49JSQpqwXVyQTvOCwU9qAa+E1Nbu5sMt5C168DKu/w==@lists.infradead.org
X-Gm-Message-State: AB4q+uE83O4cKY8r3Q2MlGmJ3a8ZCFoTzd7azm4rSwR03SRNAT3IL22v
	mfdWI3vqSi+NgM2l7zF7z1kIWwOEGNRVx8KvuJ0KCmk1UIf4cH8AuS0ohPpPAllYaHwhb2GyK9n
	9XBdaAdynAOrS/MWvxEpWmDkZfs+ykxbn3p3E8e30ZQ==
X-Gm-Gg: AZFdTZcHhRwWPmiugcu8Za/oG9uRhyUjTX0AjmQb0HyNaj4189FWjw+0+K/rU/pUx6C
	rTT8VThBxYkwpSVDQRFCRkf5q8R5C9+cN3kdIO7BsIpPRZelTz6F+dnV9MIGStuyiU0+IgQSXmL
	a7xjj5OBMY1zTd+N6PGTTNoeVFvSKNGhlLkAEC8GM0nkv/IEiIraszThu9SbiApk+n+BxW4mnRv
	9RbiX1NGfw1OPa6skIliJKNPxxlTSiUfjV51lVen7wif5hZ45MlzDe3ZYLDZjlk5P04gspTk6/P
	ckWp43a+AQrOItL7e5aEmIwkfn/Ojq/Y/piylib/+/u8x9d0iQvpga5DFFQvO3giiQ2g9h51Hc+
	mCfE/F0tG+Yh2h2A32pn0ZzHhh2UlOesWIPZ5yEV1rN4ctELZ1T8s2kdA26Zw+W6bMytjd3FKKG
	R38P2Vu2HMb+ksRw==
X-Received: by 2002:a17:907:3f96:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c5675416419mr111372066b.21.1797410519913; Wed, 16 Dec 2026
 00:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com> <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
In-Reply-To: <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:41:49 +0400
X-Gm-Features: Aa3M54qKrqUBqQUXD5wwANSRPvnSuyLbcrfc8zQQkhQb74pWHf9qSgk4ftOXxKk
Message-ID: <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004202_184502_594A081A 
X-CRM114-Status: GOOD (  26.85  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMTI6MzLigK9QTSBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNo
ZW5Acm9jay1jaGlwcy5jb20+IHdyb3RlOgo+Cj4gSGkgQWxleGV5LAo+Cj4gT24gMTIvMTYvMjAy
NiA0OjI0IFBNLCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPiA+IEhpIENoYW95aSwKPiA+Cj4gPiBP
biBUdWUsIERlYyAxNSwgMjAyNiBhdCAzOjQ04oCvUE0gQ2hhb3lpIENoZW4gPGtlcm5lbEBhaXJr
eWkuY29tPiB3cm90ZToKPiA+Pgo+ID4+IEZyb206IENoYW95aSBDaGVuIDxjaGFveWkuY2hlbkBy
b2NrLWNoaXBzLmNvbT4KPiA+Pgo+ID4+IEhETUkgYW5kIERQIGdlbmVyYWxseSByZXF1aXJlIGFu
IGFjY3VyYXRlIHBpeGVsIGNsb2NrLCBvdGhlcndpc2UgaXQKPiA+PiBtYXkgY2F1c2UgZGlzcGxh
eSBnbGl0Y2hlcy4KPiA+Pgo+ID4+IExldCdzIGNoZWNrIGl0IGluIHZvcDJfY3J0Y19hdG9taWNf
Y2hlY2soKS4KPiA+Pgo+ID4+IFNpZ25lZC1vZmYtYnk6IENoYW95aSBDaGVuIDxjaGFveWkuY2hl
bkByb2NrLWNoaXBzLmNvbT4KPiA+PiAtLS0KPiA+PiAgZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlw
L3JvY2tjaGlwX2RybV92b3AyLmMgfCAyOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4g
Pj4gIDEgZmlsZSBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspCj4gPj4KPiA+PiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmMgYi9kcml2ZXJz
L2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuYwo+ID4+IGluZGV4IDc2ZDE1MWI4
YmM1Mi4uMTZjMGU0YWUyNGQxIDEwMDY0NAo+ID4+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2Nr
Y2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5jCj4gPj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tj
aGlwL3JvY2tjaGlwX2RybV92b3AyLmMKPiA+PiBAQCAtMjA1Myw2ICsyMDUzLDMxIEBAIHN0YXRp
YyBpbnQgdm9wMl9jcnRjX2F0b21pY19jaGVja19nYW1tYShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0
ICp2cCwKPiA+PiAgICAgICAgIHJldHVybiAwOwo+ID4+ICB9Cj4gPj4KPiA+PiArc3RhdGljIGlu
dCB2b3AyX2NydGNfYXRvbWljX2NoZWNrX2RjbGsoc3RydWN0IHZvcDJfdmlkZW9fcG9ydCAqdnAs
Cj4gPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1f
Y3J0YyAqY3J0YywKPiA+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
c3RydWN0IGRybV9hdG9taWNfY29tbWl0ICpzdGF0ZSwKPiA+PiArICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGRybV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKQo+
ID4+ICt7Cj4gPj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAqdmNzdGF0ZSA9
IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4gPj4gKyAgICAgICB1bnNpZ25l
ZCBsb25nIHJlcXVlc3RfcmF0ZSwgcm91bmRfcmF0ZTsKPiA+PiArCj4gPj4gKyAgICAgICBpZiAo
Y3J0Y19zdGF0ZS0+YWN0aXZlICYmCj4gPj4gKyAgICAgICAgICAgZHJtX2F0b21pY19jcnRjX25l
ZWRzX21vZGVzZXQoY3J0Y19zdGF0ZSkgJiYKPiA+PiArICAgICAgICAgICAodmNzdGF0ZS0+b3V0
cHV0X3R5cGUgPT0gRFJNX01PREVfQ09OTkVDVE9SX0hETUlBIHx8Cj4gPj4gKyAgICAgICAgICAg
IHZjc3RhdGUtPm91dHB1dF90eXBlID09IERSTV9NT0RFX0NPTk5FQ1RPUl9EaXNwbGF5UG9ydCkp
IHsKPiA+PiArICAgICAgICAgICAgICAgcmVxdWVzdF9yYXRlID0gY3J0Y19zdGF0ZS0+bW9kZS5j
bG9jazsKPiA+PiArICAgICAgICAgICAgICAgcm91bmRfcmF0ZSA9IGNsa19yb3VuZF9yYXRlKHZw
LT5kY2xrLCByZXF1ZXN0X3JhdGUgKiAxMDAwKSAvIDEwMDA7Cj4gPj4gKyAgICAgICAgICAgICAg
IGlmIChyb3VuZF9yYXRlICE9IHJlcXVlc3RfcmF0ZSkgewo+ID4KPiA+IFRoaXMgbG9va3Mgb3Zl
cmx5IHN0cmljdC4gSSdtIHByZXR0eSBzdXJlIHRoZSBWRVNBIHNwZWMgYWxsb3dzIGZvciBhCj4g
PiB+MC41JSB0b2xlcmFuY2UgYXJvdW5kIHRoZSByZXF1ZXN0ZWQgcmF0ZSwgc28gdGhpcyBjaGVj
ayB3aWxsIGZhaWwgb24KPiA+IHBlcmZlY3RseSB3b3JrYWJsZSBwaXhlbCBjbG9ja3MgZm9yIHdl
aXJkIGRpc3BsYXkgbW9kZXMgKGkuZS4gbm90IDU5NCwKPiA+IG5vdCAxMTg4IGJ1dCBzb21lIG9i
c2N1cmUgbm9uLXJvdW5kIHJhdGUgLSBJJ3ZlIHJ1biBpbnRvIGEgbG90IG9mCj4gPiB0aG9zZSB3
aGVuIHNhbXBsaW5nIGEgZG96ZW4gb2YgZGlmZmVyZW50IG1vbml0b3JzIG15IGNvbGxlYWd1ZXMg
aGFkCj4gPiBhY2Nlc3MgdG8pLgo+ID4KPiA+IFNob3VsZCB0aGUgY2hlY2sgYmUgb24gYSByYW5n
ZSBhcm91bmQgdGhlIHJlcXVlc3RlZCByYXRlIGluc3RlYWQ/IEluCj4gPiBteSB0ZXN0aW5nLCB1
cCB0byB+MC4yJSBkZXZpYXRpb24gd29ya2VkIGZpbmUsIGJ1dCBub3QgbmVjZXNzYXJpbHkKPiA+
IDAuNSUuIFRoaXMgaXMgaW1wb3J0YW50IGJlY2F1c2Ugd2Ugb25seSB1c2UgYSB0YWJsZSBsb29r
dXAgZm9yIFBMTAo+ID4gcmF0ZXMgaW4gTGludXgsIGxhY2tpbmcgdGhlIGF1dG9tYXRpYyBwYXJh
bWV0ZXIgY2FsY3VsYXRpb24gdGhhdCB0aGUKPiA+IHZlbmRvciBrZXJuZWwgYW5kIFUtQm9vdCB1
c2UuIFdlIGNhbm5vdCByZWFsaXN0aWNhbGx5IGFudGljaXBhdGUgdGhlCj4gPiBwYXJhbWV0ZXJz
IGZvciBldmVyeSBzaW5nbGUgb2JzY3VyZSBkY2xrIHJhdGUgdGhhdCBldmVyeSBkaXNwbGF5Cj4g
PiB2ZW5kb3IgZGVjaWRlZCB0byBpbmNsdWRlIGluIHRoZWlyIEVESUQuCj4gPgo+Cj4gWWVzLCB0
aGUgY3VycmVudCBpbXBsZW1lbnRhdGlvbiBpcyBzdGlsbCBxdWl0ZSByb3VnaC4gVGhlIG1haW4g
cmVhc29uCj4gSSBkaWQgdGhpcyBpcyB0aGF0IHRoZSBIRE1JIFBMTCBjYW4gYmFzaWNhbGx5IGdl
bmVyYXRlIGFueSBmcmVxdWVuY2llcwo+IHdlIHdhbnQgLiBJIHdpbGwgcmVsYXggdGhlIHJlcXVp
cmVtZW50cyBpbiB0aGUgbmV4dCB2ZXJzaW9uLgoKSERNSSB5ZXMsIGJ1dCBEUCBsZXNzIHNvLCBh
cyBpdCByZWxpZXMgb24gYSBzeXN0ZW0gUExMIGZvciBpdHMgZGNsawpzb3VyY2luZy4gRnVydGhl
cm1vcmUsIG91ciBjdXJyZW50IGRlZmF1bHRzIGxlYXZlIHRoZSBkY2xrIHBhcmVudHMgYXQKYSBz
aGFyZWQgc3lzdGVtIFBMTCByYXRoZXIgdGhhbiBhIGRlZGljYXRlZCBmcmFjdGlvbmFsIFBMTCwg
d2hpY2gKZnVydGhlciBjb21wbGljYXRlcyB0aGluZ3MgZm9yIERQLiBJbiBteSBsb2NhbCBGbGlw
cGVyIHRyZWUgSSdtCnJlcGFyZW50aW5nIFJLMzU3NiBWUDAvVlAxIGRjbGtzIG9udG8gVlBMTC4g
VGhpcyBoYXMgYmVlbiB3b3JraW5nIGZpbmUKZm9yIHNvbWUgbW9udGhzIGluIG91ciB0ZXN0aW5n
LCBzbyBJJ2xsIHByb2JhYmx5IHNlbmQgcGF0Y2hlcyBmb3IgdGhhdAphZnRlciB0aGUgbWVyZ2Ug
d2luZG93ICh0aG91Z2ggSSBjYW4ndCB2b3VjaCBmb3Igb3RoZXIgU29DcykuCgpGb3IgSERNSSBJ
IHdvdWxkIGV4cGVjdCB0aGF0IHRoaXMgY2hlY2sgYWx3YXlzIHBhc3NlcyBhbnl3YXkgLSBkb2Vz
bid0IGl0PwoKQmVzdCByZWdhcmRzLApBbGV4ZXkKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1y
b2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
