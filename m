Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40654606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 16:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ivYE6N5F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BCo71QBblstCjQZe9R/ZyV+Omg92dGF29JiLQ+F7xkc=; b=ivYE6N5FICMg3vIh6KJspu0Vq6
	ngWbpUGGT7Eprlr/ZIHwzlD3IBVKOp3frUai1a4/KX164N7jjed6ZOdHDk+V84yGXf8XQlupGAhWO
	vnLLpplJ1XKgrNBDWa5SfAFKdDFVsPcYi07emSmDtaTgrxy9MOS67pkwJFLdHxmcJSp/QPUxzQZ7j
	+Ls/GvuFDTxNEVJpmcs58ilKQv2hYqWxUAie00fAHjt9Y1ZOtcC+McCldBl/mg5EXoOe0RC+6sxa4
	xcg/eebKHDN1VVVSrUpLCIBkCvcJvP3zGuGhXApY2R/6cqzgI2qwzS6xBHBXGklrFj4uSDr36L1BY
	wh61CtWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwJk-000000061XZ-49kN;
	Wed, 30 Dec 2026 16:14:24 +0000
Received: from mail-yw1-f169.google.com ([209.85.128.169])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwJh-000000061Wn-3a0g
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 16:14:23 +0000
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b9149a795dso64721367b3.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 08:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798647260; cv=none;
        d=google.com; s=arc-20260327;
        b=Hr4K067WgSTLJzsoan0Rmrul2ppS4QV7hZEbs4cYdXaLjoVtc0w1/NlOXpJna9Q1mE
         3kga3hNwuZ2bFXpFjIzKnK+GqpdegpqeNotwYHyJKsKzaxJAm/4yk0GZOyERZOCaCWG8
         rbliVx3I90imxS6q3+AaJ+FNSlQmRt9Va7K9mXQUZWCWnDsSoVC4yotDxV3wC7uKkC+T
         q7qXKLLINNy6/1DPCcM6Id5oykPzIpaOh9egksNiu6IsqUvRMcQrtewEA9MCS5P7NpoP
         ZkNTXyM2KCrKT4a318czz9rYmTL5IXwPIzHyO+8c82xfqKGu+ENL1PZLz+1AHzPBJUD4
         lFIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
        fh=ypdxdXcReJcdqG/Ez5anqqfB4JDuW6P/8wP0mUzprLA=;
        b=otaf4WMyXSYodr0agBizU2nSoUWh/Yc2Xxrj332z/0jyIXr+onBjQe+4zicik5lgrZ
         mIuyvNOVR49hVhzdBBHTDtevBbnb9iFfZ55HlRZFGn6PKsFslX2XNAwOq6zAkZeDFfZY
         IJ3UkLpK22pNjnigfBiT7i7rLBMKaxkkarQtifr7YyRuN1S9YlVLJHZrUQccDXcGvQxw
         2X8EKdds0t7EguwfGaaF3Ce/wAm+ewQOPBXgMVK1pv3nxX9n612Tfs0N4GomdRpPAaOd
         Hp1EnxJLWzlWR8k/6L6vmSfI/kP+AhJw4znBbp9xrBVxR1eyrJ2rt9+39qfayXeMvM5w
         mOMQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647260; x=1799252060;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
        b=ZOXNOzs8KOid51SsDAmCYU+Kx6ogL35QZ3VDd08GU7cXindcvFTV1Q1ias77pnz+9J
         JWGRfzVoY3BwQ6AfVZo9l2o7NkB16ZbZjlat6YiJd4gpqgvsgMc1AIURNCGgcNc/XaD2
         NuZRjjgq/Bk8+zlSuNWTMol0VT9yB94v7dGT7Lrdm27smRhEUlK1H4Vlam4N8oLh5zAY
         nnnPDepER7PK0eRn0aCyLQiYQ483dOczXjYn/cz65pE1mDtXuuqFYxmmsFr21drpoMiN
         7DROj8+E1yQWOEgQ8mjmgSLFiS0cnzVWF3EDk6GUqn1UeOYWCbpLJgd7a1Dl8vFR4VuK
         XbCg==
X-Forwarded-Encrypted: i=1; AL+hErGm4DYHg4YZl8khw+rzvER/F1bJSTVKoo5VcQzLCpRDoWQdhh133oA0IV0F+s5NzCMc6ptbaWnlG5RKcX+pPA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG1Y++37CUEmatPxGp+lmuEb9d0DeJY+SJ1BHcLaBNsiYuyHK8T
	N4C+GW0fVbP0elnwXzp5bg3OcBY060tNTh7wVWooD1WKr61gnTT+UWcP4tDAD9KI+uULUyEcJGW
	7fs1EPleiVVV4fatLKKjogpbFDNlJ9Cc=
X-Gm-Gg: AZFdTZe1h10yTVlIxwv3yUWW0i/8Ccau25KSkbFOogarB5XHl8j6NczBbf3WFZCNFEE
	CNVdro6wixQevqcoBBFIb7MKjGXpLPtGwvprcCjmMeunI7J5N5v+RLB/9SitJbBegf+E4qw/n6J
	glmD8jXvRAaBS/R5ClzNixn3hRTLrRQe+KfA5VWFNvznoCP3G5GZp/Le35Wve/HBtAWx6DKsuj8
	18kbItcb8Ek+7qeQiPaGRQjZSMk/4UmMTEFIS0k6JvIply1b7nOrrS8TsPUabzQ3JQNLj/FICZ5
	TsMVP+2sR4gp9j4KSrqUlVmORWUdyZ+spmbTrqq8cymACM1P6lYKyQOZ3FUg7jgrb+l5UPiR8Vx
	XiIP7/ZwizR2x1DV+yT1LiKG0MXHqbZ5lrKCpiA0b4VsUPYSF1w+qcUiI4m2Ag5GRcTEaTZeEz0
	T5luMBdYE4ErliEHep5VzeVE9RuHVcGPFxqm0+iIKc6o3EQg==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr7846288d50.90.1798647259795; Wed, 30 Dec 2026
 08:14:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
 <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com> <20261230-new-sympathetic-frog-b5ddc3@quoll>
In-Reply-To: <20261230-new-sympathetic-frog-b5ddc3@quoll>
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 08:14:08 -0800
X-Gm-Features: Aa3M54oSWuZd6pcf8XI-92xzZP3BezXBtm6fvDr_gD6j-lsQ6fcNDqUg2i2lzEw
Message-ID: <CAKPOmqMcSewOktpYhf8qtBgBzbKSAdwoUzisaf6DBuDQW-h_qQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_081421_904417_FCC5298B 
X-CRM114-Status: GOOD (  25.84  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMzAsIDIwMjYgYXQgMTI6MzPigK9BTSBLcnp5c3p0b2YgS296bG93c2tpIDxr
cnprQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gT24gVHVlLCBEZWMgMjksIDIwMjYgYXQgMDU6NDY6
NDdQTSArMDAwMCwgQnJhZCBGaXR6cGF0cmljayB3cm90ZToKPiA+IFRoZSByZWcgb2YgYW4gZW5k
cG9pbnQgdW5kZXIgYSBWT1AyIHZpZGVvIHBvcnQgaXMgdGhlIG91dHB1dCBpbnRlcmZhY2UKPiA+
IGlkIChST0NLQ0hJUF9WT1AyX0VQXyogZnJvbSBpbmNsdWRlL2R0LWJpbmRpbmdzL3NvYy9yb2Nr
Y2hpcCx2b3AyLmgpLAo+ID4gbm90IGFuIGVuZHBvaW50IGluZGV4LiByb2NrY2hpcF9kcm1fZW5j
b2Rlcl9zZXRfY3J0Y19lbmRwb2ludF9pZCgpCj4gPiBwYXJzZXMgaXQgdG8gZGVjaWRlIHdoaWNo
IGludGVyZmFjZSBtdXggdG8gcHJvZ3JhbSwgYW5kIGlkIDAgaXMgbm90IGEKPiA+IHZhbGlkIGlu
dGVyZmFjZS4KPiA+Cj4gPiBUaGUgTmFub1BpIFIzUyAoUkszNTY2KSBkdHMgc2hpcHMgaXRzIEhE
TUkgcG9ydCBkaXNhYmxlZCB3aXRoIG5vCj4gPiBlbmRwb2ludHMsIHNvIEkgd2lyZWQgaXQgdXAg
bXlzZWxmIGFuZCBnb3QgdGhlIHZwMCBlbmRwb2ludCB3cm9uZzoKPiA+IHJlZyA9IDwwPiBpbnN0
ZWFkIG9mIHRoZSBpbnRlcmZhY2UgaWQuIEl0IGhhZCBwYXNzZWQgZHRic19jaGVjaywgYnV0IGF0
Cj4gPiBydW50aW1lIHRoZSBpbnRlcmZhY2UgbXV4IHdhcyBuZXZlciBwcm9ncmFtbWVkIGFuZCBp
bnN0ZWFkIEkgd2FzIGxlZnQKPiA+IGRlYnVnZ2luZyBhIG15c3RlcmlvdXMgcG9ydCBtdXggZG9u
ZSB0aW1lb3V0cyBhbmQgZmxpcF9kb25lIHdhcm5pbmdzCj4gPiB0aGF0IGxvb2sgbGlrZSBhIFZP
UDIgdGltaW5nIGJ1Zy4KPiA+Cj4gPiBJIHZlcmlmaWVkIGR0YnNfY2hlY2sgc3RpbGwgcGFzc2Vz
IG9uIHRoZSAxMzAgaW4tdHJlZSBhcm02NCBkdGJzIHdpdGgKPiA+IGEgdm9wMi4KPgo+IFRoaXMg
ZG9lcyBub3QgYmVsb25nIHRvIGNvbW1pdCBtc2cuIEl0J3Mgb2J2aW91cyB0aGF0IHlvdSBuZWVk
IHRvIHRlc3QKPiB0aGUgYmluZGluZywgbm8gbmVlZCB0byB3cml0ZSBpdC4KCkRyb3BwZWQgaW4g
djUuCgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEJyYWQgRml0enBhdHJpY2sgPGJyYWRAZGFuZ2Eu
Y29tPgo+ID4gLS0tCj4gPiAgLi4uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9yb2NrY2hp
cC9yb2NrY2hpcC12b3AyLnlhbWwgfCAxMyArKysrKysrKysrKysrCj4gPiAgMSBmaWxlIGNoYW5n
ZWQsIDEzIGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvcm9ja2NoaXAvcm9ja2NoaXAtdm9wMi55YW1sIGIv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvcm9ja2NoaXAvcm9ja2No
aXAtdm9wMi55YW1sCj4gPiBpbmRleCA5M2RhMWZiOWFkYzQ3Li4yMWEyYjEyNDgyMzJhIDEwMDY0
NAo+ID4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvcm9j
a2NoaXAvcm9ja2NoaXAtdm9wMi55YW1sCj4gPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvZGlzcGxheS9yb2NrY2hpcC9yb2NrY2hpcC12b3AyLnlhbWwKPiA+IEBAIC0x
MTIsNiArMTEyLDE5IEBAIHByb3BlcnRpZXM6Cj4gPiAgICAgICAgICAkcmVmOiAvc2NoZW1hcy9n
cmFwaC55YW1sIy9wcm9wZXJ0aWVzL3BvcnQKPiA+ICAgICAgICAgIGRlc2NyaXB0aW9uOiBPdXRw
dXQgZW5kcG9pbnQgb2YgVlAwLzEvMi8zLgo+ID4KPiA+ICsgICAgICAgIHBhdHRlcm5Qcm9wZXJ0
aWVzOgo+ID4gKyAgICAgICAgICAiXmVuZHBvaW50KEBbMC05YS1mXSspPyQiOgo+ID4gKyAgICAg
ICAgICAgICRyZWY6IC9zY2hlbWFzL2dyYXBoLnlhbWwjL3Byb3BlcnRpZXMvZW5kcG9pbnQKPiA+
ICsgICAgICAgICAgICBkZXNjcmlwdGlvbjogfAo+ID4gKyAgICAgICAgICAgICAgQ29ubmVjdGlv
biB0byBvbmUgb2YgdGhlIFZPUDIgb3V0cHV0IGludGVyZmFjZXMuIFRoZSByZWcKPiA+ICsgICAg
ICAgICAgICAgIHZhbHVlIGlzIHRoZSBpbnRlcmZhY2UgaWQsIG9uZSBvZiB0aGUgUk9DS0NISVBf
Vk9QMl9FUF8qCj4gPiArICAgICAgICAgICAgICBkZWZpbmVzIGZyb20gZHQtYmluZGluZ3Mvc29j
L3JvY2tjaGlwLHZvcDIuaC4KPgo+IFVuZm9ydHVuYXRlbHkgdGhpcyBmZWVscyB3cm9uZy4gVGhl
IGVuZHBvaW5nIGFkZHJlc3MgcmF0aGVyIGRlZmluZXMKPiBoYXJkd2FyZSBwb3J0IG9uIHRoaXMg
ZGV2aWNlIHNpZGUsIG5vdCB0aGUgcmVtb3RlLgoKUmV3b3JkZWQgaW4gdjUuCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWls
aW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
