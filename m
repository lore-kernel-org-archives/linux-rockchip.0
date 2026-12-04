Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD84606A32C
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 11:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pVZG7o9j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aK4HLC9O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=ShBBul8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rcOhIEPNy8+VvyATo331Pog5SJYv0YxjIITyBWmTVq0=; b=pVZG7o9jJLiAXS3VlsI9R0jBay
	YZxb9LWTZH65ud1ixC9qPx4DMoAj6JT8+IIzMHKsAZxGbeSWgnEQqwNL9r017fgfUg3+eGCBKn3N3
	MJJ3pOyTQW3JOX8h4y7hofJAMm4fYC94EdvzHzJVpPeTx1OwWJRoE9rHpLL5rZQSq12Q2//xqd1C9
	ogLdkCKSZN4h6DI5ANnNV30B92unnPqaaY5sb0qup8dl4nubC/lqPIvBeKl3SNQmP1mm/MU9KPNqy
	C79omSRwqn/9G2uMzlcAN7NbY8iQtSOOdIZXbMM2aSGkteqYli06wOKqUP1r0raGknQ6683MGVqnc
	ePu8nY5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRPE-000000008zi-40Yb;
	Fri, 04 Dec 2026 11:24:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRP7-000000008yT-382J
	for linux-rockchip@bombadil.infradead.org;
	Fri, 04 Dec 2026 11:24:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=; b=aK4HLC9O3hcjss426jctmOLV3i
	EvjD5U1lUk3IchTsxhwj+li4LfEXhHmNdCdAizj2Mux3yXdhvSwPPNX+/AyvvN/esrfgsQGwNCOb8
	m20Nzvnxl5uzenq6rbhHpgab7igTwNRgxSr0UZ+pdcleMZ3fCGbAzr5xS1hlGdzxUVo0L8jfpzorN
	xodAEOEtMAC0iCfOJb9h4+hFadER2TDnzMf8zN4ZnwhlNwB7A83dd7hKTmTdcM18UEAOPFwMd2wgK
	ONRbZYl4y11B8oym/CG4jEPxfr/eAiuCGShiyegawFTHUTRqm4jIrHOSnvgBXOAgerNMMkgUMGSxb
	N18TG5AA==;
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRP3-0000000EK1m-0ZbR
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 11:24:40 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c516a574bffso143731866b.3
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 03:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383475; cv=none;
        d=google.com; s=arc-20260327;
        b=r+KD59SsP0eVzjXtuwppQX+oidQb+bb0kdRTehZuE16syjExasxIdgKTYNX1JX01wC
         ckhRoowdbxl+KB5V8ekJcLXzxXhl33+aN7u+CXKKuwP40unRywsSC86EyQBzKV7MkmoB
         b7kVvMLkKmYjakB08/ZTXsht5wxsV1GgKBSlxvpFbkO1jAIBav7UkYwSe2sovTp84YLn
         bbxJxdybFsANTZs6f5TBsUDJyC76zSN1wx8Vn/f0Tuuy0rLjOIx869t+yw3QB7HTweBK
         NP7KEc1AIK9DRMldgQCj2BRIFXaLJTGSXqNqcl4tZkS7TET5JEozCv1osEpEJlsg212Q
         ELzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        fh=DBIwSKanF/smpPxgsep9GswBaJlODjQFF299Q3bcja8=;
        b=qN4WnTbhZRdwtt8AK2xSsp8pTI7ONujcTzjs7j5yi6oSMlQXeveIQXXU2WmTPNGhFZ
         LYzbE3ZLLDwvhqXVCuvS3mhHY3qk/5TJRCPZL4Gb+k+62Q+lXmAHxPLU+H3Za1FeUv9l
         rmCfhaaKyPOKlnSWcNZGKxUe7LOsi6JEPpibOxoAgEvffWB8Ue61lmLBqM8h9rfQMOPe
         My/cl7KYVzyrGefQOV+wkgt/8pIqRm/BsmFd1TL5El3pwJDJ4jjMj+mJrLzOOWwZVyXU
         wKTJycZ4L/E2j+nb8YyRVTd+rIDKQxjBsdz5+c8ev+lj+7dtgsLR3hqPgqGV5NppFMmj
         P2Gg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796383475; x=1796988275; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=ShBBul8uWdVYGj76N+PL0ZUC/NCnHencFzv62f/DiRsZ17krGUfPD85N47S0gO3e4P
         aY7cRO5ySVkeYcIu7JD2vJZwJ2SfAROcumNsVflDSG1HjHAwmhz5/TCWLASqs7bNhyKi
         3GtzWy7VJHVOGPJJWaoVufWMwLDRRmzOQkI07OOkNHkvNKnAEJd13vg1xhSbEEIOScnz
         gspFYsliTEQS96Lv3sULix+CvQaxoM+O3z8p1lDwYQhHLCeqrS3bl9RGHrA/KdQN2vkp
         ig5Gge6AtATB3A9JRv6ouRS3nydfNvaX7Homz2Y3oiI3CkMs8idov1b2t1ZU9DkA1CF8
         GxoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383475; x=1796988275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=G47mF7ZXwCf8S/nE37xRltutS+yKfAZo63nsjgjsUbGFFSzTVK8XHcvVWnC4ousP5D
         eLv+JlesT2cPq08ZxJDYJtKkiLJkyJnyzihzUIbrfy0cJDK77KUUOfF6oXRB/HHBsfZ+
         uUoxTPwkJu3IhBNyYIiYIQ/RU3CkiXwXWBg2py1Cmpd7QGv4sdRTRUDxARJARASvM3u7
         hepIGVjYNXcaFUbCEfzAXRW9tFsD6/IMheTfa8J0UDoJTYOZJ643OPMfpiCIXojmvke+
         8+FaOftjDqKxlMpTAFNXNm178eHPNBHz/QW/T3RPjg4QEuA7c9gQU5fFIvDTxlhuowtY
         sw/Q==
X-Forwarded-Encrypted: i=1; AL+hErHgyyO0wRZ5vGnGYddsjqDOfSK5i9HzYXOE/M386owb6V61HrQ7tkyg8J9FvoVTO+Fka0ayzzfyU5qzpEibCA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+L6vybs80aQ1oq99uy7YdM9BG1dIqdrVuobkSyVk/vbfA0nusE
	ooZZUuvJ1qpCowsw27kXoqQdiS2Kf91xN0348w/tVGwR2jUVU29F+FG/g5xMZiSbs2VWCMl4+jf
	ZM2k4+VHLbgzTv/MX5vG4I7khHiTPpncKoqRLZiRLRg==
X-Gm-Gg: AZFdTZdzVbU15C0X5hjg62pBgVAvxNMTmM69XrPt8btkojmmZcJKyltJMxR86fAxkvh
	dUGogKKe3GIHmn4jvjBiIQzwlivI3Vf4OEUD+/OQsdqV0TGaklBBP1SOaAd4Ea28k5L25wdm0c1
	NhqYddhjvG2MFPAS5JrnWI5nx2OBLdWn8DRRO0ufytDKHXlEzj9oFmMBWyrd8n2T4h8hYvCYJRR
	Sw5YT2oxXcZFosLk5rlZxZXabZvTCu8tueGj4H/4ZEYZonfnmN4SH/EkCcY1Jo+gZoifqcHRZgz
	s98mFY+XHnl+D1RQ9l8tbXxb5lTPK4+VIf0IW0DY1xTqpWprMUw+KQamU45cZalAtBidsx7nQRb
	Xwvct+4Wu+HV4b2zY5V97KONFFP9/a9wzPhsM3ZM0+3RFq13VTkCGNvzYUJEmpnFIwwWa
X-Received: by 2002:a17:907:a88e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c52621cb828mr104163466b.14.1796383474925; Fri, 04 Dec 2026
 03:24:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <20261204094552.62ffd53b@pumpkin>
In-Reply-To: <20261204094552.62ffd53b@pumpkin>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 15:24:24 +0400
X-Gm-Features: Aa3M54rSU9mht6NKRyu_MMROgD-Wwj-sxm4Y2kYV8PS8KFg79gCP5D5996zIUtw
Message-ID: <CAKTNdwEF6nYP5-TuzkMi2CP2eV5TXarZEnEW5SQ4Cc7u_p4ovQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: David Laight <david.laight.linux@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, 
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_112437_125192_2A91DAE9 
X-CRM114-Status: GOOD (  38.08  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGF2aWQsCgpPbiBGcmksIERlYyA0LCAyMDI2IGF0IDE6NDXigK9QTSBEYXZpZCBMYWlnaHQK
PGRhdmlkLmxhaWdodC5saW51eEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCAyNSBOb3Yg
MjAyNiAyMzozNjo0MCArMDQwMAo+IEFsZXhleSBDaGFya292IDxhbGNoYXJrQGZsaXBwZXIubmV0
PiB3cm90ZToKPgo+ID4gQm9vdGxvYWRlcnMgb24gc2V2ZXJhbCBwbGF0Zm9ybXMgZGVyaXZlIGEg
c3RhYmxlIE1BQyBhZGRyZXNzIGZyb20gYW4KPiA+IGlkZW50aWZpZXIgdW5pcXVlIHRvIHRoZSBj
aGlwLCBzdWNoIGFzIGEgU29DIHNlcmlhbCBudW1iZXIgaW4gT1RQCj4gPiBtZW1vcnksIHNvIHRo
YXQgYm9hcmRzIHdpdGhvdXQgZGVkaWNhdGVkIHN0b3JhZ2UgZm9yIGFuIGFkZHJlc3Mgc3RpbGwK
PiA+IGdldCBhIHBlcnNpc3RlbnQgb25lLiBUaGV5IHBhdGNoIHRoZSByZXN1bHQgaW50byB0aGUg
ZGV2aWNlIHRyZWUgdGhleQo+ID4gcGFzcyBvbiwgd2hpY2ggbGVhdmVzIGtlcm5lbHMgc3RhcnRl
ZCBhbnkgb3RoZXIgd2F5LCBlLmcuIHN0cmFpZ2h0IGZyb20KPiA+IHRoZSBTUEwgaW4gRmFsY29u
IG1vZGUsIHdpdGggYSByYW5kb20gYWRkcmVzcyBjaGFuZ2luZyBvbiBldmVyeSBib290Lgo+ID4K
PiA+IERlcml2ZSB0aGUgYWRkcmVzcyBpbiBvZl9nZXRfbWFjX2FkZHJlc3MoKSBpbnN0ZWFkLCBh
cyB0aGUgbGFzdCByZXNvcnQKPiA+IGFmdGVyIGFueSBzdG9yZWQgb25lLCBmcm9tIGEgInVuaXF1
ZS1pZCIgTlZNRU0gY2VsbC4gRG9pbmcgaXQgaGVyZQo+ID4gcmF0aGVyIHRoYW4gaW4gaW5kaXZp
ZHVhbCBkcml2ZXJzIGxldHMgYW55IGNvbnRyb2xsZXIgd2l0aCBhIGRldmljZSB0cmVlCj4gPiBu
b2RlIHVzZSBpdCwgaW5jbHVkaW5nIFBDSWUgb25lcy4gUGljayB0aGUgZGVyaXZhdGlvbiBieSB0
aGUgY29tcGF0aWJsZQo+ID4gb2YgdGhlIHJlZmVyZW5jZWQgY2VsbCwgYXMgdGhlIGFsZ29yaXRo
bXMgZGlmZmVyIGJldHdlZW4gdmVuZG9ycywgYW5kCj4gPiBpbmRleCB0aGUgYWRkcmVzc2VzIGJ5
IHRoZSBkZXZpY2UncyAiZXRoZXJuZXROIiBhbGlhcywgd2hpY2ggaXMgaG93IHRoZQo+ID4gYm9v
dGxvYWRlcnMgYXNzaWduIHRoZW0gdG8gaW50ZXJmYWNlcy4KPiA+Cj4gPiBTdGFydCB3aXRoIFJv
Y2tjaGlwLCB3aG9zZSBib290bG9hZGVycyBoYXNoIHRoZSBDUFUgSUQgYXMgYSBsb3dlcmNhc2UK
PiA+IGhleCBzdHJpbmcgd2l0aCBTSEEtMjU2IGFuZCBYT1IgdGhlIGluZGV4IGludG8gdGhlIGxh
c3Qgb2N0ZXQuIEZvbGxvdwo+ID4gVS1Cb290J3Mgcm9ja2NoaXBfc2V0dXBfbWFjYWRkcigpIGV4
YWN0bHksIHNvIHRoYXQgYm90aCB5aWVsZCB0aGUgc2FtZQo+ID4gYWRkcmVzc2VzLgo+ID4KPiA+
IFN1Z2dlc3RlZC1ieTogQW5kcmV3IEx1bm4gPGFuZHJld0BsdW5uLmNoPgo+ID4gU2lnbmVkLW9m
Zi1ieTogQWxleGV5IENoYXJrb3YgPGFsY2hhcmtAZmxpcHBlci5uZXQ+Cj4gPiAtLS0KPiA+ICBu
ZXQvY29yZS9vZl9uZXQuYyB8IDEwNSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTAzIGluc2VydGlvbnMo
KyksIDIgZGVsZXRpb25zKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL25ldC9jb3JlL29mX25ldC5j
IGIvbmV0L2NvcmUvb2ZfbmV0LmMKPiA+IGluZGV4IDkzZWE0MjViOTI0OC4uMWY5ODU4ZDJkNDQ0
IDEwMDY0NAo+ID4gLS0tIGEvbmV0L2NvcmUvb2ZfbmV0LmMKPiA+ICsrKyBiL25ldC9jb3JlL29m
X25ldC5jCj4gPiBAQCAtNCw3ICs0LDkgQEAKPiA+ICAgKgo+ID4gICAqIEluaXRpYWxseSBjb3Bp
ZWQgb3V0IG9mIGFyY2gvcG93ZXJwYy9rZXJuZWwvcHJvbV9wYXJzZS5jCj4gPiAgICovCj4gPiAr
I2luY2x1ZGUgPGNyeXB0by9zaGEyLmg+Cj4gPiAgI2luY2x1ZGUgPGxpbnV4L2V0aGVyZGV2aWNl
Lmg+Cj4gPiArI2luY2x1ZGUgPGxpbnV4L2hleC5oPgo+ID4gICNpbmNsdWRlIDxsaW51eC9rZXJu
ZWwuaD4KPiA+ICAjaW5jbHVkZSA8bGludXgvb2ZfbmV0Lmg+Cj4gPiAgI2luY2x1ZGUgPGxpbnV4
L29mX3BsYXRmb3JtLmg+Cj4gPiBAQCAtOTcsNiArOTksOTkgQEAgaW50IG9mX2dldF9tYWNfYWRk
cmVzc19udm1lbShzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wLCB1OCAqYWRkcikKPiA+ICB9Cj4gPiAg
RVhQT1JUX1NZTUJPTChvZl9nZXRfbWFjX2FkZHJlc3NfbnZtZW0pOwo+ID4KPiA+ICsjZGVmaW5l
IFJPQ0tDSElQX0NQVUlEX0xFTiAgIDE2Cj4gPiArCj4gPiArLyoKPiA+ICsgKiBSb2NrY2hpcCBi
b290bG9hZGVycyBoYXNoIHRoZSBDUFUgSUQgYXMgYSBsb3dlcmNhc2UgaGV4IHN0cmluZyB3aXRo
IFNIQS0yNTYKPiA+ICsgKiBhbmQgWE9SIHRoZSBpbmRleCBpbnRvIHRoZSBsYXN0IG9jdGV0LCBz
ZWUgcm9ja2NoaXBfc2V0dXBfbWFjYWRkcigpIGluCj4gPiArICogVS1Cb290J3MgYXJjaC9hcm0v
bWFjaC1yb2NrY2hpcC9ib2FyZC5jLgo+ID4gKyAqLwo+ID4gK3N0YXRpYyBpbnQgb2ZfbWFjX2Zy
b21fcm9ja2NoaXBfY3B1aWQoY29uc3QgdTggKmlkLCBzaXplX3QgbGVuLCBpbnQgaW5kZXgsCj4g
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1OCAqYWRkcikKPiA+ICt7Cj4g
PiArICAgICBjaGFyIGhleFtST0NLQ0hJUF9DUFVJRF9MRU4gKiAyXTsKPiA+ICsgICAgIHU4IGRp
Z2VzdFtTSEEyNTZfRElHRVNUX1NJWkVdOwo+ID4gKwo+ID4gKyAgICAgaWYgKGxlbiAhPSBST0NL
Q0hJUF9DUFVJRF9MRU4gfHwgaW5kZXggPiBVOF9NQVgpCj4gPiArICAgICAgICAgICAgIHJldHVy
biAtRUlOVkFMOwo+ID4gKwo+ID4gKyAgICAgYmluMmhleChoZXgsIGlkLCBST0NLQ0hJUF9DUFVJ
RF9MRU4pOwo+ID4gKyAgICAgc2hhMjU2KGhleCwgc2l6ZW9mKGhleCksIGRpZ2VzdCk7Cj4KPiBJ
ZiB5b3UgYXJlIGdvaW5nIHRvIHVzZSBzaGEyNTYoKSAob3IgcHJldHR5IG11Y2ggYW5kIG90aGVy
IGhhc2gKPiBmdW5jdGlvbiBmb3IgdGhhdCBtYXR0ZXIpIHlvdSBtaWdodCBqdXN0IGFzIHdlbGwg
aGFzaCB0aGUgYXNjaWkgc3RyaW5nLgo+IHNoYTI1NigpIGRvZXMgc2VlbSBhIGxpdHRsZSBleGNl
c3NpdmUsIGpoYXNoKCkgd291bGQgZG8gZXZlbiB0aG91Z2ggaXQKPiBvbmx5IHJldHVybnMgMzIg
Yml0cy4KPgo+ID4gKwo+ID4gKyAgICAgbWVtY3B5KGFkZHIsIGRpZ2VzdCwgRVRIX0FMRU4pOwo+
ID4gKyAgICAgYWRkclswXSAmPSAweGZlOyAgICAgICAgLyogY2xlYXIgdGhlIG11bHRpY2FzdCBi
aXQgKi8KPiA+ICsgICAgIGFkZHJbMF0gfD0gMHgwMjsgICAgICAgIC8qIHNldCB0aGUgbG9jYWxs
eSBhZG1pbmlzdGVyZWQgYml0ICovCj4gPiArICAgICBhZGRyWzVdIF49IGluZGV4Owo+Cj4gVGhh
dCBkb2Vzbid0IGxvb2sgdGhhdCBnb29kIHRvIG1lLgo+IFNldHRpbmcgdGhlICdsb2NhbGx5IGFk
bWluaXN0ZXJlZCcgYml0IGRvZXNuJ3QgcmVhbGx5IGhlbHAgd2l0aCB1bmlxdWVuZXNzLgo+IFRo
ZXJlIGNlcnRhaW5seSB1c2VkIHRvIGJlIHBsZW50eSBvZiBwaHlzaWNhbCBldGhlcm5ldCBjYXJk
cyB0aGF0IGhhZAo+ICdsb2NhbGx5IGFkbWluaXN0ZXJlZCcgTUFDIGFkZHJlc3NlcyBidXJudCBp
bnRvIHRoZWlyIEVFUFJPTXMuCj4KPiBJdCB3b3VsZCBiZSBiZXR0ZXIgdG8gdXNlIHRoZSBzYW1l
IE9VSSAoZmlyc3QgMjQgYml0cykgdGhhdCBMaW51eCB1c2VzCj4gZm9yICdyYW5kb20nIE1BQyBh
ZGRyZXNzZXMgLSBqdXN0IHdpdGggYSByYW5kb20gbnVtYmVyIHRoYXQgaXMgZml4ZWQKPiBmb3Ig
dGhlIHNwZWNpZmljIGhhcmR3YXJlLgo+Cj4gSUlSQyAnbG9jYWxseSBhZG1pbmlzdGVyZWQnIGFk
ZHJlc3NlcyBtb3N0bHkgZXhpc3QgZm9yIERlY05ldCB3aGVyZSB0aGUKPiBNQUMgYWRkcmVzcyB3
YXMgc2V0IGJ5IHRoZSBsb2NhbCBuZXR3b3JrIGFkbWluaXN0cmF0b3IgYW5kIHdhcyB1c2VkIHRv
Cj4gYWxsb2NhdGUgYSAzMmJpdCB2YWx1ZSB0aGF0IGlkZW50aWZpZWQgdGhlIG1hY2hpbmUgKGNm
IGFuIElQIGFkZHJlc3MpLgoKSSdtIGZvbGxvd2luZyB0aGUgZXhpc3RpbmcgZGVyaXZhdGlvbiB1
c2VkIGJ5IFJvY2tjaGlwIGFsZ29yaXRobXMKYWxyZWFkeSBpbXBsZW1lbnRlZCBpbiBib290bG9h
ZGVycyBib3RoIHVwc3RyZWFtIFsxXSBhbmQgZG93bnN0cmVhbQpbMl0sIHNvIEknZCByYXRoZXIg
bm90IGRldmlhdGUgZnJvbSB0aGF0IGxvZ2ljIHRvIGVuc3VyZSB3ZSBhcnJpdmUgYXQKdGhlIHNh
bWUgTUFDIGFkZHJlc3NlcyBmcm9tIHRoZSBzYW1lIENQVUlELgoKWzFdIGh0dHBzOi8vZWxpeGly
LmJvb3RsaW4uY29tL3UtYm9vdC92MjAyNi4xMC9zb3VyY2UvYXJjaC9hcm0vbWFjaC1yb2NrY2hp
cC9ib2FyZC5jI0wzMjYtTDM2NApbMl0gaHR0cHM6Ly9naXRodWIuY29tL3JvY2tjaGlwLWxpbnV4
L3UtYm9vdC9ibG9iLzFjNTM1ZDY1Yjg1MDlmMzg4ZDA5ZTQ5ZmI2OTYxZjQ5ZmRhMzVhMWQvYm9h
cmQvcm9ja2NoaXAvZXZiX3JrMzM5OS9ldmItcmszMzk5LmMjTDc3LUwxMDgKCkJlc3QgcmVnYXJk
cywKQWxleGV5CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
