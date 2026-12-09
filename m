Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E9A606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 01:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wamQtXqW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Subject:References:
	In-Reply-To:Message-ID:Cc:To:From:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=sQJCgctge0VSgeLU1yVrIXR4j7mohE+mUL/CVQxBFrQ=; b=wamQtXqWs8Az9/ZxFx26J4FXtt
	Uk5pbLanDfRJZqyzDzwSo8lmq9kFVSKe7ARQ/lO+aTpw636xXCHa/oYd134a6w0kX2brClpIy0flw
	3oXmFSdsGs9PCEj5biDPUkLvgGb3VSsPxxwA2Lgqxpovd/iP2yRo/cfOpYn8S7iLCIRwhQOvb4XmT
	D/Fw7Ue7IG6Gwip5H6GkMTh1a+QT+e2g8FF/7ndp29b5aGT8WQDA3FQFhuzeVikcJGurvQMXLpBhh
	HO5aeeTtp54ajSzbISL3K3/lxWICoQZw9bEWrG6YDt5ARAAyMfdtR8afGnlxxNYO7o87ARS5YUpEs
	0N/xBXSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6cj-0000000AgJv-0QHb;
	Wed, 09 Dec 2026 01:37:37 +0000
Received: from sender5-of-o52.zoho.com ([165.173.182.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6cZ-0000000AgJH-48SI;
	Wed, 09 Dec 2026 01:37:36 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796780229; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Okq6SuK3XoJxvuqzfIqk2G7bnHsGgTxfx/9wcVgIH9CstYZAABjIYL2XO0LA0xAD5tamCTJ1jwgk8jwtdNGPFGf3oFjQ92cayRMhoBH31Tum5Vs+KMblVF4CDs9JKFR+ELlRT3TalPFECHIllYpI7FOkYlofViSLU37NAhiVYOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796780229; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4E48lA6qkhEHmlLx1y/SaRW73l/E2g5XIhohmTIqPfo=; 
	b=P9r4sSa0XZMBLv9bnO5sNysdxFGCHuHv4VSEExtxNQ47GG3wxmecR+FVCgZSn+8JV3eK3uRvhp1dQX9jAEUHoLCPs3shAf/noG2IwwMVdWkWKtyGekSo11F+mosimV4urTL4aXzVIddpKxLzKpUX3JjjbzRTbH0qfhTlnwqh16U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	spf=pass  smtp.mailfrom=thesnowfield@sakurapi.org;
	dmarc=pass header.from=<thesnowfield@sakurapi.org>
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1796780227150978.8600681866956; Tue, 8 Dec 2026 17:37:07 -0800 (PST)
Date: Wed, 09 Dec 2026 09:37:07 +0800
From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
To: =?UTF-8?Q?=22Heiko_St=C3=BCbner=22?= <heiko@sntech.de>
Cc: "Chaoyi Chen" <chaoyi.chen@rock-chips.com>,
	"Sandy Huang" <hjc@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Damon Ding" <damon.ding@rock-chips.com>,
	"Yuanpai Zhang" <ssp97@sakurapi.org>,
	"dri-devel" <dri-devel@lists.freedesktop.org>,
	"devicetree" <devicetree@vger.kernel.org>,
	"linux-rockchip" <linux-rockchip@lists.infradead.org>,
	"linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>
Message-ID: <1a258727a2c.85e1b2da91020.1038216364344112680@sakurapi.org>
In-Reply-To: <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org> <1a2507ef625.222204e0226351.605676303231942560@sakurapi.org> <44c477b2-e311-4522-ad44-370e8b1b0dbf@rock-chips.com> <qGCyiQvTRxClTdfiq3kYmA@sntech.de>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_173728_096043_00EC98A4 
X-CRM114-Status: GOOD (  19.41  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmtzIGZvciByZXNlYXJjaGluZy4gSSd2ZSBzdWJtaXR0ZWQgcGF0Y2ggdjIsIHVwZGF0ZSB0
aGUgcmVzb2x1dGlvbiB0byAxMDgwcC4gOikKCgpGcm9tOiBIZWlrbyBTdMO8Ym5lciA8aGVpa29A
c250ZWNoLmRlPgpUbzogIkNoaXl1a2kgQWthdHN1a2kiPHRoZXNub3dmaWVsZEBzYWt1cmFwaS5v
cmc+LCAiQ2hhb3lpIENoZW4iPGNoYW95aS5jaGVuQHJvY2stY2hpcHMuY29tPgpDYzogIlNhbmR5
IEh1YW5nIjxoamNAcm9jay1jaGlwcy5jb20+LCAiQW5keSBZYW4iPGFuZHlzaHJrQDE2My5jb20+
LCAiUm9iIEhlcnJpbmciPHJvYmhAa2VybmVsLm9yZz4sICJLcnp5c3p0b2YgS296bG93c2tpIjxr
cnprK2R0QGtlcm5lbC5vcmc+LCAiQ29ub3IgRG9vbGV5Ijxjb25vcitkdEBrZXJuZWwub3JnPiwg
IkRhbW9uIERpbmciPGRhbW9uLmRpbmdAcm9jay1jaGlwcy5jb20+LCAiWXVhbnBhaSBaaGFuZyI8
c3NwOTdAc2FrdXJhcGkub3JnPiwgImRyaS1kZXZlbCI8ZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNr
dG9wLm9yZz4sICJkZXZpY2V0cmVlIjxkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZz4sICJsaW51
eC1yb2NrY2hpcCI8bGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZz4sICJsaW51eC1h
cm0ta2VybmVsIjxsaW51eC1hcm0ta2VybmVsQGxpc3RzLmluZnJhZGVhZC5vcmc+LCAibGludXgt
a2VybmVsIjxsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnPgpEYXRlOiBUdWUsIDA4IERlYyAy
MDI2IDIwOjUyOjQ0ICswODAwClN1YmplY3Q6IFJlOiBbUEFUQ0ggMi8zXSBkcm0vcm9ja2NoaXA6
IHZvcDogQWRkIHN1cHBvcnQgZm9yIFJLMzMwOAoKID4gQW0gRGllbnN0YWcsIDguIERlemVtYmVy
IDIwMjYsIDAzOjQwOjE4IE1pdHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgQ2hh
b3lpIENoZW46IAogPiA+IEhpLCAKID4gPiAKID4gPiBPbiAxMi83LzIwMjYgODozMyBQTSwgQ2hp
eXVraSBBa2F0c3VraSB3cm90ZTogCiA+ID4gPiBIaSBDaGFveWksIAogPiA+ID4gCiA+ID4gPiBU
aGFua3MgZm9yIHRoZSByZXZpZXcuIAogPiA+ID4gCiA+ID4gPiAxMjgweDgwMCBpcyBjYW1lIGZy
b20gdGhlIFZPUCBjaGFwdGVyIGluIHRoZSBSSzMzMDggVFJNLVBhcnQyIChSZXZpc2lvbiAxLjEs
IEF1Zy4gMjAxOCksIAogPiA+ID4gYWx0aG91Z2ggb3RoZXIgc2VjdGlvbnMgb2YgdGhlIGRhdGFz
aGVldC9UUk0gbWVudGlvbiAxMDgwcC4gCiA+ID4gPiAKID4gPiA+IFNpbmNlIHRoZXJlIHNlZW1z
IHRvIGJlIGFuIGluY29uc2lzdGVuY3kgaW4gdGhlIGRvY3VtZW50YXRpb24sIAogPiA+ID4gY291
bGQgeW91IGNvbmZpcm0gd2hldGhlciB0aGUgUkszMzA4IFZPUCBoYXJkd2FyZSBhY3R1YWxseSBz
dXBwb3J0cyB1cCB0byAxOTIweDEwODA/IAogPiA+ID4gCiA+ID4gPiBJZiAxOTIweDEwODAgaXMg
dGhlIGFjdHVhbCB0aGUgbGltaXQsIEkgd2lsbCB1cGRhdGUgdG8gMTkyMHgxMDgwIGluIHYyLiAK
ID4gPiA+IAogPiA+IAogPiA+IEl0IHNlZW1zIHRoZXJlIGFyZSB0d28gY2hpcCB2YXJpYW50czog
UkszMzA4L1JLMzMwOEIgCiA+ID4gCiA+ID4gVGhlIHR3byBzZWVtIHRvIGRpZmZlciBpbiB0ZXJt
cyBvZiBtYXhpbXVtIHJlc29sdXRpb24sIGJ1dCAKID4gPiB1bmZvcnR1bmF0ZWx5IEkgY2FuIG5v
IGxvbmdlciBmaW5kIHRoZSByZWNvcmRzLiAKID4gIAogPiBMb29raW5nIHRocm91Z2ggYSBsb3Qg
b2YgdGhlIFJLMzMwOC12YXJpYW50LWRhdGFzaGVldHMgdGhlIGludGVybmV0IAogPiBhbGwgb2Yg
dGhlIHJrMzMwOC12YXJpYW50cyAtIGluY2x1ZGluZyB0aGUgUkszMzA4YiAoYW5kIGItcywgaDEs
IGgxLXMsIAogPiBoMiwgaiwgaykgbGlzdCBhIHJlc29sdXRpb24gb2YgMTA4MHAgZm9yIHRoZSBW
T1AuIAogPiAgCiA+IFNvIGl0IGRvZXMgc2VlbSAxMDgwcCBpcyB0aGUgY29ycmVjdCB2YWx1ZSBo
ZXJlIDstKSAKID4gIAogPiAgCiA+IEhlaWtvIAogPiAgCiA+ICAKID4gCgoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxp
bmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
