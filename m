Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EDD606A31F
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4JCgfVKv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQbebyFL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XU/e8ibqeS6DC7fXsmNF5xf986ZyQhYg3gKcOk8bHF0=; b=4JCgfVKvEL3B41qUwdin7IJYwl
	/mUqShAm6E8ZRwzal02cJgKWVM52IOn4c1q8a4Zb8MNQFtus9BpaPBvUhZ7ZtfawZq5qiYHIEyOsJ
	cYnvLF3bLlZRNIXIsTosnT6j8WhMHjf+NOZheBxkA5xcaFr89TW9iN2M8HrFZKtSsDVYRFy9qRAtz
	xsujaQkotcvg4N9qxLEgz/SXDDXHqSGNv7EvbAucAOD1tdI149b6bOJ8x1knkjiT2WnRrd/qUi33/
	Q/5MjnD80xawr9OjuRWdWmx5uH6UrVZ+sOYRM0/pB2b6X/FDBeefY5mR5B/ulVKJ2xxNKqmVsdTqk
	3EITxK+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJAI-000000033mA-3QFd;
	Mon, 28 Dec 2026 22:26:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJA7-000000033kY-18sU;
	Mon, 28 Dec 2026 22:25:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8AD642A01;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798496750;
	b=ij9sH/q7SWFKSJAY2ZU5x9tvP1hUJ6NrYJJMqTlrqJZUyA8DfCUsPLLMrM2mjM1R/lWe
	 xK2kmMJiBGjBh5P/DqrJ+X3L0fq1ojiKvrVfIaHoQNNShbPr9YDmO0DBCVgVUBT9YJt2m
	 7Cgon+PLQex7rRVVd3lVhTCXqZQnd/sR7ZbzqGoBfNWI+YdvSjAR9X1xcgPVfOrq2lcZY
	 bN7rgRtbFPuHKgIMdx9Fhu5HD9NUNET4Y1K6FIDS5Q/QQxChHtwv+vBg1slpqpZXwVx6n
	 b2crTFBmT0WdXK4ZaCaeDCVqZzMaVmE1wjs80Mi+/PmpQpDoAn2H3i9YicUN/aAj6mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798496750;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=S9tBS3Cy6EN4kAMv3Gc4EGRv2Um4RqCR6QMkMqHmra0=;
	b=eu0dCJLKiMSfiwHk5ooCfJD6VELiTrnQYoJxNdOxJV535sFtQQR4H7QIl5AMYJD+OnxU
	 rveNLnlbsI8yKTGZNcm4Y3EODEmMSyYX9Q8S40upof9Vk4dC8KAVcVakf3edz48Nwc13z
	 AkB8/e5/1rCRV3FSWNyTp/F3T4UXlJedS94nIeMhtFZCxNgiqhKixAb7Y9BX48uuP4TXs
	 ixoEdrgOffvam95A5yRNeYvbbFaaK0tUtVjccE1y/u5FNEU5F3C0HvoijvTmjBMpg/Agh
	 Mf570rm+jl861gyc1N2AS+nTmvrMB2NIal0Jkd2qxJIjrNsxKTJYU7eLtp5WCnsTUjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 315CC1F000D9;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496750;
	bh=S9tBS3Cy6EN4kAMv3Gc4EGRv2Um4RqCR6QMkMqHmra0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YQbebyFLSI+nRB4cWsBLHinkuCsc/Dpni4iMESYCv10sMbqKsbpvdZBzH/VBQFiJQ
	 NQxCfSj5ZVBYr+RZkUdTuVOCWdxEt3xdSl1MyY55GslJAI3KdLCcsgXfich8Orc6PJ
	 ELZYfWIuDcmkGQsx3muJD0XvarBPjK7WMJ6KZMT1H81hmA3rcpgDmIbwDT/29gB4W2
	 Qxy4fcktl4vAnkpz6nV58WtnkZpIdSA4wwkCk4GoRBadWQW1Wa4hM2XySMbiDg+Pzm
	 KXQ7j1NBdVbQS1QKVJyzeOegtHxrB0ikQs5rIj/gFiX9Xm8XMmZz9l0UVvFjVXUSQK
	 xGj37IwGV2ebg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D495584B4;
	Mon, 28 Dec 2026 22:25:49 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v3 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Mon, 28 Dec 2026 22:25:47 +0000
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOzhMmsC/52OOw7CMBBEr4JcY+RdCI6ouAei8GdNjEQc2cECo
 twdOzS0UEzxpNGbmVii6Cmxw2pikbJPPvQFtusVM53qL8S9LcxQ4B4QJddRWefHF89hQE69HYL
 vR15C0SlT+1xAu7OoW9lIyYppiOT8Y1k5nT+c7vpKZqzq2uh8GkN8Ljcy1N5vixm44NQ6bAQBO
 JBHW86rjQk3Vhcz/uHE4my0oFY7JQ3At3Oe5zf1cEj1PAEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=2800;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=08Dc3P/21YKUJE5l7fstt8bqz1unqfQpfqsvjpSLCMc=;
 b=Xuaw4BM4qm0XcAwVhB9j678SMzPt8lc3dVgZfkWMrm6YN5f6Mh0V3KQeoM5q1fhlQ6rJQDEYL
 tE/uvNXAY/aBMch6dn85EV+6qpWQkBEqwOJU6+awZXlWQspvsti+rB2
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
bGUgZW50cnkgZm9yIHRoZSBMVFMgYm9hcmQuCgpDaGFuZ2VzIGluIHYzOgotIERyb3BwZWQgdGhl
IHZlcmJvc2UgZXhwbGFuYXRpb24gb2YgaW5jb3JyZWN0IGVuZHBvaW50IHJlZyB2YWx1ZXMKICBm
cm9tIHRoZSB2b3AyIGJpbmRpbmcgZGVzY3JpcHRpb24sIHBlciByZXZpZXcuCgpTaWduZWQtb2Zm
LWJ5OiBCcmFkIEZpdHpwYXRyaWNrIDxicmFkQGRhbmdhLmNvbT4KLS0tCkJyYWQgRml0enBhdHJp
Y2sgKDMpOgogICAgICBkdC1iaW5kaW5nczogZGlzcGxheTogdm9wMjogcmVxdWlyZSB0aGUgb3V0
cHV0IGludGVyZmFjZSBpZCBpbiBwb3J0IGVuZHBvaW50cwogICAgICBkdC1iaW5kaW5nczogYXJt
OiByb2NrY2hpcDogYWRkIE5hbm9QaSBSM1MtTFRTIGJvYXJkCiAgICAgIGFybTY0OiBkdHM6IHJv
Y2tjaGlwOiBhZGQgTmFub1BpIFIzUy1MVFMgYm9hcmQKCiAuLi4vZGV2aWNldHJlZS9iaW5kaW5n
cy9hcm0vcm9ja2NoaXAueWFtbCAgICAgICAgICB8ICA1ICsrCiAuLi4vYmluZGluZ3MvZGlzcGxh
eS9yb2NrY2hpcC9yb2NrY2hpcC12b3AyLnlhbWwgICB8IDEzICsrKysrCiBhcmNoL2FybTY0L2Jv
b3QvZHRzL3JvY2tjaGlwL01ha2VmaWxlICAgICAgICAgICAgICB8ICAxICsKIC4uLi9ib290L2R0
cy9yb2NrY2hpcC9yazM1NjYtbmFub3BpLXIzcy1sdHMuZHRzICAgIHwgNjYgKysrKysrKysrKysr
KysrKysrKysrKwogNCBmaWxlcyBjaGFuZ2VkLCA4NSBpbnNlcnRpb25zKCspCi0tLQpiYXNlLWNv
bW1pdDogNGRjZTk3YzZjMjY1NTQ0MzQyZTcxNmU2MmZkMjRiYmIyMzI1OTBjNQpjaGFuZ2UtaWQ6
IDIwMjYxMjI3LWJyYWRmaXR6LXZvcDItZW5kcG9pbnQtaW50ZXJmYWNlLWlkLTAxODRkMmI4NzU3
NwoKQmVzdCByZWdhcmRzLAotLSAgCkJyYWQgRml0enBhdHJpY2sgPGJyYWRAZGFuZ2EuY29tPgoK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1y
b2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlw
Cg==
