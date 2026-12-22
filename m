Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3956D606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JFvgedL8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNnOghHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fr4PqB8c8A6sp5HxcTbDumFTS+jz317aC0CP1m8vk34=; b=JFvgedL8CvUIlOBB4Aojtpm2+W
	oRmDUHAS3qBXRJFERG50ChIInF8PKcwZS/jK8TiNhag+mY9wGm4zmmUw3zW5T9qA57HdUE+OXmnoa
	z+K4yTbRmpy1V3G7x+ixpDKEBPHM9SpnzNOEQVB6z29D6BkH/hAW8RSsc3fBTrEGZz8/icwCpvlnQ
	rKagAuszjcXOUCCctvkyZOrXOtJyHALrTd/svLJHOghdg5aB0YUogPDicdYXgj7gLRUhUYC07AMld
	dHj9jiwtUM867vC3Q+S8uhawMcZ+xORQxcv8KOGZZyDMywN++XQ1B7LZ9JfDUpqHNlVaGcu0G/0Qr
	6eGtL02w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1P6-0000000AtqX-1BYt;
	Tue, 22 Dec 2026 15:03:52 +0000
Received: from mail-ej2-x08.google.com ([2a00:1450:4864:34::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Ox-0000000Atld-2LZ8
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:45 +0000
Received: by mail-ej2-x08.google.com with SMTP id a640c23a62f3a-c5582d80c51so48932366b.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 07:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951821; cv=none;
        d=google.com; s=arc-20260327;
        b=SY2ccs2TjwKhb/flVpwn39WQGGnU6XjUWjZMi+vvbXKsCAAx9us2go/8qNcqHYoTBa
         5sA7zxfQiJ08RfadqpVCCvD8EPbWY4UDFEFIdOZ8RAjF7w9l9zrcGY9rpF/eNZhUUy5W
         zJ33XXZODmMbqrKb5DR/zt9gRwQrR59f/vr06cqs/YMVoWRqaR6U+Kz1jqh8c9bPRlbl
         bE6M59fLhfrJw6LE+uCvB+pE1JEICiB6wcFg9GNoPNm+ePsOLWOliAdgYYMFFSR7QkD6
         TjhFgrqNkuIUMHe/6yoNHKvAgkGoRkD+B38Eegptb0vdNbB4LoXR3GJ3IEH1sspHjaKG
         Fi3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        fh=3neQiaCaZfs+dvbVJKp0VyIh0307unmyeFxJ/CQq8Ak=;
        b=cvlnAiK5zqw1clZhTKOmkNJIKqKRogf+RuN2cmzdbag/73zK3rZytJV9tv4vW1LiKp
         kpM0k7CEtiurCp0FxnPqqKX27TNapdq2cvL8hfkYjOBeX6erJ7LdX0QiSyAhSUp7i5R4
         r7mAMYnBukCLe1QSd/4Fm4luk8LDFFkwdS2kxEKYTWq+jlbxdRN507HZP/u2UrPdyU3k
         BDJvJuGo9CiAPTgrYf8GXffyYeESDSN37q0yIXLYNrOGI9aaSnZ1YxAXkvNH0kpTVSRx
         H3vez1pm986+sBvDo5iA8Ry98OKQxhjoOCIEABjgq10uR+UpOEU9hKbMDzfhPWEgVnK8
         kIEA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951821; x=1798556621; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=iNnOghHDDsrCTiGuwJFPMgdD1688KFu30Isc5VhB7aLVsgmjLOgdY4PYRLeR+WmBUz
         kLlSgFffqzWRG1ZYBDWfrOVMITOh4Se3nlMaH3lTZarCv5HEBdDmZIGic8fhUqaFK/wh
         DtirJvjByqdA+9S8rN7pe7JzVUqBGdboSL6exRwT5L3o41Q/rrYX0sO7M/hZrUlvr5Fi
         4uultvb3A9ISSMc2hHji1IhJ3rzp19YGJhpMigI6v4dF4AGu2J4PfRFO7jt7oUXHH9Lt
         w1vDembdHvb48B0sAEuL9Rc873CxH8hwj8qmEpq6os8RKylwiUH9bfIBwrye4P+PIVMt
         zvPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951821; x=1798556621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=Txh9c8oKrYui76I9aw/aY9URV0EMQ8txblydZ3HDCM7LlxX6/GFBkscpXKY6y0b1Gd
         G/ASoTK7z3t9rEvTWCB3IQTiPpVUs+Jjn5kb4eEldP6ZkphDw0Wzqc96lg04V7czsHpK
         fCmcKjwuc3jy0Wzv330NFB4ZYbtSKsrNPahnk5fBpUhzYjd9nid6yBTXUYJ7NPJ2tDcs
         u4iNBH4/HatEyvSwKNCNUcvGUQCtyxqh7hlvgFEJpdBQTcgGatkk3ttKnfaeZQIExqjK
         71sZJlUqvVS6PZp6d/TgBgSXw1XXnzXjfONEQaI9fNtdmkbBaoDsRWiQpVJnhydCtF3Z
         k4YA==
X-Forwarded-Encrypted: i=1; AL+hErG0717FA97kSMXpkVThf74xIDJiBciuOjPiQQgcQS3gFZlH1SWSch5svOl4LZA46XEZ6p2XbWhOnxlkX5tpvQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHPMR8f1L2RZJ3IHmmXHtyBh8KNFOx+m7j6Vd3yYlStxWVP49Du
	VNP7dEENcf7PSgflk5EQgntO0vpohUPThy3DIKaP5adHDP+McgvDiN66M9moGyyWMZ1EfcmAZ2y
	O/p9D3NIUnNByr81YyURSQgdpmDHV2fA=
X-Gm-Gg: AZFdTZf+FlYiYhmGj02MzKPNRzAuFPwZaHYzJEETk98RNJTX7Yjlv9IDabQnojH05nn
	U8ObK1aF1RWq+qU6itdVsK8urim6Lt/WyTjwPxzoVKKvI4946C23XjMzfJHM/6HALKTtmd1J44J
	kZX5m6N+qDYQYx5uHaNwjsB7SSugx2P/CU8aDQsK7Z198ximuTRDUHo9nAa4O74Le+wKtNFPxiO
	3apTqwvz398VciBj2/r2veudbN6ofG0wkhRPdap4dgDfVl81lldmrQMjua9kWflIGyQDKTEnrh7
	m0mzSBxuUz0X9cqDiFqEmc6xrzwa0PtvOQDUn4LXcBvN2cbtBLe5NrnCnyoxSVYt65FRl8/Mw6j
	wHWo29BvmtNqVu29jHZ9dtyjJv5rmX79nECqCo10czo7NuWVZVTVzuLvoAwSdMr8JmiyCeOYZVh
	5QWDqxJsNk49YspqZj5rZcpBr3/+n5t4gj
X-Received: by 2002:a17:907:3f83:b0:c52:5592:14c1 with SMTP id
 a640c23a62f3a-c59ea94be52mr165467266b.46.1797951820379; Tue, 22 Dec 2026
 07:03:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com> <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
 <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
In-Reply-To: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 23:03:29 +0800
X-Gm-Features: Aa3M54oVocGVQC0cDBTpyKIlEYfC6-A4rAXfVPgm4_GpeZWklu0_WAaqNci1lbg
Message-ID: <CALj3r0iXG=v8m=tg8pHKsEuJ9DrfhEcPBbh6RCM=oA7iChFZOA@mail.gmail.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	David Wu <david.wu@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Andreas Ziegler <ziegler.andreas@siemens.com>, 
	Felix Moessbauer <felix.moessbauer@siemens.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_070343_661974_88CD8DB8 
X-CRM114-Status: GOOD (  43.43  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RmxvcmlhbiBCZXpkZWthIDxmbG9yaWFuLmJlemRla2FAc2llbWVucy5jb20+IOS6jjIwMjblubQx
MuaciDIy5pel5ZGo5LqMIDIyOjUy5YaZ6YGT77yaCj4KPiBPbiBUdWUgRGVjIDIyLCAyMDI2IGF0
IDM6NDQgUE0gQ0VULCBDb2lhIFByYW50IHdyb3RlOgo+ID4gRmxvcmlhbiBCZXpkZWthIDxmbG9y
aWFuLmJlemRla2FAc2llbWVucy5jb20+IOS6jjIwMjblubQxMuaciDIy5pel5ZGo5LqMIDIyOjMy
5YaZ6YGT77yaCj4gPj4KPiA+PiBPbiBTYXQgT2N0IDE3LCAyMDI2IGF0IDc6NDMgQU0gQ0VTVCwg
Q29pYSBQcmFudCB3cm90ZToKPiA+PiA+IE9uIHNvbWUgaGFyZHdhcmUgdXNpbmcgdGhlIERlc2ln
bldhcmUgWFBDUyBJUCAoZS5nLiwgUkszNTY4IE1BQyBzaWRlCj4gPj4gPiBTR01JSSksIHRoZSBQ
Q1MgZG9lcyBub3QgYXV0b21hdGljYWxseSByZXN0YXJ0IGF1dG8tbmVnb3RpYXRpb24gd2hlbiB0
aGUKPiA+PiA+IGxpbmsgZ29lcyBkb3duIGFuZCBjb21lcyBiYWNrIHVwLiBXaXRob3V0IGFuIGV4
cGxpY2l0IEFOUkVTVEFSVCwgdGhlIGxpbmsKPiA+PiA+IHN0YXlzIGRvd24gZm9yZXZlci4KPiA+
PiA+Cj4gPj4gPiBBZGQgQk1DUl9BTlJFU1RBUlQgaW4gdHdvIHBsYWNlczoKPiA+PiA+IDEuIElu
IHhwY3NfY29uZmlnX2FuZWdfYzM3X3NnbWlpKCksIHdoZW4gc3RhcnRpbmcgQU4sIHNldCBBTlJF
U1RBUlQKPiA+PiA+ICAgIGFsb25nc2lkZSBBTkVOQUJMRSB0byBpbml0aWF0ZSBhIGZyZXNoIG5l
Z290aWF0aW9uLgo+ID4+ID4gMi4gSW4geHBjc19nZXRfc3RhdGVfYzM3X3NnbWlpKCksIHdoZW4g
bGluayBpcyBkb3duIGFuZCBBTiBjb21wbGV0aW9uIGlzCj4gPj4gPiAgICBkZXRlY3RlZCwgY2xl
YXIgdGhlIGludGVycnVwdCBhbmQgdHJpZ2dlciBBTlJFU1RBUlQgdG8gcmVzdGFydCB0aGUKPiA+
PiA+ICAgIG5lZ290aWF0aW9uIHByb2Nlc3MuIFByb3BhZ2F0ZSB0aGUgcmV0dXJuIHZhbHVlIG9m
IHRoZSByZXN0YXJ0IHNvCj4gPj4gPiAgICBlcnJvcnMgYXJlIG5vdCBzaWxlbnRseSBpZ25vcmVk
Lgo+ID4+ID4KPiA+PiA+IFRoZSByZXN0YXJ0IGNhbm5vdCBnbyB0aHJvdWdoIHRoZSAucGNzX2Fu
X3Jlc3RhcnQgb3A6IHBoeWxpbmsgb25seQo+ID4+ID4gY2FsbHMgaXQgZm9yIDgwMi4zeiBpbnRl
cmZhY2VzLCBhbmQgU0dNSUkgaXMgbm90IG9uZS4gQ2hhbmdpbmcgaGFyZHdhcmUKPiA+PiA+IHN0
YXRlIGZyb20gcGNzX2dldF9zdGF0ZSgpIGlzIGFscmVhZHkgZG9uZSBlbHNld2hlcmUgaW4gdGhp
cyBkcml2ZXIKPiA+PiA+ICh4cGNzX2dldF9zdGF0ZV9jNzMoKSBjYWxscyB4cGNzX3NvZnRfcmVz
ZXQoKSBhbmQgeHBjc19kb19jb25maWcoKSksCj4gPj4gPiBzbyB0aGUgc2FtZSBwYXR0ZXJuIGlz
IHVzZWQgaGVyZS4KPiA+PiA+Cj4gPj4gPiBUaGUgbGF0Y2ggaXMgY2xlYXJlZCBiZWZvcmUgaXNz
dWluZyB0aGUgcmVzdGFydCwgbm90IGFmdGVyOiBjbGVhcmluZyBpdAo+ID4+ID4gYWZ0ZXJ3YXJk
cyB3b3VsZCBkaXNjYXJkIGEgZnJlc2hseSBsYXRjaGVkIEFOQ01QTFQgZnJvbSB0aGUgbmV3Cj4g
Pj4gPiBuZWdvdGlhdGlvbi4gSWYgYW4gTURJTyBhY2Nlc3MgZmFpbHMgYXQgdGhpcyBwb2ludCwg
aXQgaW5kaWNhdGVzIGFuCj4gPj4gPiB1bnJlY292ZXJhYmxlIGhhcmR3YXJlIGNvbmRpdGlvbiB1
bnRpbCByZXNldC4KPiA+PiA+Cj4gPj4gPiBBbHNvIGNsZWFyIERXX1ZSX01JSV9BTl9JTlRSX1NU
UyBpbiB4cGNzX2NvbmZpZ19hbmVnX2MzN19zZ21paSgpIGJlZm9yZQo+ID4+ID4gc3RhcnRpbmcg
QU4sIG1hdGNoaW5nIHdoYXQgeHBjc19jb25maWdfYW5lZ19jMzdfMTAwMGJhc2V4KCkgYWxyZWFk
eSBkb2VzLgo+ID4+ID4gT24gdGhlIG5vbi1pbmJhbmQgcGF0aCB0aGUgZnVuY3Rpb24gbm93IHJl
dHVybnMgdGhlIHJlc3VsdCBvZiB0aGF0IHdyaXRlCj4gPj4gPiBpbnN0ZWFkIG9mIHRoZSBESUdf
Q1RSTDEgbW9kaWZ5Lgo+ID4+ID4KPiA+PiA+IFVwZGF0ZSB0aGUgY29tbWVudCBpbiB4cGNzX2Nv
bmZpZ19hbmVnX2MzN19zZ21paSgpIHRvIG5vdGUgdGhhdCBhbHRob3VnaAo+ID4+ID4gdGhlIERl
c2lnbldhcmUgZGF0YWJvb2sgc2F5cyBBTiByZXN0YXJ0IGlzIG5vdCBuZWVkZWQgZm9yIE1BQyBz
aWRlIFNHTUlJLAo+ID4+ID4gc29tZSBpbXBsZW1lbnRhdGlvbnMgKGUuZy4gUm9ja2NoaXAgUksz
NTY4KSByZXF1aXJlIGl0IHRvIHJlY292ZXIgdGhlCj4gPj4gPiBsaW5rIGFmdGVyIGEgZGlzY29u
bmVjdC4KPiA+PiA+Cj4gPj4gPiBUaGlzIGlzIG5vdCBhIGZpeCBmb3IgYW4gZXhpc3RpbmcgbWFp
bmxpbmUgcGxhdGZvcm06IHRoZSBhZmZlY3RlZAo+ID4+ID4gcGxhdGZvcm0gKFJLMzU2OCBYUENT
KSBpcyBpbnRyb2R1Y2VkIGxhdGVyIGluIHRoZSBzYW1lIHNlcmllcy4KPiA+PiA+Cj4gPj4gPiBU
ZXN0ZWQtYnk6IEppYXdlbiBXdSA8amlhd2Vud3VAdHJ1c3RuZXRpYy5jb20+Cj4gPj4gPiBUZXN0
ZWQtYnk6IE1heGltZSBDaGV2YWxsaWVyIDxtYXhpbWUuY2hldmFsbGllckBib290bGluLmNvbT4K
PiA+PiA+IFNpZ25lZC1vZmYtYnk6IENvaWEgUHJhbnQgPGNvaWFwcmFudEBnbWFpbC5jb20+Cj4g
Pj4gPiAtLS0KPiA+Pgo+ID4+IEhpIENvaWEsCj4gPj4KPiA+PiB0aGlzIHBhdGNoLCBub3cgY29t
bWl0IGU0MjMyOTk0NWQxNiBpbiB2Ny40LCBzZWVtcyB0byBicmVhayBsaW5rCj4gPj4gZGV0ZWN0
aW9uIG9uIEludGVsIG1HYkUgKGR3bWFjLWludGVsKSB3aXRoIGFuIFNHTUlJIFBIWSBiZWhpbmQg
dGhlCj4gPj4gWFBDUy4KPiA+Pgo+ID4+IE15IGhhcmR3YXJlIHJlcG9ydHMgdGhlIGRldmljZSB3
aXRoOgo+ID4+Cj4gPj4gICBpbnRlbC1ldGgtcGNpIDAwMDA6MDA6MWUuNCBlbm8zOiBjb25maWd1
cmluZyBmb3IgaW5iYW5kL3NnbWlpIGxpbmsgbW9kZQo+ID4+Cj4gPj4gU3ltcHRvbTogd2l0aCB0
aGUgY2FibGUgcGx1Z2dlZCBpbiBhdCBib290LCB0aGUgaW50ZXJmYWNlIG5ldmVyIGNvbWVzCj4g
Pj4gdXAuIFRoZSBQSFkgcmVwb3J0cyBsaW5rLCBidXQgdGhlIFhQQ1MgZG9lc24ndCwgc28gcGh5
bGluayBrZWVwcyB0aGUKPiA+PiBsaW5rIGRvd24uIFVucGx1Z2dpbmcgYW5kIHJlcGx1Z2dpbmcg
dGhlIGNhYmxlIGJyaW5ncyB0aGUgbGluayB1cC4KPiA+PiB2Ny4zIHdvcmtzIGZpbmUsIHJldmVy
dGluZyBlNDIzMjk5NDVkMTYgb24gdG9wIG9mIHY3LjQgZml4ZXMgaXQuCj4gPj4KPiA+PiBNeSB1
bmRlcnN0YW5kaW5nIG9mIHdoYXQgaGFwcGVuczoKPiA+Pgo+ID4+IDEuIHhwY3NfY29uZmlnX2Fu
ZWdfYzM3X3NnbWlpKCkgbm93IGNsZWFycyBEV19WUl9NSUlfQU5fSU5UUl9TVFMgYW5kCj4gPj4g
ICAgc2V0cyBCTUNSX0FOUkVTVEFSVCB3aGVuIHBoeWxpbmtfc3RhcnQoKSBjb25maWd1cmVzIHRo
ZSBQQ1MuIEJlZm9yZSwKPiA+PiAgICBpZiB0aGUgUEhZJ3MgY29wcGVyIGxpbmsgd2FzIGFscmVh
ZHkgdXAgKGUuZy4gZnJvbSBmaXJtd2FyZSksIHRoZQo+ID4+ICAgIHJlc3VsdCBvZiB0aGUgbGFz
dCBTR01JSSBBTiBzdGF5ZWQgaW4gdGhhdCByZWdpc3RlciBhbmQgdGhlIFhQQ1MKPiA+PiAgICBy
ZXBvcnRlZCBsaW5rIHVwLiBOb3cgaXQgaXMgY2xlYXJlZCwgYW5kIHRoZSBQSFkgYXBwYXJlbnRs
eSBkb2Vzbid0Cj4gPj4gICAgc2VuZCBhIG5ldyBTR01JSSBjb25maWcgd29yZCB3aXRoIGxpbmsg
dXAgdW5sZXNzIGl0cyBjb3BwZXIgbGluawo+ID4+ICAgIGNoYW5nZXMuIFNvIHRoZSBYUENTIHJl
cG9ydHMgbGluayBkb3duIHVudGlsIHRoZSBjYWJsZSBpcyByZXBsdWdnZWQuCj4gPj4KPiA+PiAy
LiB4cGNzX2dldF9zdGF0ZV9jMzdfc2dtaWkoKSBub3cgcmVzdGFydHMgQU4gb24gZXZlcnkgcG9s
bCB0aGF0IHNlZXMKPiA+PiAgICBsaW5rIGRvd24gd2l0aCBBTkNNUExUIGxhdGNoZWQuIHBoeWxp
bmtfcmVzb2x2ZSgpIGNhbGxzCj4gPj4gICAgcGNzX2dldF9zdGF0ZSgpIHR3aWNlIGluIGEgcm93
IHdoZW4gdGhlIGxpbmsgaXMgZG93biwgYW5kIGEgbGluay11cAo+ID4+ICAgIHJlc3VsdCBjYW4g
bGFuZCBiZXR3ZWVuIHRoZSByZWFkIGFuZCB0aGUgY2xlYXIsIHNvIGl0IGNhbiBiZQo+ID4+ICAg
IGNsZWFyZWQgYmVmb3JlIGl0IGlzIGV2ZXIgc2Vlbi4KPiA+Pgo+ID4+IFRoZSBjb21taXQgbWVz
c2FnZSBzYXlzIHRoZSBEZXNpZ25XYXJlIGRhdGFib29rIGRvZXNuJ3QgcmVxdWlyZSBhbiBBTgo+
ID4+IHJlc3RhcnQgZm9yIE1BQy1zaWRlIFNHTUlJIGFuZCB0aGF0IHRoaXMgaXMgYW4gUkszNTY4
IHF1aXJrLiBTaW5jZSB0aGUKPiA+PiBjaGFuZ2UgYXBwbGllcyB0byBldmVyeSBYUENTIHVzZXIs
IHdvdWxkIHlvdSBiZSBPSyB3aXRoIG1ha2luZyBpdAo+ID4+IG9wdC1pbj8gRm9yIGV4YW1wbGUs
IGEgZmxhZyBzZXQgYnkgeHBjc19ya19jcmVhdGUoKSAobGlrZQo+ID4+IHhwY3NfY29uZmlnX2Vl
ZV9tdWx0X2ZhY3QoKSkgdGhhdCBnYXRlcyBib3RoIHRoZSBJTlRSX1NUUyBjbGVhciBpbgo+ID4+
IGNvbmZpZ19hbmVnIGFuZCB0aGUgQU5SRVNUQVJUIGNhbGxzLgo+ID4+Cj4gPj4gI3JlZ3pib3Qg
aW50cm9kdWNlZDogZTQyMzI5OTQ1ZDE2Cj4gPj4KPiA+PiBUaGFua3MsCj4gPj4gRmxvcmlhbgo+
ID4+Cj4gPgo+ID4gSGkgRmxvcmlhbiwKPiA+Cj4gPiBBZ3JlZWQg4oCUIHRoYW5rcyBmb3IgdGhl
IHJlcG9ydCBhbmQgdGhlIGFuYWx5c2lzLgo+ID4KPiA+IFdoYXQncyBvZGQgaXMgdGhhdCBSb2Nr
Y2hpcCdzIG9yaWdpbmFsIHZlbmRvciBjb2RlIGNvbmZpZ3VyZXMgdGhlIFhQQ1MKPiA+IGluc2lk
ZSBgZHdtYWMtcmtgIHdpdGhvdXQgbmVlZGluZyBwb2xsaW5nIG9yIGFuIGBBTlJFU1RBUlRgIGF0
IGFsbC4KPiA+IE9uY2UgaXQncyB3aXJlZCB0aHJvdWdoIHRoZSBQQ1Mgc3Vic3lzdGVtLCB0aG91
Z2gsIGxpbmsgcmVjb3ZlcnkgYWZ0ZXIKPiA+IGEgZGlzY29ubmVjdCBzZWVtcyB0byBuZWVkIGl0
LCBzbyB0aGUgcm9vdCBjYXVzZSBzdGlsbCBuZWVkcyBtb3JlCj4gPiBkaWdnaW5nLgo+ID4KPiA+
IEluIHRoZSBtZWFudGltZSwgZ2F0aW5nIHRoaXMgYmVoaW5kIGEgcXVpcmsgZmxhZy4KPiA+Cj4g
PiBBcmUgeW91IHBsYW5uaW5nIHRvIHNlbmQgYSBwYXRjaCBmb3IgdGhpcz8gSWYgbm90LCBJIGNh
biBwdXQgb25lCj4gPiB0b2dldGhlciBhbmQgc3VibWl0IGl0IHNvb24gdG8gZml4IHRoZSByZWdy
ZXNzaW9uLgo+ID4KPgo+IEkgdGhpbmsgeW91IGFyZSBtdWNoIGRlZXBlciBpbnRvIHRoZSBjb2Rl
IHRoYW4gSSBhbS4gSSB3b3VsZCBoaWdobHkKPiBhcHByZWNpYXRlIGlmIHlvdSB3b3VsZCB0YWtl
IG92ZXIuIEkgY2FuIGhhcHBpbHkgb2ZmZXIgcmV2aWV3IGFuZAo+IHRlc3Rpbmcgb24gbXkgc2V0
dXAuCj4KPiBUaGFua3MgZm9yIHRoZSBzdXBlciBmYXN0IHJlcGx5IQo+Cj4gRmxvcmlhbgoKTm8g
cHJvYmxlbSDigJQgeW91J3JlIGJlaW5nIHRvbyBtb2Rlc3QhCgpJJ2xsIGZpcnN0IGxvb2sgaW50
byB3aGV0aGVyIHRoaXMgY2FuIGJlIHJlc29sdmVkIGF0IHRoZSByb290IGxldmVsIGluCmBsaW51
eC1uZXh0YC4gSWYgdGhlcmUncyBubyBwcm9ncmVzcyB3aXRoaW4gYSBmZXcgZGF5cywgSSdsbCBz
dWJtaXQgYQp3b3JrYXJvdW5kIHdpdGggcXVpcmsgZmxhZy4KClRoYW5rcyBmb3Igb2ZmZXJpbmcg
dG8gcmV2aWV3IGFuZCB0ZXN0LApDb2lhCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
