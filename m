Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB5B606A31D
	for <linux-rockchip@archiver.kernel.org>; Sun, 13 Dec 2026 08:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j2CW58T+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=V4ASaDw3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EfylQ8QL0tNX/F+1cgl61r3rm8l6XXt/f6QWF5mv1h8=; b=j2CW58T+wG0ShXOe0v7IsnuK8k
	BX1frUUWmJhoB1q5Z7pVnzMxtIuIUPcAvWX1qilWz3Yk1rLIo3y72XdmFiPaQoDbm4i1WfKBRtD5a
	iCaLwZIf9a2Kwl7l+9H8fLt+3hQZO6X4e7cq6dTExuuu1oLe/FvhfXyVGHkkCVw5PvMWC+DA32R2V
	kF1mEG8gcfJI2FzNRbVnn7Fccy07HxKVxnPLuMzzvw+A2mQbL8u6xeIi0drqoiWJ043YLfb/o5Vdr
	FFVsUKhfsX1/lBraoKcRQaoyGblhU40X9O5It02I24bsEaeYjYOJCHX6GvclDd3Rq8AJfeFOclV3b
	JBu5G5iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcei9-000000047ns-1xK6;
	Sun, 13 Dec 2026 08:13:37 +0000
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcei5-000000047n1-3gK6
	for linux-rockchip@lists.infradead.org;
	Sun, 13 Dec 2026 08:13:36 +0000
Received: by mail-qv1-xf2e.google.com with SMTP id 6a1803df08f44-9213f004a14so31630216d6.3
        for <linux-rockchip@lists.infradead.org>; Sun, 13 Dec 2026 00:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797149612; cv=none;
        d=google.com; s=arc-20260327;
        b=NA9/zbNalawIHK/zK6AIIWtR/rdVuhAsgDRdFHRaH9z3vZcSy9fL+1fz2cXMLQKLhJ
         /WnEE9jaarHeHUNcwH4feK8JyqA9Mw+8uDLXmqHqesqlGr1TD4Jkwz+koep0n9pX/KCl
         4QM4G1vx5bwyZ40R69VIAgxn/UoeYZqyuK8uhAewarE4THdZTfgNhBpdI1NdHBFK4lz4
         PBVOESQUwpyQsXPcHKZhfo7MnDbd5T5NKanoWICj78ahca3j/eX+WxQs2R/BNaV1V10z
         8rTJD67yrV6EmnNrEfyCmHc0GhfR/HouJ13rQjIHBoUQW1WiGPVp1AiMAMf49LcsZ9E8
         pOgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        fh=KC6aIZzAbnAMDG0jImLEVTGnpZ4n3Erga1OD51IPvQw=;
        b=hl/qyOgMUbhmiBxYlFRPEowukG3j41bbjZ43jSh/AiETecgzCWXyyUnvLWrFn6clcP
         wAOe9Rem9YZACCV5wrPP2Rs5djbxm6tbnFZO2zw7eUvV3asstskRSQsE2Wd26hpE31pi
         PhZ/njOJlSMG7JdttaBbEDyCCw12ex9zxghfkknuXWqS8Y6XUQfFc5s+TvvLbhCFMaes
         Z4GIPKHORNksqjk8qyg3pG0MZ9v4w2pWadtlmKTUIq4LanVes7Td/ao6OpD8KV6OCIQq
         n8bnlBnd4gfPx/SZ6m1/HXzFuQmvG+h9T2nKROA+H3HatM/qfR0uNnWtqpj4/EmU8if5
         2hMg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1797149612; x=1797754412; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=V4ASaDw3zlDzPFGmIkry6eJF6+UCvMMvmqBQJkNrMOCALxerU5mFLEt4U/IPv7LMOA
         bBZG+t6M7opQQQmC2YEFV4/yzKSU/WKP/CxlATWH3LuiHwX1C72a3j1vm0HW4bQ5pNb1
         AviDGUpE9/QyjkB5J/pjsX22YCofGUTjGq8LkdXuA2KYBSuZmbnvY8vWEwL07MJxb3GA
         IaoIAmivmLSPkuwP52m0euJfacCem31gMxWb1s/XeJMwiHriGCuWBXeiQ26y+ecHhp8G
         m0x82d+Vd7tLzHcbSJJIMoT9LMJnevB1HvL8hp1BkuvQyduLeIQcZDz4MpopdJeapwAf
         cqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149612; x=1797754412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=PEBzz507QiFi2LuyHQrYkhs4pPmtVY6WbeiNZOO1a4+32qGPmm/3Bbc3c/mn7cGe38
         smOgFHMT+pwwnxFXZMgFZ0tSBdSawXhlZwqdiEIGq2dEgKUU3oJWsmVLlDH7LVKEisp3
         eI+Kefa3aPhFtaDKSu4fWiJ3rVzpnNXQYZ9ltaaXVhXK8FA14GraJ3xP6VfxOiWzgnty
         /TuK0cU+mhSFGaogvbPcw3VznpZgjCO+XYWXMkKbvePFLwMnNrJSYtWYajVH7DUsSQTF
         WsjhuWhGQjWLM0oKgsD1hB3j5bdh0ofTz8stF3tZsEzjljzQsZMgD+IFpuT+Adb8uQ8r
         p3qA==
X-Forwarded-Encrypted: i=1; AL+hErH3iMMCtDRRcmcMenKCyqp8AlvLV1fc+kmLsLL/NZQNS+2J34KmD59wFCG0Cqhc6n3LdDEPVZRgCgnNC557yQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHTkDX1UlA3ERLM60E/ir00Rtda6K3oWnZX1tcgwzBzM2rLOQOn
	Gtf7jgJk52VxRtQvoPzaZlYPI1rG1GAAsY1FzWEu9jjsGlL74prxvYnQNKfOr4l6UwZsmgOv4c8
	pSN7lfd+3XEVm+1V4fVqy/ZnjMlbfPp/OR7ARFHVrgg==
X-Gm-Gg: AZFdTZfq1xPxYrVG76Zmr3lhpuPSTZkJMh4GMlA+Jh2ZKHuHr31TqXnDLhC7ZEPYdrl
	TC/UakGqdyQwuH1DTYZEsQYo2Cty0rVnDNEx55GXsormdpF8gH/jdRFU/+q0sZj1j+EB3e6dgv+
	W7X9p51CCUgcOH5w5yT5n3UqBO3ptyDWa5Xx9BpWioBJt8VxGZk5ufQ7czJBzDrS6OcDhejX02G
	4EkvWVyKuYTK773mfX5bsmfWwpsPxEEey1F1/WU+IyejKCwPXLtl9sN8KOa2eZufJac7ADwIkIf
	crPkjMZfy3pzS/+U3/dvhNRRy2kbhwI6qFpBKPaphSaYUU+rvbTUvpJKyRmKUUgzCTBlNHhmlnw
	7qI+BZRgIhSI1FtMT6ZAPsBaJ43TmsnZaLlPUmtwFedw1Zq79vD9+GUySoOmeTEgYKZuzmnG3QC
	rIibxMW126x1yy/2X4/x0=
X-Received: by 2002:ad4:5d63:0:b0:923:c228:f9b5 with SMTP id
 6a1803df08f44-923fc000da0mr56041106d6.10.1797149612158; Sun, 13 Dec 2026
 00:13:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795478392.git.gahing@gahingwoo.com> <c57db6883bb9c977f65d34569f1ed9cb5405bdda.1795478392.git.gahing@gahingwoo.com>
 <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
In-Reply-To: <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 13 Dec 2026 09:13:21 +0100
X-Gm-Features: Aa3M54pjCKILWuW5uYOlampb9iamH3UwZmnBMevQ4pmPm4oj3f5ukwgkPzMwuZI
Message-ID: <CAPsqS2T7WE-DJqot-FoL6z4CfP_w-3jj8kFG=FJh+BJWmuoCxQ@mail.gmail.com>
Subject: Re: [PATCH v18 6/8] accel/rocket: add RK3576 NPU (RKNN) support
To: Daniel Drake <ddrake@baylibre.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_001334_064662_79EC4D84 
X-CRM114-Status: GOOD (  15.08  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMTE6MjbigK9BTSBEYW5pZWwgRHJha2UgPGRkcmFrZUBi
YXlsaWJyZS5jb20+IHdyb3RlOgo+Cj4gT24gMjQvMTEvMjAyNiAwMDowMSwgSmlheGluZyBIdSB3
cm90ZToKPiA+IEFkZCB0aGUgUkszNTc2IE5QVS4gSXRzIFBDX1RBU0tfQ09OIGhhcyBhIDE2LWJp
dCB0YXNrIG51bWJlciwgd2l0aAo+ID4gcHBfZW4sIGNvdW50X2NsZWFyIGFuZCBsYXN0X2xheWVy
X2NsZWFyIGF0IEJJVDE2LCBCSVQxNyBhbmQgQklUMTgsIGFzCj4gPiBDaGFveWkgQ2hlbiBjb25m
aXJtZWQ6Cj4gPgo+ID4gICBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvNGYzMDBiNzgtZDk2
ZC00ZDk4LTg4MTktZGMyOTJiMGM5Yjk3QHJvY2stY2hpcHMuY29tLwo+ID4KPiA+IEFkZCBpdCB0
byByb2NrZXRfcmVnaXN0ZXJzLmggYXMgVEFTS19DT05fUkszNTc2LCBnZW5lcmF0ZWQgZnJvbSBN
ZXNhJ3MKPiA+IHJlZ2lzdGVycy54bWwsIGFuZCB1c2UgaXQgb24gdGhlIFJLMzU3Ni4gQ291bnQg
dGhlIGNvcmVzIGluIHJvY2tldF9kcnYuYwo+ID4gYWdhaW5zdCB0aGUgbWF0Y2ggdGFibGUsIG5v
dCBvbmx5IHRoZSBSSzM1ODggY29tcGF0aWJsZS4KPgo+IEluIHRoZSBjb3JyZXNwb25kaW5nIG1l
c2EgY2hhbmdlOgo+IGh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9tZXNhL21lc2EvLS9t
ZXJnZV9yZXF1ZXN0cy80MzgwNC9kaWZmcwo+Cj4gWW91IGhhZCB0byB0d2VhayB0aGUgaGVhZGVy
IGdlbmVyYXRvciB0byBhbGxvdyB0d28gcmVnaXN0ZXIgZGVmaW5pdGlvbnMKPiB0byBleGlzdCBh
dCB0aGUgc2FtZSBvZmZzZXQuCj4KPiBGcm9tIHdoYXQgSSBjYW4gc2VlLCBNZXNhIGhhcyBhbm90
aGVyIHdheSBvZiBhbGxvd2luZyBody1zcGVjaWZpYwo+IHZhcmlhbnRzIG9mIGEgZ2l2ZW4gcmVn
aXN0ZXI6IHZhcmlhbnRzL3ZhcnNldCB1c2VkIGluIGZyZWVkcmVubyByZWdpc3Rlcgo+IGRlZmlu
aXRpb25zLiBIYXZlIHlvdSBleHBsb3JlZCB1c2luZyB0aGF0PwoKSSBoYXZlIGdpdmVuIGEgbG9v
ayB0byB1c2luZyB2YXJpYW50cyBhcyB5b3Ugc3VnZ2VzdGVkLCBhbmQgaXQgZW5kZWQKdXAgYSBi
aWdnZXIgY2hhbmdlIHRoYW4gSSB3YXMgZXhwZWN0aW5nLgoKSSBwcm9wb3NlIHRvIG1lcmdlIHRo
aXMgc2VyaWVzIHdpdGggdGhpcyBzaW5nbGUgcmVnaXN0ZXIgYWRkaXRpb24gdG8KdGhlIGhlYWRl
ciwgYW5kIG9uY2UgTWVzYSBoYXMgYSBtb3JlIGV2b2x2ZWQgd2F5IG9mIGRlYWxpbmcgd2l0aAp2
YXJpYW50cywgc3luYyB0aGUga2VybmVsIHdpdGggdGhlIGdlbmVyYXRlZCBoZWFkZXIgb24gdGhl
IG5leHQKb3Bwb3J0dW5pdHkuCgpSZWdhcmRzLAoKVG9tZXUKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApM
aW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
