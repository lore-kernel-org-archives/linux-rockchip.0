Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A89606A33B
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W76QxPVb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WxkI9ObH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0L4dl78rvybuVAmMPw9jyjOuv48Dm6p4erSVtQOQxpA=; b=W76QxPVb48ybrkRB9dxtXi67oA
	5E7GTSDoPKDO7tMPoqc9k36P8tWjXCz7Yx7hF51IsIk9DzfMfBRgArsmv7aaVLMXKDHA2VKF02R5x
	dt3wR5f6nWI2bweMFuirF6Fomp46BHuj7zgoE9YUpWcjJ4JDKyM/N3xMmULeN34NoUGTvcWN85izs
	s/u9BthcUcJPCC5fMJFvm7XdQf2RPv4oJPhSaNQgjN/MxVi0o2msRUSAQHhqhqrQdP88G9eLk9GIU
	6LRC1KLJn3FL5KNsw5I07ykAFWpnk051aeJaexFVFHtllY2tA6iPEzcgG3SmiO9bz1C3aBM1ka18f
	fYtcjf0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6HV-00000007hhQ-38GY;
	Mon, 14 Dec 2026 13:39:57 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6HS-00000007hfu-2Qff;
	Mon, 14 Dec 2026 13:39:56 +0000
Received: from [192.168.0.43] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 1B692C59;
	Mon, 14 Dec 2026 14:37:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797255422;
	bh=60xofOExeIQ8ct5M+lKkcv7K8dvXMVYceI1GULqOpHg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WxkI9ObH5PVXxImZBw96YQt0EEfPm57LdKbKJY74E7Aowv3M6CzxPyh/oRCZ8K5Er
	 h4vfVOxP2xpCgrIQ8XkI1RD3fL5ozSW+qL2CelmUlNUzGcrlletdINcPTiu79zOtAN
	 U7PhZGJU8JH0N+HoSZNxHGC4iNW2BuTpTf8jHlNI=
Message-ID: <1d328ef3-ae43-464b-b9c6-d35d11ac35bb@ideasonboard.com>
Date: Mon, 14 Dec 2026 13:39:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/16] media: v4l2-device: Add struct v4l2_device.flags
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nicolas Dufresne <nicolas@ndufresne.ca>,
 "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>,
 Tomasz Figa <tfiga@chromium.org>, Marek Szyprowski
 <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 Dafna Hirschfeld <dafna@fastmail.com>, Heiko Stuebner <heiko@sntech.de>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261103-rkisp1-suspend-and-resume-v1-0-08f863b6fdc5@ideasonboard.com>
 <20261103-rkisp1-suspend-and-resume-v1-2-08f863b6fdc5@ideasonboard.com>
 <25952c4c-36db-4361-9ab6-0ca1b1f960bf@oss.qualcomm.com>
 <3478043661b8d89ba5089f56383926785570b7b3.camel@ndufresne.ca>
 <d78d7ee3-0c48-484a-a5b0-9ba44ebf9171@ideasonboard.com>
 <20261103170247.GA3716866@killaraus.ideasonboard.com>
Content-Language: en-US
From: Dan Scally <dan.scally@ideasonboard.com>
In-Reply-To: <20261103170247.GA3716866@killaraus.ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053954_790383_DAC39715 
X-CRM114-Status: GOOD (  21.24  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gTGF1cmVudCAtIGFwb2xvZ2llcyBmb3IgdGhlIGxhdGUgcmVwbHksIEkgY29tcGxldGVs
eSBtaXNzZWQgdGhpcyBlbWFpbC4KCk9uIDAzLzExLzIwMjYgMTc6MDIsIExhdXJlbnQgUGluY2hh
cnQgd3JvdGU6Cj4gT24gVHVlLCBOb3YgMDMsIDIwMjYgYXQgMDI6NDI6MzBQTSArMDAwMCwgRGFu
aWVsIFNjYWxseSB3cm90ZToKPj4gT24gMDMvMTEvMjAyNiAxMzo1MSwgTmljb2xhcyBEdWZyZXNu
ZSB3cm90ZToKPj4+IExlIG1hcmRpIDAzIG5vdmVtYnJlIDIwMjYgw6AgMTA6MDkgKzAyMDAsIEdq
b3JnamkgUm9zaWtvcHVsb3MgKENvbnN1bHRhbnQpIGEKPj4+IMOpY3JpdMKgOgo+Pj4+IE9uIDEx
LzMvMjAyNiA5OjQwIEFNLCBEYW5pZWwgU2NhbGx5IHdyb3RlOgo+Pj4+PiBBZGQgYSBmbGFncyBm
aWVsZCB0byBzdHJ1Y3QgdjRsMl9kZXZpY2UsIGFsb25nIHdpdGggYSBzaW5nbGUgZmxhZwo+Pj4+
PiB2YWx1ZSB0aGF0IGlzIGRlc2lnbmVkIHRvIHRlbGwgdjRsMi1hc3luYyBpbiB3aGljaCBkaXJl
Y3Rpb24gZGF0YQo+Pj4+PiBmbG93cyBmb3IgdGhpcyB2NGwyIGRldmljZSBzbyB0aGF0IGl0IGtu
b3dzIGhvdyB0byBzZXQgdXAgZGV2aWNlCj4+Pj4+IGxpbmtzIGJldHdlZW4gc3ViZGV2aWNlcyBj
b25uZWN0ZWQgdXNpbmcgdGhlIGFzeW5jIEFQSXMuCj4+Pj4+Cj4+Pj4+IFNpZ25lZC1vZmYtYnk6
IERhbmllbCBTY2FsbHkgPGRhbi5zY2FsbHlAaWRlYXNvbmJvYXJkLmNvbT4KPj4+Pj4gLS0tCj4+
Pj4+ICAgIGluY2x1ZGUvbWVkaWEvdjRsMi1kZXZpY2UuaCB8IDcgKysrKysrKwo+Pj4+PiAgICAx
IGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspCj4+Pj4+Cj4+Pj4+IGRpZmYgLS1naXQgYS9p
bmNsdWRlL21lZGlhL3Y0bDItZGV2aWNlLmggYi9pbmNsdWRlL21lZGlhL3Y0bDItZGV2aWNlLmgK
Pj4+Pj4gaW5kZXggMjVmNjliMWI4ZGIwM2QwNzdmNzU3MDQ3MWQ1YzY5MTBmY2FmZTExMC4uOWIx
NzkxNmQ2MzY0MWJhNjM3Y2Y4YzM3YWE5MjU3NDliZDRlMjEzNCAxMDA2NDQKPj4+Pj4gLS0tIGEv
aW5jbHVkZS9tZWRpYS92NGwyLWRldmljZS5oCj4+Pj4+ICsrKyBiL2luY2x1ZGUvbWVkaWEvdjRs
Mi1kZXZpY2UuaAo+Pj4+PiBAQCAtMTUsNiArMTUsOSBAQAo+Pj4+PiAgICAKPj4+Pj4gICAgc3Ry
dWN0IHY0bDJfY3RybF9oYW5kbGVyOwo+Pj4+PiAgICAKPj4+Pj4gKy8qIFNldCB0aGlzIGZsYWcg
aWYgdGhpcyBWNEwyIGRldmljZSBpcyBhbiAib3V0cHV0IiByYXRoZXIgdGhhbiBhbiAiaW5wdXQi
LiAqLwo+Pj4+PiArI2RlZmluZSBWNEwyX0RFVklDRV9GTF9JU19PVVRQVVQJCQlCSVQoMCkKPj4+
Pgo+Pj4+IEp1c3QgZm9yIHRoZSBjbGFyaWZpY2F0aW9uIGRvIHdlIGNoYW5nZSB0aGUgbWVhbmlu
ZyBvZiBvdXRwdXQtPmNhcHR1cmUgdG8gaW5wdXQtPm91dHB1dD8KPj4+PiBJIGtub3cgdGhhdCBv
dXRwdXQgaXMgY29uZnVzaW5nIGZvciBldmVyeW9uZSBpbmNsdWRpbmcgbWUgYnV0IHNvbWVob3cg
aSBnZXQgdXNlZCB0byBpdC4KPj4+PiBIb3dldmVyIHRvIGNsYXJpZnkgd2hhdCB0aGlzIG1lYW5z
IHdpbGwgYmUgaGVscGZ1bCA6LSkKPj4+Cj4+PiBJIGFncmVlIHRoaXMgaXMgY29uZnVzaW5nLiBU
byBhdm9pZCBhbGwgdGhlIGxlZ2FjeSwgd2UgY291bGQgdXNlIFBST0RVQ0VSIC8KPj4+IENPTlNV
TUVSLCBvciBkb2VzIGFueW9uZSBoYXMgYSBiZXR0ZXIgaWRlYT8KPj4KPj4gSSBoYXZlIG5vIGJl
dHRlciBpZGVhcyAtIG5hbWluZyB0aGluZ3Mgd2FzIG5ldmVyIG15IHN0cm9uZyBzdWl0IC0gc28K
Pj4gaGFwcHkgdG8gdXNlIFBST0RVQ0VSIC8gQ09OU1VNRVIuCj4gCj4gSG93IGRvIHlvdSBkZWFs
IHdpdGggbWVtb3J5LXRvLW1lbW9yeSBkZXZpY2VzIHRoYXQgYXJlIGJvdGggY29uc3VtZXJzCj4g
YW5kIHByb2R1Y2VycyA/CgpQUk9TVU1FUj8gQ09ORFVDRVI/IE9ubHkgam9raW5nLi4uaXQncyBh
IGdvb2QgcXVlc3Rpb24uIFRoZSBpc3N1ZSBvbmx5IGFyaXNlcyBoZXJlIHdoZXJlIG11bHRpcGxl
IApkZXZpY2UgZHJpdmVycyBjb25uZWN0ZWQgdmlhIHRoZSB2NGwyLWFzeW5jIGZyYW1ld29yayBu
ZWVkIGVuZm9yY2VkIG9yZGVyaW5nLiBUaGUgbWVtb3J5IHRvIG1lbW9yeSAKZGV2aWNlcyBJJ20g
ZmFtaWxpYXIgd2l0aCBhcmUgdGhlIERXMTAwIHdoaWNoIGlzIGEgc2luZ2xlIGRldmljZSB3aXRo
IGEgc2luZ2xlIGRyaXZlciAoc28gbm8gCnY0bDItYXN5bmMgYW5kIG5vIGRldmljZSBsaW5rcyBp
bnZvbHZlZCkgYW5kIHRoZSBNYWxpLUM1NSwgd2hlcmUgdGhlIG1lbW9yeSBpbnB1dCBwYXJ0IGlz
IGhhbmRsZWQgYnkgCnRoZSBzZXBhcmF0ZSBJVkMgZHJpdmVyIC0gZXZlbiB0aG91Z2ggdGhlIHR3
byBkcml2ZXJzIHdvcmsgdG9nZXRoZXIgdG8gbWFrZSBhIG1lbW9yeS10by1tZW1vcnkgCnBpcGVs
aW5lIHRoZSBJU1AgaXMgYSB2ZXJ5IGNsZWFyICJtYWluIiBkcml2ZXIgd2hpY2ggcmVnaXN0ZXJz
IHRoZSBub3RpZmllciB0byB3aGljaCB0aGUgSVZDIHdpbGwgCmNvbm5lY3QsIGFuZCBJIHRoaW5r
IHRoYXQgdGhhdCBtYWtlcyBpdCBhIGNsZWFyIENPTlNVTUVSIGFuZCB0aGUgSVZDIGEgUFJPRFVD
RVIuLi5zbyBib3RoIG9mIHRob3NlIApzZWVtIGxpa2UgdGhleSB3b3VsZCBiZSBvayB3aXRoIHRo
aXMgc2V0dXAuCgpEbyB5b3UgaGF2ZSBhbiBleGFtcGxlIG9mIGEgZGV2aWNlIGNvbmZpZ3VyYXRp
b24gdGhhdCBtaWdodCBiZSBhIHByb2JsZW0/CgpUaGFua3MKRGFuCgo+Pj4+PiArCj4+Pj4+ICAg
IC8qKgo+Pj4+PiAgICAgKiBzdHJ1Y3QgdjRsMl9kZXZpY2UgLSBtYWluIHN0cnVjdCB0byBmb3Ig
VjRMMiBkZXZpY2UgZHJpdmVycwo+Pj4+PiAgICAgKgo+Pj4+PiBAQCAtMzAsNiArMzMsOSBAQCBz
dHJ1Y3QgdjRsMl9jdHJsX2hhbmRsZXI7Cj4+Pj4+ICAgICAqIEByZWY6IEtlZXAgdHJhY2sgb2Yg
dGhlIHJlZmVyZW5jZXMgdG8gdGhpcyBzdHJ1Y3QuCj4+Pj4+ICAgICAqIEByZWxlYXNlOiBSZWxl
YXNlIGZ1bmN0aW9uIHRoYXQgaXMgY2FsbGVkIHdoZW4gdGhlIHJlZiBjb3VudAo+Pj4+PiAgICAg
Kglnb2VzIHRvIDAuCj4+Pj4+ICsgKiBAZmxhZ3M6IGRldmljZSBmbGFncy4gQ2FuIGJlOgo+Pj4+
PiArICogICAlVjRMMl9ERVZJQ0VfRkxfSVNfT1VUUFVUIC0gU2V0IHRoaXMgZmxhZyBpZiB0aGlz
IFY0TDIgZGV2aWNlIGlzIGFuCj4+Pj4+ICsgKiAgICJvdXRwdXQiIHJhdGhlciB0aGFuIGFuICJp
bnB1dCIKPj4+Pj4gICAgICoKPj4+Pj4gICAgICogRWFjaCBpbnN0YW5jZSBvZiBhIFY0TDIgZGV2
aWNlIHNob3VsZCBjcmVhdGUgdGhlIHY0bDJfZGV2aWNlIHN0cnVjdCwKPj4+Pj4gICAgICogZWl0
aGVyIHN0YW5kLWFsb25lIG9yIGVtYmVkZGVkIGluIGEgbGFyZ2VyIHN0cnVjdC4KPj4+Pj4gQEAg
LTU0LDYgKzYwLDcgQEAgc3RydWN0IHY0bDJfZGV2aWNlIHsKPj4+Pj4gICAgCXN0cnVjdCB2NGwy
X3ByaW9fc3RhdGUgcHJpbzsKPj4+Pj4gICAgCXN0cnVjdCBrcmVmIHJlZjsKPj4+Pj4gICAgCXZv
aWQgKCpyZWxlYXNlKShzdHJ1Y3QgdjRsMl9kZXZpY2UgKnY0bDJfZGV2KTsKPj4+Pj4gKwl1MzIg
ZmxhZ3M7Cj4+Pj4+ICAgIH07Cj4+Pj4+ICAgIAo+Pj4+PiAgICAvKioKPiAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWls
aW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
