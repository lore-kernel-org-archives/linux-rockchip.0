Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D46606A686
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yi1dJ7l5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkAvketB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J8edKD28tR4KG3cAI+BF+Z9NEXMlUCdEA0MFFTEnzBA=; b=yi1dJ7l5/VqKbJUedUKvaeYfmE
	M6H3gmXvNiTPoZP5SdiJKkk9xVrE9IRZI+Q2U7Sl7568C069M/HvgeS64wIGaM/0Zova9c3XbXSeU
	4RIm7I+Vp0ycn80NdPQXbdJEKVRGkLJy748igjllFJefQtTcK310q/YgWXYSBwF8/3+BuB0PgZRDS
	l/A6UqnYgqOGjeNN/0bpBiz/PjHWe+JwWo096V+P+iOgH5m9E37gPjEqHRBWRpgIqxiI9F7iRsjhJ
	6+Mf0PhR5EKsil3UTfg48ggG8IYEAkdVNGh+pBtHnC8oZJ4VeiU8t3h9rFBrNHmpCfZR+wD/ewGkX
	hjCezTcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKg-00000000j1u-2iPc;
	Fri, 01 Jan 2027 00:17:22 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKf-00000000j0z-14bL
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:17:22 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so76841775e9.1
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762640; x=1799367440; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=DkAvketB6gC4tsu2o8K6dG4X0CETs0cz+Ov+49/HZs7Yo2W+NMYTS5ngx1iOR6FHe0
         SSkoXRPLjfqW/G3tuobNX/pf2op89HmuCufYOlLdIZx5h68lBZfzQDl17x9x18wmkQ4j
         lV6CclDfgSeYTK2PVUXrFnmeZMu948EDG8vZMIJYwWUcRsMNAlOb1UOAuXtpPDmyotEz
         TDF4rBeJqHnf4JHGt9lGaDK2EZi43KQiZiQx/AkbspEC8uqVUEFhVP6kJYtZjxVEgT/R
         BSszhxv4CUqESMMT1DKWhMHb4jVkuH6ZG20iwFNQs7l6aNWrsL3mmy4BHjE0xNHPrQXM
         M7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762640; x=1799367440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=M1PS7/GY/ogv56NRdvbtdJYHw1H/hPIhljZRkmrETeWfrQkQjGgOf2vmaByA+ntLrQ
         3A0kpY9J/fks/GwKxd5kVytSL14vVmX4yerOki47iyDNo+T78mGd2cFiQrreNcTUe55/
         I19U+JbdbbW1GfnMRNXRDg/CiL6XdmOOSMv4+zY39IGg+nffHtDfApvx7YQtjFv3De+c
         hqufN/6jzWw7VNoELBTEuLkOtmUmKFCqrZFHZx+/6HmHmociKZFxpnPVYw0U9CWuCzIc
         90kCh8i0eFZfSQ/JOfudpafzOCKKltbdVY/HEYfyVrZJPfhD1sljFtZLN/GLN35pj7jQ
         B3Og==
X-Forwarded-Encrypted: i=1; AL+hErG/zlELWhk9QdKKo+uA9kKmQyvwujfLkREBCfy9bVRhxmysgoIXCkcGMDZbXENd08d+d1eVJlWZx5pbZYfDmw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGP/iJfDWujtP9b70y8nq8iVQ/6n0RKO6wzdMkkuXbrmezFLwRq
	BUiicuCldtmXgSKRm/dGX+V8JbUgrsfU7oTaC4+7WtywoIXxe50v6r2g
X-Gm-Gg: AZFdTZdWB+cHoEVo0iG4Svs/uOlXymBCK0wPzuv3B8kbz402aBfNCmnWIGWExTGM2NW
	ZOjagdT1jFEbcOAl6g2dPAo7pra28UOupRFNYejQCfSutvoC4uI2cc4dqN5VZqITTe5F2YXZFuF
	8CKQVAE0l7qEMhlZqZNN0BeGd2KQhVVvcSImyC8GhJUJpQHv7/CJ4Ytj1Ivkb5y+HoDkvQgWzve
	YSWsMaFY8KLgwk/V6lgRsd9tpjjcFIoLJFkuRafQEC195HF1y3lfJpyLTUrZyVNrY3Jp5JAY8sV
	yyGOYB2RRB8tuuLf71WFI3juT01+yEHbRn0fflYUJueIcFC3Vut+IkSZEplbtlbmtpU7YxnQldI
	gn5ZR8TBNdiOGctVEVoN6ocJR8641rhl2Pe4IesRYK2h2SlnrM9aJ9ZVh91/A2TqUJFBtJPsHkb
	Z3wtP+FKsp+tU5ET03hdNwgi0Vd1PbYNw4zZ2juGHWHHL3I/WDmA8w5r48ZlqMn8E7ajT45bSnl
	JAxCE3n3lYLhrSKFdtGHwtrkui81YmhOktK0pgiG6vNVUMUjYNPkRq8lBeWrJzOqbp7MrAKwuxn
	43m05WOyewAGk2vi7aizoXF8JKVrK8KRePDf87zcAK2gRftEIo8L8wWH4w==
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id 5b1f17b1804b1-4bf4883874cmr49116265e9.31.1798762639648;
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:10 +0300
Subject: [PATCH 1/2] media: cedrus: h265: don't index the DPB with a
 missing reference
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-hevc-ref-idx-dpb-v1-1-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=2752;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LeW1y7pQd+JQBy55aMK/TulsWG6DcunpZaUCnDzyRDU=;
 b=nxtg9czP8fL/CM9D8m6xJtxZM+CGp4aqnKUo8qQfdcwXPTbO26qoHPUkphLszXRO3Kw4aw41Q
 VUqf78Pey6mB44QJZLYzXgPkS1gtUCaofBTafATCispKkpZVoninyYU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161721_321489_280CAF9A 
X-CRM114-Status: GOOD (  15.34  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIEhFVkMgc2xpY2UgcGFyYW1ldGVycyBjYXJyeSByZWZfaWR4X2wwW10gYW5kIHJlZl9pZHhf
bDFbXSBhcyB1OAp2YWx1ZXMsIGFuZCB0aGUgY29yZSBvbmx5IGNoZWNrcyB0aGUgbnVtYmVyIG9m
IGFjdGl2ZSByZWZlcmVuY2VzLCBvbgpwdXJwb3NlOiB1c2Vyc3BhY2UgbWF5IHB1dCBhbiBvdXQt
b2YtcmFuZ2UgdmFsdWUgc3VjaCBhcyAweGZmIGluIGFuCmVudHJ5IHRvIG1hcmsgYSBtaXNzaW5n
IHJlZmVyZW5jZS4gY2VkcnVzX2gyNjVfcmVmX3BpY19saXN0X3dyaXRlKCkgYW5kCmNlZHJ1c19o
MjY1X2lzX2xvd19kZWxheSgpIHVzZSB0aGVzZSB2YWx1ZXMgdG8gaW5kZXggdGhlIDE2LWVudHJ5
IGRwYltdCmFycmF5IG9mIHRoZSBkZWNvZGUgcGFyYW1ldGVycyB3aXRob3V0IGEgY2hlY2ssIHNv
IHN1Y2ggYW4gZW50cnkgbWFrZXMKdGhlbSByZWFkIHVwIHRvIGFib3V0IDQgS2lCIHBhc3QgdGhl
IGFycmF5LCBiZXlvbmQgdGhlIGNvbnRyb2wncwphbGxvY2F0aW9uLgoKU2tpcCB0aGUgRFBCIGxv
b2t1cCBmb3IgaW5kZXhlcyBwYXN0IHRoZSBEUEIuIFRoZSBpbmRleCBpdHNlbGYgaXMgc3RpbGwK
d3JpdHRlbiB0byB0aGUgcmVmZXJlbmNlIGxpc3QgYXMgYmVmb3JlLgoKRml4ZXM6IDg2Y2FhYjI5
ZGE3OCAoIm1lZGlhOiBjZWRydXM6IEFkZCBIRVZDL0guMjY1IGRlY29kaW5nIHN1cHBvcnQiKQpD
Yzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpBc3Npc3RlZC1ieTogQ2xhdWRlOmNsYXVkZS1vcHVz
LTUtNQpTaWduZWQtb2ZmLWJ5OiBPcmt1biBFbWluIFNhcsSxIDxzYXJpb3JrdW5lbWluQGdtYWls
LmNvbT4KLS0tCiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvc3VueGkvY2VkcnVzL2NlZHJ1c19oMjY1
LmMgfCAyMCArKysrKysrKysrKysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlv
bnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9zdGFnaW5nL21lZGlh
L3N1bnhpL2NlZHJ1cy9jZWRydXNfaDI2NS5jIGIvZHJpdmVycy9zdGFnaW5nL21lZGlhL3N1bnhp
L2NlZHJ1cy9jZWRydXNfaDI2NS5jCmluZGV4IGYxMDE3ODEwNmIuLjBjZjQ1OTI3N2UgMTAwNjQ0
Ci0tLSBhL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9zdW54aS9jZWRydXMvY2VkcnVzX2gyNjUuYwor
KysgYi9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvc3VueGkvY2VkcnVzL2NlZHJ1c19oMjY1LmMKQEAg
LTE4NSw3ICsxODUsOSBAQCBzdGF0aWMgdm9pZCBjZWRydXNfaDI2NV9yZWZfcGljX2xpc3Rfd3Jp
dGUoc3RydWN0IGNlZHJ1c19kZXYgKmRldiwKIAkJdW5zaWduZWQgaW50IGluZGV4ID0gbGlzdFtp
XTsKIAkJdTggdmFsdWUgPSBsaXN0W2ldOwogCi0JCWlmIChkcGJbaW5kZXhdLmZsYWdzICYgVjRM
Ml9IRVZDX0RQQl9FTlRSWV9MT05HX1RFUk1fUkVGRVJFTkNFKQorCQkvKiBJbmRleGVzIHBhc3Qg
dGhlIERQQiBtYXJrIG1pc3NpbmcgcmVmZXJlbmNlcy4gKi8KKwkJaWYgKGluZGV4IDwgVjRMMl9I
RVZDX0RQQl9FTlRSSUVTX05VTV9NQVggJiYKKwkJICAgIGRwYltpbmRleF0uZmxhZ3MgJiBWNEwy
X0hFVkNfRFBCX0VOVFJZX0xPTkdfVEVSTV9SRUZFUkVOQ0UpCiAJCQl2YWx1ZSB8PSBWRV9ERUNf
SDI2NV9TUkFNX1JFRl9QSUNfTElTVF9MVF9SRUY7CiAKIAkJLyogRWFjaCBTUkFNIHdvcmQgZ2F0
aGVycyB1cCB0byA0IHJlZmVyZW5jZXMuICovCkBAIC0zNDEsMTYgKzM0MywyNCBAQCBzdGF0aWMg
aW50IGNlZHJ1c19oMjY1X2lzX2xvd19kZWxheShzdHJ1Y3QgY2VkcnVzX3J1biAqcnVuKQogCXBv
YyA9IHJ1bi0+aDI2NS5kZWNvZGVfcGFyYW1zLT5waWNfb3JkZXJfY250X3ZhbDsKIAlkcGIgPSBy
dW4tPmgyNjUuZGVjb2RlX3BhcmFtcy0+ZHBiOwogCi0JZm9yIChpID0gMDsgaSA8IHNsaWNlX3Bh
cmFtcy0+bnVtX3JlZl9pZHhfbDBfYWN0aXZlX21pbnVzMSArIDE7IGkrKykKLQkJaWYgKGRwYltz
bGljZV9wYXJhbXMtPnJlZl9pZHhfbDBbaV1dLnBpY19vcmRlcl9jbnRfdmFsID4gcG9jKQorCWZv
ciAoaSA9IDA7IGkgPCBzbGljZV9wYXJhbXMtPm51bV9yZWZfaWR4X2wwX2FjdGl2ZV9taW51czEg
KyAxOyBpKyspIHsKKwkJdTggaW5kZXggPSBzbGljZV9wYXJhbXMtPnJlZl9pZHhfbDBbaV07CisK
KwkJaWYgKGluZGV4IDwgVjRMMl9IRVZDX0RQQl9FTlRSSUVTX05VTV9NQVggJiYKKwkJICAgIGRw
YltpbmRleF0ucGljX29yZGVyX2NudF92YWwgPiBwb2MpCiAJCQlyZXR1cm4gMTsKKwl9CiAKIAlp
ZiAoc2xpY2VfcGFyYW1zLT5zbGljZV90eXBlICE9IFY0TDJfSEVWQ19TTElDRV9UWVBFX0IpCiAJ
CXJldHVybiAwOwogCi0JZm9yIChpID0gMDsgaSA8IHNsaWNlX3BhcmFtcy0+bnVtX3JlZl9pZHhf
bDFfYWN0aXZlX21pbnVzMSArIDE7IGkrKykKLQkJaWYgKGRwYltzbGljZV9wYXJhbXMtPnJlZl9p
ZHhfbDFbaV1dLnBpY19vcmRlcl9jbnRfdmFsID4gcG9jKQorCWZvciAoaSA9IDA7IGkgPCBzbGlj
ZV9wYXJhbXMtPm51bV9yZWZfaWR4X2wxX2FjdGl2ZV9taW51czEgKyAxOyBpKyspIHsKKwkJdTgg
aW5kZXggPSBzbGljZV9wYXJhbXMtPnJlZl9pZHhfbDFbaV07CisKKwkJaWYgKGluZGV4IDwgVjRM
Ml9IRVZDX0RQQl9FTlRSSUVTX05VTV9NQVggJiYKKwkJICAgIGRwYltpbmRleF0ucGljX29yZGVy
X2NudF92YWwgPiBwb2MpCiAJCQlyZXR1cm4gMTsKKwl9CiAKIAlyZXR1cm4gMDsKIH0KCi0tIAoy
Ljk4LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJv
Y2tjaGlwCg==
