Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280C2606A335
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 17:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vspvnr2c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEaT54yQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WpB/HUqXfhH/WnbSx0DBPnuv6nT3EMpwvw5UTbppPlQ=; b=vspvnr2c+Wd1P7hHokedc7SdsD
	LgbmNZjo5LZzcS5fT5DQ70SqHYVc3BeGmb0ixhWae5moGLm1FAUEXqbsd23/RgRYnGPGef2KjAJNf
	X3IwZueE+C8gvAzjY+Y1pAZUBrg7xHuC77OytJc96uP9LapJ+UrbmAdGQJbyMomnGnl1+E/hN0Psh
	HC9QMz1hmR8+jpWzP1GamZbSOmGy+pISo0nXUxvdtAF/1zq/SxnNluJQJiJ3kC1gOI7LAC3PYxvsh
	qn6Ob9JbgDwnbpRaOcwYZ8kQawEi4DM6Ez3aJe1xIfbFq1ENe3kZv0cpYicI/tVl/Nczk5e+F53yo
	RapRThMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibHe-00000004NTJ-0uGx;
	Tue, 29 Dec 2026 17:46:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibHc-00000004NSY-2nxe;
	Tue, 29 Dec 2026 17:46:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E8AF43CA1;
	Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798566408;
	b=Kg3IrQE0pO3qA5vQZ4P9q2LZePbfeSx0Mpf15NImqFLeRf6KnjbuKymD/P6JoErvKrvJ
	 kpOxGKmOw9BF0SNZq3r4cnZd3V+eUarrkyDiJODUCiSSGwtcwO6ILtzPxTwJ39VhYI35z
	 itlpd/3UhGumbCe0p6S18nb0hOs0nAkeK3gRKNzQ2C83fBBGf035FbDNd1cOTqHx4L0fE
	 J5b5Hmf63L8O82cvksOHlDfqWC5kYv19hYOwlYzWc/AdF+Vjmdz6E+ov+Xwau5OO94FJg
	 4kkUbqsaYukCw1yTWS0Jc271YEfwGnrWuyWq90Nckt/ifJnWxfR7lKfJYkLljIFAG1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798566408;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HvJZYpb7KzAUFIDv+yqpdaNbCRZKLJfDuc//IQURtDQ=;
	b=gpKPYSilZMFtdJFsDghH8Uv2iMNvO71dXINYMAcr7hmFZ7PSsTNaPhOV0ryPVngWtkBh
	 zCjEbruixdfEU3nDP8Xzq1tCMHsSBxyfWXpXNmcMifjotk2A2/3l6TL3vXWJlYgd+/olz
	 6qQedOMtF0glQra5A/9yKke8O9GJyjf15zNhHQmZo0xTnXBQCPsU8RR8WZC0+Dp0ZDA52
	 VbZ9xGCcGJZ94YEWdb2qbJsLpvYZw+1j+ELaWGHtDqjJ2Gr8wynAWKPi/ohntXySHAUqs
	 XITeEZkQWG3sWZYthwptNNLnYaGg6OLWB4nJTNrNZS0oGAlQzqN7MABPDRkd6AZwg7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 564E31F000D9;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566407;
	bh=HvJZYpb7KzAUFIDv+yqpdaNbCRZKLJfDuc//IQURtDQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kEaT54yQL4c8lef36Rxf7i3gkG4444ELzcOvdIwI8kPpc6XPEm//JR5YFtFijbzsy
	 Q3SQmt0qVKyiFp6t4rIdZtddm/HbuMzLoMQ8wa9lM24WzsVwuZtTHZDH+usVKVubZQ
	 6nqFhYFYI/Fivrhwuw4hZJtjaP9ZQRRndk39xl4zubmLsMTMZk7f5reWNOvEdwNS6S
	 abuKGYYvFrmeVIQpcUMsnwUZtw189506ZiYhKp3Barw3pWuE5LSV0/5EXXIbrPpQA5
	 24a3+lzIzYoqlsTfGoAOo2sq7Ai8QdP4bqlpx9ddoYdLTY8atxeLnUAh1EaZ6Dbqcn
	 jkVuLkW6kPLWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABBA95882D;
	Tue, 29 Dec 2026 17:46:46 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v4 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Tue, 29 Dec 2026 17:46:46 +0000
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAbyM2sC/53OTW7CMBAF4Ksgr+vKM0mw1RX3QCz8My5GIo7sY
 NFGuTs2bFBX0MUsnvT0vVlYphQos6/NwhKVkEMca+g/Nswe9fhNPLiaGQrcAqLkJmnnw/zLS5y
 Q0+imGMaZ16PktW19LkD1Do2Sg5SsSlMiH673lf3hkfPFnMjOjW6NY8hzTD/3Nwq03nuLBbjgp
 DwOggA8yJ2rz+tPG8+sLRb8h4nVHIwgZbyWFuCv2T2b6jWzq6YEUFL3RnRb9Wyu63oDdnpvTZA
 BAAA=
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
 Brad Fitzpatrick <brad@danga.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=2955;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=+F2qwopjLEBEuu5ubDJ6gfvF8Dnvpq7cVwa/64oam10=;
 b=pwBPobZVKQ8Ko1M+4YBnHO5n7v9ULRCLFkuaqbe6qNWhBMPi4K/vm35MnvwH7fOsISvQ/ESMt
 n7Ieqlh/bEpAiqkKHtEvSLRK0ipj3nTmIy1mCT/FYkYMTEoo4i+DWrF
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
bGUgZW50cnkgZm9yIHRoZSBMVFMgYm9hcmQuCgpDaGFuZ2VzIGluIHYzOgotIERyb3BwZWQgdGhl
IHZlcmJvc2UgZXhwbGFuYXRpb24gb2YgaW5jb3JyZWN0IGVuZHBvaW50IHJlZyB2YWx1ZXMKICBm
cm9tIHRoZSB2b3AyIGJpbmRpbmcgZGVzY3JpcHRpb24sIHBlciByZXZpZXcuCgpDaGFuZ2VzIGlu
IHY0OgotIFJlc3RvcmVkIHRoZSBTaWduZWQtb2ZmLWJ5IGRyb3BwZWQgZnJvbSBwYXRjaCAxIGR1
cmluZyB0aGUgdjMKICByZXdvcmsuCi0gQ2FycmllZCBLcnp5c3p0b2YncyBBY2tlZC1ieSBmb3Ig
dGhlIHJvY2tjaGlwLnlhbWwgcGF0Y2guCgpTaWduZWQtb2ZmLWJ5OiBCcmFkIEZpdHpwYXRyaWNr
IDxicmFkQGRhbmdhLmNvbT4KLS0tCkJyYWQgRml0enBhdHJpY2sgKDMpOgogICAgICBkdC1iaW5k
aW5nczogZGlzcGxheTogdm9wMjogcmVxdWlyZSB0aGUgb3V0cHV0IGludGVyZmFjZSBpZCBpbiBw
b3J0IGVuZHBvaW50cwogICAgICBkdC1iaW5kaW5nczogYXJtOiByb2NrY2hpcDogYWRkIE5hbm9Q
aSBSM1MtTFRTIGJvYXJkCiAgICAgIGFybTY0OiBkdHM6IHJvY2tjaGlwOiBhZGQgTmFub1BpIFIz
Uy1MVFMgYm9hcmQKCiAuLi4vZGV2aWNldHJlZS9iaW5kaW5ncy9hcm0vcm9ja2NoaXAueWFtbCAg
ICAgICAgICB8ICA1ICsrCiAuLi4vYmluZGluZ3MvZGlzcGxheS9yb2NrY2hpcC9yb2NrY2hpcC12
b3AyLnlhbWwgICB8IDEzICsrKysrCiBhcmNoL2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL01ha2Vm
aWxlICAgICAgICAgICAgICB8ICAxICsKIC4uLi9ib290L2R0cy9yb2NrY2hpcC9yazM1NjYtbmFu
b3BpLXIzcy1sdHMuZHRzICAgIHwgNjYgKysrKysrKysrKysrKysrKysrKysrKwogNCBmaWxlcyBj
aGFuZ2VkLCA4NSBpbnNlcnRpb25zKCspCi0tLQpiYXNlLWNvbW1pdDogNGRjZTk3YzZjMjY1NTQ0
MzQyZTcxNmU2MmZkMjRiYmIyMzI1OTBjNQpjaGFuZ2UtaWQ6IDIwMjYxMjI3LWJyYWRmaXR6LXZv
cDItZW5kcG9pbnQtaW50ZXJmYWNlLWlkLTAxODRkMmI4NzU3NwoKQmVzdCByZWdhcmRzLAotLSAg
CkJyYWQgRml0enBhdHJpY2sgPGJyYWRAZGFuZ2EuY29tPgoKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QK
TGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
