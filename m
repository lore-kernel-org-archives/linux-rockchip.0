Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE06606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed, 16 Dec 2026 14:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2N8jOUC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1nVERQ2o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jmprRaj2763Vdlef/DP9AOeyj+upF1luD+4W3ix7+4c=; b=N2N8jOUC+6gn3MiHd1Tdi5MVVo
	Jj5DZbBRssc3xqqURqgJi31RLMxJyxL1JOYFH6nil751Pnhhg/wcHKtKmF5+BWHWhnVST8E8W0zSV
	h3+MSuNSnslVcBCQwYgFNw2clbd1K4IwyOXtd+uPG/VB5HEADPwp2kNe4lU/YqXu4CEWALydDEN0N
	+QkUN+kA+uSmV99sla6WsW50CS0zPFk5RUUZiKkIpvPs3G0ib1WKhNH07AIwgvYGJ7leRZk/KnMse
	sivcL3c/WiSP49AFd2aTPQq/apXiF+cgejawaXIiPASLIGNLa+c8Tvrg8cMs0fxbq0+osv7ddH7GV
	efS6nNjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdphB-0000000E0Cj-0ekd;
	Wed, 16 Dec 2026 14:09:29 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpgz-0000000E0BF-2mFV;
	Wed, 16 Dec 2026 14:09:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9EA67C0728F;
	Wed, 16 Dec 2026 14:09:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 712F560887;
	Wed, 16 Dec 2026 14:09:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 033EC103C0FF8;
	Wed, 16 Dec 2026 15:09:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797430154; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YTVzguScr+ZYufvyuxJEjQzcvEcHFGaCZQ2yFwFNCNE=;
	b=1nVERQ2oVDZ6BJ2sn5m+tM9dXSqc5PWfFqVh6HZKeOLV9Oo6nW7WzVj3YzeRzQ7cWrQv4r
	gmXgUuICqZ3b8cuanFg9gvIjeIY8HhHBApAJfNjVZE3NQu2JsASzhfbfFeE3R/HbI15z5C
	SW2ptoyZ4zFmDM7hy1KFpYB3/nFtX5GASNkyfW9mB8QP5rRXCc9AqGuPxu2RVUvnA2ZtW6
	3LXmhKfVMGeg/9lT3U0tgeOO7+FPL9r2ilLvrF7Xv1oGjEHouoQep0MAmXG0Vosg++SDu3
	zcJ+cI5nEA/5Euto4Am64pgBb/Qst9RJKvG6+1KWZalyMvaytWpPPM9rxGCP7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Sandy Huang <hjc@rock-chips.com>,  Heiko =?utf-8?Q?St=C3=BCbner?=
 <heiko@sntech.de>,
  Andy Yan <andyshrk@163.com>,  Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
  Thomas Zimmermann <tzimmermann@suse.de>,  David Airlie
 <airlied@gmail.com>,  Simona Vetter <simona@ffwll.ch>,  Chaoyi Chen
 <chaoyi.chen@rock-chips.com>,  Damon Ding <damon.ding@rock-chips.com>,
  "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
  "linux-rockchip@lists.infradead.org"
 <linux-rockchip@lists.infradead.org>,
  "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] drm/rockchip: Release PX30 LVDS PHY on probe failure
 and remove
In-Reply-To: <AC6eV_C4qZVOjq8VRrUC_aQ_sIULUz513D3j7fnsz55KOGCmOTJhNPlqs9_JC_j48k_22hIyMjELmk2c0Eu-K_tOJeMzQx665erzXvoQL2M=@proton.me>
	(Minwoo Choi's message of "Wed, 16 Dec 2026 13:51:24 +0000")
References: <AC6eV_C4qZVOjq8VRrUC_aQ_sIULUz513D3j7fnsz55KOGCmOTJhNPlqs9_JC_j48k_22hIyMjELmk2c0Eu-K_tOJeMzQx665erzXvoQL2M=@proton.me>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:09:06 +0100
Message-ID: <87sdzx9v25.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060920_802842_DEC9A9C3 
X-CRM114-Status: GOOD (  21.31  )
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

SGksCgpPbiAxNi8xMi8yMDI2IGF0IDEzOjUxOjI0IEdNVCwgTWlud29vIENob2kgPGJpbmFzdC5j
QHByb3Rvbi5tZT4gd3JvdGU6Cgo+IHB4MzBfbHZkc19wcm9iZSgpIGluaXRpYWxpemVzIHRoZSBE
LVBIWSwgdGhlbiBzZXRzIGl0cyBtb2RlIGFuZCBwb3dlcnMKPiBpdCBvbi4gQSBtb2RlIG9yIHBv
d2VyLW9uIGZhaWx1cmUgbGVhdmVzIHRoZSBQSFkgaW5pdGlhbGl6ZWQuIFRoZQo+IHN1Y2Nlc3Nm
dWwgcGF0aCBhbHNvIGhhcyBubyBtYXRjaGluZyBwb3dlci1vZmYgb3IgZXhpdCB3aGVuIHRoZSBk
ZXZpY2UKPiBpcyByZW1vdmVkLgo+Cj4gUmVnaXN0ZXIgbWFuYWdlZCBjbGVhbnVwIGFjdGlvbnMg
YWZ0ZXIgaW5pdGlhbGl6YXRpb24gYW5kIHBvd2VyLW9uLgo+IERldmljZSByZXNvdXJjZXMgcnVu
IHRoZSBwb3dlci1vZmYgYWN0aW9uIGJlZm9yZSB0aGUgZXhpdCBhY3Rpb24gYW5kCj4gYWxzbyB1
bndpbmQgaW5pdGlhbGl6YXRpb24gb24gbGF0ZXIgcHJvYmUgZmFpbHVyZXMuCj4KPiBBbiB4ODZf
NjQgUUVNVSBLVW5pdCB0ZXN0IGZvcmNlZCBwaHlfc2V0X21vZGUoKSB0byBmYWlsIGluIHRoZSBh
Y3R1YWwKPiBwcm9iZSBoZWxwZXIuIFRoZSBQSFkgaW5pdCBjb3VudCByZW1haW5lZCBvbmUgYWZ0
ZXIgZGV2aWNlIGNsZWFudXAKPiBiZWZvcmUgdGhpcyBjaGFuZ2UgYW5kIHJldHVybmVkIHRvIHpl
cm8gYWZ0ZXIgaXQuCj4KPiBPcGVuQUkgQ29kZXggYXNzaXN0ZWQgd2l0aCBzb3VyY2UgYW5hbHlz
aXMsIGNvZGUgYW5kIGNvbW1pdC1tZXNzYWdlCj4gZHJhZnRpbmcsIGFuZCBLVW5pdCB0ZXN0IHBy
ZXBhcmF0aW9uLiBLVW5pdCB3YXMgcnVuIGluIFFFTVUuCj4KPiBGaXhlczogY2NhMTcwNWMzZDg5
ICgiZHJtL3JvY2tjaGlwOiBsdmRzOiBBZGQgUFgzMCBzdXBwb3J0IikKPgoKTm8gXG4gaGVyZQoK
PiBTaWduZWQtb2ZmLWJ5OiBNaW53b28gQ2hvaSA8YmluYXN0LmNAcHJvdG9uLm1lPgo+IC0tLQo+
ICBkcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfbHZkcy5jIHwgMjEgKysrKysrKysr
KysrKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlw
X2x2ZHMuYyBiL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMKPiBpbmRl
eCA2YjUxZmFiNDRlYjU2NmFlMzMyYmIzZWYwYTc2MTAzMGE0MTc5Y2JiLi5hZGMyNGI3YzM4NDg0
M2Y5Mjk5YmNhYWQ4Yjc1NWQ3NDU0ZmYwYWIxIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvZ3B1L2Ry
bS9yb2NrY2hpcC9yb2NrY2hpcF9sdmRzLmMKPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2No
aXAvcm9ja2NoaXBfbHZkcy5jCj4gQEAgLTQ3OCw2ICs0NzgsMTYgQEAgc3RhdGljIGludCByazMy
ODhfbHZkc19wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2LAo+ICAJcmV0dXJuIDA7
Cj4gIH0KPiAgCj4gK3N0YXRpYyB2b2lkIHB4MzBfbHZkc19waHlfZXhpdCh2b2lkICpkYXRhKQo+
ICt7Cj4gKwlwaHlfZXhpdChkYXRhKTsKPiArfQo+ICsKPiArc3RhdGljIHZvaWQgcHgzMF9sdmRz
X3BoeV9wb3dlcl9vZmYodm9pZCAqZGF0YSkKPiArewo+ICsJcGh5X3Bvd2VyX29mZihkYXRhKTsK
PiArfQo+ICsKPiAgc3RhdGljIGludCBweDMwX2x2ZHNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2Rl
dmljZSAqcGRldiwKPiAgCQkJICAgc3RydWN0IHJvY2tjaGlwX2x2ZHMgKmx2ZHMpCj4gIHsKPiBA
QCAtNDk4LDEyICs1MDgsMjEgQEAgc3RhdGljIGludCBweDMwX2x2ZHNfcHJvYmUoc3RydWN0IHBs
YXRmb3JtX2RldmljZSAqcGRldiwKPiAgCXJldCA9IHBoeV9pbml0KGx2ZHMtPmRwaHkpOwo+ICAJ
aWYgKHJldCkKPiAgCQlyZXR1cm4gcmV0OwoKTWlzc2luZyBcbiAoYnV0IHRoYXQncyBub3QgYSBi
aWcgZGVhbCwgYmVjYXVzZSBJIHByb3Bvc2UgdG8gZHJvcCB0aGUKYWRkaXRpb24gYmVsb3cpLgoK
PiArCXJldCA9IGRldm1fYWRkX2FjdGlvbl9vcl9yZXNldCgmcGRldi0+ZGV2LCBweDMwX2x2ZHNf
cGh5X2V4aXQsCj4gKwkJCQkJbHZkcy0+ZHBoeSk7Cj4gKwlpZiAocmV0KQo+ICsJCXJldHVybiBy
ZXQ7CgpZb3UgZG9uJ3QgbmVlZCB0aGlzIG9uZSwgeW91IGNhbiBjYWxsIHRoZSBwaHlfZXhpdCBm
dW5jdGlvbiBkaXJlY3RseSBpbgp0aGUgYmVsbG93IGVycm9yIHBhdGguCgo+ICAKPiAgCXJldCA9
IHBoeV9zZXRfbW9kZShsdmRzLT5kcGh5LCBQSFlfTU9ERV9MVkRTKTsKPiAgCWlmIChyZXQpCj4g
IAkJcmV0dXJuIHJldDsKPiAgCj4gLQlyZXR1cm4gcGh5X3Bvd2VyX29uKGx2ZHMtPmRwaHkpOwo+
ICsJcmV0ID0gcGh5X3Bvd2VyX29uKGx2ZHMtPmRwaHkpOwo+ICsJaWYgKHJldCkKPiArCQlyZXR1
cm4gcmV0Owo+ICsKPiArCXJldHVybiBkZXZtX2FkZF9hY3Rpb25fb3JfcmVzZXQoJnBkZXYtPmRl
diwgcHgzMF9sdmRzX3BoeV9wb3dlcl9vZmYsCj4gKwkJCQkJCWx2ZHMtPmRwaHkpOwoKQW5kIHRo
aXMgb25lIGNhbiBjYWxsIGJvdGggcGh5X2V4aXQgYW5kIHBoeV9wb3dlcl9vZmYoKSwgd2hpY2gg
bWFrZXMKbW9yZSBzZW5zZSBJTUhPLgoKPiAgfQo+ICAKPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBy
b2NrY2hpcF9sdmRzX3NvY19kYXRhIHJrMzI4OF9sdmRzX2RhdGEgPSB7Cj4KPiBiYXNlLWNvbW1p
dDogZTVhYWQyYmRiYmVlNzgzNjExZDMyNTk5Zjg5Y2VhM2YxMmY5NTkzZAoKVGhhbmtzLApNaXF1
w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tj
aGlwCg==
