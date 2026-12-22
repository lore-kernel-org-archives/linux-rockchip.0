Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0BC606A69E
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 14:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TKWTAZw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YW2H5SoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EXHoyCtGvEYxSeb2/tZo2pH/X3Dhu/o5Kpd5cWJJeKU=; b=4TKWTAZwmdV3RbGV0VltgIzZTS
	/wTmKvOlpc/PcbRsNUVb7oV/iFbCD496Wemy7Ar6Xl8cnTMtxgvQOnU5j2TBVbtXLO8ccTHVUT+I9
	JAHTXkT5ZNxyV0krXzhoBa4XbbsdbOUW7f2NTmCus4qTvnFZVIy4dLd23+dGkO6sNCaILaywXEkif
	oixAcXMeA2n/NetoUbirEhxfrrBiYmi/t0sqaqH8bk//TW4gN7mO98hDjfTDfLlYZTzfX2goYQYcf
	Y/hblhZ+PZDEMxBj1WyzJjqa/sZDJC9yq96PZTUvAPBG8M6E1Pva+x+Hg7tOpNK3MzAaPyRaKDKKU
	l8lDCNsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg16v-0000000AsMO-3eW4;
	Tue, 22 Dec 2026 14:45:05 +0000
Received: from mail-ej2-x0b.google.com ([2a00:1450:4864:34::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg16s-0000000AsLQ-3JhD
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 14:45:04 +0000
Received: by mail-ej2-x0b.google.com with SMTP id a640c23a62f3a-c56ff147f02so38815266b.1
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 06:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950700; cv=none;
        d=google.com; s=arc-20260327;
        b=NBzXlEwGFRtUlFtvLg3eAjQNiBdffxB1oVLdnMCqi/gxMvKJgp4dJRcg+rCymekIAX
         oHkjybD9BpGzNqu65Om6f9Huu/aXSiYYt/nEubKt3DAh4NpZdit5CXlZwYx30YjMORDi
         jShTwxmG6eKPBROzGJ4HizcYftF5V6ehcVvo6AnRL+CtqS+4Giqxxb4M59fSclRLLQIi
         APSn8Xj9YEEnPHQ9R36oWgyl1nPHsHPgXSkGdL0NCpImC+PcmSPF8FAUKn513UUHPOix
         o/rAcPRUdOKc1C87l+BLpju4TSLhAmXYDQKf6UhYC/AUxRHoxLRnr26xtDz+Vl/OCz7L
         UofA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        fh=T4bK/SrxCAmqv8Gcrvd0fGtCqBobNkP/k3r6beSNbz8=;
        b=CsAiuq2982nnbLxavf2F4Vvt3cVCp9pJP9Atel+PITmODhUyfVu68L5yhKZUKKzlk0
         pb+2igfW/f1dl6mBDdXdrBHQNN7rVBci2WNOJd7CH8Ab47b4mt1xksDs1e65a4LT34IX
         LsxjxUWTBsF2w/bqzTC8lDGMTx6o0E1r3FlD0kImYnjKEJMfDn3FeFez8UJ3dV/vPI4z
         F4wHpgGAppGem7m0zb8/pG/CSM9MzgBn1x1laQcrDZ3h3W6STrrC1pyYv/k61r1LoGlp
         +ysCav1Wca/os+Cze7ENCkplslwVk7NqsDmRSIDlhLiJU5stAR2ZaklB1ru+Dv1UlWFl
         C2Ew==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950700; x=1798555500; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=YW2H5SoDRlGmQ91URYcfRuOrb6YjlmvxAqAFu7kyka47esesPOMiNDSFYSmbreyRIy
         agmrUvE0oBjU4Dvi7/pSUKMWdeGXPSoy9poNtaSduPzEuGnQoHFr4HE2RqTCaVCma6xE
         sfySbkHVytNhPCQ5rn4/ezV+KUlAWY7WiRzYhhNj4ZO54t15JcqrVLj2V7ZTFz1qNjJI
         7T2u/+wQDjTTT1/lJLwY2gIfgeevSNWsNQJ0huI4xJHDzaRNzp++62AhDy/k4AES7Mnr
         hztCEcO/+APqY3SwZ1ULpiuCswEB23/pVT24foRYV2e/4i2RHMDx3tD2KERC2hyjspVJ
         jw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950700; x=1798555500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=vJq6JZ65vvmYLBFeiPSDC3gy/Dz35WK7SPwWww4BKjxzWZHL56EqpRugk9tbBsVb88
         m1yZH4m7Pby1Ly6hBbRBtnW6eqUPdyYYIbE3XueCU6e3GP+jK9mcEfFA+rgW+wQwTD4a
         DkGJ4nZUh6S9oDhXLCZNMuWZ7OHnm9s2h5laSbtw6nirI1ah6f7T63upmURM8oXAy7j9
         OAzlAEqLPPAC6x/uQM25zACXfAJcp2u/ojV43tPK+4OjETcfrzyHW/yBmbv7/m0IA2vo
         HnjUoeyXFxJVqBGcespGSbg50Qu9aLs0HiUeeosddVSrD7CbtzlONngH9hrHXR0NrkZ5
         sBDg==
X-Forwarded-Encrypted: i=1; AL+hErFr+emObqMG8pJjIzWm08z3K/fvEUmMgIYZ28qIbxg+7BY1eUoJKp+N//vf5wDnFIM/pX3mcL/WBxZWkrIweQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFuHQf2a2RaJFmRQfnjDwsN+S3kbOdxz5Ykz7rCJs4WXYtcCP/y
	h27OhgWKDj5y84zp+38aU/dPek8swEQuCuyyzvMQ2EZEt8cYiN1Djce2o5nPKK7TfCLxQgvhrzP
	G9tpqlIfZ8YpTuwOVKnoCO40BtmqMEm0=
X-Gm-Gg: AZFdTZfNKCbkb09EmaUCzpYm52X8+eSUoobQdxZxUwl8NeNR97MkODG6Wi51O2bMr2O
	M3SnwtXaGoW/QysNWb5HkMV81cCiR0sDkSlxYGZm+uz0OibqnuSENHmTF3mfTIQe/cMfW0R+6h6
	2gdkSGtSRhEz6QXEfeskxWqsnbLDshK1mLOsDxrDipylNo/Aht0bnV8PVnJ/IPFdt1D7hA4IBTL
	wCZXEaKpIWIG7GGtLUiJMIicOKxcIEcx+/CBmrHzKOxu957OpE8yL+jP+crpoPo1YNVoQLJxeOI
	whFmM1GIdBMa3Pr2yMfYYHEdm7+3DoiLGsWkE3R0wPNEW+tS7Qc1bJZemHm0Fap+RzJOFeBeCxh
	on/r/bZwqy9+1G7+kC6tmwemJsnQD8/qw1BNoiqRStMhZ9paiXZiI+1wYI1v3Wh7YM05P9Xhato
	F3OzX+vqoEOqCZXZAY4g3galqOQogmIZXr
X-Received: by 2002:a17:907:3fa7:b0:c56:9574:13f8 with SMTP id
 a640c23a62f3a-c59ea948dcbmr159876866b.47.1797950699861; Tue, 22 Dec 2026
 06:44:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
In-Reply-To: <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 22:44:49 +0800
X-Gm-Features: Aa3M54qRFPr0nUsyaVXim-MmbMSRT-obn911G1n--ahouJ-1ewfMGe7u9T_vrI8
Message-ID: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261222_064502_873397_25ECCCCE 
X-CRM114-Status: GOOD (  35.67  )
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
MuaciDIy5pel5ZGo5LqMIDIyOjMy5YaZ6YGT77yaCj4KPiBPbiBTYXQgT2N0IDE3LCAyMDI2IGF0
IDc6NDMgQU0gQ0VTVCwgQ29pYSBQcmFudCB3cm90ZToKPiA+IE9uIHNvbWUgaGFyZHdhcmUgdXNp
bmcgdGhlIERlc2lnbldhcmUgWFBDUyBJUCAoZS5nLiwgUkszNTY4IE1BQyBzaWRlCj4gPiBTR01J
SSksIHRoZSBQQ1MgZG9lcyBub3QgYXV0b21hdGljYWxseSByZXN0YXJ0IGF1dG8tbmVnb3RpYXRp
b24gd2hlbiB0aGUKPiA+IGxpbmsgZ29lcyBkb3duIGFuZCBjb21lcyBiYWNrIHVwLiBXaXRob3V0
IGFuIGV4cGxpY2l0IEFOUkVTVEFSVCwgdGhlIGxpbmsKPiA+IHN0YXlzIGRvd24gZm9yZXZlci4K
PiA+Cj4gPiBBZGQgQk1DUl9BTlJFU1RBUlQgaW4gdHdvIHBsYWNlczoKPiA+IDEuIEluIHhwY3Nf
Y29uZmlnX2FuZWdfYzM3X3NnbWlpKCksIHdoZW4gc3RhcnRpbmcgQU4sIHNldCBBTlJFU1RBUlQK
PiA+ICAgIGFsb25nc2lkZSBBTkVOQUJMRSB0byBpbml0aWF0ZSBhIGZyZXNoIG5lZ290aWF0aW9u
Lgo+ID4gMi4gSW4geHBjc19nZXRfc3RhdGVfYzM3X3NnbWlpKCksIHdoZW4gbGluayBpcyBkb3du
IGFuZCBBTiBjb21wbGV0aW9uIGlzCj4gPiAgICBkZXRlY3RlZCwgY2xlYXIgdGhlIGludGVycnVw
dCBhbmQgdHJpZ2dlciBBTlJFU1RBUlQgdG8gcmVzdGFydCB0aGUKPiA+ICAgIG5lZ290aWF0aW9u
IHByb2Nlc3MuIFByb3BhZ2F0ZSB0aGUgcmV0dXJuIHZhbHVlIG9mIHRoZSByZXN0YXJ0IHNvCj4g
PiAgICBlcnJvcnMgYXJlIG5vdCBzaWxlbnRseSBpZ25vcmVkLgo+ID4KPiA+IFRoZSByZXN0YXJ0
IGNhbm5vdCBnbyB0aHJvdWdoIHRoZSAucGNzX2FuX3Jlc3RhcnQgb3A6IHBoeWxpbmsgb25seQo+
ID4gY2FsbHMgaXQgZm9yIDgwMi4zeiBpbnRlcmZhY2VzLCBhbmQgU0dNSUkgaXMgbm90IG9uZS4g
Q2hhbmdpbmcgaGFyZHdhcmUKPiA+IHN0YXRlIGZyb20gcGNzX2dldF9zdGF0ZSgpIGlzIGFscmVh
ZHkgZG9uZSBlbHNld2hlcmUgaW4gdGhpcyBkcml2ZXIKPiA+ICh4cGNzX2dldF9zdGF0ZV9jNzMo
KSBjYWxscyB4cGNzX3NvZnRfcmVzZXQoKSBhbmQgeHBjc19kb19jb25maWcoKSksCj4gPiBzbyB0
aGUgc2FtZSBwYXR0ZXJuIGlzIHVzZWQgaGVyZS4KPiA+Cj4gPiBUaGUgbGF0Y2ggaXMgY2xlYXJl
ZCBiZWZvcmUgaXNzdWluZyB0aGUgcmVzdGFydCwgbm90IGFmdGVyOiBjbGVhcmluZyBpdAo+ID4g
YWZ0ZXJ3YXJkcyB3b3VsZCBkaXNjYXJkIGEgZnJlc2hseSBsYXRjaGVkIEFOQ01QTFQgZnJvbSB0
aGUgbmV3Cj4gPiBuZWdvdGlhdGlvbi4gSWYgYW4gTURJTyBhY2Nlc3MgZmFpbHMgYXQgdGhpcyBw
b2ludCwgaXQgaW5kaWNhdGVzIGFuCj4gPiB1bnJlY292ZXJhYmxlIGhhcmR3YXJlIGNvbmRpdGlv
biB1bnRpbCByZXNldC4KPiA+Cj4gPiBBbHNvIGNsZWFyIERXX1ZSX01JSV9BTl9JTlRSX1NUUyBp
biB4cGNzX2NvbmZpZ19hbmVnX2MzN19zZ21paSgpIGJlZm9yZQo+ID4gc3RhcnRpbmcgQU4sIG1h
dGNoaW5nIHdoYXQgeHBjc19jb25maWdfYW5lZ19jMzdfMTAwMGJhc2V4KCkgYWxyZWFkeSBkb2Vz
Lgo+ID4gT24gdGhlIG5vbi1pbmJhbmQgcGF0aCB0aGUgZnVuY3Rpb24gbm93IHJldHVybnMgdGhl
IHJlc3VsdCBvZiB0aGF0IHdyaXRlCj4gPiBpbnN0ZWFkIG9mIHRoZSBESUdfQ1RSTDEgbW9kaWZ5
Lgo+ID4KPiA+IFVwZGF0ZSB0aGUgY29tbWVudCBpbiB4cGNzX2NvbmZpZ19hbmVnX2MzN19zZ21p
aSgpIHRvIG5vdGUgdGhhdCBhbHRob3VnaAo+ID4gdGhlIERlc2lnbldhcmUgZGF0YWJvb2sgc2F5
cyBBTiByZXN0YXJ0IGlzIG5vdCBuZWVkZWQgZm9yIE1BQyBzaWRlIFNHTUlJLAo+ID4gc29tZSBp
bXBsZW1lbnRhdGlvbnMgKGUuZy4gUm9ja2NoaXAgUkszNTY4KSByZXF1aXJlIGl0IHRvIHJlY292
ZXIgdGhlCj4gPiBsaW5rIGFmdGVyIGEgZGlzY29ubmVjdC4KPiA+Cj4gPiBUaGlzIGlzIG5vdCBh
IGZpeCBmb3IgYW4gZXhpc3RpbmcgbWFpbmxpbmUgcGxhdGZvcm06IHRoZSBhZmZlY3RlZAo+ID4g
cGxhdGZvcm0gKFJLMzU2OCBYUENTKSBpcyBpbnRyb2R1Y2VkIGxhdGVyIGluIHRoZSBzYW1lIHNl
cmllcy4KPiA+Cj4gPiBUZXN0ZWQtYnk6IEppYXdlbiBXdSA8amlhd2Vud3VAdHJ1c3RuZXRpYy5j
b20+Cj4gPiBUZXN0ZWQtYnk6IE1heGltZSBDaGV2YWxsaWVyIDxtYXhpbWUuY2hldmFsbGllckBi
b290bGluLmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IENvaWEgUHJhbnQgPGNvaWFwcmFudEBnbWFp
bC5jb20+Cj4gPiAtLS0KPgo+IEhpIENvaWEsCj4KPiB0aGlzIHBhdGNoLCBub3cgY29tbWl0IGU0
MjMyOTk0NWQxNiBpbiB2Ny40LCBzZWVtcyB0byBicmVhayBsaW5rCj4gZGV0ZWN0aW9uIG9uIElu
dGVsIG1HYkUgKGR3bWFjLWludGVsKSB3aXRoIGFuIFNHTUlJIFBIWSBiZWhpbmQgdGhlCj4gWFBD
Uy4KPgo+IE15IGhhcmR3YXJlIHJlcG9ydHMgdGhlIGRldmljZSB3aXRoOgo+Cj4gICBpbnRlbC1l
dGgtcGNpIDAwMDA6MDA6MWUuNCBlbm8zOiBjb25maWd1cmluZyBmb3IgaW5iYW5kL3NnbWlpIGxp
bmsgbW9kZQo+Cj4gU3ltcHRvbTogd2l0aCB0aGUgY2FibGUgcGx1Z2dlZCBpbiBhdCBib290LCB0
aGUgaW50ZXJmYWNlIG5ldmVyIGNvbWVzCj4gdXAuIFRoZSBQSFkgcmVwb3J0cyBsaW5rLCBidXQg
dGhlIFhQQ1MgZG9lc24ndCwgc28gcGh5bGluayBrZWVwcyB0aGUKPiBsaW5rIGRvd24uIFVucGx1
Z2dpbmcgYW5kIHJlcGx1Z2dpbmcgdGhlIGNhYmxlIGJyaW5ncyB0aGUgbGluayB1cC4KPiB2Ny4z
IHdvcmtzIGZpbmUsIHJldmVydGluZyBlNDIzMjk5NDVkMTYgb24gdG9wIG9mIHY3LjQgZml4ZXMg
aXQuCj4KPiBNeSB1bmRlcnN0YW5kaW5nIG9mIHdoYXQgaGFwcGVuczoKPgo+IDEuIHhwY3NfY29u
ZmlnX2FuZWdfYzM3X3NnbWlpKCkgbm93IGNsZWFycyBEV19WUl9NSUlfQU5fSU5UUl9TVFMgYW5k
Cj4gICAgc2V0cyBCTUNSX0FOUkVTVEFSVCB3aGVuIHBoeWxpbmtfc3RhcnQoKSBjb25maWd1cmVz
IHRoZSBQQ1MuIEJlZm9yZSwKPiAgICBpZiB0aGUgUEhZJ3MgY29wcGVyIGxpbmsgd2FzIGFscmVh
ZHkgdXAgKGUuZy4gZnJvbSBmaXJtd2FyZSksIHRoZQo+ICAgIHJlc3VsdCBvZiB0aGUgbGFzdCBT
R01JSSBBTiBzdGF5ZWQgaW4gdGhhdCByZWdpc3RlciBhbmQgdGhlIFhQQ1MKPiAgICByZXBvcnRl
ZCBsaW5rIHVwLiBOb3cgaXQgaXMgY2xlYXJlZCwgYW5kIHRoZSBQSFkgYXBwYXJlbnRseSBkb2Vz
bid0Cj4gICAgc2VuZCBhIG5ldyBTR01JSSBjb25maWcgd29yZCB3aXRoIGxpbmsgdXAgdW5sZXNz
IGl0cyBjb3BwZXIgbGluawo+ICAgIGNoYW5nZXMuIFNvIHRoZSBYUENTIHJlcG9ydHMgbGluayBk
b3duIHVudGlsIHRoZSBjYWJsZSBpcyByZXBsdWdnZWQuCj4KPiAyLiB4cGNzX2dldF9zdGF0ZV9j
Mzdfc2dtaWkoKSBub3cgcmVzdGFydHMgQU4gb24gZXZlcnkgcG9sbCB0aGF0IHNlZXMKPiAgICBs
aW5rIGRvd24gd2l0aCBBTkNNUExUIGxhdGNoZWQuIHBoeWxpbmtfcmVzb2x2ZSgpIGNhbGxzCj4g
ICAgcGNzX2dldF9zdGF0ZSgpIHR3aWNlIGluIGEgcm93IHdoZW4gdGhlIGxpbmsgaXMgZG93biwg
YW5kIGEgbGluay11cAo+ICAgIHJlc3VsdCBjYW4gbGFuZCBiZXR3ZWVuIHRoZSByZWFkIGFuZCB0
aGUgY2xlYXIsIHNvIGl0IGNhbiBiZQo+ICAgIGNsZWFyZWQgYmVmb3JlIGl0IGlzIGV2ZXIgc2Vl
bi4KPgo+IFRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHRoZSBEZXNpZ25XYXJlIGRhdGFib29rIGRv
ZXNuJ3QgcmVxdWlyZSBhbiBBTgo+IHJlc3RhcnQgZm9yIE1BQy1zaWRlIFNHTUlJIGFuZCB0aGF0
IHRoaXMgaXMgYW4gUkszNTY4IHF1aXJrLiBTaW5jZSB0aGUKPiBjaGFuZ2UgYXBwbGllcyB0byBl
dmVyeSBYUENTIHVzZXIsIHdvdWxkIHlvdSBiZSBPSyB3aXRoIG1ha2luZyBpdAo+IG9wdC1pbj8g
Rm9yIGV4YW1wbGUsIGEgZmxhZyBzZXQgYnkgeHBjc19ya19jcmVhdGUoKSAobGlrZQo+IHhwY3Nf
Y29uZmlnX2VlZV9tdWx0X2ZhY3QoKSkgdGhhdCBnYXRlcyBib3RoIHRoZSBJTlRSX1NUUyBjbGVh
ciBpbgo+IGNvbmZpZ19hbmVnIGFuZCB0aGUgQU5SRVNUQVJUIGNhbGxzLgo+Cj4gI3JlZ3pib3Qg
aW50cm9kdWNlZDogZTQyMzI5OTQ1ZDE2Cj4KPiBUaGFua3MsCj4gRmxvcmlhbgo+CgpIaSBGbG9y
aWFuLAoKQWdyZWVkIOKAlCB0aGFua3MgZm9yIHRoZSByZXBvcnQgYW5kIHRoZSBhbmFseXNpcy4K
CldoYXQncyBvZGQgaXMgdGhhdCBSb2NrY2hpcCdzIG9yaWdpbmFsIHZlbmRvciBjb2RlIGNvbmZp
Z3VyZXMgdGhlIFhQQ1MKaW5zaWRlIGBkd21hYy1ya2Agd2l0aG91dCBuZWVkaW5nIHBvbGxpbmcg
b3IgYW4gYEFOUkVTVEFSVGAgYXQgYWxsLgpPbmNlIGl0J3Mgd2lyZWQgdGhyb3VnaCB0aGUgUENT
IHN1YnN5c3RlbSwgdGhvdWdoLCBsaW5rIHJlY292ZXJ5IGFmdGVyCmEgZGlzY29ubmVjdCBzZWVt
cyB0byBuZWVkIGl0LCBzbyB0aGUgcm9vdCBjYXVzZSBzdGlsbCBuZWVkcyBtb3JlCmRpZ2dpbmcu
CgpJbiB0aGUgbWVhbnRpbWUsIGdhdGluZyB0aGlzIGJlaGluZCBhIHF1aXJrIGZsYWcuCgpBcmUg
eW91IHBsYW5uaW5nIHRvIHNlbmQgYSBwYXRjaCBmb3IgdGhpcz8gSWYgbm90LCBJIGNhbiBwdXQg
b25lCnRvZ2V0aGVyIGFuZCBzdWJtaXQgaXQgc29vbiB0byBmaXggdGhlIHJlZ3Jlc3Npb24uCgot
IENvaWEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9j
a2NoaXAK
