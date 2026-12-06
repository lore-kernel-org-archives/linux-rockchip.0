Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3417D606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 16:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+XUBnpD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGMLsrQT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QsUhjtlggr2cZF934cFzaBDufxnOm0oMdmFdDdkWnDk=; b=D+XUBnpDNUHSo//sC3LktMJZk8
	CQ1GR+WHnMASZlY5GQLUm+mnQQrp4zOyL7+kEMsJiNxf9KohlljqeV3nl8HiyvCSEMeO7MKv9UZ1t
	T/19LkF33WuNyqzEDd1aUdZF4PfjsGikbhVdT2q3ORizF1RLUqHef1C7OF7+bkXAZyHDr/7k2jAPE
	aWBgd99XE4fnMj4zEL2wb2KY+cxVN6fFQ2779jET+ONbLeZPLt1/GzPx24bA4VD+xNXfCUsLVW8Py
	Yp662xqyerrryv44ogSIMRAlob9e2I9tgwy9FZ328nLamZWIAFvXDxL8U5dSU3eKh9dl7z53Lvo1J
	5v50RBjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEic-00000003jPK-1gV0;
	Sun, 06 Dec 2026 16:04:06 +0000
Received: from mail-ej2-x03.google.com ([2a00:1450:4864:34::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEiY-00000003jOW-31Wo
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 16:04:04 +0000
Received: by mail-ej2-x03.google.com with SMTP id a640c23a62f3a-c525c72af22so148291166b.0
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 08:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796573040; cv=none;
        d=google.com; s=arc-20260327;
        b=XPqPV+d5CB2YWk9vuGMI0wOeYv7X7z3yUAImU2DitjHEvroI6A4nxj0Uj2h9vwY0/u
         2T7RV4nNuYGeoV9XQiGB9gQsWwRSMDoznRW/PdrTuyApUDX4Oa+fj0qiGzyAuVgkoDTe
         WZoCqNCs6OZcRuLrfk9GPqi4bsJrnZDvLSBJDFxR4Lx4QXSQs+8ID/D25mpFCOrD9xhH
         2L+C53ONZULWZgg1R/MkQPrPGErmRpcdKx5+LJ1CHuN61EnxBHhIK4un+r6zdbrkvptU
         YHt8UbUqp8O6TB8LdBLe+GSGIu6MMbBjGgqNidkv9V8nHMaYo0u/4zfdhLU3Z6rRTeeA
         Iy2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        fh=nmD1AMC9SoaVZov13KwyFzLZVLWv2dCva4oV8djN+0A=;
        b=slN+NQSv+JuCCsVTY9zX1kyx8+1HAeuMvSI5g+8rNmXvPnIMbCpTJFATEQGxpvfiM4
         ARq3DIee/ITyE8srhP56jBkOTkZ93qORCFKVwvmmTckIU25ZHJdWshpCKgavCoKgREUu
         Kdwwx1oEEyDMnLZEHl0KLFX6dFIQvkLA2RG0IQMsClTdFUVW6qmNqbPBjlo8NLQE65Ry
         nNWpAMtzBweBBPQmTo+fkIG0bPMfbd6Z1xiq4yxaSrBWy2jy1walH8AlScUuKAi7eU1/
         48HBYj2i82IqXgb/m34DXTr85wtMSniOlrHbzUSgh/+L+qYWOqhsqKBUbO8oQPhElrzY
         osMw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573040; x=1797177840; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        b=AGMLsrQTKvctFrj4W7J1eC2JcA/haQ8soIJJSaDyd4rVMymXESZwq42pW6Qpfu2X9g
         xbxFOvoZyR9PfF/ZnO2DJ/L1U25eUGasl2hdLUwOxNryRTLbJIW6Ao7hUi0UxQlTim6i
         1paavH4rihL0pN9Df/ltG3Nb0eCXZJFD2aDGPQQN6l9cgMTqrmyjd/rorVslfmVnT5wD
         rDyIJ1jT7cJkc6DnRKwgaZivwUBRxK8L/YhI5xDJ6Ihr3iOeQeCY+sqmIZxtj9TA47gf
         zFFoBOKnnqe5YBMHkgB8DpgMO6ISqKZZZIJ/uF3+Na9zHtg0jwqllc9gPkRckIrfcOFy
         rWRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573040; x=1797177840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noI043snFv/RpiEFdXdVC2l/5IGqYPveNqaRsk3n83k=;
        b=nwz0fuELx5RLKYkVN/aMgi5jMKVNDriF9FOYMqh5ZeI14DNIFPL4W9LW87wOxeZ7Pg
         RDb4r4ij0bNgdoiYoqrYKnXhK8SBLTdBkKvaaTmBg/ZX9g58/GE/DK5SKReCvqKvfuFl
         toEcymH2Z4b4NyGC2fiu+7UFPvW8lNQlgiHWvFoRUY91nNUF0Pe2Gl20g10zCwdY4bLt
         gSmTaYIi85itcELDMttqjlkIoG+zDMqslz3o5XMye4UE+15/ZwXo/5cOb5OPdT9EB+e2
         fXSatIi76sHcMBe4SubJ+UlCyleTYm9l8NVlGbmBoA2n1n8PDcOgiNQlzuxv9sI5BRyj
         KVpg==
X-Forwarded-Encrypted: i=1; AL+hErEUKZ7qi1oIT2ht1FHreWXCvjQT+Mcv3f90XOOhtrdTtoER1Jb16Tzjnp+cRcV1orlWwuUEB+jakOizLvuarg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8jMnM94uZMe46wdUXSw5zztmBySVtpiux8tdLWQnXtJSv8H7Rq
	JxYJRt9KZjCvIik6Rlzn2ELzSqCOdG26Nkn2TNT8jmPiJgSt5Kuou/7wVk8OX8KlhYSNTkb5xAs
	GdV8SWhQpe9DyHXYX4ty7H47O2/xfptPWgAQPGMARfA==
X-Gm-Gg: AZFdTZcfvqECF8DCFMxXAaggYRZmVT0bth5IY+Sb4Z/C+kXWWFqVgnf1nh6J/2IyBsN
	UspHJ+t9abmd5SH13meIbnClUOEFabfvVwKp4Dy00v2Jj+RleleXwIO+LvIzUpDxKi2cm29utmL
	wHobn2xU2UOmLgnmzQo+tk0Sc+Qv960t1PLtGQ+PvLEMpTLYNrCdez56wAm3P213XQw2DeR7zE8
	WAdUD33vqc+zAI9PYvP+aD4VDbRcNswYQf34aS2iZ2ZIKYNis6i4oosSxm+8mwulSEkn8GOUZyM
	DJ5m+CqalzA4PAOiUFnCha6XBmndbGzkGlc0fw60dJs9BmCWx9uuBVC/v7IupaYEcppZwgGmPPF
	DtQCizLhgOJcnMCTEnPr5dgvclv3yUEYhEFrO6KsSm9HUHU28oJsBgZAUbxhC1aP1ql+F9xw=
X-Received: by 2002:a17:907:60c9:b0:c50:62ca:6f7 with SMTP id
 a640c23a62f3a-c5262571017mr450922666b.25.1796573038590; Sun, 06 Dec 2026
 08:03:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123165703.667564-1-coiaprant@gmail.com>
In-Reply-To: <20261123165703.667564-1-coiaprant@gmail.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Mon, 7 Dec 2026 00:03:48 +0800
X-Gm-Features: Aa3M54rBFdKmw1MXBnbAvcuNgJNfAmBnQ2sJY-i794hs1O84RzxW0lLMbsKbuOM
Message-ID: <CALj3r0gAdahEMX6XWPoNDT2OAyAMO+cSFnqg0vAydUWtV8MM6Q@mail.gmail.com>
Subject: Re: [PATCH v13 0/3] arm64: dts: rockchip: add RK3568 XPCS nodes and
 enable SGMII on Photonicat
To: heiko@sntech.de
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_080402_854619_0DF5D8B2 
X-CRM114-Status: GOOD (  12.88  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29pYSBQcmFudCA8Y29pYXByYW50QGdtYWlsLmNvbT4g5LqOMjAyNuW5tDEx5pyIMjTml6Xlkajk
uowgMDA6NTflhpnpgZPvvJoKPgo+IFRoaXMgc2VyaWVzIGFkZHMgdGhlIFJLMzU2OCBYUENTIG5v
ZGUsIGRlc2NyaWJlcyB0aGUgUkdNSUkgUEhZIExFRHMgb24KPiB0aGUgQXJpYWJvYXJkIFBob3Rv
bmljYXQsIGFuZCBlbmFibGVzIHRoZSBTR01JSSBMQU4gcG9ydCBvbiB0aGUgc2FtZQo+IGJvYXJk
Lgo+Cj4gQ2hhbmdlcyBzaW5jZSB2MTI6Cj4KPiAtIE1vdmUgdGhlIFhQQ1MgcmVmZXJlbmNlIGNs
b2NrIGZyb20gdGhlIFNvQyBkdHNpIHRvIHRoZSBQaG90b25pY2F0Cj4gICBib2FyZCBkdHMgKEhl
aWtvKS4KPiAtIFNldCByb2NrY2hpcCxzZ21paS1tYWMtc2VsID0gPDA+IG5vdyB0aGF0IHRoZSBQ
SFkgYmluZGluZyBoYXMgbGFuZGVkCj4gICBpbiBsaW51eC1uZXh0Lgo+ICAgaHR0cHM6Ly9wYXRj
aHdvcmsua2VybmVsLm9yZy9zZXJpZXMvMTE4MDQyNi8KPgo+IFByZXZpb3VzIHZlcnNpb246Cj4g
LSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEwMjMwNTM1NDguMTU5NTAzMy0xLWNv
aWFwcmFudEBnbWFpbC5jb20vCj4KPiBUaGUgWFBDUyBub2RlIGlzIGRpc2FibGVkIGJ5IGRlZmF1
bHQgYW5kIGlzIG9ubHkgZW5hYmxlZCBvbiBib2FyZHMgdGhhdAo+IHVzZSBTR01JSS4KPgo+IGR0
YnNfY2hlY2sgcGFzc2VzIHdpdGggdGhlIGN1cnJlbnQgbGludXgtbmV4dC4KPiAtLS0KPiBDb2lh
IFByYW50ICgzKToKPiAgIGFybTY0OiBkdHM6IHJvY2tjaGlwOiByazM1Njg6IGFkZCBYUENTIG5v
ZGUKPiAgIGFybTY0OiBkdHM6IHJvY2tjaGlwOiByazM1NjgtcGhvdG9uaWNhdDogYWRkIFJHTUlJ
IFBIWSBMRURzCj4gICBhcm02NDogZHRzOiByb2NrY2hpcDogcmszNTY4LXBob3RvbmljYXQ6IGVu
YWJsZSBTR01JSSBMQU4gcG9ydAo+Cj4gIC4uLi9ib290L2R0cy9yb2NrY2hpcC9yazM1NjgtcGhv
dG9uaWNhdC5kdHMgICB8IDc1ICsrKysrKysrKysrKysrKysrKy0KPiAgYXJjaC9hcm02NC9ib290
L2R0cy9yb2NrY2hpcC9yazM1NjguZHRzaSAgICAgIHwgIDkgKysrCj4gIDIgZmlsZXMgY2hhbmdl
ZCwgODIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IC0tCj4gMi40Ny4zCgpQaW5n
IDopCgotIENvaWEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcm9ja2NoaXAK
