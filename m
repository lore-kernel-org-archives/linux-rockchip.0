Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A383606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 12:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wFHrU/p3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqX+36jQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XfAlP+JfQH/7eywxq5X9pLcrgXfdGMB+zy5OEp22AA8=; b=wFHrU/p3WVC30Z9p4DjWZCOJo1
	CZxFaXp+GnW3xKKZkiOTFZvJ5VsmLYzSW35nmnN1bvcBelgdBC7IxWDf7or+k8SpL8kllJy3KbGLU
	PFPLZ1ql63Mzqxqvji1Xa3lU+01Sjswr/Xh/a8i+8QHn0tMeAtL/Yjc8h6xVWxz9UztiktW8fo5hC
	kVBS5bly7LdCdUM1VfYrfHZ4mDQAMRw+OLDGIHqMlhz3b2u/83mBvZtgShPKq6MlgXNABTiPlrCVN
	Fi6UimHilmTmMowY2egAB/5CgrSzTs1lrbdj0rTBk4XFwcGtb4R9W8HznSWzJ8lgfG3GDFGKLG0mE
	KFTnvnbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaBKd-00000003ZLu-21d6;
	Sun, 06 Dec 2026 12:27:07 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaBKa-00000003ZKm-2E8Q
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 12:27:05 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-67db8985419so2463576d50.1
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 04:27:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796560023; cv=none;
        d=google.com; s=arc-20260327;
        b=QkcXqOCHCVnvmnKNBgsWB/1WKuH1wBm2oKcJvQwVrCLUO9OVDSuNLLswD/2EoLZh0a
         klrp+aMLkwoJ55dXz211NmIxF5tq3W6Bqdt+xcH1sFf/NP6OiDHkGxQbkVATeigiAdR0
         SsBWa88XVE0ccFYvjalfGpjx0Cbvjfy5Y3MQPJBuONZOYO5E6gC6GzwG6DrFYHJ+5YTa
         +3+0V2rV4OpiDbc6wqd2lmNOldQlgd7epx5MVaduwQLtIbYwdSeevcmh/pYXpOUCKLOz
         V9og1mOkL2//0D4uFPIxLug7RkWgamOl+rsOjBseC7Wa5Cg5UVDNf3+kRBIIvSFakbzo
         Gceg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
        fh=o6RhrGg1YzKfWTg7XJ27E+dl6g4PqZrMRLPZSu6SOOI=;
        b=blmIg69vvsVIYM/VfliFPCNiPHNqzE9HeoIFidtrmWaXYeXGkCCsBm6kjhSY8/Vk3+
         4Pt6Yj85ev7G+tldxdjUdhrpySxeFRBy3yRGSR3UpLCEN1xQI0fkl8hi5IRMBaPRGbeK
         dysPdomqGz+MSfGWUPunmVTtJI6r0ioN4XVLOqwQttyZ9B0bMAG5is1fp4vucwYeXRsX
         QsF3cXQEWoFN/ow4E7Mres5wmLUlmOimB2BWU+jIEY3kXHtITtiojJKeguD/i1C3kJPX
         hnhkGC7JAl/a2LjbI7pJT4PCay0lDz3eLWYHTqrpst2MUsX6YJqbc24beZHlBIm9LAvN
         LEpw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796560023; x=1797164823; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
        b=dqX+36jQAlzltkysUytkw6ROOsbO+4fgN49+JTIEmNHRcZs8hfWXrtpEEEjYplSf3X
         HJ8NrQ2sZrWiqofCseaDM6zmJESoqF8DCWFaaHUz0ePKoRXmICbsVSj/P/9vNdnZxzT0
         RoXpo+QAr5j5z8aW7moZmguuZGjoc31DknzTW8gHBXkbc7SuAbyxWmbHoSgpZqDDGQoH
         paN+/CWlicMrHizyGpZ9t0jEUA/WWNrGNWx64uw1mRRY1ZzXGHg3RThflyT025D0bnK+
         GAo+5YL4hOeyrQOQFlcNZc7nrY+ntZCPfJmt+bu1IYabtPUyjQW0yREgCmuHElz6d71L
         syMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560023; x=1797164823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2AjqULnObThPEwEAMMLi4aZEeLebywUqDc/gjvkbgU=;
        b=WmJPngjJOrSRD6V+53Zaajdxrx6m2y0BhDYzwGzNeYAMkV6K2CADleHk6QDgRcTlDN
         VSrWrBrQ5M2Xxj+LRjH73bpWFzUcChObRHctMXt1/Lhhw2edLTBzdfRCT2LVw0aWpV6b
         Yv4NF2L4zyuOm6EmhbBkzjKJRd+U0GwrJ4JQxuKEGaXVGvbrWpU+XCouDtiYfsbLQKIK
         mTzcpa9JfNDo0cSTBHadQOYX8tt13Dv31SBerZRGnWvhL30bkAfjPqSz1tpazkxQ/vf/
         09SZrnWELbY3xjf7xtF1/Wb2+kXCiIj8F4kip6N3aB4pMuj9DG0V4fyzUCurC1sfGF4q
         TH/A==
X-Forwarded-Encrypted: i=1; AL+hErEXPi5CPmYQezHnDdmtvrPkDc0IIK3v3if+SQ47XS7cwpu1SWLew0tFqWON2mSfKEUkX+jzJgqcajRCh2kACw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9vZKEvSQ7kE21sVwIJXx9p0Z1FDzSJ8cdjTCpTdckTLpSAZaG
	mBgVQfprmx/uXo48zXSQfpc3gLN+UJDWCtHSaqSryZNfARqVW5LbCYD4fL+ANV7OweD7J3hhxsE
	Q3MRVsapk0da8Td5gg/1vy5G2SXjxHPA=
X-Gm-Gg: AZFdTZf54+9MVB6gLRfWnwkKZGd7nihZZtYxvM8K+O4fJViTp4IqojmD0cwijMHWr/o
	O/fAzdopf1D69YapSzmLslWpX2kN0Lele48xMkobw/CFIu9rfG1kMvEVLc6bKH92R2vq3w6rCQy
	gUOPcX8S7c4Fulsfd7Pg6u9Y0PAbzL1t8pdtV4R0KQfKWNPv48hizL/6Ki8HRkg5CQVRjj/sX+l
	ZpBsBSga+e3xHFm/AE0X+aJoMIPYQtCownGX9Bw6MTa6MXmz7w4v0jXmBYE4f+nbrNE8ZXVAktF
	pQ+bz+OgE5OJ8XXiAWjBFMnJ/stFBQ0EslW428RANGDAry4PcAjAWrhpyZdTNGigLN0t3Zkk1Ue
	Y2gQQGWsm/UW9Zx/G4DqW0K0nAQHBCBm0tDjw3aU=
X-Received: by 2002:a05:690e:1504:b0:67d:b9c2:3d1b with SMTP id
 956f58d0204a3-67f7247c8cfmr3150244d50.59.1796560023268; Sun, 06 Dec 2026
 04:27:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
In-Reply-To: <20261206025407.560876-1-sidong.yang@furiosa.ai>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 21:26:52 +0900
X-Gm-Features: Aa3M54qA9U0s4zhlAZKpW1IUziPFy16uJfaAJMf4OO0bSSM5COnBPGWjTA0M8js
Message-ID: <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_042704_577466_55635DB8 
X-CRM114-Status: GOOD (  13.19  )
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

SGkgU2lkb25nLAoKT24gU3VuLCBEZWMgNiwgMjAyNiBhdCAxMTo1NOKAr0FNIFNpZG9uZyBZYW5n
IDxzaWRvbmcueWFuZ0BmdXJpb3NhLmFpPiB3cm90ZToKPgo+IHJvY2tldF9wcm9iZSgpIGluY3Jl
bWVudHMgcmRldi0+bnVtX2NvcmVzIGJlZm9yZSByb2NrZXRfY29yZV9pbml0KCkgaGFzCj4gY2Fs
bGVkIGRybV9zY2hlZF9pbml0KCkgZm9yIHRoYXQgY29yZSwgYW5kIHRoZSBEUk0gZGV2aWNlIGlz
IHJlZ2lzdGVyZWQKPiB3aGVuIHRoZSBmaXJzdCBjb3JlIHByb2Jlcy4gQW4gb3BlbigpIGR1cmlu
ZyB0aGUgcHJvYmUgb2YgYSBsYXRlciBjb3JlCj4gdGhlcmVmb3JlIHBhc3NlcyBhbiB1bmluaXRp
YWxpemVkIHNjaGVkdWxlciB0byBkcm1fc2NoZWRfZW50aXR5X2luaXQoKS4KPiBUaGF0IGlzIGFj
Y2VwdGVkIHRvZGF5LCBidXQgWzFdIGlzIGdvaW5nIHRvIHJlamVjdCBpdCB3aXRoIC1FSU5WQUwu
Cj4KPiByb2NrZXRfam9iX29wZW4oKSBhbHNvIHJlYWRzIG51bV9jb3JlcyBzZXBhcmF0ZWx5IGZv
ciBhbGxvY2F0aW5nIHRoZQo+IHNjaGVkdWxlciBsaXN0LCBmb3IgZmlsbGluZyBpdCBhbmQgZm9y
IHBhc3NpbmcgaXQgb24sIHdoaWxlIGEgcHJvYmUgY2FuCj4gY2hhbmdlIGl0IGluIGJldHdlZW4u
Cj4KPiBDb3VudCB0aGUgY29yZSBvbmNlIHJvY2tldF9jb3JlX2luaXQoKSBoYXMgc3VjY2VlZGVk
IGFuZCByZWFkIG51bV9jb3Jlcwo+IG9uY2UgaW4gcm9ja2V0X2pvYl9vcGVuKCkuIEEgZmlsZSB0
aGF0IGlzIG9wZW5lZCB3aGlsZSBjb3JlcyBhcmUgc3RpbGwKPiBwcm9iaW5nIG9ubHkgZ2V0cyB0
aGUgY29yZXMgdGhhdCBhcmUgcmVhZHkgYXQgdGhhdCB0aW1lLgoKSUlVQywgdGhlIHJvb3QgY2F1
c2UgaXMgdGhhdCB0aGUgRFJNIGRldmljZSBpcyByZWdpc3RlcmVkIHdoZW4gdGhlCmZpcnN0IGNv
cmUgcHJvYmVzLApzbyBpdCBpcyBhbHJlYWR5IGV4cG9zZWQgdG8gdXNlcnNwYWNlIHdoaWxlIHRo
ZSByZW1haW5pbmcgY29yZXMgYXJlCnN0aWxsIHByb2JpbmcuCgpDb3VsZCB3ZSBpbnN0ZWFkIGRl
ZmVyIHRoZSByZWdpc3RyYXRpb24gdW50aWwgYWxsIGNvcmVzIGFyZSByZWFkeT8KVGhhdCB3b3Vs
ZCByZW1vdmUgdGhlIHdpbmRvdyBmb3IgdGhlIHJhY2UgYWx0b2dldGhlciwKd2l0aG91dCBuZWVk
aW5nIHJlbGVhc2UvYWNxdWlyZSBvciBleHRyYSBjb25kaXRpb25zIHRvIG1hbmFnZSBpdC4KClRo
ZSBjb21wb25lbnQgZnJhbWV3b3JrIGNhbiBiZSB1c2VkIGZvciB0aGlzLgpSb3VnaGx5OgoKY3Vy
cmVudDoKICAgICAgICBwcm9iZShjb3JlMCkgLT4gZHJtX2Rldl9yZWdpc3RlcigpIC0+IHByb2Jl
KGNvcmUxKSAtPiBwcm9iZShjb3JlMikKCm5ldzoKICAgICAgICBwcm9iZShjb3JlMCkgLT4gcHJv
YmUoY29yZTEpIC0+IHByb2JlKGNvcmUyKQogICAgICAgICAgICAtPiBhZ2dyZWdhdGUgYmluZCAt
PiBkcm1fZGV2X3JlZ2lzdGVyKCkKCi0tIApUaGFua3MsCkd5ZXlvdW5nCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5n
IGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
