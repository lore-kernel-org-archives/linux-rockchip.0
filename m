Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC71606A33F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 13:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCCJxuih;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReSGLzaN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lbCpaXJAhHxB23qMqnPUIyTWNFrK2R2ykbqSDJCwTdc=; b=pCCJxuih9SPISHruqzJKAQ4bHr
	DUNIAOyzc6ama0CvRO3ROnHM+xuGTw0/ts/22gxEZUEdpXLtteMv92URGctmQUmYjl6xUktUL/UCj
	mXYtedqSD49YAfPHANF6+DCz8uGI+PnXS+4qFABNHBMafQXouk2c6KVQSenA5RuS6rdybGY+REfwa
	MeoTlMUEpGNC7goanQMZCGu/K8fysXB8pFRPSuGJwqlcpNQbiSa3uGPYCXR62fD6gDFU6y/h8j9ZD
	8LQSIJLdJtkSmtk7s1bbOuZhdZ3AVVugFcfDB40nDnIBmLFTt3uGi/K1bqWWfpmAYgfENPQiNWY5B
	fJ6ML79g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaC09-00000003anL-0Tkd;
	Sun, 06 Dec 2026 13:10:01 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaC05-00000003amu-3CVm
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 13:09:59 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b4ea3c5afaso16142537b3.1
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 05:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796562596; cv=none;
        d=google.com; s=arc-20260327;
        b=sZbkYuwn5VONXA1tI3oLyU7p+7lM3g8AFnZiw9YnVNvUN5hTGu7vAQbeBfW6swEQJ7
         J1jkZD1LZtttupNhZAezip3br8ItIEEdSyT8IPC0WB98L8+379SAyQ/6BVB408jbKfUq
         kV+zt3Tk9rNQE7zd5UvEuNEv8NHUWgrfzykVKtcqpnsXqggzfDu86VzEjyxi8XfIp8jt
         GSL9YAGohwKGg+Z50TV40SAVBgmut4dgSVub7W/e5CWSdiC8JOM2NQLp2YLalEfiV98d
         nuY7/dYfF1LY7Xms23Ha3rmamy/oxAkmhB185pAjME/+HblPa6Vx+5HBO1cdGoOWiJ7u
         59+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
        fh=1mlfP3sSGm8fOMa83OWl9aZveZRkZCJGWEmSAhByEZA=;
        b=nQsPXb6dSw2wHZ4OZldY/eLVETs/QS2Of/o2quADFX07GyHyVsePYVo26PmQiZr0RW
         W/z7DJwy+iI8npgoVdOx+JaGyoATP3E/YblmMZd1YUs5BwzfZ2vu2Cg++HjvLOfYyjQ6
         elnUb2I6B7f/x3tPhF24IoY1whBc0dpxjqu+48RZDCXbEh5qg1Dw/jdq+7LddXAqZGys
         me2MY97s2tsz2IMo+f6Qw43VTpALX5BhZHTY9wuaBfVf6maNOS/qd9LG40K/f0xq1qPp
         5KIC99P8WeFv+K6tHeO7SYAWJ8DOBlwKAqL1h+9QDroRtUssmOSstXe2h+ernEYTWSDK
         /MUg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562596; x=1797167396; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
        b=ReSGLzaNHhKd1UzMoug9MIPCVEuQm5+T8AyJ06Zgp6beyuIGNMR4OBg90ETMY0Isxm
         BGsHXpJUh+0Q9xYxyGnVIZbpdicdvinXovCHgSTw7+y3J7kZwRK5MSyUyDeI2k1y9GT/
         6qqxStI8ITkhDciOPMEgyifSMAbKagEYlpPky8bz69BDnUPt3N0MvkkVHSodcYHpS9wD
         8k08lLCGN83p3V7TfdcFtofFh/wA/OkT+TIuiRj+aPN0NY/T0nQcvLkY4P1ugNAaBH/4
         +fOaUCoIroxj1FrRT4jCYmmRl0w4qtDsCQkAr03ty+3JQ8XU21wjCT6a+PpYLNLqXZ9F
         SzMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562596; x=1797167396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
        b=iMhGJToZASvKcjTNJXoZSwAYmsdrIVjWp4srtlydXQceT0ZSucRdmZIIMSpnyQ2vRR
         izMNAr7hYuEcXDcBQKSIHrI39zzvmwijtOvdeiUW1vEiNW7GyIUPs/AmYX+wTxaNzB/n
         msx6PAZknNJ1aqbdgGjTJCfCgRCRpp2Km4H1ZbsnvT91RrKJsyj5uhZojaGQhftHJMGV
         Z/g2WSVEmkwuingcZNfn5PWqMxJle3OjZpR1Gy8BIfWfeiOFYGmDla77O7vDrETgzduE
         rVEShW3u24IDSb50qKkvLlS5bye+H3ueCxq4ypQJNCuOInjEE4N1SMucd4Iio/nSdA4W
         ssTA==
X-Forwarded-Encrypted: i=1; AL+hErHcB6RtIeHa46uy1drBmSmMfUi0Dh+WBiKXf6R/ABkTdI8r4ra+UjGjYdrDntC7Rq0NgFJg2ePkOAOioHz2Ag==@lists.infradead.org
X-Gm-Message-State: AB4q+uFDDXgwzQAjOrgAaPDC3KPcxnP0BoTFj+eLZR+w0jTewA1otmFP
	2umrYEnP1y+qqOLvarpDBQk6gUX8zfO+yjSUNGZ/BQoV3OXDelZQ9rfjyqyH0Ygqwyf9JkEA+XH
	aYb8ToL2emLK4AWfvKgiBELLvW3WhT82PXnw1
X-Gm-Gg: AZFdTZfeQWcWoIs6maJ1gYyZN14ZXa/RuUziWZcPmPKrNtb+izWrYClaMW7BRia1jna
	Ab0Eg7UwSoAnwxXctbOS4Uo3+sWxgN8AUzrUb4mZicp2l7j6yQqf5ouv0OWMo7ZmUkAdkzeF5KL
	Fspag/YqTvzK5kIhrRlRAj40mn+3QSZ0lT96zZMm8HzAieK6/BH99xdKqaMMuAkEoACHpxlyrhm
	mU3+6OdOhXFjG9Ic1R1CM5899HSDaXVqwMxHJgazXfFQO/C596PYkjtV2EO3WmaoZXRsRLzsnf7
	j2x/Z2bseYi1iqBpBwb8/J1DGQqUQWrT761L9ALjmvGliLKicwGjWZSBy0rkcfjVUS+k8ODQgp3
	M1rUA13Np8ybS0mi2Xb3x7YS9eN6RY1xPsBCZnyI=
X-Received: by 2002:a05:690c:6101:b0:8b4:cd96:e2dd with SMTP id
 00721157ae682-8b659da80c7mr27749247b3.14.1796562596308; Sun, 06 Dec 2026
 05:09:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206025407.560876-1-sidong.yang@furiosa.ai> <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
In-Reply-To: <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 22:09:45 +0900
X-Gm-Features: Aa3M54qEIbYHxk7GrDWYgfzU9gGZ9qZo14kH9BMjen7W-O_4FCxfE5KShU7O6ac
Message-ID: <CAKbEznvL3igGQQrYLPrEKZaWOudy_mPzXNMt2R8-JtBZgo7UPw@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_050957_813893_331E0950 
X-CRM114-Status: GOOD (  19.56  )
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

T24gU3VuLCBEZWMgNiwgMjAyNiBhdCA5OjI24oCvUE0gR3lleW91bmcgQmFlayA8Z3llOTc2QGdt
YWlsLmNvbT4gd3JvdGU6Cj4KPiBIaSBTaWRvbmcsCj4KPiBPbiBTdW4sIERlYyA2LCAyMDI2IGF0
IDExOjU04oCvQU0gU2lkb25nIFlhbmcgPHNpZG9uZy55YW5nQGZ1cmlvc2EuYWk+IHdyb3RlOgo+
ID4KPiA+IHJvY2tldF9wcm9iZSgpIGluY3JlbWVudHMgcmRldi0+bnVtX2NvcmVzIGJlZm9yZSBy
b2NrZXRfY29yZV9pbml0KCkgaGFzCj4gPiBjYWxsZWQgZHJtX3NjaGVkX2luaXQoKSBmb3IgdGhh
dCBjb3JlLCBhbmQgdGhlIERSTSBkZXZpY2UgaXMgcmVnaXN0ZXJlZAo+ID4gd2hlbiB0aGUgZmly
c3QgY29yZSBwcm9iZXMuIEFuIG9wZW4oKSBkdXJpbmcgdGhlIHByb2JlIG9mIGEgbGF0ZXIgY29y
ZQo+ID4gdGhlcmVmb3JlIHBhc3NlcyBhbiB1bmluaXRpYWxpemVkIHNjaGVkdWxlciB0byBkcm1f
c2NoZWRfZW50aXR5X2luaXQoKS4KPiA+IFRoYXQgaXMgYWNjZXB0ZWQgdG9kYXksIGJ1dCBbMV0g
aXMgZ29pbmcgdG8gcmVqZWN0IGl0IHdpdGggLUVJTlZBTC4KPiA+Cj4gPiByb2NrZXRfam9iX29w
ZW4oKSBhbHNvIHJlYWRzIG51bV9jb3JlcyBzZXBhcmF0ZWx5IGZvciBhbGxvY2F0aW5nIHRoZQo+
ID4gc2NoZWR1bGVyIGxpc3QsIGZvciBmaWxsaW5nIGl0IGFuZCBmb3IgcGFzc2luZyBpdCBvbiwg
d2hpbGUgYSBwcm9iZSBjYW4KPiA+IGNoYW5nZSBpdCBpbiBiZXR3ZWVuLgo+ID4KPiA+IENvdW50
IHRoZSBjb3JlIG9uY2Ugcm9ja2V0X2NvcmVfaW5pdCgpIGhhcyBzdWNjZWVkZWQgYW5kIHJlYWQg
bnVtX2NvcmVzCj4gPiBvbmNlIGluIHJvY2tldF9qb2Jfb3BlbigpLiBBIGZpbGUgdGhhdCBpcyBv
cGVuZWQgd2hpbGUgY29yZXMgYXJlIHN0aWxsCj4gPiBwcm9iaW5nIG9ubHkgZ2V0cyB0aGUgY29y
ZXMgdGhhdCBhcmUgcmVhZHkgYXQgdGhhdCB0aW1lLgo+Cj4gSUlVQywgdGhlIHJvb3QgY2F1c2Ug
aXMgdGhhdCB0aGUgRFJNIGRldmljZSBpcyByZWdpc3RlcmVkIHdoZW4gdGhlCj4gZmlyc3QgY29y
ZSBwcm9iZXMsCj4gc28gaXQgaXMgYWxyZWFkeSBleHBvc2VkIHRvIHVzZXJzcGFjZSB3aGlsZSB0
aGUgcmVtYWluaW5nIGNvcmVzIGFyZQo+IHN0aWxsIHByb2JpbmcuCj4KPiBDb3VsZCB3ZSBpbnN0
ZWFkIGRlZmVyIHRoZSByZWdpc3RyYXRpb24gdW50aWwgYWxsIGNvcmVzIGFyZSByZWFkeT8KPiBU
aGF0IHdvdWxkIHJlbW92ZSB0aGUgd2luZG93IGZvciB0aGUgcmFjZSBhbHRvZ2V0aGVyLAo+IHdp
dGhvdXQgbmVlZGluZyByZWxlYXNlL2FjcXVpcmUgb3IgZXh0cmEgY29uZGl0aW9ucyB0byBtYW5h
Z2UgaXQuCj4KPiBUaGUgY29tcG9uZW50IGZyYW1ld29yayBjYW4gYmUgdXNlZCBmb3IgdGhpcy4K
PiBSb3VnaGx5Ogo+Cj4gY3VycmVudDoKPiAgICAgICAgIHByb2JlKGNvcmUwKSAtPiBkcm1fZGV2
X3JlZ2lzdGVyKCkgLT4gcHJvYmUoY29yZTEpIC0+IHByb2JlKGNvcmUyKQo+Cj4gbmV3Ogo+ICAg
ICAgICAgcHJvYmUoY29yZTApIC0+IHByb2JlKGNvcmUxKSAtPiBwcm9iZShjb3JlMikKPiAgICAg
ICAgICAgICAtPiBhZ2dyZWdhdGUgYmluZCAtPiBkcm1fZGV2X3JlZ2lzdGVyKCkKCkkndmUgc2Vu
dCBhbiBSRkMgcGF0Y2ggYWxvbmcgdGhlc2UgbGluZXM6Cmh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2FsbC8yMDI2MTIwNi1yb2NrZXQtY29tcG9uZW50LXYxLTEtNTdkMzU4NWM2OWZkQGdtYWlsLmNv
bS8KCkFueSBmZWVkYmFjayB3b3VsZCBiZSBhcHByZWNpYXRlZC4KCi0tIApUaGFua3MsCkd5ZXlv
dW5nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tj
aGlwCg==
