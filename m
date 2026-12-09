Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB651606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 11:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lGXnlvBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JmgNvNRuRPqRev8bT8s3gwjJpHL0DwSq5ZfxSvDkSUg=; b=lGXnlvBsp65jEAM8ilE1kusgBW
	ouN/ClQdPOLuEtnzNMq33q22gnMy3xH5c0StJCQ8ggVve9YZvO69B+uXothfJ6EhS254buXU/BFhU
	b9DRS4vGfzCibCUPW4KpEE60tlsMwI2GqM6S0fB762ZHf29vkqJPTJHAuVxR+WlQpsFk62uhayf+n
	5Z48RSzh/cjEExK+hz4fuFx3J2C/LT5Ezk52KNSgCEvYDwj61ARGsDYNzYEs15GrgTY5G2znBfbSH
	oKluzjTX3W6pbzsoCeNIJuURyz7qT4/oFZTBPyFSMuCLWUU0nLh66LVOKrZtY6IWdy2WyhZrUYAhS
	Eq1WobfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFn6-0000000BnBO-0QIz;
	Wed, 09 Dec 2026 11:24:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFn4-0000000BnAK-3p6v
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 11:24:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34085609F5;
	Wed,  9 Dec 2026 11:24:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E479D1F0092B;
	Wed,  9 Dec 2026 11:24:50 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, 
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <fc0d091f-2791-4078-a986-7626b239aa02@rock-chips.com>
References: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
 <avUrzss_VTn5m3I3@SMW015318>
 <fc0d091f-2791-4078-a986-7626b239aa02@rock-chips.com>
Date: Wed, 09 Dec 2026 16:54:46 +0530
Message-Id: <179681548681.82809.7733954791754295436.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1629;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Z/mNhu+L++h4+e+52G3GZD9wsfv+XgaWS8+iBFCVwTk=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGTqBspeQtotumVypcGgzvKJMqhiLd7dNIbEpe
 qZ0ffxPjAaJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxk6gQAKCRBVnxHm/pHO
 9bwIB/4oPafmAXlB4i5PPvjsnENRlBC1+Qro5imjo0BfAYZ+znb2NCXg8eqPx+R1IaHnSf6onlp
 bjifgOYODA6IPbfUEPVbe5esxE/wUehejCwt7ZWaUv4slfS9dGv+bXt8+fv/jay7xi7WzBW6393
 /jr2Gwutp/4kOZIWT1QUE42zBLovAIm6OauTh/H46yL4HBqtPdT1Vl6WIkuXF/5+/1roNArU0gl
 NKbijNGo/qt50BNG2nxUUOzLjo8d0eSssQXEkgzb0vtNhGjDUOwf0OYy38R0n9sGrjeNk+uEYkM
 TqyZfm7r4iHrzX0LaDUqvf+xJB+XJMi12Z28PdZJxR2gqfcb
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMS0xMiAxNTowOSArMDgwMCwgU2hhd24gTGluIHdyb3RlOgo+IEhpIEZyYW5rLAo+
IAo+IOWcqCAyMDI2LzExLzEyIOaYn+acn+WbmyAxMTowMCwgRnJhbmsgTGkg5YaZ6YGTOgo+ID4g
T24gV2VkLCBOb3YgMTEsIDIwMjYgYXQgMTI6MTg6MjFQTSArMDgwMCwgU2hhd24gTGluIHdyb3Rl
Ogo+ID4+IGR3X3BjaWVfc3VzcGVuZF9ub2lycSgpIGludm9rZXMgdGhlIG9wdGlvbmFsIGhvc3Qg
LT5wbWVfdHVybl9vZmYoKQo+ID4+IGNhbGxiYWNrIGJ1dCBpZ25vcmVzIGl0cyByZXN1bHQsIHNv
IGEgcGxhdGZvcm0gdGhhdCBmYWlscyB0byBzZW5kCj4gPj4gUE1FX1R1cm5fT2ZmIHN0aWxsIGhh
cyB0aGUgbGluayBicm91Z2h0IGRvd24gYXMgaWYgdGhlIGhhbmRzaGFrZSBoYWQKPiA+PiBjb21w
bGV0ZWQuCj4gPj4KPiA+PiBUdXJuIHRoZSBjYWxsYmFjayBpbnRvIGFuIGludCByZXR1cm5pbmcg
ZnVuY3Rpb24gYW5kIHByb3BhZ2F0ZSBpdHMKPiA+PiBlcnJvciBmcm9tIGR3X3BjaWVfc3VzcGVu
ZF9ub2lycSgpLCBtYXRjaGluZyBob3cgdGhlIGdlbmVyaWMKPiA+PiBkd19wY2llX3BtZV90dXJu
X29mZigpIHBhdGggaXMgYWxyZWFkeSBoYW5kbGVkLgo+ID4+Cj4gPj4gQWxsIGV4aXN0aW5nIGlt
cGxlbWVudGF0aW9ucyByZXR1cm4gMCBleGNlcHQ6Cj4gPj4gICAgLSB0aGUgTGF5ZXJzY2FwZSBQ
RiBMVVQgdmFyaWFudCwgd2hpY2ggbm93IHJldHVybnMgLUVUSU1FRE9VVCB3aGVuCj4gPj4gICAg
ICB0aGUgUE1FX1R1cm5fT2ZmIGhhbmRzaGFrZSBkb2VzIG5vdCBjb21wbGV0ZSBpbnN0ZWFkIG9m
IG9ubHkKPiA+PiAgICAgIGxvZ2dpbmcgaXQ7Cj4gPj4gICAgLSB0aGUgUm9ja2NoaXAgaG9zdCwg
d2hpY2ggbm93IHJldHVybnMgYW4gZXJyb3Igb25seSB3aGVuCj4gPj4gICAgICBQTUVfVHVybl9P
ZmYgY291bGQgbm90IGJlIHNlbnQgYXQgYWxsLgo+ID4gCj4gPiBJIHJlbWVtYmVyIGZpcnN0IHZl
cnNpb24gaXQgaXMgcmV0dXJuIGludC4KPiA+IAo+ID4gSG93IGRvIHlvdSBrbm93IFBNRV9UdXJu
X29mZiBoYXZlIG5vdCBzZW50IG91dCBhdCBhbGw/ICBJIHJlbWVtYmVyIHNwZWMKPiA+IHJlcXVp
cmUgY29udGludWUgYWZ0ZXIgdGltZW91dC4KPiA+IAo+IAo+IEkgZG9uJ3Qga25vdyB3aGV0aGVy
IG90aGVyIGR3YyBpbnN0YW5jZXMgY291bGQgY2hlY2sgaXQsIGJ1dCB0aGVyZSBpcyBhCj4gZGVk
aWNhdGVkIHJlZ2lzdGVyIGZvciBSb2NrY2hpcCBvbmUgdG8ga25vdyBpZiB0aGUgUE1FX1R1cm5f
b2ZmIGlzIHNlbnQKPiBzdWNjZXNzZnVsbHkgb3Igbm90Lgo+IAoKU3BlYyBkb2Vzbid0IG1lbnRp
b24gYW55dGhpbmcgYWJvdXQgaG93IHRvIGhhbmRsZSB0aGUgZmFpbHVyZSB0byBicm9hZGNhc3QK
UE1FX1R1cm5fb2ZmIG1lc3NhZ2UuIEJ1dCBzaW5jZSBkd19wY2llX3BtZV90dXJuX29mZigpIGlz
IGFscmVhZHkgYWJvcnRpbmcKc3VzcGVuZCBpZiBpdCBmYWlscyB0byBicm9hZGNhc3QgUE1FX1R1
cm5fb2ZmLCB3ZSBjYW4gZG8gdGhlIHNhbWUgZm9yCmNvbnRyb2xsZXJzIGxpa2UgUm9ja2NoaXAu
CgpTbyB0aGlzIHBhdGNoIGlzIGxvZ2ljYWxseSBjb3JyZWN0IElNTy4KCi0gTWFuaQoKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hp
cCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
