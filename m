Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871F5606A330
	for <linux-rockchip@archiver.kernel.org>; Fri,  4 Dec 2026 08:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lw6yRzaZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KEmovFGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MPpOh8ouZjeRXd5nvBOXG0Fp7+9kzHqGOb8gaf5Na3A=; b=Lw6yRzaZiCYhCt0KVtFnX0PGWB
	bR3PX9xjlvPkVNzGPmvQHgsn7z2ypknneRMncopPUIuumj3/pYZhiqpIGPLIXiiEgWIJUN1yDTVBP
	QT1HDu90m4vWnlcbS76fVYcbCaXIvVX+CRP0W1g7Nm5+Lplntuw7hQO7mca0QP+FP1jWRqoIQvQYI
	WyRAv/C4ZVD09MNoBEZqZrxiPvmiH4Dx/xXw5nanIco72LA1oO30qdgRhNzw9cuNuoI98SVbauy9w
	PFf7jzGlqwFgIBfmBYxEKNO7yr7a5G6LHc3VmBHkNd4LcbsAY8TeFOep5lOacbCGrMAAV++zpLbRh
	pXwdw6Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP0l-0000000HEKv-2tUT;
	Fri, 04 Dec 2026 08:51:23 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP0W-0000000HEGr-1Cqm
	for linux-rockchip@lists.infradead.org;
	Fri, 04 Dec 2026 08:51:22 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so64058266b.1
        for <linux-rockchip@lists.infradead.org>; Fri, 04 Dec 2026 00:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374266; cv=none;
        d=google.com; s=arc-20260327;
        b=r5tetsdHZdxFIPajUmt37Wqk8qCdEcnJJKY2tt5iWaRVLSPHNH1iQZEOKa35dNLDrk
         IfpQmyy9R0vu9rq4JuuPnzJXaQVucywC81J3vpzInpAMCGEZVRU6/MDZUlgKOAyXhron
         U7rrzs5FUr/YaovxV7MVasu+Zz3VZNt+a0Ho0Cee2cbRimeRXGVdGoZ8dZWhlH4uTIj1
         MLHCjmAIrVbWiWpYANa2LVmIQjeSsz7+gM7qU+8SDx0S92d0JDgZJf84/t8rjBxxpEux
         we3FfQVIBFHbfejSYCWSc4UsLiyNaoNnMSUQQz6e/Elss1FX7JTCXKJQVdjA1Ykdz/fO
         4QlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        fh=zZdIfaZqEyxJovHe/ky0EK2kWmlXVsCTVyNlCGjg8ww=;
        b=roQsLpLwJqDWcf7KD37WsvQyPtworP0aupsBQzEoAM/BRUQv5D6nZ6OeVG1cQCAmn7
         94IszqfV0IgUWbnnKN0VhGzzW/xN0wDj5Wk2TxRVx9+McNlc26kihq077NsPVkdKvktw
         iuI26/rWlUZedy4WfwM7xGsjxoT9S+dDxvJ48XU7iU36tuCQSLyWgsCob7VObDpAbpKF
         YVAv90Q1ek4rlc/zGip43bFDe0Czog35EDhxVRrzaz1JcicbkT603vQxj9DHfFmIRaPz
         vfZfxAhbwAlI5mdw7fdSFJAGLrZBK0FGxGSzECUa0QnDtGECpFPJOooDBet3Q2DbRFjf
         dtsA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796374266; x=1796979066; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=KEmovFGRgpyUL9vAWg2r6KZRDMbF2UdvM9eZ2VNF/0QHjXjWxP+5GlZFQE9h5DSt4s
         nLrEWFLuuzDwVEzKrQF6hAuvmio3qK+ejS81+BKE0p1gcoO4u7xGOOH7KQjKFH1L+Ysy
         PsJYsSFqjGcuNshwwOvyYVLqogLqUZhH5L4grWiZRIme+MhXbMSptT3jVu+nmnSoeU1s
         6ym1kLohlXPRyet9Bvzt76O6OVvOWPc4TRKvvy75osPOCGbT8HpddnR2sG2pJoN3CsTN
         QMrs9cjONd+P3mT4SCedABgjLGUFm4heHV6jGkJtzP3gYZvQKAXRKl7W7x0ugpLpFvdl
         c9MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374266; x=1796979066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=Z/lYMZl0o6J1RKjXSX4chQ8irhY+84kGJzfIPxPAcwi66NzEzI9H/R4MptrVTOHi3s
         LAxnu5DSFm8IkL4svEg9Lgut5fv7HsKj28SuAI3uTi+Kjj/t/HzYaWO8O2AsxC7qNJvF
         HRw7soDTpxv82oAFxskDhCPs07/oED/pVTos5zu+v/+qZkKSIg94nnYA8ecgI5cUoJL5
         0IrcJ/LOKpZ6KzDydXgHGmki13+i2TH97KnTraZK2Q9LrOP1LRxVV23dh90SZdoDWVsc
         6YmneQ1q59OY6hrWkPwC+pqko6pAMJeuL9/J1j3I2VkUbKvVRit5OV5eNG3PwTEJSCzL
         re+g==
X-Forwarded-Encrypted: i=1; AL+hErF1AR+gqLMoPXeJDVk22VWBEU3FY38XmWuY3M5nXlZHhTRzFpzgM3dJu/UuFrNIa0pttTuFNb5KqvfFiqvadw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/R3zeogvkqZ+HZpfQvlg66GLCk17yz4+t56oofrb6Cq+NxJIMu
	FyVwuAy6rQHsyYmcJWeHaBmFHbaFNUJRpniVMAvJHMTcji87/LwKtidWrZ7zVjoHlInEQzToOSA
	jiLHj8KmWyxp14IgaFpyemc2DGHMbhe0LrsjlQdN6jQ==
X-Gm-Gg: AZFdTZfgNVv7cMVNg9z4a5U7Xf2200VlvcJOnIfpq10pEKdzu5lO/qzX7Z+sR2AxXL3
	uPHS+FI31D4aWZSRIISKZd4/wGWJfFJz3+yEC/D+ZhxhCmjFqzRIbyzb+FHKkNXg1attgzGinjh
	ifqvAwsRmFI1FeuCj6pP0xISXYMzlSYCd0mT4lILJqTnamo/N8dj7TIA88zqWoc7GyluQekqa1h
	4eDD1AOTbqT8GWG7EN3YH9INHVM4o2d5UsrsMi8J9DaKtj/NWH0kv/uQidSTkKUVE958EjiggY+
	KuBTwUA80ujTVUc8KI00Gxa/SXRNzGc9eDqHNMsegbWFin5qhnt2qaxxIY/S6e6sgmdyv3ifgO7
	Ebhvlud6gzyH617s/JDQb9ZRHBHOsatHZlU96TJe9yW73cBw/nHxv5Ah0h6q8ffYOz9fT
X-Received: by 2002:a17:906:ef03:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c5262545a9amr69143466b.49.1796374266289; Fri, 04 Dec 2026
 00:51:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
In-Reply-To: <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 12:50:55 +0400
X-Gm-Features: Aa3M54pq9MU_5KFOQ-ycMbeFi0xwsWRAg_XJjyhO_j3aum571I_S39E8Sr4sE5U
Message-ID: <CAKTNdwELt+WfahUyM9sc6CsAdynvC+wfVWciS877e=d5HQcGaQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] net: Derive stable MAC addresses from a unique
 device ID
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_005115_680206_5218A64C 
X-CRM114-Status: GOOD (  24.05  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUmljYXJkbywKCk9uIEZyaSwgRGVjIDQsIDIwMjYgYXQgNjoxOOKAr0FNIFJpY2FyZG8gUGFy
ZGluaSA8cmljYXJkb0BwYXJkaW5pLm5ldD4gd3JvdGU6Cj4KPiBPbiAyNS8xMS8yMDI2IDIwOjM2
LCBBbGV4ZXkgQ2hhcmtvdiB3cm90ZToKPiA+IFJvY2tjaGlwIFNvQ3MgYXJlIHNoaXBwZWQgd2l0
aCBhIHVuaXF1ZSBDUFUgSUQgaW4gdGhlaXIgaW50ZXJuYWwgT1RQCj4gPiBtZW1vcnksIGFuZCBS
b2NrY2hpcCBib290bG9hZGVycyB1c2UgaXQgdG8gZ2l2ZSBib2FyZHMgd2hpY2ggaGF2ZSBubwo+
ID4gZGVkaWNhdGVkIHN0b3JhZ2UgZm9yIGEgTUFDIGFkZHJlc3MgYSBzdGFibGUgb25lIGFueXdh
eTogdGhleSBoYXNoIHRoZSBDUFUKPiA+IElEIGFuZCBwYXRjaCB0aGUgcmVzdWx0aW5nIGFkZHJl
c3NlcyBpbnRvIHRoZSBkZXZpY2UgdHJlZSB0aGV5IGhhbmQgb3Zlci4KPiA+Cj4gPiBLZXJuZWxz
IHN0YXJ0ZWQgd2l0aG91dCB0aGF0IGZpeHVwLCBlLmcuIHN0cmFpZ2h0IGZyb20gdGhlIFNQTCBp
biBGYWxjb24KPiA+IG1vZGUgb3IgYnkgYW55IG90aGVyIGxvYWRlciB3aGljaCBkb2VzIG5vdCBp
bXBsZW1lbnQgUm9ja2NoaXAncyBkZXJpdmF0aW9uLAo+ID4gZmFsbCBiYWNrIHRvIHJhbmRvbSBN
QUMgYWRkcmVzc2VzIHdoaWNoIGNoYW5nZSBvbiBldmVyeSBib290Lgo+ID4KPiA+IERlcml2ZSB0
aGUgYWRkcmVzc2VzIGluIG9mX2dldF9tYWNfYWRkcmVzcygpIGluc3RlYWQsIGFzIHRoZSBsYXN0
IHJlc29ydAo+ID4gYWZ0ZXIgYW55IHN0b3JlZCBhZGRyZXNzLCBmcm9tIGEgInVuaXF1ZS1pZCIg
TlZNRU0gY2VsbCByZWZlcmVuY2VkIGJ5Cj4gPiB0aGUgRXRoZXJuZXQgY29udHJvbGxlciwgc28g
dGhhdCBhIExpbnV4IGltYWdlIGNhbiB1c2UgdGhlIHNhbWUgc3RhYmxlCj4gPiBhZGRyZXNzZXMg
cmVnYXJkbGVzcyBvZiB0aGUgYm9vdCBmbG93Lgo+ID4gWy4uLl0KPiBIaSBBbGV4ZXksCj4KPiBJ
IHRlc3RlZCB0aGUgd2hvbGUgc2VyaWVzIG9uIHY3LjQtcmM1IG9uIGEgU2VlZWQgcmVDb21wdXRl
ciBSSzM1NzYgRGV2IEtpdAo+IChib3RoIEdNQUNzLCBldGhlcm5ldDAvMTsgRFQgZm9yIHRoZSBi
b2FyZCBpcyBzdWJtaXR0ZWQgd2l0aCBhbiB1cGNvbWluZwo+IHYyKS4KPgo+IFdpdGggVS1Cb290
IChtYWlubGluZSB2MjAyNi4wNykgdGhlIGZpeGVkLXVwIGxvY2FsLW1hYy1hZGRyZXNzIHN0aWxs
IHdpbnMsCj4gYXMgaW50ZW5kZWQuIFdpdGhvdXQgdS1ib290IHByb3BlciwgaXQgZ2l2ZXMgYm90
aCBHTUFDcyBleGFjdGx5IHRoZQo+IGFkZHJlc3NlcyBVLUJvb3Qgd291bGQgYXNzaWduLCBhbmQg
Ym90aCBsaW5rcyBjb21lIHVwLiBUaHVzOgo+Cj4gVGVzdGVkLWJ5OiBSaWNhcmRvIFBhcmRpbmkg
PHJpY2FyZG9AcGFyZGluaS5uZXQ+ICMgU2VlZWQgcmVDb21wdXRlciBSSzM1NzYgRGV2IEtpdAoK
QnJpbGxpYW50LCB0aGFua3MgYSBsb3QgZm9yIHRlc3RpbmcgYW5kIHJlcG9ydGluZyBiYWNrIQoK
PiBJIGFsc28gY2FycmllZCB0aGUgYXBwcm9hY2ggb3ZlciB0byBSSzM1ODggYW5kIFJLMzU2eCwg
YW5kIGl0IGZpdHMgdGhlbQo+IHdlbGw6Cj4KPiAtIHRoZSBSSzM1ODggT1RQIGNlbGxzIG1vdmUg
aW50byBhIGZpeGVkIGxheW91dCB3aXRob3V0IHRyb3VibGUsIHRoZSBzYW1lCj4gICBhcyB5b3Vy
IFJLMzU3NiBwYXRjaDsgUkszNTZ4IGFscmVhZHkgaGFkIG9uZQo+IC0gdGhlICJyb2NrY2hpcCxj
cHVpZCIgY29tcGF0aWJsZSBnb2VzIG9udG8gdGhlIFJLMzU4OCAoaWRANykgYW5kIFJLMzU2eAo+
ICAgKGlkQGEpIENQVSBJRCBjZWxscyBhcyBpcwo+IC0gdGhlIEdNQUMgInVuaXF1ZS1pZCIgcmVm
ZXJlbmNlcyBhcHBseSB0aGUgc2FtZSB3YXkuIE9uIGEgTWVrb3Ryb25pY3MKPiAgIFI1OFgtUHJv
IChSSzM1ODgsIGdtYWMwICsgZ21hYzEpIGJvdGggR01BQ3MgZ290IGV4YWN0bHkgVS1Cb290J3MK
PiAgIGFkZHJlc3NlcywgYW5kIHNvIGRpZCB0aGUgc2luZ2xlIEdNQUMgKGdtYWMxKSBvbiBhIE1p
eHRpbGUgRWRnZSAyIChSSzM1NjgpCj4gLSBpdCBhbHNvIHdvcmtzIGZvciBQQ0llIE5JQ3M6IG9u
IGEgTWl4dGlsZSBCbGFkZSAzIChSSzM1ODgsIG5vdCBzdWJtaXR0ZWQgeWV0KSwKPiAgIHRoZSB0
d28gUlRMODEyNUIgYmVoaW5kIHRoZSBQQ0llIHN3aXRjaCBnZXQgZXRoZXJuZXQwLzEgYWxpYXNl
cyBhbmQgYQo+ICAgInVuaXF1ZS1pZCIgcmVmZXJlbmNlIGVhY2gsIGFuZCByODE2OSBwaWNrcyB0
aGUgZGVyaXZlZCBhZGRyZXNzZXMgdXAKPiAgIHRocm91Z2ggb2ZfZ2V0X21hY19hZGRyZXNzKCkg
d2l0aCBubyBkcml2ZXIgY2hhbmdlcy4KPgo+IFNvIGFsbCBpbiBhbGwsIHRoZSBhcHByb2FjaCB3
b3JrcyBhbmQgY2FycmllcyBvdmVyIG5pY2VseSB0byBSSzM1NngvODguIEkKPiBjYW4gc2VuZCB0
aGUgUkszNTg4IGFuZCBSSzM1NnggRFQgcGF0Y2hlcyBvbmNlIHRoaXMgbGFuZHMsIHVubGVzcyB5
b3UnZAo+IHJhdGhlciBjYXJyeSB0aGVtLCBqdXN0IGxldCBtZSBrbm93CgpJIGJlbGlldmUgaXQg
d291bGQgYmUgYmV0dGVyIGlmIHlvdSBzZW5kIHRoZW0gZGlyZWN0bHksIGdpdmVuIHRoYXQgeW91
CmhhdmUgdGhlIGhhcmR3YXJlIGZvciB0ZXN0cywgd2hpbGUgSSBkb24ndCA6KQoKQmVzdCByZWdh
cmRzLApBbGV4ZXkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcm9ja2NoaXAK
