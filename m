Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72CB606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 09:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C1mqGszG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+fJvld+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5rNjfDx1LMgffiN/XVnwp/+m0eRnSz0kTDU9ZlfZ4M=; b=C1mqGszGv+smF9KidyxPTKkoOA
	aQPBiCAGWHgyWOxlljUfVb3Th5h1pvuf65ZR3Ig8I2Qg/Wn5aObyedBDWfoWFQNqYME+Jgop9vF6K
	JX1wD1b/aGzbQV5K2HsGqYP3XYugvtZ8PMzFuZQvDBQsGIrRfoeN/wUdBDaa+vq83CEB1crVMmc/Q
	M9jESHjGrQZ8zZDMz8XutaMdBidoallz+9AxMY8VzzSuUsOLCv/wPjkIg5m7lr1453TMnIecYUSRB
	JiiWV3UzlyLWj6ReqYSBPnd+leW8he7pFg1+4/TBNXu0NQTVf16sjzws1O3zJCyJNw3tLq+1Jr/NU
	8j+e3pzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfPZ-0000000EpAp-2J6v;
	Thu, 24 Dec 2026 09:47:01 +0000
Received: from mail-ej2-x05.google.com ([2a00:1450:4864:34::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfPW-0000000Ep9y-2h2B
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 09:47:00 +0000
Received: by mail-ej2-x05.google.com with SMTP id a640c23a62f3a-c59ebf5c906so129626266b.0
        for <linux-rockchip@lists.infradead.org>; Thu, 24 Dec 2026 01:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105616; cv=none;
        d=google.com; s=arc-20260327;
        b=GjaqAJbey6L1tIg0cVqzMrJZW8EE0Bqgr3NDWGHsq4CWUjC/0LRyIFEp9XJlDgzO1v
         ZF1z0Z2/zo8CLy4KJV3Ci8eU15J7qgpM4YG1iUk57UFi+iILJMmzrrL1ZsgXsQGfPGVL
         JIWuroofsh9sdxxaKBxQje0gH6aSdr54thCiY8NkicLaQbNLQ2qCAnLjsTHmYn2ZPCYn
         euVp8EpfFQHDga6osSp1SXBO3W43Pq6eWqoGh01BenggzUTcLRtkLl7CaQdwqcIRmv93
         QDaNEdE3Z1SbY+cGl2siSTfpTz7YcO096XxcA2J1oE7eD4nOh7Bxwu3gTVxi805K/3Wl
         Wr0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        fh=sGY/270Pya2mXwKj06rqAurmPzUUS1mjg0YOgYfIbN0=;
        b=pKD69xjjiSPolsBAlIY1ZmMrn6bKALQZYJtt/wm7A6YiGRsZm37lPZ+bBcBETV0kIG
         IIl5EZUFRfkiz3MWNRUq4PToi8HLkdgDbr2X8Q+GZk4M+B+Yt9ifT9+mnjgZcfMdLV+2
         31KuMYSrWKWsPdIe3rRPMAEFyZXisqWBvD03sd5MJ1OxuRVWH0RJikfD/QpFs5U2YqhT
         DKT1AIXgA6AH9OcCpjPgpq5pbaEwRQfrZTI5ZIaPS6TjTzjurFs+OJpvJ6KPAdEZ2XX4
         I3C+rha/uNs7LNp7YTW15L80cHIzBB+ZzMNcnDmuhiJC7NPj9xthXXX/V0HnUo3oLkeL
         zgzQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105616; x=1798710416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        b=j+fJvld+qZvyVxaemloU77xXaNpYY+VClMmM3rbek9ztKW6vpE8vOdc68+E3Un3g+7
         2EsOgBvyZv3INdRei7M/dEmKxGUga3jkM9vHUOb7dniqK1uofi3fa3Ll7aQM6TYBnYyH
         Gag+8qVhuv9oK1nW8t15Ge9/bjJXL0nhxYxL35lJtecA/b4dwDSGiec2qfy3ZSBTniyr
         AwDMGJIMjpNn1sJYq7IupXVuWVJuldxKcv/zCOHFofMpK8hl8+H1jLUn7VPVkrO9cJH8
         V3gJrbM4l3MXl4S64VCNac+inJI52TjQldd+sNuyVjMTbHkrNm9lE/r+v1MvA79dTxfi
         XMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105616; x=1798710416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        b=1VQXrsHS+f6MgJEYR7+0Sk5qnjhSxT2jJ6lSJGn8F8VBZcz+1n09AMF1+TfKMTFKxW
         O3HdtGLjk6IJ8KZ6XMIf4LtyQ0mgyY8CvJGoM2bB6TFEcqzp5dM/6eHJXnUO6kvxSrxW
         Lk0fV2gir3zuMKrCgSl/I5/Zdf327r2RXCJxDqtIRWUMdO3WYUA4M305sj05pYKPkPPt
         yDZ44RSLc5HsSO04bi239NNTvxKEpjidkUMF5NjdMwcoJnLj3Z2OAu5nBoZq6AevRI54
         SeTCw8jKH8FgFklAhJAKvo0+AYjJdVJ6pM88QFNWMvL8dciq/Y7h7VTcDJmTjI1KSaEe
         bczQ==
X-Forwarded-Encrypted: i=1; AL+hErGVHbCUFjNfcYGI7bFgikLYYRFpEiuEUm1wI2qNgKleRC6ANUyj7xbXxtdmrz2lHFHyfMCTQOCEXVB6KW9EKA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJ5EbDCQf1Hy41IH4b1NdWpOHmgv4kJdNfsbA3HsVfGuF5jYQ/
	XRWxM0TjEkp22yRWwLhcvGRuMfkQkEuuLv7aD1PwcOW3smmzFhpuy0MEBshv0F52+Wsasg6ngfB
	LD4TgFI72rPBWZaAgnBfxK4zhNbjUNm4=
X-Gm-Gg: AZFdTZeEAZV4is34uNERvTMqvtjkfMysnSuxtACgESTwJMZ1wgaMjmIMNuU0+2z7GCj
	F65kRhgR8O9kiMFk7OzF6MNfXyuhnEjKMu+aHGx5GLL8ie//s5JDnBhKAS0g5F7PifxfHq6r1Zq
	5WyL92EUpMpZpjqtjARzWXOM5txhskPgB7S1uTM0oJ5Hg6Ruj1Y6GhNVRwgLNCk7O5rr0/THI5E
	z/TY5EC6TpQ9cAPUfksajHasNGFFIWYNkqPC9YWiO1aByXeMVxoSYEklCt9xIzvguPAL9UjIyhN
	bUxcLPXcu+aQ/W5ViVRvmh+Ml/JiiB31k8EjYZ/0c9PQx+wIKqxxfmqd+eTqssxgQ+3RqjStej2
	GPtRofnzZiQT1J9uwVHlfiZpxkogklzzRbTUE2rkEiNM2mqFu8bx1vi5Dj/TXKVgZTJEmRGNWDU
	4XwRCp1VoYlPOFEmR8dHX1wa+XnP7Ajb2iTwQ6QSin0KBYD1OdJrbWlw==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id
 a640c23a62f3a-c59ea819a46mr535003566b.26.1798105616087; Thu, 24 Dec 2026
 01:46:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
In-Reply-To: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Thu, 24 Dec 2026 17:46:44 +0800
X-Gm-Features: Aa3M54qx7xmejf-5vSBAkDyDww4Ic8edv_WlXNhVe1iKVf9YN3Xu3l9CweaRNlk
Message-ID: <CALj3r0iY2oejH5gz28dmQYLeVivBhfen_oHRQZsHtRzKzKK7DA@mail.gmail.com>
Subject: Re: [PATCH] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	Marius Dinu <marius@psihoexpert.ro>, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014658_721683_D0457D22 
X-CRM114-Status: GOOD (  24.73  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+IOS6jjIwMjblubQxMuaciDI05pel
5ZGo5ZubIDE3OjE15YaZ6YGT77yaCj4KPiBQQ1NfWFBDU19ST0NLQ0hJUCBzZWxlY3RzIFBNX0dF
TkVSSUNfRE9NQUlOUyBpZiBQTS4gU2luY2UKPiBEV01BQ19ST0NLQ0hJUCBub3cgc2VsZWN0cyBQ
Q1NfWFBDU19ST0NLQ0hJUCBvbiBhbGwgUm9ja2NoaXAgcGxhdGZvcm1zLAo+IGVuYWJsaW5nIERX
TUFDIG9uIDMyLWJpdCBSSzMyODggdHVybnMgb24gUE1fR0VORVJJQ19ET01BSU5TIGFuZAo+IFBN
X0dFTkVSSUNfRE9NQUlOU19PRi4KPgo+IFJLMzI4OCBoYXMgbm8gdXNhYmxlIGdlbnBkIHByb3Zp
ZGVyIGJlY2F1c2UgUk9DS0NISVBfUE1fRE9NQUlOUyBkZXBlbmRzIG9uCj4gSEFWRV9BUk1fU01D
Q0NfRElTQ09WRVJZLCB3aGlsZSBSSzMyODggdXNlcyByb2NrY2hpcCxyazMwNjYtc21wIGluc3Rl
YWQgb2YKPiBQU0NJLiBBbGwgZGV2aWNlcyB3aXRoIHBvd2VyLWRvbWFpbnMgdGhlbiBmYWlsIHRv
IGF0dGFjaCB0byBhIGRvbWFpbiBhbmQKPiBmYWlsIHByb2JlIHdoZW4gQ09ORklHX01PRFVMRVM9
bjoKPgo+ICAgcm9ja2NoaXAtcmdhIGZmOTIwMDAwLnJnYTogaWdub3JpbmcgZGVwZW5kZW5jeSBm
b3IgZGV2aWNlLAo+ICAgYXNzdW1pbmcgbm8gZHJpdmVyCj4gICAuLi4KPiAgIHBhbmZyb3N0IGZm
YTMwMDAwLmdwdTogaWdub3JpbmcgZGVwZW5kZW5jeSBmb3IgZGV2aWNlLAo+ICAgYXNzdW1pbmcg
bm8gZHJpdmVyCj4KPiBNYWtlIFBDU19YUENTX1JPQ0tDSElQIGRlcGVuZCBvbiBQTV9HRU5FUklD
X0RPTUFJTlMgaW5zdGVhZCBvZiBzZWxlY3RpbmcKPiBpdC4gU2luY2Ugc2VsZWN0IGlnbm9yZXMg
ZGVwZW5kZW5jaWVzLCBvbmx5IHNlbGVjdCBQQ1NfWFBDU19ST0NLQ0hJUCBmcm9tCj4gRFdNQUNf
Uk9DS0NISVAgd2hlbiB0aGUgZGVwZW5kZW5jeSBpcyBtZXQsIGFuZCBwcm92aWRlIGEgc3R1YiBm
b3IKPiB4cGNzX3JrX2NyZWF0ZSgpIHNvIERXTUFDX1JPQ0tDSElQIHN0aWxsIGJ1aWxkcyBvbiBS
SzMyODggd2l0aG91dCB0aGUgWFBDUwo+IGRyaXZlci4gUkszNTZ4IGFscmVhZHkgZ2V0cyBQTV9H
RU5FUklDX0RPTUFJTlMgZnJvbSBST0NLQ0hJUF9QTV9ET01BSU5TLgo+Cj4gRml4ZXM6IGI5ZTdj
Yjg5YWFjOCAoIm5ldDogcGNzOiB4cGNzOiBhZGQgUm9ja2NoaXAgUkszNTY4IHBsYXRmb3JtIGds
dWUgZHJpdmVyIikKPiBSZXBvcnRlZC1ieTogTWFyaXVzIERpbnUgPG1hcml1c0Bwc2lob2V4cGVy
dC5ybz4KPiBDbG9zZXM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXJvY2tjaGlwL2F5
cW1PckFPUkVidHpnZFpAR1JBUEhSVC8KPiBUZXN0ZWQtYnk6IE1hcml1cyBEaW51IDxtYXJpdXNA
cHNpaG9leHBlcnQucm8+Cj4gU2lnbmVkLW9mZi1ieTogU2hhd24gTGluIDxzaGF3bi5saW5Acm9j
ay1jaGlwcy5jb20+Cj4gLS0tCj4KPiAgZHJpdmVycy9uZXQvZXRoZXJuZXQvc3RtaWNyby9zdG1t
YWMvS2NvbmZpZyB8IDIgKy0KPiAgZHJpdmVycy9uZXQvcGNzL0tjb25maWcgICAgICAgICAgICAg
ICAgICAgICB8IDIgKy0KPiAgaW5jbHVkZS9saW51eC9wY3MvcGNzLXhwY3MtcmsuaCAgICAgICAg
ICAgICB8IDkgKysrKysrKysrCj4gIDMgZmlsZXMgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9zdG1p
Y3JvL3N0bW1hYy9LY29uZmlnIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvc3RtaWNyby9zdG1tYWMv
S2NvbmZpZwo+IGluZGV4IGMzMzQ2YjY4Njk5OS4uYjg3ZjM1MTYxMjhmIDEwMDY0NAo+IC0tLSBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L3N0bWljcm8vc3RtbWFjL0tjb25maWcKPiArKysgYi9kcml2
ZXJzL25ldC9ldGhlcm5ldC9zdG1pY3JvL3N0bW1hYy9LY29uZmlnCj4gQEAgLTE3MCw3ICsxNzAs
NyBAQCBjb25maWcgRFdNQUNfUk9DS0NISVAKPiAgICAgICAgIGRlZmF1bHQgQVJDSF9ST0NLQ0hJ
UAo+ICAgICAgICAgZGVwZW5kcyBvbiBPRiAmJiAoQVJDSF9ST0NLQ0hJUCB8fCBDT01QSUxFX1RF
U1QpCj4gICAgICAgICBzZWxlY3QgTUZEX1NZU0NPTgo+IC0gICAgICAgc2VsZWN0IFBDU19YUENT
X1JPQ0tDSElQCj4gKyAgICAgICBzZWxlY3QgUENTX1hQQ1NfUk9DS0NISVAgaWYgUE1fR0VORVJJ
Q19ET01BSU5TIHx8IENPTVBJTEVfVEVTVAo+ICAgICAgICAgaGVscAo+ICAgICAgICAgICBTdXBw
b3J0IGZvciBFdGhlcm5ldCBjb250cm9sbGVyIG9uIFJvY2tjaGlwIFJLMzI4OCBTb0MuCj4KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvcGNzL0tjb25maWcgYi9kcml2ZXJzL25ldC9wY3MvS2Nv
bmZpZwo+IGluZGV4IDEwOGQ0NzI1N2JlZS4uZGEwNmIwYTExZjk3IDEwMDY0NAo+IC0tLSBhL2Ry
aXZlcnMvbmV0L3Bjcy9LY29uZmlnCj4gKysrIGIvZHJpdmVycy9uZXQvcGNzL0tjb25maWcKPiBA
QCAtMjYsOCArMjYsOCBAQCBjb25maWcgUENTX1hQQ1NfUExBVEZPUk0KPiAgY29uZmlnIFBDU19Y
UENTX1JPQ0tDSElQCj4gICAgICAgICB0cmlzdGF0ZSAiUm9ja2NoaXAgWFBDUyBjb250cm9sbGVy
IHN1cHBvcnQiCj4gICAgICAgICBkZXBlbmRzIG9uIE9GICYmIChBUkNIX1JPQ0tDSElQIHx8IENP
TVBJTEVfVEVTVCkKPiArICAgICAgIGRlcGVuZHMgb24gUE1fR0VORVJJQ19ET01BSU5TIHx8IENP
TVBJTEVfVEVTVAo+ICAgICAgICAgc2VsZWN0IEdFTkVSSUNfUEhZCj4gLSAgICAgICBzZWxlY3Qg
UE1fR0VORVJJQ19ET01BSU5TIGlmIFBNCj4gICAgICAgICBoZWxwCj4gICAgICAgICAgIFN1cHBv
cnQgZm9yIFhQQ1MgY29udHJvbGxlciBvbiBSb2NrY2hpcCBSSzM1NnggU29DLgo+Cj4gZGlmZiAt
LWdpdCBhL2luY2x1ZGUvbGludXgvcGNzL3Bjcy14cGNzLXJrLmggYi9pbmNsdWRlL2xpbnV4L3Bj
cy9wY3MteHBjcy1yay5oCj4gaW5kZXggZTNjYTNkNTFmN2M3Li4zNGY0MjFhNzZlYmQgMTAwNjQ0
Cj4gLS0tIGEvaW5jbHVkZS9saW51eC9wY3MvcGNzLXhwY3MtcmsuaAo+ICsrKyBiL2luY2x1ZGUv
bGludXgvcGNzL3Bjcy14cGNzLXJrLmgKPiBAQCAtMyw5ICszLDE4IEBACj4gICNkZWZpbmUgX19M
SU5VWF9QQ1NfWFBDU19ST0NLQ0hJUF9ICj4KPiAgI2luY2x1ZGUgPGxpbnV4L2RldmljZS5oPgo+
ICsjaW5jbHVkZSA8bGludXgvZXJyLmg+Cj4gICNpbmNsdWRlIDxsaW51eC9vZi5oPgo+ICAjaW5j
bHVkZSA8bGludXgvcGNzL3Bjcy14cGNzLmg+Cj4KPiArI2lmIElTX0VOQUJMRUQoQ09ORklHX1BD
U19YUENTX1JPQ0tDSElQKQo+ICBzdHJ1Y3QgZHdfeHBjcyAqeHBjc19ya19jcmVhdGUoc3RydWN0
IGRldmljZSAqZGV2LCBzdHJ1Y3QgZGV2aWNlX25vZGUgKnBjcywgaW50IHBvcnQpOwo+ICsjZWxz
ZQo+ICtzdGF0aWMgaW5saW5lIHN0cnVjdCBkd194cGNzICp4cGNzX3JrX2NyZWF0ZShzdHJ1Y3Qg
ZGV2aWNlICpkZXYsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgc3RydWN0IGRldmljZV9ub2RlICpwY3MsIGludCBwb3J0KQo+ICt7Cj4gKyAgICAgICByZXR1
cm4gRVJSX1BUUigtRU5PREVWKTsKPiArfQo+ICsjZW5kaWYKPgo+ICAjZW5kaWYgLyogX19MSU5V
WF9QQ1NfWFBDU19ST0NLQ0hJUF9IICovCj4gLS0KPiAyLjI1LjEKClRoYW5rcyBmb3IgdGhlIHJl
cG9ydCBhbmQgdGhlIHBhdGNoIOKAlCBhcHByZWNpYXRlZC4KCkFzIHRoZSBtYWludGFpbmVyIG9m
IHRoaXMgZHJpdmVyLCBJJ2QgcmF0aGVyIGtlZXAgdGhpcyBtaW5pbWFsOiBqdXN0IGRyb3AKdGhl
IGBzZWxlY3QgUE1fR0VORVJJQ19ET01BSU5TIGlmIFBNYCBsaW5lIGZyb20gUENTX1hQQ1NfUk9D
S0NISVAuCk5laXRoZXIgYGRlcGVuZHMgb24gUE1fR0VORVJJQ19ET01BSU5TYCBub3IgYSBzdHVi
IGZvciB4cGNzX3JrX2NyZWF0ZSgpCmlzIG5lZWRlZC4KClRoZSBzZWxlY3QgaXMgd2hhdCBwdWxs
cyBQTV9HRU5FUklDX0RPTUFJTlMgaW50byBSSzMyODggY29uZmlncyBhbmQKYnJlYWtzIHRoZSBw
b3dlci1kb21haW4gdXNlcnMgdGhlcmUuIFJlbW92aW5nIGl0IGlzIGVub3VnaCB0byBhdm9pZAp0
aGF0LiBSSzM1Nnggc3RpbGwgZ2V0cyBQTV9HRU5FUklDX0RPTUFJTlMgZnJvbSBST0NLQ0hJUF9Q
TV9ET01BSU5TLCBzbwp0aGUgWFBDUyBkcml2ZXIgaGFzIHdoYXQgaXQgbmVlZHMgb24gdGhlIHBs
YXRmb3JtcyB0aGF0IGFjdHVhbGx5IHVzZSBpdC4KCk9uIFJLMzI4OCwgRFdNQUNfUk9DS0NISVAg
Y2FuIHN0aWxsIHNlbGVjdCBQQ1NfWFBDU19ST0NLQ0hJUCBhbmQgYnVpbGQKdGhlIGdsdWUgZHJp
dmVyOyBpdCBqdXN0IHdvbid0IGZvcmNlIGdlbnBkIG9uLiBJZiB0aGUgWFBDUyBkZXZpY2UgaXMK
bmV2ZXIgaW5zdGFudGlhdGVkLCB0aGUgZHJpdmVyIHNpbXBseSBuZXZlciBwcm9iZXMuIElmIGl0
IGlzIHByb2JlZAp3aXRob3V0IGdlbnBkLCBkZXZfcG1fZ2VucGRfcnBtX2Fsd2F5c19vbigpIHJl
dHVybnMgLUVPUE5PVFNVUFAgYW5kIHByb2JlCmZhaWxzIGNsZWFubHkuCgpTbyBJJ2Qga2VlcCB0
aGlzIG1pbmltYWw6IGRlbGV0ZSB0aGUgc2VsZWN0IGxpbmUgb25seS4gTm8gZGVwZW5kcywgbm8K
Y29uZGl0aW9uYWwgc2VsZWN0LCBubyBzdHViLgoKU29ycnkgZm9yIHJlZ3Jlc3Npb24uCgotIENv
aWEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
