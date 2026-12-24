Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F1B606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YJGA1uJh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=og27Gh5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9ptWnN2Y/mlAbSgNEQu2CY+vEMqofGC19SXGcbGjTiU=; b=YJGA1uJhWaM6LX/5FlUIVM36sN
	n2jS103pn+oWUJ17xcu5EpTv1TX8hrUJBZKOwpObRwUzm4KUUEb8DnadQyJrdvk+4+d/POobun4U4
	DbJMVMIUSQT+HqsoqlXVmrbgZIqxVea5DRwDsOu13YPKHsY9a/rPLs5nbT62hUK/8tWWWmxQIGzb6
	22KPr3lK2YX7O/3rOpmdQDa38J+QlDTj8ydDXIpy+odzJN8VLvXk2MshluosjL4Fl3VToNoWMsBF3
	4y1uejmtkwE3bCOK9yq5wIveh6bDKkHRyj5nLZ95/P3ZrIOYk5oPOaBof12jpkFpzNBs5aZ2GuC4/
	eTzH0clQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgn7H-0000000FaFe-0ydM;
	Thu, 24 Dec 2026 18:00:39 +0000
Received: from mail-ej2-x05.google.com ([2a00:1450:4864:34::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgn7E-0000000FaEp-12ud
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 18:00:38 +0000
Received: by mail-ej2-x05.google.com with SMTP id a640c23a62f3a-c5991c018beso122241366b.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 10:00:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135234; cv=none;
        d=google.com; s=arc-20260327;
        b=obadleortXL1sGnQEupHd9bKvPbHss+bRkEo3wapE+9QpRnuOWqBXQr2ttR7jNU26d
         Ts8zduMbRSCa68ZMPzxKaEMpG5n+k//1/826S45Nsrvzv1w/GFSUg/oB/yNdwjvBBcw9
         9jdCcIy0AlhuzSEX05DJbyhdHuVlMOTq2wUzgm/X73IwEJM70hCHTc86GXIGM1JSXjBF
         xaAXsgTl/Z7MsrMy/FrJXhOkhUlr/VP2eKIaVM8MiFC0v97wBNlMF2Qsubb6GqO5RBSi
         JUTg4JF8q0M+0p0EZF62NuejWxQvJJnHMWvQp3g7qjjpZAi5wt0yzRjbYzRnHBunpCDM
         dQgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        fh=s8j/wsjI5TxGKebyg9Mzafmj/oEMY0SQHBlsW2MseJk=;
        b=RllEKgSjqFfCrdKrV41frbO6ADrQpZRFElbYPeRIQrOCa44BxDWP9zccp3l3wQBd5T
         Oh8acZ08flyj3DZ2vgL0yYgrbm/cxjQK/A9iazxyHW/j+QQ8AS8nCEH8Zx3LSnx2gLMh
         xWWRPFHvGWZj05x3TNH3lMZhH+25AcgpYPAH8HoOiF/5DmySIk88lEkgCfUxqbq6mZ4p
         lxtFBmJ1eoxSBubvelFAp6SOmFdH6svuFlDj52tHrWtL3OOKK+S14fqtZXtur4r4FFcN
         vr6dmiYlIL4b76CEIYkhtgOmHLaufLiQjpfgID90GOcgVwgY+HHpRI3klijj7QTk4tTx
         XHcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135234; x=1798740034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        b=og27Gh5pOuCxb0zYnRkLAuMAXLmPiTzAVJ49BS48cO+TZxZAV4AHiGJ5HxVxgXVFcS
         tEXt7wdooTXPtAGz8vBxH1RMvmmyaoSSVObjuFYSU2702Mc560NLmrNhM3YTSfd2nO6B
         fGGI8OT8vwmLp31wwCZH6lHOY+5ltWt7FstsJUvD6kpSfLNueHSE2kz0L7d/QTyxPfvP
         IvNR5OXNLenSrlmzZfWwdiQSK6TkgGCpwf9FsiJmJEeCyKO9ZnZGnBM8dq28sQpsmI33
         2BLBxDktnzBaa9gSzHPCg5Izppp7WtBiPO1FvRbha04UEIjwB4NzPTNSotFMj2unt/UJ
         uVtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135234; x=1798740034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        b=Akc5x8x39MkvGIfWfKE8Kqie3f4n2jgABlAZ83u/RMyqalsDfn9HpyeR9jZsWGWFqK
         X8LTF+geGDYEWfWCx+e2wv4yb45BUwmGkWKG9VNz8LTeOQNIKDyom+sLkVbs1tlyt498
         mFjNtKF3KYy13JYcBpWsmebM476fRJAjWIrsPWx9F8PKkKnxVvsCL6qu5hfeq624uGn5
         ViHhzdPOb0PVMqfEM3wWH+oSfMNsxni1NsIUsOq9XN6fPzefEhLgJCi9QmqZ9LkQMryf
         3SQ1t0pttvNBCK+g/7WK4egUyec6EskwqbHKU+7YVAAgws/NM8ByhNLmA9EV2ZtNC574
         4PYA==
X-Forwarded-Encrypted: i=1; AL+hErGVYjfPIa7FfqPyHmamHEi05bXX7CfvLARNP7aXybHp5KXNWlBQGLG15zUoYhNSgXNveWlMOB0j6kWsd9cVtw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFLldfFl+O+aNTdQ1EYPrri13Bj2ppkjvxOFYo3FOtGMv9eCac1
	YJrUsJxafe+gjIwiVLpTZ830JdVO8MfakDpWhFKY6p95uIh6RSTOuy2vMBUcaGDkNp1UruTrp/3
	WNpsUdV6Z6WH4ISefHfywIQit5GeACzmz86qtWagD6Q==
X-Gm-Gg: AZFdTZcfNNl5V+m5WZs+uuiyo8miEY9drirDWbHGvPKMBns+BkkH/8SQ2EMarBF4cdX
	lp3XFJqFBuBGtea/F7ZpqGvgDWyV4z/cGNWhPeW16fXmPyEQWU2AG5HECMVUPIjJ83hA3GIsrRG
	JQ8omoOLfOVMGOmf4a50xa16RxAozTZe9FOwQZ7xL0UhverSmyBkBrD1hptvU47EijM49IzenVK
	dnbc0P4DIsg5zQQ6mUEaS1IZ4WOdTHqpt6F5QccR/oEQTNH1BNJna2LZhYl27YpTQM8n3/7ULj+
	V6JQ70Drnbkxckl4ewRBK7djRD69IkVSy9dhRK9Sf0gMUVBypu4VAKbyHs8yumQ+vFsXXMYWFNM
	PtnkIAFM4FBZkHDzbRaYqVLlj2xHJbBYy9iumOJowlIi86dcHNP9rhXMOFWYMCnooLO2K8lo9vC
	SpBTrjrmyzg6iAVuFeUQQqPKZiNrcik/UrfDLKN+6mdOR9RT3mXgmI4A==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id
 a640c23a62f3a-c59ea811a9cmr597112366b.27.1798135234012; Thu, 24 Dec 2026
 10:00:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT> <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
 <ay1cwSvy4QuLQ1nA@GRAPHRT>
In-Reply-To: <ay1cwSvy4QuLQ1nA@GRAPHRT>
From: Coia Prant <coiaprant@gmail.com>
Date: Fri, 25 Dec 2026 02:00:23 +0800
X-Gm-Features: Aa3M54r_2uPAYhJ5LJ9BcU2NHP_hyZqWZVgF-PGgtg2hWdsbVfAg0lojJuxJn44
Message-ID: <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_100036_327321_4F1E172C 
X-CRM114-Status: GOOD (  15.71  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TWFyaXVzIERpbnUgPG1hcml1c0Bwc2lob2V4cGVydC5ybz4g5LqOMjAyNuW5tDEy5pyIMjXml6Xl
kajkupQgMDE6NTblhpnpgZPvvJoKPgo+ID4gVGhhbmtzIGZvciB0ZXN0aW5nIG9uIFJLMzI4OC4K
PiA+Cj4gPiBBZ3JlZWQgdGhhdCBSSzMyODggc2hvdWxkbid0IGJ1aWxkIGEgZHJpdmVyIGl0IGNh
biBuZXZlciB1c2UuIEJ1dCBmb3IgdGhpcwo+ID4gcmVncmVzc2lvbiBmaXggSSdkIGxpa2UgdG8g
a2VlcCB0aGUgY2hhbmdlIG1pbmltYWw6IGp1c3QgZHJvcCB0aGUgc2VsZWN0LAo+ID4gc28gd2Ug
ZG9uJ3QgcHVsbCBQTV9HRU5FUklDX0RPTUFJTlMgaW50byBSSzMyODggY29uZmlncy4KPiA+Cj4g
PiBUaGUgImRvbid0IGJ1aWxkIFBDU19YUENTX1JPQ0tDSElQIG9uIFJLMzI4OCIgcGFydCBuZWVk
cyBhIGNvbmRpdGlvbmFsCj4gPiBzZWxlY3QgaW4gRFdNQUNfUk9DS0NISVAgcGx1cyBhIHN0dWIg
Zm9yIHhwY3NfcmtfY3JlYXRlKCksIGFuZCB0aGF0IGlzIGEKPiA+IHNlcGFyYXRlIG5ldC1uZXh0
IHBhdGNoIHJhdGhlciB0aGFuIHNvbWV0aGluZyB0byBmb2xkIGludG8gdGhlIGZpeC4KPiA+Cj4g
PiAtIENvaWEKPgo+IFJLMzI4OCAoYW5kIGFybXY3IGluIGdlbmVyYWwpIGlzIHByYWN0aWNhbGx5
IGFiYW5kb25lZC4gSWYgeW91IGRvbid0IGRvIGl0Cj4gbm93LCBpdCB3aWxsIHJlbWFpbiBsaWtl
IHRoaXMgZm9yZXZlci4gSSBob3BlIHlvdSByZWNvbnNpZGVyLgo+IFRoYW5rIHlvdS4KPgo+IE1h
cml1cwoKSSBoZWFyIHlvdSwgYW5kIEkgZG9uJ3Qgd2FudCB0aGlzIHRvIHNpdCBmb3JldmVyIGVp
dGhlci4gQnV0IG5ldCBvbmx5IHRha2VzCmZpeGVzLCBzbyB0aGlzIHBhdGNoIGhhcyB0byBzdGF5
IG1pbmltYWw6IGl0IGp1c3QgZHJvcHMgdGhlIHNlbGVjdCBhbmQKc3RvcHMgcHVsbGluZyBQTV9H
RU5FUklDX0RPTUFJTlMgaW50byBSSzMyODggY29uZmlncy4gVGhlICJkb24ndCBidWlsZApQQ1Nf
WFBDU19ST0NLQ0hJUCBvbiAzMi1iaXQgUm9ja2NoaXAiIGNsZWFudXAg4oCUIGNvbmRpdGlvbmFs
IHNlbGVjdCBpbgpEV01BQ19ST0NLQ0hJUCBwbHVzIGFuIHhwY3NfcmtfY3JlYXRlKCkgc3R1YiDi
gJQgaXMgbm90IGEgcmVncmVzc2lvbiBmaXggYW5kCmJlbG9uZ3MgaW4gbmV0LW5leHQuCgpJJ20g
bm90IHB1c2hpbmcgdGhhdCB0byAic29tZWRheSIsIHRob3VnaC4gSSdsbCBzZW5kIHRoZSBuZXQt
bmV4dCBwYXRjaCBhcwpzb29uIGFzIHRoaXMgZml4IGlzIHBpY2tlZCB1cCwgd2l0aCB5b3UgQ2Mn
ZCwgZG9pbmcgZXhhY3RseSB3aGF0IHlvdSdyZQphc2tpbmcgZm9yOiBrZWVwIFBDU19YUENTX1JP
Q0tDSElQIG9mZiBSSzMyODggKGUuZy4gcmVzdHJpY3QgaXQgdG8KQVJNNjQgfHwgQ09NUElMRV9U
RVNULCBvciBnYXRlIHRoZSBzZWxlY3QgaW4gRFdNQUNfUk9DS0NISVApIGFuZCBhZGQgdGhlCnN0
dWIgc28gRFdNQUMgc3RpbGwgYnVpbGRzLgoKQWxzbyBub3RlIEhlaWtvJ3MgcG9pbnQgdGhhdCB0
aGUgcmVhbCBSSzMyODggYnJlYWthZ2UgaXMgUk9DS0NISVBfUE1fRE9NQUlOUwpkZXBlbmRpbmcg
b24gSEFWRV9BUk1fU01DQ0NfRElTQ09WRVJZOyBpZiB0aGF0IGJlY29tZXMKImRlcGVuZHMgb24g
SEFWRV9BUk1fU01DQ0NfRElTQ09WRVJZIGlmIEFSTTY0IiwgUkszMjg4IGdldHMgaXRzIGdlbnBk
CnByb3ZpZGVyIGJhY2sgYW5kIHRoZSBwaWN0dXJlIGNoYW5nZXMuIEVpdGhlciB3YXksIHRoZSAi
ZG9uJ3QgYnVpbGQgYW4KUkszNTZ4LW9ubHkgZHJpdmVyIG9uIFJLMzI4OCIgY2xlYW51cCBpcyB3
b3J0aCBkb2luZyBhbmQgSSdsbCBkbyBpdCBhcyB0aGUKaW1tZWRpYXRlIG5ldC1uZXh0IGZvbGxv
dy11cC4KCklmIHlvdSdyZSB3aWxsaW5nIHRvIHRlc3QgdGhhdCB2ZXJzaW9uIG9uIHlvdXIgVGlu
a2VyYm9hcmQsIHRoYXQgd291bGQgaGVscAphIGxvdC4KCi0gQ29pYQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
