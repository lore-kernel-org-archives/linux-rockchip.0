Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF03606A32D
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 12:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nhLtYGFe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=vpcUfUky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F6O/FrN+Per+C8RtPB/07duvnHs3oLaUZ66en6UKeRE=; b=nhLtYGFee/QJbvRWToN8qJ/FDZ
	MQVL2OtJRUW5lp0/PVZwzJGmplbuhQthS4UBq6KqwL/1SNXzde4guWwxgtNDv1JQmZ6oWMQrSSCHD
	+7abTixTEtIrSy/jFZNZe9HWZAN5BKHSHbS3V0J9TWrUsXIdvrDX1sKD9gAO8tJAVhAWRb+VPa2Vj
	7R276zJ5Poal1BGXHMzNAJPzMPilJVRy9rs2l7qmsyH7LuN0KQDvprxmwm22eY5xn9m1kcKcnkA4W
	og8VX5qQ2SW66iJjg9SU/zb1slEjaZDC2S3vahkE6t+aQvvhoTuAQ/C2mcT06fLLhXBVp1NXkgs08
	GOStkHzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaugs-0000000916P-3jYs;
	Tue, 08 Dec 2026 12:53:06 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaugm-0000000914k-0dld;
	Tue, 08 Dec 2026 12:53:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=SbwNt9G6h9suOc8J3mZt+9FSvnli0/yQjL0RkmtjC0k=; b=vpcUfUkylt4yWyVd/CW2QpFDt/
	9BykKS6d2Fbz9w2v+28522N7VsrgaGpjXQQAuu8mTRdtRPpv+qfFKrKIvXG2lxTVr55KR4v+/Y4nA
	44i8hwrKVqLVM2B0yw0J1MslrJ2VsXYxZv1+kCZWzIwm0jBHN7HutZ7RcGCL2LDZ9ueZM44eR3cef
	bVkpwGADWUZW16560DVf3bAcsLYOXV0Ug77Ef4s/TyhaFoZVEI/Ag3to4CH8J5hXc/9PXEhQMU+kK
	qxW5FFusTgZ5kQKJn928yNv3ANYcndo5DQhTPbunzE621rT805hgvPx6SASjT4GZvwreOehmEr6xp
	nZAEWjAg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Damon Ding <damon.ding@rock-chips.com>,
 Yuanpai Zhang <ssp97@sakurapi.org>,
 dri-devel <dri-devel@lists.freedesktop.org>,
 devicetree <devicetree@vger.kernel.org>,
 linux-rockchip <linux-rockchip@lists.infradead.org>,
 linux-arm-kernel <linux-arm-kernel@lists.infradead.org>,
 linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
Date: Tue, 08 Dec 2026 13:52:44 +0100
Message-ID: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
In-Reply-To: <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org>
 <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045300_261607_7799D241 
X-CRM114-Status: GOOD (  15.88  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIDguIERlemVtYmVyIDIwMjYsIDAzOjQwOjE4IE1pdHRlbGV1cm9ww6Rpc2No
ZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQ2hhb3lpIENoZW46Cj4gSGksCj4gCj4gT24gMTIvNy8yMDI2
IDg6MzMgUE0sIENoaXl1a2kgQWthdHN1a2kgd3JvdGU6Cj4gPiBIaSBDaGFveWksCj4gPiAKPiA+
IFRoYW5rcyBmb3IgdGhlIHJldmlldy4KPiA+IAo+ID4gMTI4MHg4MDAgaXMgY2FtZSBmcm9tIHRo
ZSBWT1AgY2hhcHRlciBpbiB0aGUgUkszMzA4IFRSTS1QYXJ0MiAoUmV2aXNpb24gMS4xLCBBdWcu
IDIwMTgpLAo+ID4gYWx0aG91Z2ggb3RoZXIgc2VjdGlvbnMgb2YgdGhlIGRhdGFzaGVldC9UUk0g
bWVudGlvbiAxMDgwcC4KPiA+IAo+ID4gU2luY2UgdGhlcmUgc2VlbXMgdG8gYmUgYW4gaW5jb25z
aXN0ZW5jeSBpbiB0aGUgZG9jdW1lbnRhdGlvbiwKPiA+IGNvdWxkIHlvdSBjb25maXJtIHdoZXRo
ZXIgdGhlIFJLMzMwOCBWT1AgaGFyZHdhcmUgYWN0dWFsbHkgc3VwcG9ydHMgdXAgdG8gMTkyMHgx
MDgwPwo+ID4gCj4gPiBJZiAxOTIweDEwODAgaXMgdGhlIGFjdHVhbCB0aGUgbGltaXQsIEkgd2ls
bCB1cGRhdGUgdG8gMTkyMHgxMDgwIGluIHYyLgo+ID4gCj4gCj4gSXQgc2VlbXMgdGhlcmUgYXJl
IHR3byBjaGlwIHZhcmlhbnRzOiBSSzMzMDgvUkszMzA4Qgo+IAo+IFRoZSB0d28gc2VlbSB0byBk
aWZmZXIgaW4gdGVybXMgb2YgbWF4aW11bSByZXNvbHV0aW9uLCBidXQKPiB1bmZvcnR1bmF0ZWx5
IEkgY2FuIG5vIGxvbmdlciBmaW5kIHRoZSByZWNvcmRzLgoKTG9va2luZyB0aHJvdWdoIGEgbG90
IG9mIHRoZSBSSzMzMDgtdmFyaWFudC1kYXRhc2hlZXRzIHRoZSBpbnRlcm5ldAphbGwgb2YgdGhl
IHJrMzMwOC12YXJpYW50cyAtIGluY2x1ZGluZyB0aGUgUkszMzA4YiAoYW5kIGItcywgaDEsIGgx
LXMsCmgyLCBqLCBrKSBsaXN0IGEgcmVzb2x1dGlvbiBvZiAxMDgwcCBmb3IgdGhlIFZPUC4KClNv
IGl0IGRvZXMgc2VlbSAxMDgwcCBpcyB0aGUgY29ycmVjdCB2YWx1ZSBoZXJlIDstKQoKCkhlaWtv
CgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2No
aXAK
