Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD913606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun, 27 Dec 2026 16:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5jXRn3O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0OrnuPR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k0o/8OGc86bnDcoZbrQJ/ITgFWXr3qiVp0OkUiANqKA=; b=o5jXRn3OQVS+xgCeHuLSR4B/bM
	uO6RrZfG1sQd/ZmAyKikdX7BBgv+CT6PVWY/OkBz9dwV6SIQ2Uwqlz4o4W0bMabzvaJ4pJ9CkAflP
	mwhfctPH3k7UmwGKCxstEvgPT1XXzG2qVAeOc5GA+Gwp7+5tUKmDkpMy+WsxC3aKHBHTXoeFydd7r
	fHIvLOsHDjwQhhtKNanVubfMrofPFoNJQYxOVOOwSEX7MvIk22JZvJEeWBHy24gbaGQoV6Rb39aFV
	ZLeSLAe8U+4X8qj+klUt8GB1J3tc/HJGMnzMI+5Baj17/PRTCLf6aqc3zGsPfJ1hmgGch2LJ9ChMW
	aY3qqnBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqsw-000000011JC-0k9K;
	Sun, 27 Dec 2026 16:14:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqsu-000000011IR-0FHd;
	Sun, 27 Dec 2026 16:14:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED51360109;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388050;
	b=gU1G+C0hi9MgaKcaMWfIgCrsm7pZGbArYCrSL8zuoK69WhigR4/reLjzJDN9lxx5UTWr
	 e5J9Lw6cYyaWU2LEYavUQjRl2laBma/t0gh9fu3b8mh4scYA1KgBSc65oXHah9zg68mSY
	 MlkZAREJxnw4/SWENrPXXIppWAHyoP1tn7M3bG3bkSELgrteqj4+k5lQQQVV4FxJxBZE7
	 KOJpNoJ6p1Dcd5IV5D0IveBkWAjPrjAMTx0WWcLIYPIvd4GFg1mYgh1U6vkDrL7jpFMGP
	 WA0QtVPC7vi8d5Io+VjsqA5tq8BJh/NehEogZf3zOu9a9IFtibuKfKxlVOOUw7UP7LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388050;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1Y3WrFknVlUJgTxUTl8tE+spVym7J1sGRPlTtZX8nf4=;
	b=ltpW6NOctW6jTmbdXmMK79JhH+x3Y6OCrXw91wdKT3k2JRQfIEE6x/zevG95LtNhEolP
	 lgFBc5g3/+8J3j60h6nV2sIRi0RyhrG5GHF0FcFmA1hbgBQmTHThTp3auUi5/sIxu+XZE
	 /0Ek8VYA91KUX16c4cbTO8GCWAKP4yauLWeJyf+bNiiCRlEhl+WeIWtVTRnnX24awX5MD
	 55pRInwJWkmrCooP+Fu5FiYwO27fuhhQGoZdpj5i2muFFXvodnkfh9cdceBhLZDN0IOd8
	 WTiK006ZYfxnLIqFGu7P40wpC8tMgKEz+ARSLXjmpyzFzLHHLOQ95u9qOzDsDXAILkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A7C31F000D9;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388050;
	bh=1Y3WrFknVlUJgTxUTl8tE+spVym7J1sGRPlTtZX8nf4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T0OrnuPRAGZeFdqWIuBLj0a7pNOzAQvyh9gC356OISEzOYe/aWsNgXjqoBOx7mms0
	 VzGTEmpIp+7JpOP6rNiK4YWO65OseHxQfbIDX/glwG5wWG7UUYDJCFOlHH+y5v05IF
	 1pq72TL7zuaS3jHharEnyA8fXNnR5mzNDReg9l2v+qHyhmqGaPx7Icwt2Uv3QeYua7
	 pIayzq6MzJdkSleRpV/JOGz4kLOBZicDwDgsY60WFY1K5wTHw4boEHEfpCPnNkK1GP
	 OXn0+YllLUbmDq+S0qpXvc6RfEBITO2tjadF2bE5cqMS3Bvth/Dti+/1fAAtaFLfb2
	 0iB3BSSNuX4PA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE3E95813F;
	Sun, 27 Dec 2026 16:14:09 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v2 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Sun, 27 Dec 2026 16:14:09 +0000
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAFE5MWsC/5WOQQ7CIBREr2JY+w0QK40r72G6oPCx30RoAIna9
 O5CPYGLWbzkZWYWljASJnbeLSxioUTBV5D7HTOT9jcEspWZ5PIkpFQwRm0d5Q+UMEtAb+dAPkM
 NRqdN84GL/mjl2KtOKVab5oiOXtvKdfhxeo53NLlVN2OilEN8bzeKaN5/i0UAB+yd7DgK4YS62
 HpeH0x4sGFd1y89LAPC6AAAAA==
X-Change-ID: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=2665;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=qHzsrurOkyHpcqyGdH/bp/e20mE+TqWnMUhyDbnqdd8=;
 b=U6nxPXgNl1xNJtD94TFEK+Uo4go/1viWLm5I2aTjp0rAHeB9E2Xclcri2TmD79m+93pDm1Sq1
 DHtiD9vXpcFAkTDGppKDOK4DK1X//gsGrI4kyb7Nsolj+Hkn+CsHvFj
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: brad@danga.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VHdvIHJlbGF0ZWQgcGllY2VzIGZyb20gYnJpbmdpbmcgdXAgSERNSSBvbiBhIE5hbm9QaSBSM1Mg
KFJLMzU2NiksCndob3NlIGJvYXJkIGR0cyBzaGlwcyB0aGUgcG9ydCBkaXNhYmxlZCB3aXRoIG5v
IGVuZHBvaW50cy4KClBhdGNoIDEgbWFrZXMgdGhlIHZvcDIgYmluZGluZyByZXF1aXJlIHRoZSBv
dXRwdXQgaW50ZXJmYWNlIGlkIG9uCnZpZGVvIHBvcnQgZW5kcG9pbnRzLCBzbyBhbiBhY2NpZGVu
dGFsbHkgbWlzd3JpdHRlbiB6ZXJvIHJlZyBmYWlscwpkdGJzX2NoZWNrIGF0IGJ1aWxkIHRpbWUu
IChXaGljaCBpcyB3aGF0IGJpdCBtZSB3aGlsZSB0cnlpbmcgdG8gd3JpdGUKYW4gb3ZlcmxheSB1
bnRpbCBJIHdyb3RlIHBhdGNoIDIgaW4gdGhlIHNlcmllcywgbGVhZGluZyB0byBteXN0ZXJpb3Vz
CnBvcnQgbXV4IHRpbWVvdXRzIHRoYXQgbG9vayBsaWtlIGEgVk9QMiB0aW1pbmcgYnVnLikKClBh
dGNoIDIgYWRkcyBhIG5ldyBOYW5vUGkgUjNTLUxUUyBib2FyZCBkdHMsIGJlY2F1c2UgdGhlCm9y
aWdpbmFsIFIzUyBoYXMgbm8gSERNSSBwb3J0IGF0IGFsbDogb25seSB0aGUgTFRTIHJldmlzaW9u
IGRvZXMsCnBlciBGcmllbmRseUVMRUMncyBvd24gcmV2aXNpb24gY29tcGFyaXNvbi4gVGhlIHNo
YXJlZCBkdHMgaXMgbGVmdAp1bnRvdWNoZWQuIEhETUkgdmlkZW8gYW5kIGF1ZGlvIGZyb20gdGhl
IExUUyB3aXJpbmcgYXJlIHZlcmlmaWVkIG9uCmhhcmR3YXJlLgoKVG86IGRldmljZXRyZWVAdmdl
ci5rZXJuZWwub3JnCkNjOiBTaGF3biBMaW4gPHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KVG86
IFNhbmR5IEh1YW5nIDxoamNAcm9jay1jaGlwcy5jb20+ClRvOiBIZWlrbyBTdMO8Ym5lciA8aGVp
a29Ac250ZWNoLmRlPgpUbzogQW5keSBZYW4gPGFuZHlzaHJrQDE2My5jb20+ClRvOiBDaGFveWkg
Q2hlbiA8Y2hhb3lpLmNoZW5Acm9jay1jaGlwcy5jb20+ClRvOiBEYW1vbiBEaW5nIDxkYW1vbi5k
aW5nQHJvY2stY2hpcHMuY29tPgpUbzogRGF2aWQgQWlybGllIDxhaXJsaWVkQGdtYWlsLmNvbT4K
VG86IFNpbW9uYSBWZXR0ZXIgPHNpbW9uYUBmZndsbC5jaD4KVG86IE1hYXJ0ZW4gTGFua2hvcnN0
IDxtYWFydGVuLmxhbmtob3JzdEBsaW51eC5pbnRlbC5jb20+ClRvOiBNYXhpbWUgUmlwYXJkIDxt
cmlwYXJkQGtlcm5lbC5vcmc+ClRvOiBUaG9tYXMgWmltbWVybWFubiA8dHppbW1lcm1hbm5Ac3Vz
ZS5kZT4KVG86IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+ClRvOiBLcnp5c3p0b2YgS296
bG93c2tpIDxrcnprK2R0QGtlcm5lbC5vcmc+ClRvOiBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtl
cm5lbC5vcmc+ClRvOiBkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZwpDYzogZHJpLWRldmVsQGxp
c3RzLmZyZWVkZXNrdG9wLm9yZwpDYzogbGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpDYzogbGludXgtYXJtLWtlcm5lbEBsaXN0cy5pbmZyYWRlYWQub3JnCkNjOiBTaGF3biBMaW4g
PHNoYXduLmxpbkByb2NrLWNoaXBzLmNvbT4KQ2hhbmdlcyBpbiB2MjoKLSBSZXdvcmtlZCB0aGUg
TmFub1BpIFIzUyBIRE1JIHBhdGNoIGludG8gYSBuZXcgTmFub1BpIFIzUy1MVFMgYm9hcmQKICBk
dHMsIGFmdGVyIHJldmlldyBwb2ludGVkIG91dCB0aGF0IHRoZSBvcmlnaW5hbCBSM1MgaGFzIG5v
IEhETUkKICBwb3J0OiBvbmx5IHRoZSBMVFMgcmV2aXNpb24gZG9lcywgcGVyIEZyaWVuZGx5RUxF
QydzIG93biByZXZpc2lvbgogIGNvbXBhcmlzb24uIFRoZSBzaGFyZWQgcmszNTY2LW5hbm9waS1y
M3MgZHRzIGlzIG5vdyB1bnRvdWNoZWQuCi0gQWRkZWQgYSByb2NrY2hpcC55YW1sIGNvbXBhdGli
bGUgZW50cnkgZm9yIHRoZSBMVFMgYm9hcmQuCgpTaWduZWQtb2ZmLWJ5OiBCcmFkIEZpdHpwYXRy
aWNrIDxicmFkQGRhbmdhLmNvbT4KLS0tCkJyYWQgRml0enBhdHJpY2sgKDMpOgogICAgICBkdC1i
aW5kaW5nczogZGlzcGxheTogdm9wMjogcmVxdWlyZSB0aGUgb3V0cHV0IGludGVyZmFjZSBpZCBp
biBwb3J0IGVuZHBvaW50cwogICAgICBkdC1iaW5kaW5nczogYXJtOiByb2NrY2hpcDogYWRkIE5h
bm9QaSBSM1MtTFRTIGJvYXJkCiAgICAgIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBhZGQgTmFub1Bp
IFIzUy1MVFMgYm9hcmQKCiAuLi4vZGV2aWNldHJlZS9iaW5kaW5ncy9hcm0vcm9ja2NoaXAueWFt
bCAgICAgICAgICB8ICA1ICsrCiAuLi4vYmluZGluZ3MvZGlzcGxheS9yb2NrY2hpcC9yb2NrY2hp
cC12b3AyLnlhbWwgICB8IDE4ICsrKysrKwogYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9N
YWtlZmlsZSAgICAgICAgICAgICAgfCAgMSArCiAuLi4vYm9vdC9kdHMvcm9ja2NoaXAvcmszNTY2
LW5hbm9waS1yM3MtbHRzLmR0cyAgICB8IDY2ICsrKysrKysrKysrKysrKysrKysrKysKIDQgZmls
ZXMgY2hhbmdlZCwgOTAgaW5zZXJ0aW9ucygrKQotLS0KYmFzZS1jb21taXQ6IDRkY2U5N2M2YzI2
NTU0NDM0MmU3MTZlNjJmZDI0YmJiMjMyNTkwYzUKY2hhbmdlLWlkOiAyMDI2MTIyNy1icmFkZml0
ei12b3AyLWVuZHBvaW50LWludGVyZmFjZS1pZC0wMTg0ZDJiODc1NzcKCkJlc3QgcmVnYXJkcywK
LS0gIApCcmFkIEZpdHpwYXRyaWNrIDxicmFkQGRhbmdhLmNvbT4KCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
