Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0A7606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 10:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MuuIasI5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=b8G2R9v2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W98Cu2UA/PMTmrQGd9K5NT7/bQzGnXqlJtl+9vPZPf8=; b=MuuIasI5cWQkPHrRbpcYwfi/8L
	pTEQXnr5SIShQ9iZle7perE8Bogi0sz9r/G0jGRASVc6fyMzltE0775eUo+XZbpj9noONYS0pnkMK
	sz233friO7W4C9IN39S2En0gXCLYv7bZhODVyZiBl2zZ/qfV5FSjcNy1a+f2e8wfETiaqNz3UtuJR
	yTwpWnNNN+6k1rh2yGjlM5ROpA+YsTMZ/vSRjI8BoNaBTLDcIqQSjuRLNxxqnQ0rCO9B836+OczyK
	dwnSRKeE/C4U1uUPr0SlviREGuViqWVR4I3h9WzeHZRkjE8a6uS0zXT/huXSZ9JHIex/qi/eTDnlj
	L+bpa7iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLOa-00000007S6v-0Q9D;
	Tue, 01 Dec 2026 10:47:36 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLOV-00000007S5Y-0qTj
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 10:47:35 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1248963766b.0
        for <linux-rockchip@lists.infradead.org>; Tue, 01 Dec 2026 02:47:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122049; cv=none;
        d=google.com; s=arc-20260327;
        b=MZWCWRhnyjsIK3rU1YzMhlrUvhOJdUsvg+QX9ZPWJnG86uVA+PEylMrBgHdOdkze9Y
         fK8UVbqN2GMtHu85mTfJ814b/Zx6133RThFwLVuw7c75GlQvvEB7k70NR/p4JO3DkRBq
         Ewqd2n+jdinHZAvaAMkgUW2hRYxBJJe591IlcKbAV9BU/eWOCP9+tZ4J6TaeBR2qM07l
         eD9O9ZoOcvljH+qzFl/IBZ6bX3zyrQUIsWZmjfwn7miBD8cpxkGyGkmQ6WlEIrLr7Lfj
         uxfrt7D5zTxnmbQ8UYbN29fA7SYM4FaNHEdnOqQ1iCRwRdhOHr5NZsBP3VsiYVE2YryA
         qBBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        fh=R0dbJhf7EPKtZK3uQQaKu9NI+E8Qq98C2H8HrZYdljg=;
        b=BGfnY+TCr1VU4gHiZoEw4KRjtcN/iYu3m+v3/Swm2kLIdI8VIRHeEB0mdxoNmcBhb1
         FcK9iFi/2zcKaR5WCB/PDvvHSepaJwY6F6AHpeqENFFGjENieGMhFyLm02UnMiyr4sgw
         z3p33Q7ZQdHYD34pkMCqKdMnI3aET7eqRYHDBbJIbUOhwP4xFUC3DBctx9KzH0OqbrGb
         Exv0OaLIwcliIgNP+alGAOKefboQlw8sNt3v9iOyxQc/sQAlH4jC9rSiLcJYwQiheUBB
         lL6MynP4YkZMs46eT4pLDExNNJSsCPkjAuLQvFiCNG0TzzYVO7bxxNBVHhMmy9cUKU0n
         /Cgw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796122049; x=1796726849; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        b=b8G2R9v2JL81nUUaUTMgatFeRwN7op0JV2sT01prkEXVGGLny8fu01Kyc+YAKXa/z2
         1L6wO6ypV4H480nHFAOLUQfikX3/UCe59C9sAvnr81NxeQz75iaIWJAcWg7MjIJEFfFc
         CKpSRAlQZsrYx0uQrokstrSxq8AGf7dhspGSkQC4pANj4rW05j95qHb4XjgmXUcZWfJS
         EAlrEk0WmqfyM0m2MkHOQWMzSfSpfFRmM1mirol/E53bz08E2UFwYQz0Ecd2+NPUqFl+
         a6gMVkHhabOs1BAqVPglNGNN8IpbDxHQ93hQ/tm7d2HvVPNgkl873N27KGaZp+cX2Gz/
         YjQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122049; x=1796726849;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        b=NDFtd5txTQ6C/ZVVqATgjcB1HZ+sdnqCs8IzHyNg+svMAXWIASS/6CJZ4c+ajZwM0b
         wfRMriXmPsoIGwWyA7ei5jpF+rKvFFuwJg54z7Ni5wp+BmZZ1d0v4RAOa26jcYD/VpOb
         pYWthj0vAb/MgHmwQSUBs50c/j2vFFvkeMwC4gHTvleGGz2hN3A2HDMAOxHEgcLjSLm7
         rF+zeArWP0l25TNU/OHCCaRySiN+Xv9eOSqObe7uT2B6VXZVN/XvMPOI9p3bZ69zYEPd
         zxeG3SePn6bqhu4vevMllP3K401jjuhVBrExxNjpgpY32XnmqshZWdY4evvhHjoLXe/M
         fnNA==
X-Forwarded-Encrypted: i=1; AL+hErG2Ia2jm7qE8XB53dLC092Tn14mlGaTQgsYqWMxyHSb52KgYmXfuRFI9nU1QeAFoIG2nSWyBISkWmULXnY1uQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/s0rnaD6TCy/EnjiaZlBDFiNo1EQKgKbEOwCB9cgqD7f464rQn
	rikL6K1f/xvixeVEslr0+wDcIbaF7JrPwTmfrqsQHM3KRxA/FiYrADhjw4wWo3IfA1BaPVYFKbC
	sjgYBhFfhtUm7XkPGav75Rjd1yXk3d4z4OwWDvjvVSw==
X-Gm-Gg: AZFdTZcsyrZeZRLLQsmk5T1+mojEfpzUQ3nliOAUvXpuQXQZ/usDr8oGyzgNwIYnp3e
	YbUKbIlU9dnNrn3XUIV6YBTq+I3NJWH5p0fIwrLVCI3b37hudqVn5gW7L3CCZvoRRlLX4KZXV9t
	yXwS1PrvhLSGhTZsZjJecgWWUs3hFF2Su33VH6ONclTIFZ1TdtSbAwhRXHziEPZ0a3hzthxizGZ
	t+WFTRDfBy2Er4FUANMeHQDWCh7aTfOaX1slA508D4jqeyPuvDusaWFTc7vS+KHprsyIoYd1ImJ
	g6oOBIgyJkVmgkiy8NMxxwyDeFngizgFe4ciuLPqAvbibJJ1LqiEB98IXpa/FxQIDf/IV51Zwby
	oLZj3g1M83KVOl87+lZWdHqsTq0+BwkZGqEDxxxtLtpANJpl+DgMI66F9OjPzLVBE24Xz2ZgD2L
	f2EZaj5YBRYw7vCAw=
X-Received: by 2002:a17:907:8e88:b0:c40:80eb:c543 with SMTP id
 a640c23a62f3a-c513a4347famr3069542666b.4.1796122049245; Tue, 01 Dec 2026
 02:47:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com> <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
In-Reply-To: <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 14:47:10 +0400
X-Gm-Features: Aa3M54or1ozOCGBSVxzLq6mQuDAnzdD9Dd2DaVRXQioz4_BWzQ4vT1gF1ZSjvaw
Message-ID: <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_024731_283976_B1A1233A 
X-CRM114-Status: GOOD (  28.48  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU2hhd24sCgpPbiBUdWUsIERlYyAxLCAyMDI2IGF0IDE6NTHigK9QTSBTaGF3biBMaW4gPHNo
YXduLmxpbkByb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4KPiDlnKggMjAyNi8xMS8xMyDmmJ/mnJ/k
upQgMTY6NDYsIEFsZXhleSBDaGFya292IOWGmemBkzoKPiA+IEhpIFNoYXduLAo+ID4KPiA+IE9u
IFdlZCwgRGVjIDI0LCAyMDI1IGF0IDExOjEw4oCvQU0gU2hhd24gTGluIDxzaGF3bi5saW5Acm9j
ay1jaGlwcy5jb20+IHdyb3RlOgo+ID4+Cj4gPj4gQWxsIHRoZSBsb3dlciA0IGJpdHMgc2hvdWxk
IGJlIGNoZWNrZWQgd2hpY2ggc2hvd3MgdGhlIG1wbGx4X3N0YXRlLgo+ID4+Cj4gPj4gU2lnbmVk
LW9mZi1ieTogU2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+Cj4gPj4gLS0tCj4g
Pj4KPiA+PiAgIGRyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zbnBzLXBjaWUzLmMg
fCAyICstCj4gPj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24o
LSkKPiA+Pgo+ID4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2No
aXAtc25wcy1wY2llMy5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNucHMt
cGNpZTMuYwo+ID4+IGluZGV4IGY1YTVkMGFmLi42Y2MzOGUzIDEwMDY0NAo+ID4+IC0tLSBhL2Ry
aXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zbnBzLXBjaWUzLmMKPiA+PiArKysgYi9k
cml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc25wcy1wY2llMy5jCj4gPj4gQEAgLTQz
LDcgKzQzLDcgQEAKPiA+PiAgICNkZWZpbmUgUkszNTg4X1BDSUUzUEhZX0dSRl9QSFkwX0xOMV9D
T04xICAgICAgMHgxMTA0Cj4gPj4gICAjZGVmaW5lIFJLMzU4OF9QQ0lFM1BIWV9HUkZfUEhZMV9M
TjBfQ09OMSAgICAgIDB4MjAwNAo+ID4+ICAgI2RlZmluZSBSSzM1ODhfUENJRTNQSFlfR1JGX1BI
WTFfTE4xX0NPTjEgICAgICAweDIxMDQKPiA+PiAtI2RlZmluZSBSSzM1ODhfU1JBTV9JTklUX0RP
TkUocmVnKSAgICAgICAgICAgICAocmVnICYgQklUKDApKQo+ID4+ICsjZGVmaW5lIFJLMzU4OF9T
UkFNX0lOSVRfRE9ORShyZWcpICAgICAgICAgICAgICAoKHJlZyAmIDB4ZikgPT0gMHhmKQo+ID4K
PiA+IFRoaXMgYnJlYWtzIFBDSWUzeDQgb24gbXkgUmFkeGEgUk9DSyA1Qiwgd2hpY2ggdGhlbiBj
YW5ub3QgZmluZCBpdHMKPiA+IE5WTWUgcm9vdCBmaWxlc3lzdGVtLiBTZWJhc3RpYW4ncyByb2Nr
Y2hpcC1kZXZlbCBicmFuY2ggY2FycmllcyB0aGlzCj4gPiBzZXJpZXMsIGFuZCBrZXJuZWxzIGJ1
aWx0IGZyb20gaXQgZmFpbCB3aXRoOgo+ID4KPiA+ICAgIHBoeSBwaHktZmVlODAwMDAucGh5LjEz
OiBsb2NrIGZhaWxlZCAweDcsIGNoZWNrIGlucHV0IHJlZmNsayBhbmQgcG93ZXIgc3VwcGx5Cj4g
PiAgICByb2NrY2hpcC1kdy1wY2llIGE0MDAwMDAwMC5wY2llOiBwaHkgbG9jayBmYWlsZWQKPiA+
ICAgIHJvY2tjaGlwLWR3LXBjaWUgYTQwMDAwMDAwLnBjaWU6IHByb2JlIHdpdGggZHJpdmVyIHJv
Y2tjaGlwLWR3LXBjaWUKPiA+IGZhaWxlZCB3aXRoIGVycm9yIC0xMTAKPiA+Cj4gPiBUaGUgUksz
NTg4IFRSTSAoVjEuMCwgUGFydCAxKSBkZXNjcmliZXMgUENJZTNQSFlfR1JGX1BIWXswLDF9X1NU
QVRVUzEKPiA+IGFzIGZvbGxvd3M6Cj4gPgo+ID4gICAgYml0IDAgICAgIHNyYW1faW5pdF9kb25l
Cj4gPiAgICBiaXQgMSAgICAgcGNzX3B3cl9lbiAgICAgKHJlc2V0IHZhbHVlIDEpCj4gPiAgICBi
aXQgMiAgICAgcG1hX3B3cl9lbiAgICAgKHJlc2V0IHZhbHVlIDEpCj4gPiAgICBiaXQgMyAgICAg
bXBsbGFfc3RhdGUKPiA+ICAgIGJpdHMgNTo0ICByZXNlcnZlZAo+ID4gICAgYml0IDYgICAgIG1w
bGxiX3N0YXRlCj4gPgo+ID4gU28gdGhlIGxvd2VyIGZvdXIgYml0cyBhcmUgbm90IGFsbCBQTEwg
c3RhdGVzOiBiaXRzIDEgYW5kIDIgYXJlIHBvd2VyCj4gPiBzd2l0Y2ggZW5hYmxlcywgYW5kIHRo
ZSBvbmx5IFBMTCBhbW9uZyB0aGVtIGlzIE1QTExBLCB3aGlsZSBNUExMQiBpcwo+ID4gYml0IDYu
Cj4gPgo+ID4gT24gdGhpcyBib2FyZCBNUExMQSBpcyBvZmYgZXZlbiBvbiBhIHdvcmtpbmcgbGlu
ay4gV2l0aCB0aGlzIHBhdGNoCj4gPiByZXZlcnRlZCwgUEhZMF9TVEFUVVMxIGFuZCBQSFkxX1NU
QVRVUzEgYm90aCByZWFkIDB4NDcgb25jZSB0aGUgbGluawo+ID4gaGFzIHRyYWluZWQgYXQgOCBH
VC9zIHg0OiBTUkFNIGluaXRpYWxpc2VkLCBNUExMQiBydW5uaW5nLCBNUExMQSBvZmYuCj4gPiBX
aGVuIHRoZSBjaGVjayBmYWlscyB0aGV5IHJlYWQgMHg3LCBzbyBuZWl0aGVyIFBMTCBpcyBydW5u
aW5nIHlldCBhdAo+ID4gdGhhdCBwb2ludCwgYW5kIGNoZWNraW5nIGZvciBNUExMQiBpbnN0ZWFk
IHdvdWxkIGZhaWwgdG9vLgo+Cj4KPiBTb3JyeSBmb3IgbGF0ZSByZXNwb25zZS4gbXBsbGEgaXMg
Zm9yIEdlbjEgYW5kIEdlbjIsIGFuZCBtcGxsYiBpcyBmb3IKPiBHZW4zLiBTbyB5b3Ugb2JzZXJ2
ZWQgbXBsbGEgb2ZmIG9uIGEgd29ya2luZyBsaW5rIGJlY2F1c2UgdGhlIGxpbmsKPiBpcyBpbiBH
ZW4zLiBPdGhlcndpc2UsIGluIEdlbjEgb3IgR2VuMiBsaW5rLCBtcGxsYSBzaG91bGQgd29yayBp
bnN0ZWFkCj4gb2YgbXBsbGIuIFNvIGJlZm9yZSBpbml0aWFsaXppbmcgbGluaywgbXBsbGEgc2hv
dWxkIGJlIGNoZWNrZWQgaW4KPiBnZW5lcmFsLiBDb3VsZCBtcGxsYV9zdGF0ZSA9IDEgaWYgd2Ug
YWxsb3cgbW9yZSB0aW1lb3V0IGhlcmUsIG9yIGl0Cj4gbmV2ZXIgaGFwcGVuZWQ/CgpNUExMQSBu
ZXZlciBzZXRzIGluIHRoZSBjYWxpYnJhdGUgd2luZG93OiBwb2xsaW5nIFBIWXswLDF9X1NUQVRV
UzEgZm9yCjJzIHRoZXJlIHJlYWRzIDB4MDcgdGhyb3VnaG91dC4gSXQgY29tZXMgdXAgYWJvdXQg
MW1zIGFmdGVyIGNhbGlicmF0ZQpyZXR1cm5zLCB3aGVuIHJvY2tjaGlwX3BjaWVfcHJvYmUoKSBn
b2VzIG9uIHRvCnJvY2tjaGlwX3BjaWVfY2xrX2luaXQoKSBhbmQgdGhlIFJDIHNldHVwLiBEdXJp
bmcgdHJhaW5pbmcgYm90aCBQTExzCmFyZSBicmllZmx5IG9uICgweDRmKSwgdGhlbiBNUExMQSBv
bmx5ICgweDBmKSBmb3IgYWJvdXQgMTAwIG1zLCB0aGVuCk1QTExCIG9ubHkgKDB4NDcpIG9uY2Ug
dGhlIGxpbmsgcmVhY2hlcyBHZW4zIHg0LgoKVGhlIEJTUCBrZXJuZWwgZW5hYmxlcyB0aGUgY29u
dHJvbGxlciBjbG9ja3MgYmVmb3JlIHBoeV9pbml0KCkgYW5kCnBoeV9jYWxpYnJhdGUoKSwgd2hp
bGUgcGF0Y2ggMS81IGNhbGxzIHBoeV9jYWxpYnJhdGUoKSBiZWZvcmUKcm9ja2NoaXBfcGNpZV9j
bGtfaW5pdCgpLiBJcyB0aGF0IHdoeSBNUExMQSBpcyBzZXQgaW4gdGhlIHZlbmRvcgprZXJuZWwg
YnV0IG5vdCBoZXJlPwoKQmVzdCByZWdhcmRzLApBbGV4ZXkKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApM
aW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
