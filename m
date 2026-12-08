Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0873606A31D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 14:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rNg+YzDI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wVOMpwCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HRaO2cPvvjKKCp0UYGxbO1otTWMvyF0kbg0Qj3XFLRk=; b=rNg+YzDILu/RVgPpCc++1mzlu6
	V98L1v89UzIwzM5T0D/PUhBfN66vTUgErptnMfBpWZIytCgcii192eT5uiNGvUBcwJ6hhSdLB/19z
	3b3aykC4547WOWJSJcU2vP/LEpIiM20yCjhPEYsxj3tK5qlMbkkMjMS/dTHihMqGu8GOnk22OoBs7
	y3Ll9hrnD2hVIhk059Y1Bhr42uUm4SGI7YuAaZa2hlPKhdfZtzF4eag7vLiXtvAN+aLacp7w0fcO7
	8V6Bsy1GHeEKDroPfvTATixDzT0M/D+0M3yRgQUwHxRzTqcRre6BhF7DMnlwpBdjHPpGrQISE81VP
	XjgleQmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavja-00000009AIS-450g;
	Tue, 08 Dec 2026 13:59:58 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavjZ-00000009AHL-0zau;
	Tue, 08 Dec 2026 13:59:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=5ZTqpyp51C6StdQ5suKO/EYoZtMvO8jJlQ052Xo+2P0=; b=wVOMpwCZtVzoyYxMuCZ5IHe3yB
	EIZXdjy6fB7byyZJcm3UmMiHc8LmVKcmh+J3sb2ca6TgxE7mb6jM1YreMFFRD33/M5O7nN+e6sa/0
	MeZHQ3VH0YVip4eMihFFl5ci9DWinwKw8D3WTaBT6W2DASA5tR1jqR1NV0ZZb5wvFb6ZHk7yJ4qRC
	PoIJjj8zpO5cEAzQrhq5W6VcyrymvLCgEK2AEfntildqedh+lyeVBY1P1LFE8D4m2rZ5N3DoLvd3U
	1SttbE/MyFfb63N9FRy/qqlif48DllBwg02OHFn6LPTQyp2g7Vz1ACt8KW7HHwJUUjKvVwqgV5+43
	/HDS9hhw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: tomeu@tomeuvizoso.net, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
 p.zabel@pengutronix.de, ogabbay@kernel.org, zhangqing@rock-chips.com,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 3/8] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 08 Dec 2026 14:59:25 +0100
Message-ID: <aR3EEzopQRWU_vwFSHrqIg@sntech.de>
In-Reply-To: <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
 <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_055957_273282_22DD3C65 
X-CRM114-Status: UNSURE (   8.87  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDI0LiBOb3ZlbWJlciAyMDI2LCAwMTowMTozOCBNaXR0ZWxldXJvcMOkaXNj
aGUgTm9ybWFsemVpdCBzY2hyaWViIEppYXhpbmcgSHU6Cj4gVGhlIFJLMzU3NiBOUFUgSU9NTVUg
aXMgY29tcGF0aWJsZSB3aXRoIHJrMzU2OC1pb21tdSBidXQgbmVlZHMgZm91cgo+IGNsb2Nrczog
YWNsaywgaWZhY2UgYW5kIHRoZSB0d28gQ0JVRiBjbG9ja3MuIFdpdGhvdXQgYW55IG9uZSBvZiB0
aGVtIHRoZQo+IElPTU1VIHJlc2V0IGZhaWxzIGFuZCB0aGUgTlBVIGRvZXMgbm90IHByb2JlLgo+
IAo+IFNpZ25lZC1vZmYtYnk6IEppYXhpbmcgSHUgPGdhaGluZ0BnYWhpbmd3b28uY29tPgo+IEFj
a2VkLWJ5OiBDb25vciBEb29sZXkgPGNvbm9yLmRvb2xleUBtaWNyb2NoaXAuY29tPgo+IC0tLQo+
ICAuLi4vYmluZGluZ3MvaW9tbXUvcm9ja2NoaXAsaW9tbXUueWFtbCAgICAgICAgfCAyNiArKysr
KysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspCgpJIHRo
aW5rIHlvdSBtaWdodCB3YW50IHRvIHNlbmQgdGhpcyBzZXBhcmF0ZWx5IHRvIHRoZSBpb21tdSBt
YWludGFpbmVycywKYmVjYXVzZSBJIGRvbid0IHRoaW5rIHRoZXknbGwgZmluZCB0aGlzIG9uZSBw
YXRjaCBlYXNpbHkgaW4gdGhlIGJpZyBzZXJpZXMuCgoKSGVpa28KCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
