Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD87606A335
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 14:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jCNa0f+/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcPCtYLW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y8NaNpjHOFVaSTqwaxeQZ1Yq+9jq0hDkg6V5vDNKrFw=; b=jCNa0f+/fIyEGc+G0KzeIGATfv
	IA4qz0C+uOxGiFgublO8/mqQN4jlaRFHIJhFd3raGOyire+lXuhuNstRjVyk8AAU34bjnw5ko+1It
	olFaGoTTRpqmvRWkitbUhrh9nuNRwV1hvBdI+bH96kIibAJ5Sa6Ve95TR0Dd4qtyjff0mmnZR6zgt
	sB8qwLJenuL/znwnJroCzP6/ChbR6vhn8xMILH16M10AM2GzHqf/QI6KPYdg9+Qp3LW/i7vGgMXgZ
	EVmcaxOTBvlCKiJGpqfIyslT+0O+/GayWAmqCmmZ+hq+L/LKXKhbd/O1a2/Miyby3rCtzTIy0Ou8A
	TspjymRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDAx-00000003emi-22MZ;
	Sun, 06 Dec 2026 14:25:15 +0000
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDAt-00000003em1-4248
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 14:25:13 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b51389f58cso24197027b3.3
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 06:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567110; cv=none;
        d=google.com; s=arc-20260327;
        b=DcNi+AqWuadgaLEYabDnccJ4IAr0EbJzzjs3fWqfee7yBSiGHxSa4R0QUofuvSbD/U
         BT2JbiJ18jum4G9nKtlTyAM8usGoItwNfBMRvKJYU/jWvKfacU0rDUngvitLqmu26cKp
         hmazkVYC3VXcllRPkRY5vG+jEOhsoOYeSj3IfxT8L0TmuUAH8JBNp1dGOEiiROWO7Vjf
         3QmUogQtdUvTMGywUlDezyWc+OviU0WLfSnKYLlDI+OseOq4oIs2inCuDl8fHCJk8ahf
         KifI1GtSAyfW7CvQoX+/DTDFWLjDNc8hqW6aYKxiIaO/mKuXKI3o8bhvK8qVT7zi2gzG
         3a9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
        fh=jHSuJwxUQsv/9LSCYRiQaI3eDeIy/GP3/tl+48AgWrQ=;
        b=X3FdHKDfxQiNPIKSydHoM8VQdHalj1/FQ0oZPvYD6GVXmShWKM6XSwFuxAN1qdFi7B
         AVId1yAR+m+qrK5kKQPHsPk3up7hUg93hFnKwGyF/9VfB2xvfSZyaOww9SSreQxduZTe
         Yl0Kudl0lRJ2q0MdMyTqJZlgFeFwEpHz9TkozugShJ4sCrZifLaqeblO+DrPf8NfKVjI
         1xCOvsZ4k2zlALRkOXA2HUK5bnvwJx1OVgqnipQvXOEich3LgUBZVFf404kW0Gh3skVe
         ewdn5YkUhH+wT72DlkX80YIcFJIcg6a4AXqul0Ziv5sdRPdIwqlPreiQirWsLp+3BOYa
         503A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567110; x=1797171910; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
        b=wcPCtYLWkMj4H62k4BTbV1VOK7JChKHWuaT1RXDUyYl0GnN4l3SGgjIsn74s04tA4z
         vnsNiE2isCAxlwHeJhtDz/hr0BU9nRBqyemvB0oIBx9tVgNSJnR9cCWl6CUUq9eUDi6V
         HPVGQgtXytjkkyj0dFSBCzgmV2zfzVAkitYt4WXGYPLdmUYi+lWenZ9AUylAtT0i5ZWu
         fF0L2bZVJTkHD9yMo2maUPoddJt47bO52DZbIMrixXnOcBSf6bb1/2D/qS/Hp9bQxyDv
         tFbsFFq6jCQXr5I1lXBVjIPmuNhnNht+r2NmWKwi8LCt8NYDjzRRqryalE4dozpVYysH
         C3Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567110; x=1797171910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
        b=YwV0K6IDyrLomGfTi9kDVUhHRgdRIHWaJ5voChFecR64hsvc4Hpcn1Xq6TbmzxdDGi
         czp6fDNTkgPFr0bIcpE75YZJBevCLu4gv0HWSELFGW+01tGLpYNEW4/XKsQowu/DNFaf
         Fzmvg7Whewu6N8XQtCxaky08Qsm4LNq63EI4QaTUVZ3Ntmj2tt0rdz3EG5itB1OBoMtN
         RqN2JljsH4wZdU62zK44pQuv1e1gP+JuX/iUtCLG5Eleu9nSxlay5Xz2WAKmoov3Fb+l
         eIy1CaBv9mefdsmcoEHwSSrSXHhU7ddy6quPMsKVfQUKf6xj2c02rRFNsBd9LaWvYaX4
         NXSA==
X-Forwarded-Encrypted: i=1; AL+hErFHwj2mM8iSELNSKKtvcL48vc07D2uqAL+Obl7rG86gC93HjWO3/YliCD4Qphs6yNB8r+/X4c7ykF6WCbloyg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGACSmbZ4Ss9XqSlsr8VW/e4yrI260o/dKQenNxewp/BgkxLK3g
	AKT8+6vBNORLsPfb+zNQMEZUKEQJNz72eQBv/Rq4bP59ooDgn3OsmICuvWMl6kkkerCdajKqS7p
	NQHlmEzbvBtP8tdZ6YMSl/jbhw0So0+g=
X-Gm-Gg: AZFdTZelY/mzfTnOmUP9drrNHl/guo2W87NyBlyxz0dVlo+wDYsQUVIyJBPjk7My5mt
	dsT+FtP0JT4otXk0CXzNf0IRp5KuxrwGmVZF+FfWpdP8mYgt11Kx2dcw3rnQvQ35Tk+7w1CV3Ew
	Qp2+kqjBtJavH3iKHyGhg04iLB45LizOVubcXLlJMgW1znlSh0Sx0Qfm7p8C4gqgXJu6HZwXqGh
	qyM84jzQztut+SRjr+K6nGqfSlNcmXJdtTbdCcVupQKWd6Z9+2CmK+C/pxTe92F31tELlcLp8Pq
	Fo8XJVk4sg6nJZbXa/7g8r7LFweR+c/NNJbxfk4WuFKgcU1aP3305/LJa1N14U73mbIodb0/TN7
	y5yWzYtnKXDtSYvtBmpqZnIBrObqN1HErME+79/Vm
X-Received: by 2002:a05:690c:450d:b0:8b5:9d75:1855 with SMTP id
 00721157ae682-8b66064a2ebmr30219557b3.28.1796567110238; Sun, 06 Dec 2026
 06:25:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com> <20261206134457.15009-1-sidong.yang@furiosa.ai>
In-Reply-To: <20261206134457.15009-1-sidong.yang@furiosa.ai>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 23:24:59 +0900
X-Gm-Features: Aa3M54rRNGBbdQ10_t5h7uYMEr8cXy7xfzfs4FF_bPPd7vanOLfIXlGTb8hZFD4
Message-ID: <CAKbEznv5Jv+9XGMoxJC7w_tGyrgZpX95w-_yV92g1TBj+j2BDA@mail.gmail.com>
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to
 aggregate the cores
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>, 
	Oded Gabbay <ogabbay@kernel.org>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
	Arun Iyengar <aiyengar1990@gmail.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_062512_012488_7A8C9D18 
X-CRM114-Status: GOOD (  15.35  )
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

SGkgU2lkb25nLAoKT24gU3VuLCBEZWMgNiwgMjAyNiBhdCAxMDo0NeKAr1BNIFNpZG9uZyBZYW5n
IDxzaWRvbmcueWFuZ0BmdXJpb3NhLmFpPiB3cm90ZToKPgo+IEkgcmFuIGl0IG9uIGEgUk9DSyA1
QisgKFJLMzU4OCksIGJhY2twb3J0ZWQgdG8gNy4yLiBXaXRoIG9wZW4oKSBwb2xsZWQKPiBkdXJp
bmcgbW9kdWxlIGxvYWQsIG5vIG9wZW4oKSBzYXcgYSBjb3JlIHRoYXQgd2FzIHN0aWxsIHByb2Jp
bmcsIG5laXRoZXIKPiBpbiAyMCBwbGFpbiByZWxvYWRzIG5vciB3aXRoIGEgZGVsYXkgYmVmb3Jl
IGRybV9zY2hlZF9pbml0KCksIGFuZAo+IGluZmVyZW5jZSBvbiB0aGUgdGhyZWUgY29yZXMgaXMg
ZmluZS4KClRoYW5rcyBmb3IgdGVzdGluZy4KCj4gT25lIGJlaGF2aW91ciBjaGFuZ2U6IHdoZW4g
dGhlIHByb2JlIG9mIG9uZSBjb3JlIGZhaWxzIHRoZXJlIGlzIG5vIERSTQo+IGRldmljZSBhdCBh
bGwuIFdpdGggOTdlNDg5MDRjYmRiICgiYWNjZWwvcm9ja2V0OiBudW1iZXIgdGhlIGNvcmVzIGJ5
Cj4gZGV2aWNldHJlZSBwb3NpdGlvbiwgbm90IGJpbmQgb3JkZXIiKSBmcm9tIGRybS1taXNjLWZp
eGVzIHRoZSByZW1haW5pbmcKPiBjb3JlcyB3b3JrIGluIHRoYXQgY2FzZS4gT24gdG9wIG9mIHRo
YXQgY29tbWl0IGNvcmUtPmluZGV4IHdpbGwgYWxzbyBuZWVkCj4gcm9ja2V0X2NvcmVfaHdfaW5k
ZXgoKSwgYXMgdGhlIGJpbmQgb3JkZXIgc2tpcHMgZGlzYWJsZWQgbm9kZXMuCgpSaWdodCwgd2l0
aCB0aGlzIFJGQywgaWYgYW55IGNvcmUgZmFpbHMgdG8gcHJvYmUsIG5vIERSTSBkZXZpY2UgaXMg
Y3JlYXRlZC4KVGhhbmtzIGZvciBwb2ludGluZyBpdCBvdXQuCgo+IEFydW4ncyAiU2VyaWFsaXNl
IGNvcmUgcHJvYmUgYW5kIHJlbW92YWwiIFsxXSBjbG9zZXMgdGhlIHNhbWUgd2luZG93IHdpdGgK
PiBhIG11dGV4IG92ZXIgcHJvYmUsIHJlbW92YWwgYW5kIG9wZW4sIGFuZCBrZWVwcyB0aGUgY29y
ZXMgaW5kZXBlbmRlbnQuCj4gVGhhdCBwYXRjaCBhbG9uZSBhbHNvIHBhc3NlZCB0aGUgc2FtZSB0
ZXN0IGhlcmUuCj4KPiBUb21ldSwgd2hpY2ggZGlyZWN0aW9uIGRvIHlvdSBwcmVmZXI/IE15IHBh
dGNoIGlzIG9ubHkgdGhlIG1pbmltYWwgY2hhbmdlCj4gZm9yIFsyXSwgSSBjYW4gZHJvcCBpdCBp
ZiBvbmUgb2YgdGhlc2UgZ29lcyBpbi4KCkknbSBmaW5lIHdpdGggZWl0aGVyIGRpcmVjdGlvbi4g
SWYgdGhpcyBvbmUgaXMgY2hvc2VuLCBJJ2xsIGFkZHJlc3MKeW91ciBhbmQgU2FzaGlrbydzIGNv
bW1lbnRzIGFuZCBzZW5kIGEgbmV3IHZlcnNpb24uCgotLSAKVGhhbmtzLApHeWV5b3VuZwoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2No
aXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
