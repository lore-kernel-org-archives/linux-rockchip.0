Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1FE606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 05:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fIpo4Cwz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=ahsH2V9K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iek5PjVc/AitzR4l2C7U71QIYxXUcJBdylNOEhzj2mI=; b=fIpo4CwzPdnE5I3ccbM4W9Kcjd
	HJzzv876l13lNVqoIOw4mPHR7iEGw00RlVQcpYMBRIxUx5qwyNJqXs/VLM/Fe1ckfXRWEwQq+RAHu
	IBbEZVexHVKf1GqIXfXY0eMwd2o968ii6D5Wvv58giIlGAWBfJtLeVtfDsgYqGOsOjxqu9t8AkwXH
	tO4Gr/u2t38/mPFJYigpFpL3uu3OiFxZIpIOIXfz6h/zYTRPXvb46dls86SahOfIKPRpixTru7zQI
	WtU/GBRPG44llkOLY4DUdy6OvIMJV8iOxsUShI1ZlUFN9Y/t/a2qDUuprjEwVk3XFA0k/G8yCzU3q
	MR7R4OtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8Ob-00000006tjh-2hl0;
	Thu, 31 Dec 2026 05:08:13 +0000
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8OY-00000006tjM-3CHh
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 05:08:12 +0000
Received: by mail-vk1-xa33.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso5728235e0c.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 21:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798693689; cv=none;
        d=google.com; s=arc-20260327;
        b=FkDucd12UjhJFzxBUXVhjPBOi25OuwF+RExd4COjqYrzJb3L1B2A+GEULx61nFxCoe
         FE+q46VVNN/7Mm6nIEV/Dv9c/j+GygJESq+yGyxtGt/fof37agXwps8krC9VEovkX56a
         nFMc0JZ8Llae9xRb/BB8l0zlci+EZ32QLwXsMVI+W9w2V0rpVfe/oObI9Xp882jLL/99
         +okmCkyzTDhQP1mUSpXfDI7T8802huZdMwUpHp62KFxBpaM8rt6A8OfuOimgONls+SRQ
         c/DJS8DJr1b5NHRD+1dGmXZNQIrO3zP1rEjUtP7Jn7VCkMN+fODZ/2urKytnrQLJEF3a
         esvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        fh=nc9xu9ukk/2iXbEcrtOjh2M7NXz4VLaXyvqFBMfJ3D4=;
        b=CS6MqDVa/RUyuUVVxFoP05VlKTqmbIviYukv6/8h1/9y8vxtWy/GX9dU2ZfE91/CFh
         NzozrYwMthFPyK71UEoy95YzjiBsdrDf/Ye5Ih8I30UEN7kZs8RSJ+BfJsTlILsX/Cmn
         XAr+EW2HR0+73W4eYx3UNUFv/086hLQx3mJrMGNKcgsbn+Cr5RJ8fe79Fc5USfndsOlc
         HmMmO8RBY4f2dvUvnHmbDUZ+zutOdBKIsPzNuQdgcxfxwqqL+7ZKcTTAb0AHMpGly74C
         N9ihwdpwrVIGUdNk/PDQe9eDk65YcKE9DmqXcnIjgsRDkFgkVTj26v1F0eQ+fkfkzR6D
         YMxg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1798693689; x=1799298489; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        b=ahsH2V9Ka3GWQB1vdcULOko9/wGhG1HTwyAGsEe60lF4tZRUo7MrwwLKtu0pVuHPn2
         0xgSwYW9fnR1l+zcIXVKoO8u4A4zrufGwJ5YVHdECQJvP+KyurIkXUdjgw12AcFtEqnM
         CtuS6DuVkedwvZDJdHnrBcS00+MKkm/PQDy9brglqdeB1PefL05HD27ekKFrmxWZ85JM
         N4H1D+AUQmjKTHZ0Uwp2nCvQ5RbDbS7i+Y5aFaFrsXMf1wdmr/2SLfAcbX/OOmUuTv94
         pT1VuJabjIcm+OpH/1M4zPPJVhnP6BKwROFqmLWB+2gVCmoJuBcMa1+aOSsAHXJrCKvX
         EuYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693689; x=1799298489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        b=emr2Kyn16gv7Q0kitWG40RYZ5ndf6Uqdey5eTARaYIXbriW32RPaFHcC61cyiEdDxW
         aMZMetURrOsce9o5hxb1iSG8ihbBEa6XtjUpW2yP4sWHaaSMxZqpz+CzuX7DakVpZNXX
         /0WdCaQ/DVseIJ0UCFQxWlb4daCqmYuqxNX9AfUnlT/y4CQTvdDDK5zMZWdKh4WDvumr
         5mSE5ln8lpiGPA/ZMZJ83WprozwiNJ2+X83gsYewkyFBfn6XVRAH1ZeZQTkCoH8SV9QB
         LXSA0G5CNH9ZHvUhlGs9ozapXkC+DMtvBi9jKr1QNO9bb1UsKcnjht+NaR0GCJLm4LaI
         Db3Q==
X-Forwarded-Encrypted: i=1; AL+hErGQL/jTfzOhqW2F1sblBxfcsUWFhbWHEgYjY39l7SGqod2vb0Kg3gwBNVhda3EQtGa1krnyXmcKQmEu9qFSfQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9zq4qUPj2AQKCFlnDylS/vwvbMj8Pty0tIEmtztzguajj7E4v
	fnR2QcBQvmxPPg+bXF6WkcBEg35In+D2v1a2ZrwJOTxOnQhebmbti0WvE7+yaShAi84JAhKbbbH
	3LIeyC0txZuaSfrowng3+ge3pI5btEC55JdqBrQVfug==
X-Gm-Gg: AZFdTZftennUZUoWTZeBIYvYqwc4I0lv/VTENyq8wbHwofOZFg9e6kKAYBiP3PK+rjB
	Ckea/Ezx8f/XsgPv4saUT0av1Ek1PAdURBZFuca0BawqHWf01Ptue350mCLNiK/4w6DrQqmk5cR
	RksyuoN2lpT5ylh4XppwnnJJPoy4CtrWerp6GInb/WKHvfOnCoOoyvFy8Sb0m1WHelYJR35NVQ8
	S7UrSO5Oj+ucE500Y5oQ87eEg1k8pbWjh/s1ZbLAzwM6Z6PVNiR6A5xr490dX4ONLG3dde6Xsak
	vdfwzxivZ75sgmyV0B/rmZPxiDx9bIEGql9eP4RE+Mq1e4DrGqbLRIYspvrmrjqtuOfeLzw1kUY
	eKviRHPuuOeFGBcoEzgmHtqWob65wMxuvudFncnc87XLqU88BSgPGXlLvUqDYCOnzA7jYOB2tmK
	w+L5W6wod9EAb7
X-Received: by 2002:a05:6122:2984:b0:5f1:d88a:d905 with SMTP id
 71dfb90a1353d-5f1f2486341mr6702852e0c.19.1798693688954; Wed, 30 Dec 2026
 21:08:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794666330.git.daniel@makrotopia.org> <20261230113702.1817047-1-b2rancourt@gmail.com>
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
From: Dustin Lundquist <dustin@null-ptr.net>
Date: Wed, 30 Dec 2026 21:07:57 -0800
X-Gm-Features: Aa3M54qiFasCC7imk23rgk4bT-Pcs5xEgt886SF1L1lStKkJT_am6Xi3E3WLQWg
Message-ID: <CAM=UhHtsjbFM0Lo1AHZWs3MpGdQ9Y9oLZRziGWaJsH2Wo422WA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] media: rockchip: rkvenc: Fix and extend encoding
 on the RK3566
To: Benoit DE RANCOURT <b2rancourt@gmail.com>
Cc: Daniel Golle <daniel@makrotopia.org>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_210810_888792_E6B2365B 
X-CRM114-Status: GOOD (  29.88  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmVub2l0LCBEYW5pZWwsCgo+IFBhdGNoIDEgcHJvYmFibHkgbWF0dGVycyBmb3IgdGhlIFJW
MTEyNiBhcyB3ZWxsLCBhcyBSb2NrY2hpcCdzIE1QUCBzZXRzIHRoZQo+IGJpdCBvbiBib3RoIHZh
cmlhbnRzLiBbLi4uXSBJIGRvIG5vdCBoYXZlIGFuIFJWMTEyNjogY291bGQgeW91IGNoZWNrIGl0
Cj4gdGhlcmU/IFBhdGNoZXMgMyB0byA1IGFwcGx5IHRvIGl0IHRvbywgYW5kIGFyZSBub3QgdGVz
dGVkIG9uIGl0IGVpdGhlci4KCkkgdGVzdGVkIHRoZSBzZXJpZXMgb24gYW4gUlYxMTI2IChHTC5p
TmV0IENvbWV0LCBHTC1STTEpLCBvbiB0b3Agb2YgUkZDIHYyCmZyb20gT3BlbldydCBjb21taXQg
NWRmYjc0NTFlYjdmLCB3aXRoIGEgNi4xOC43MSBrZXJuZWwuCkkgbmVlZGVkIGEgb25lLWxpbmUg
YnVpbGQgZml4LCBhcyB2NGwyX20ybV9idWZfY29weV9tZXRhZGF0YSgpIHRha2VzIGEgdGhpcmQK
YXJndW1lbnQgaW4gbXkgdHJlZS4KCkkgZW5jb2RlZCAxMCBnZW5lcmF0ZWQgZnJhbWVzIGF0IGEg
Zml4ZWQgUVAgb2YgMjQsIGRlY29kZWQgdGhlbSB3aXRoIGZmbXBlZwphbmQgY29tcGFyZWQgdGhl
IGx1bWEgd2l0aCB0aGUgc291cmNlLCBhdCA2NDB4NDgwLCAxMjgweDcyMCwgMTkyMHgxMDgwIGFu
ZAoyNTYweDE0NDAsIGZyb20gTlYxMiBhbmQgVVlWWSwgaW4gSC4yNjQgYW5kIGluIEhFVkMuCgpQ
YXRjaCAxOiB0aGUgUlYxMTI2IGRvZXMgbm90IHNlZW0gdG8gbmVlZCBpdC4gSSBtYWRlIHRoZSBi
aXQgc3dpdGNoYWJsZSBhdApydW4gdGltZTogYXQgYWxsIGZvdXIgc2l6ZXMgdGhlIEguMjY0IHN0
cmVhbXMgZnJvbSBOVjEyIGFyZSBieXRlLWlkZW50aWNhbAp3aXRoIGFuZCB3aXRob3V0IGl0LiBU
aGUgbHVtYSBQU05SIGlzIDM4IHRvIDM5IGRCIGVpdGhlciB3YXkgKHRoZSBzb3VyY2UgaGFzCm5v
aXNlIGluIGl0KSwgd2l0aG91dCBkZWNvZGluZyBlcnJvcnMuIFNvIHRoZSBiaXQgZG9lcyBubyBo
YXJtIGhlcmUgZWl0aGVyLgoKUGF0Y2ggMjogbm8gY2hhbmdlIG9uIHRoZSBSVjExMjYsIGFzIGV4
cGVjdGVkLiBUd28gcnVucyBvbiB0aGUgc2FtZSBOVjEyCnBpY3R1cmVzIGdpdmUgaWRlbnRpY2Fs
IHN0cmVhbXMgYXQgYWxsIGZvdXIgc2l6ZXMsIGluIGJvdGggY29kZWNzLgoKUGF0Y2ggMzogWVVZ
ViwgVVlWWSwgUkdCMjQsIEJHUjI0IGFuZCBYQkdSMzIgd29yayBhdCAxMjgweDcyMCBpbiBib3Ro
CmNvZGVjcy4gSSBvbmx5IGNvbXBhcmVkIHRoZSBsdW1hLCBub3QgdGhlIGNocm9tYS4KClBhdGNo
IDQ6IHRoZSBwYXJhbWV0ZXIgc2V0cyBhcmUgcmVwZWF0ZWQgYmVmb3JlIGVhY2ggSURSIHBpY3R1
cmUgaW4gSC4yNjQsCmFuZCBmZnByb2JlIHJlcG9ydHMgY29uc3RyYWluZWQgYmFzZWxpbmUuIEkg
ZGlkIG5vdCB0ZXN0IHRoZSByZXBldGl0aW9uIGluCkhFVkMuCgpQYXRjaCA1OiBjb25maXJtZWQu
IFdpdGggMTkyMHgxMDgwIG5vaXNlIGFuZCBhIGhpZ2hlc3QgUVAgb2YgMzIsIHRoZSBmaXJzdCBJ
CmZyYW1lIGZhaWxzIHdpdGggdGhlIGRlZmF1bHQgYnVmZmVyIHNpemUuIFdpdGggc2l6ZWltYWdl
IHNldCB0byAzMTEwNDAwLCBhbGwKNSBmcmFtZXMgYXJlIGVuY29kZWQsIGluIGJvdGggY29kZWNz
LgoKSEVWQyB3aWRlciB0aGFuIDIwNDggcGl4ZWxzIGlzIGZpbmUgb24gdGhlIFJWMTEyNjogMjU2
MHgxNDQwIGRlY29kZXMKY29ycmVjdGx5LCAzOCBkQiBhcyBhdCB0aGUgc21hbGxlciBzaXplcy4K
ClRoZXNlIHdlcmUgc2hvcnQgZ2VuZXJhdGVkIGNsaXBzLCBJIGRpZCBub3QgdGVzdCBsaXZlIGNh
cHR1cmVzIHdpdGggdGhlCnNlcmllcy4KClRoZSB0ZXN0cyB3ZXJlIHJ1biB3aXRoIHRoZSBoZWxw
IG9mIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQgKENsYXVkZSBPcHVzIDUuNikuCgpEdXN0aW4KCk9u
IFdlZCwgRGVjIDMwLCAyMDI2IGF0IDM6MzfigK9BTSBCZW5vaXQgREUgUkFOQ09VUlQgPGIycmFu
Y291cnRAZ21haWwuY29tPiB3cm90ZToKPgo+IEhpIERhbmllbCwKPgo+IFlvdSB3cm90ZSB0aGF0
IHlvdSB3b3VsZCB0ZXN0IHRoZSB2ZXB1NTQwIHZhcmlhbnQgb24gYW4gUkszNTY4IGJvYXJkIGJl
Zm9yZQo+IHRoZSBuZXh0IHZlcnNpb24uIEkgdXNlIHlvdXIgZHJpdmVyIG9uIGFuIFJLMzU2Niwg
dG8gc3RyZWFtIGFuIEhETUkgY2FwdHVyZQo+IGluIEguMjY0LCBhbmQgdGhlc2UgYXJlIHRoZSBj
aGFuZ2VzIGl0IG5lZWRlZDoKPgo+IC0gSC4yNjQgcGljdHVyZXMgYXJlIGNvcnJ1cHRlZCB3aXRo
b3V0IHRoZSAiY3Jvc3MgbGluZXMiIGJpdCAocGF0Y2ggMSk7Cj4gLSB0aGUgbW90aW9uIHNlYXJj
aCB1c2VzIHRoZSBSQU0gbGF5b3V0IG9mIHRoZSBSVjExMjYgKHBhdGNoIDIpOwo+IC0gcGFja2Vk
IFlVViA0OjI6MiBhbmQgUkdCIGlucHV0IChwYXRjaCAzKTsKPiAtIGNvbnRyb2xzIHRoYXQgYXBw
bGljYXRpb25zIHdyaXR0ZW4gZm9yIG90aGVyIGVuY29kZXJzIGV4cGVjdCAocGF0Y2ggNCk7Cj4g
LSB0aGUgcmVxdWVzdGVkIHNpemUgb2YgdGhlIGNvZGVkIGJ1ZmZlcnMgaXMgaWdub3JlZCwgc28g
ZnJhbWVzIGNhbiBzdGlsbCBiZQo+ICAgbG9zdCB3aGVuIHRoZSBhcHBsaWNhdGlvbiBsaW1pdHMg
dGhlIFFQIChwYXRjaCA1KS4KPgo+IFBhdGNoIDEgcHJvYmFibHkgbWF0dGVycyBmb3IgdGhlIFJW
MTEyNiBhcyB3ZWxsLCBhcyBSb2NrY2hpcCdzIE1QUCBzZXRzIHRoZQo+IGJpdCBvbiBib3RoIHZh
cmlhbnRzLiBPbiB0aGUgUkszNTY2LCBzdHJlYW1zIHVwIHRvIDE5MjAgcGl4ZWxzIHdpZGUgZGVj
b2RlCj4gd2l0aG91dCBhbnkgZXJyb3IgYWx0aG91Z2ggdGhleSBhcmUgY29ycnVwdGVkLCBzbyB0
aGUgcHJvYmxlbSBvbmx5IHNob3dzIHdoZW4KPiB0aGUgcGljdHVyZXMgYXJlIGNvbXBhcmVkIHdp
dGggdGhlIHNvdXJjZS4gSSBkbyBub3QgaGF2ZSBhbiBSVjExMjY6IGNvdWxkIHlvdQo+IGNoZWNr
IGl0IHRoZXJlPyBQYXRjaGVzIDMgdG8gNSBhcHBseSB0byBpdCB0b28sIGFuZCBhcmUgbm90IHRl
c3RlZCBvbiBpdAo+IGVpdGhlci4KPgo+IElmIHRoZSBkcml2ZXIgbW92ZXMgdG8gdGhlIERSTSBz
aWRlLCBJIGV4cGVjdCBwYXRjaGVzIDEgYW5kIDIgdG8gcmVtYWluCj4gcmVsZXZhbnQsIGFzIHRo
ZXkgYXJlIGFib3V0IHRoZSByZWdpc3RlciB2YWx1ZXMuCj4KPiBUaGUgYmFzZSBpcyBSRkMgdjIg
YXMgZm91bmQgaW4gT3BlbldydCAoY29tbWl0IDVkZmI3NDUxZWI3ZiwgcGF0Y2hlcyAxODMtMDMK
PiBhbmQgMTgzLTA2IGZvciBMaW51eCA2LjE4KSwgcG9ydGVkIHRvIExpbnV4IDcuNC4gSSBkaWQg
bm90IGZpbmQgdGhhdCB2ZXJzaW9uCj4gb24gdGhlIGxpc3QuIEZlZWwgZnJlZSB0byBmb2xkIHRo
ZXNlIGNoYW5nZXMgaW50byB5b3VyIG5leHQgdmVyc2lvbiwgb3IgdGVsbAo+IG1lIHdoaWNoIHRy
ZWUgdG8gcmViYXNlIHRoZW0gb24uCj4KPiBUZXN0ZWQgb24gYSBCaWdUcmVlVGVjaCBDQjIgKFJL
MzU2Nikgd2l0aCBMaW51eCA3LjQsIGJ5IGNvbXBhcmluZyB0aGUgZGVjb2RlZAo+IHN0cmVhbXMg
d2l0aCB0aGUgc291cmNlLCBhdCA2NDB4NDgwLCAxMjgweDcyMCwgMTkyMHgxMDgwIGFuZCAyNTYw
eDE0NDAgaW4KPiBILjI2NCBhbmQgaW4gSEVWQywgYW5kIHdpdGggbGl2ZSAxOTIweDEwODBwNTAg
Y2FwdHVyZXMuCj4KPiBUd28gcHJvYmxlbXMgcmVtYWluIG9uIHRoZSBSSzM1NjYsIHdpdGggb3Ig
d2l0aG91dCB0aGVzZSBwYXRjaGVzOgo+Cj4gLSBIRVZDIHBpY3R1cmVzIHdpZGVyIHRoYW4gMjA0
OCBwaXhlbHMgYXJlIHdyb25nLCBmcm9tIHRoZSBmaXJzdCBmcmFtZToKPiAgIDIwNDh4MTE1MiBp
cyBmaW5lLCAyMzA0eDEyOTYgYW5kIDI1NjB4MTQ0MCBhcmUgbm90Owo+IC0gZm9yIHBpY3R1cmVz
IHdpZGVyIHRoYW4gMTkyMCBwaXhlbHMsIHR3byBydW5zIG9uIHRoZSBzYW1lIHBpY3R1cmVzIGdp
dmUKPiAgIGRpZmZlcmVudCBzdHJlYW1zLiBJbiBILjI2NCwgYW5kIGluIEhFVkMgdXAgdG8gMjA0
OCBwaXhlbHMsIHRoZXkgc3RpbGwKPiAgIGRlY29kZSBjb3JyZWN0bHkuCj4KPiBUaGlzIHdvcmsg
d2FzIGRvbmUgd2l0aCBBSSBjb2RpbmcgYXNzaXN0YW50czogQ2xhdWRlIE9wdXMgNS42IGFuZAo+
IEdQVC02LjMtQXN0cmEuCj4KPiBCZW5vaXQKPgo+IEJlbm9pdCBERSBSQU5DT1VSVCAoNSk6Cj4g
ICBtZWRpYTogcm9ja2NoaXA6IHJrdmVuYzogRW5jb2RlIEguMjY0IHNsaWNlcyBvZiBzZXZlcmFs
IHJvd3MgY29ycmVjdGx5Cj4gICBtZWRpYTogcm9ja2NoaXA6IHJrdmVuYzogU2l6ZSB0aGUgbW90
aW9uIHNlYXJjaCBSQU0gb2YgdGhlIHZlcHU1NDAKPiAgIG1lZGlhOiByb2NrY2hpcDogcmt2ZW5j
OiBBY2NlcHQgcGFja2VkIFlVViA0OjI6MiBhbmQgUkdCIHBpY3R1cmVzCj4gICBtZWRpYTogcm9j
a2NoaXA6IHJrdmVuYzogQWRkIHRoZSByZXBlYXRlZCBoZWFkZXIgY29udHJvbCBhbmQKPiAgICAg
Y29uc3RyYWluZWQgYmFzZWxpbmUKPiAgIG1lZGlhOiByb2NrY2hpcDogcmt2ZW5jOiBIb25vdXIg
dGhlIHJlcXVlc3RlZCBzaXplIG9mIHRoZSBjb2RlZAo+ICAgICBidWZmZXJzCj4KPiAgLi4uL21l
ZGlhL3BsYXRmb3JtL3JvY2tjaGlwL3JrdmVuYy9LY29uZmlnICAgIHwgICA1ICstCj4gIC4uLi9w
bGF0Zm9ybS9yb2NrY2hpcC9ya3ZlbmMvcmt2ZW5jLXY0bDIuYyAgICB8IDEyMCArKysrKysrKysr
KysrKy0tLS0KPiAgLi4uL3JvY2tjaGlwL3JrdmVuYy9ya3ZlbmMtdmVwdTU0MS1oMjY0LmMgICAg
IHwgIDQ4ICsrKysrKy0KPiAgLi4uL3JvY2tjaGlwL3JrdmVuYy9ya3ZlbmMtdmVwdTU0MS1oZXZj
LmMgICAgIHwgICA5ICstCj4gIC4uLi9yb2NrY2hpcC9ya3ZlbmMvcmt2ZW5jLXZlcHU1NDEtcmVn
cy5oICAgICB8ICAyNiArKysrCj4gIC4uLi9wbGF0Zm9ybS9yb2NrY2hpcC9ya3ZlbmMvcmt2ZW5j
LXZlcHU1NDEuYyB8ICAyNSArKystCj4gIC4uLi9wbGF0Zm9ybS9yb2NrY2hpcC9ya3ZlbmMvcmt2
ZW5jLXZlcHU1NDEuaCB8ICAyMSArKysKPiAgLi4uL21lZGlhL3BsYXRmb3JtL3JvY2tjaGlwL3Jr
dmVuYy9ya3ZlbmMuaCAgIHwgICA1ICstCj4gIDggZmlsZXMgY2hhbmdlZCwgMjIyIGluc2VydGlv
bnMoKyksIDM3IGRlbGV0aW9ucygtKQo+Cj4gLS0KPiAyLjU2LjEKPgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtcm9ja2NoaXAgbWFpbGluZyBs
aXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2NrY2hpcAo=
