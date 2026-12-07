Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11CD606A32D
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 22:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QxvS8VGh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=O3qD4+dG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gelDDWVm7nwskVkffuZBZGIH5MlQHG6aKwfplwD7Jns=; b=QxvS8VGhZ4JTUZ853jJ+EA/Jff
	j23a4/u+0IooqU3IsF46cDqX17vJm6cHaZjIz0tZ8CUE9A/14pygkVyl7FAYmAgoZNEh7qQQ64S6D
	HrE8Ov8hbKeuD7T5fn9r2OdAOZETPv7+zqStSnPSuK7LWaPg3BuEZ0hFIjNjtWjWFVY2CLms7ZEJq
	HSdV96fPVetSGFjN34Fbv/G+NixH40/EjHrVVllMmIFwoyyWNzePEeJ6sPdDBOgA8ZqJ02xOHqYw5
	gGwWP0JErDf1nq5JsgdgMNme0o01nDk4b+mfs1ce0kG/pMZFDqBeBnYpBvl2jdVQOUMqVHlvZSV0G
	VymxLr0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahNX-00000007fTu-0plq;
	Mon, 07 Dec 2026 22:40:15 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahNU-00000007fT4-220x
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 22:40:13 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so4060845a12.3
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 14:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796683210; x=1797288010; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=O3qD4+dGI1zOCQAW1C+qvlHf3d3G4UIGdHF8dOmkPNtr3Az63OA6xJ5u3DzPo/r5Pm
         1kKVwpAAsqcQ4TGZIsD8zZRJglMWR1IJ8gGrL9vkRwuP+NQRkLf+neuU8q3lSXUp3960
         fAHJLY96qgtLc8AvRy10wXPtQxODLigc+FXPNVW1TOUTQtEhoA7a7/uNOZMz4VAHeVLg
         ogigAj9w8VZxEPtZ8TMfPGDsq0aPx+So3TuWh7Ny+M84Yb0IkNviwLZ3qR51tYQho3EX
         MBKY7AIs6MQlLTctvv0U8sVQ9MtDVUutelIr33PF6xSxvkvSkSRi+sLGxg3qHWPt02Gd
         u9DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=d6xtQ41gr4WNQtwRHWwxyGxlThmMKfHiFh64TDMXNYLIw9ViorrNHKPnDXpT5EjoFZ
         Nuey9LpQFNzGq/yAkujytoImFbVVD+/PgFSMxueG4GsihFbmKc1h/hfZVsYv5cZoqwbc
         omLKPON+HPVG5f91rKnFkJXdUH6IT5tL1n4bhzr8VRZx7w/+2MIrsI4tWytXZTTtZk+D
         ECYWXc4BP3XqnfPN0GFe0ckV16BPa2M1Wl2G+Cfw/0gg0+AOWnRUTNPo6LKOydMe4phQ
         mV3GeqcKybsS26OD23iJ8ziMLCYhB8uAg/NvpE6d2C8WQSwFrHBajvb6EDmzkK8qOpnX
         ljKQ==
X-Forwarded-Encrypted: i=1; AL+hErFGdRpan3Mh7B1wGrLDBb+ZmKMp5d7h8kJi+Uu5xxNrkDTApkcwoSv9FqOW1aMQhw05fQpcFF5hdppM2T/cJw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEn1kY31aoH/T2VMbgsj45Sq6fJOHbLhYRPvY/fc0zeWb3u/kWq
	7F0oxIDjKh9UOifvybdLuRvrudbsEqCvHK+xZyWo9rZefPSki1CNdcJ5656PAqSI2w==
X-Gm-Gg: AZFdTZcfe+T1WRoih0/HRyD2vJotQkab1s7P73KXFdht+9Hw/+mnwN/WRt3TAmesX9I
	6cJ82ydifTzS9VjwMcInlh1JPL6iC1Fx2NKOF9zeXmsdBMmczqPmmOhTk14GTqO9WkypT94ZjoP
	ZYkVL6Mah/mtwRECqjmbRwREZaQyNgwpf9RN1rPa3MGctcWJsbtWLLbxGplIzICpDg3iFfZHbK4
	+w1vITas4cKp6Lgf8GjK5HR2o9YlRtxcJRt3zDye+U1rwUfDFiMpqdXwxrXS89Hpc1BV7BSo0i+
	aY3o6XAU+tosDhuLTbCX1lE1pUIPoMVCw1gSTQ2dbV7g6Na7oAOCW/NDCUvso8pmqfr2EkZrzvS
	J51VyPAzMPd3mnsxSezZ5qDMQeiwPjnKqSfklZKNw2teW/JV5LunRkwMQcRllO/ZDIA+VH9lS6j
	fy7koz/WgsXLYALCvI1EI9RNpEwE5EQ3d+8xjmfPP5atdPbgC15XUo8CQFxFWxN29Ojm1AI2EGW
	fOMw08k1bIYr86OGOML9LN85GG2OQE8TnRrb62ipMgaNlaJVVORhzOLbfn2AyDvAXPG0VjlQvf3
	hgQi07pNWrvJ+ZTILHA2k/lBylYIHZ5We04YO6PU8mqYYYTzg4rieuG+naaCs2QpwTAGnbPSbxP
	FQemLZkC3EOPzssyJYc48WBN3dLUcBCbHzoE/SpyicNbq4MpM13kkrYQMxuHA/n+bu9VW1hRHBm
	q2
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:78a7 with SMTP id 4fb4d7f45d1cf-6bcc1d21a26mr6654294a12.35.1796683210100;
        Mon, 07 Dec 2026 14:40:10 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe3e78sm3192963a12.19.2026.12.07.14.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:40:09 -0800 (PST)
Message-ID: <7879086d-64e4-4369-b41d-b7666151cc4c@pardini.net>
Date: Mon, 7 Dec 2026 23:40:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
 <8IeTV-QQQyyjx-y6fVOHOA@sntech.de> <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_144012_562540_9AB01BE0 
X-CRM114-Status: GOOD (  21.25  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiAxNzoyNCwgSGVpa28gU3TDvGJuZXIgd3JvdGU6Cj4gQW0gTW9udGFnLCA3
LiBEZXplbWJlciAyMDI2LCAxNzowMToxMSBNaXR0ZWxldXJvcMOkaXNjaGUgTm9ybWFsemVpdCBz
Y2hyaWViIEhlaWtvIFN0w7xibmVyOgo+PiBIaSBSaWNhcmRvLAo+Pgo+PiBBbSBNb250YWcsIDcu
IERlemVtYmVyIDIwMjYsIDE2OjQyOjE5IE1pdHRlbGV1cm9ww6Rpc2NoZSBOb3JtYWx6ZWl0IHNj
aHJpZWIgUmljYXJkbyBQYXJkaW5pOgo+Pj4gSGkgU2hhd24sIHRoYW5rcyBmb3IgdGhlIHJldmll
dy4KPj4+Cj4+PiBPbiAwNy8xMi8yMDI2IDEwOjQxLCBTaGF3biBMaW4gd3JvdGU6Cj4+Pj4g5Zyo
IDIwMjYvMTIvMDcg5pif5pyf5LiAIDE6MzgsIFJpY2FyZG8gUGFyZGluaSB2aWEgQjQgUmVsYXkg
5YaZ6YGTOgo+Pj4+PiBGcm9tOiBSaWNhcmRvIFBhcmRpbmkgPHJpY2FyZG9AcGFyZGluaS5uZXQ+
Cj4+Pj4gLi4uCj4+Pj4+ICsKPj4+Pj4gKyZzZGhjaSB7Cj4+Pj4+ICsgICAgYnVzLXdpZHRoID0g
PDg+Owo+Pj4+PiArICAgIG5vLXNkOwo+Pj4+PiArICAgIG5vLXNkaW87Cj4+Pj4+ICsgICAgbm9u
LXJlbW92YWJsZTsKPj4+Pj4gKyAgICBtbWMtaHMyMDAtMV84djsKPj4+Pgo+Pj4+IFRoaXMgaXMg
cmVkdW5kYW50LCBhcyB0aGUgc2RoY2kgZHJpdmVyIGFscmVhZHkgcmVhZHMgdGhlIHN1cHBvcnRl
ZCBidXMKPj4+PiBzcGVlZHMgZnJvbSB0aGUgY2FwYWJpbGl0eSByZWdpc3RlciwgZXhjZXB0IGZv
ciBIUzQwMC4KPj4+Cj4+PiBJbmRlZWQ7IHRoaXMgd2FzIG1lYW50IGFzIGEgIkhTNDAwIGRvZXNu
J3Qgd29yayIgbWFya2VyIGZyb20gYSB3aGlsZSBhZ28uIAo+Pj4gSSBmb3Jnb3QgYWJvdXQgaXQg
dW50aWwgeW91ciByZXZpZXcuCj4+PiBUaGUgdmVuZG9yIGtlcm5lbCAoNi4xLXJrcjcuMikgd29y
a3Mgd2l0aCBIUzQwMC4KPj4+Cj4+PiBTbyBJIGludmVzdGlnYXRlZCBhIGJpdDsgaW4gdGhlIHZl
bmRvciBrZXJuZWwsIFlpZmVuZyBaaGFvIChpbiBlZDA4ZDAxZWM2YTk0KSAKPj4+IGNoYW5nZWQg
dGhlIFJLMzU4OCBIUzQwMCBUWCBETEwgdGFwIGZyb20gMHhBIHRvIDB4OS4gCj4+PiBUaGF0IHdh
cyBvbmx5IGEgZmV3IG1vbnRocyBiZWZvcmUgdGhlIG1haW5saW5lIHBvcnQsIHdoaWNoIGhhcyAw
eEEgdG8gdGhpcyBkYXkuCj4+Pgo+Pj4gSSd2ZSBqdXN0IHRlc3RlZCwgYW5kIG9uIEJsYWRlIDMs
IEhTNDAwIHdvcmtzIGZpbmUgd2l0aCAweDkgaW4gbWFpbmxpbmUuCj4+PiBVbmZvcnR1bmF0ZWx5
LCB0aGUgZHJpdmVyIGlnbm9yZXMgcm9ja2NoaXAsdHhjbGstdGFwbnVtIERUIHByb3BlcnR5IGZv
ciBIUzQwMC4KPj4+Cj4+PiBEbyB5b3UgdGhpbmsgSSBzaG91bGQgc3VibWl0IGEgc2VwYXJhdGUg
bW1jIHNlcmllcyBmb3IgdGhvc2UgKDB4OSBieSBkZWZhdWx0LAo+Pj4gYWxsb3cgZm9yIERUIG92
ZXJyaWRlKT8gSSBzdXNwZWN0IGl0IG1pZ2h0IGhlbHAgd2l0aCBvdGhlciBib2FyZHMgdG9vLCBl
ZywKPj4+IEFybWJpYW4gaGFzIGRvd25ncmFkZS10by1IUzIwMCBwYXRjaGVzIGZvciBSb2NrIDVC
IGFuZCBJVFgsIGFuZCBJIHRoaW5rCj4+PiBTZWJhc3RpYW4vQ29sbGFib3JhIGhhcyB0aGUgc2Ft
ZSAoYWRkZWQgaGltIHRvIENjOiBoZXJlKS4KPj4KPj4gVGhlIGRpZmZpY3VsdCBwYXJ0IGlzLCB0
byBub3QgYmxlZWQgY29udHJvbGxlciBpbnRlcm5hbHMgaW50byB0aGUgRFQuCj4+IFNpbWlsYXIg
dG8gdGhlIGdtYWMncyB0eF9kZWxheStyeF9kZWxheSB2YWx1ZXMsIHRoZSAidGFwIiB2YWx1ZSBz
ZWVtcyB0bwo+PiBkZW5vdGUgImRlbGF5IGVsZW1lbnQgbnVtYmVyInMgb2Ygc29tZSB1bnNwZWNp
ZmllZCB1bml0Lgo+PiAoYW5kIHRoZSBnbWFjIGRlbGF5cyBnZXQgZmxhayBmb3IgdGhhdCBleGFj
dCByZWFzb24pCj4+Cj4+IFNvIGZvciB0aGUgRFQgeW91J2QgbmVlZCBhIHZhbHVlIHdpdGggc29t
ZSBzb3J0IG9mIHVuaXQgdGhhdCB5b3UgdGhlbgo+PiBjb3VsZCBjb252ZXJ0IGludG8gdGhhdCBy
ZWdpc3RlciB2YWx1ZS4gSnVzdCBoYXZpbmcgInJhbmRvbSIgc2V0dGluZ3MKPj4gb2YgIjB4YSIg
b3IgIjB4OSIgaW4gdGhlIERUIHdvbid0IGZseS4KPiAKPiBzaG91bGQndmUgcmVhZCB0aGUgY29k
ZSBiZWZvcmUgc2VuZGluZyA7LSkgLgo+IAo+IFNvIDB4YSBpcyBETExfVFhDTEtfVEFQTlVNXzkw
X0RFR1JFRVMsIHNvIEkgZ3Vlc3MgdGhlIHVuaXQgaXMgcm90YXRpb24KPiBkZWdyZWVzIC4uLiB0
aG91Z2ggZmluZGluZyB0aGUgZGVncmVlIC0+IHJlZ2lzdGVyIHZhbHVlIG1pZ2h0IGdldAo+IGlu
dGVyZXN0aW5nIC0gaS5lLiB3aGF0IG51bWJlciBvZiBkZWdyZWVzIGlzIGVhY2ggdmFsdWUtc3Rl
cC4KClllYWgsIEkgaGFkIGEgYmFkIGZlZWxpbmcgd2hlbiBJIHNhdyB0aGF0IDkwX0RFR1JFRVMs
IGFzIGl0IHJlbWluZGVkIG1lCm9mIGEgY2xvY2sgcGhhc2UgaXNzdWUgWzFdIHdlIGhhZCB3aXRo
IEFtbG9naWMgbWFueSB5ZWFycyBhZ28sCnVucmVzb2x2ZWQgdG8gdGhpcyBkYXk7IHdlIGNhcnJ5
IFZ5YWNoZXNsYXYncyBzZXJpZXMgaW4gQXJtYmlhbiB0byBnZXQKbWFueSBib2FyZHMgYWN0dWFs
bHkgd29ya2luZy4KCkVpdGhlciB3YXkgSSBkdWcgaW4sIGFzc2lzdGVkIGJ5IENsYXVkZSBPcHVz
IDUuNSwgd2hpY2ggSSBwcm9kZGVkIHRoaXMKd2F5IGFuZCB0aGF0IHVudGlsIGl0IGNvbnZpbmNl
ZCBtZS4gSGVyZSdzIHdoYXQgd2UgZm91bmQ7IHRha2Ugd2l0aCBhCmdyYWluIG9mIHNhbHQsIGFz
IEknbSBub3QgcXVhbGlmaWVkIG9uIG15IG93bi4gSG9wZWZ1bGx5IFNoYXduIGFuZCBmb2xrcwph
dCBSb2NrY2hpcCBjYW4gY29uZmlybS4KCkdvaW5nIGJ5IHRoZSBUUk0gKFJLMzU4OCBUUk0gVjEu
MCBQYXJ0IDIsIHBhZ2VzIDY5Ni03MDAsIG1vc3RseSA2OTcpLApFTU1DX0RMTF9UWENMSy5UWF9U
QVBfTlVNIHNheXMgIkV2ZXJ5IGNsb2NrIGlzIGRpdmlkZWQgaW50byAzMiB0YXBzCmVxdWFibHku
IFRoZSBzZWxlY3RlZCB0YXAgbnVtYmVyIGlzIFRYX1RBUF9OVU0rMSIuIFNvIGVhY2ggdGFwIGlz
CjM2MC8zMiA9IDExLjI1IGRlZ3JlZXMsIGFuZCAweGEgc2VsZWN0cyB0YXAgMTEsIHdoaWNoIEkg
Zmlyc3QgcmVhZCBhcwoxMSAqIDExLjI1ID0gMTIzLjc1IGRlZ3JlZXMuCgpCdXQgYnkgcmVhZGlu
ZyBiYWNrIEVNTUNfRExMX1NUQVRVUzEgKHRoZSBkZWxheSBlbGVtZW50IGNvdW50IGFjdHVhbGx5
CmluIHVzZSkgb24gbXkgQmxhZGUgMyBpbiBIUzQwMCwgSSBjYW4gc2VlIHRoYXQgdGFwIGsgc2l0
cyBhdCAoay0xKS8zMgpvZiBhIGN5Y2xlOiB0YXAgMSBpcyB0aGUgdW5kZWxheWVkIGNsb2NrLCB0
YXAgMzIgaXMgYXQgMzEvMzIuIFNvIHRoZQpyZWdpc3RlciB2YWx1ZSBOIHNpbXBseSBtZWFucyBO
LzMyIG9mIGEgY3ljbGUuIFRoZSBETEwgbG9ja3MgYXQgNDMKZWxlbWVudHMgcGVyIGhhbGYgY3lj
bGUsIHNvIDg2IHBlciBjeWNsZSwgYW5kOgoKICBUWENMSyAgMHg5IC0+IDI0IGVsZW1lbnRzICg4
NiAqIDkvMzIgPSAyNC4yOyAoTisxKS8zMiB3b3VsZCBiZSAyNykKICBDTURPVVQgMHg4IC0+IDIy
IGVsZW1lbnRzICg4NiAqIDgvMzIgPSAyMS41OyAoTisxKS8zMiB3b3VsZCBiZSAyNCkKICBTVFJC
SU4gMHg0IC0+IDExIGVsZW1lbnRzICg4NiAqIDQvMzIgPSAxMC43NTsgKE4rMSkvMzIgd291bGQg
YmUgMTMpCgpUaGF0IGFsc28gbWF0Y2hlcyB0aGUgVFJNJ3Mgb3duIGZvcm11bGEgb24gcGFnZSA3
MDAgKCJkZWxheSBlbGVtZW50Cm51bWJlciBlcXVhbHMgdG8gdGFwIHZhbHVlICogdGFwIG51bWJl
ciIsIHdpdGggdGhlIHRhcCBudW1iZXIgdGFrZW4Kc3RyYWlnaHQgZnJvbSBYWF9UQVBfTlVNKSwg
b25jZSB0aGUgLzMyIGl0IGxlYXZlcyBvdXQgaXMgYWRkZWQuCgpJZiBJJ20gY29ycmVjdCwgRExM
X1RYQ0xLX1RBUE5VTV85MF9ERUdSRUVTICgweGEpIHJlYWxseSBtZWFucyAxMTIuNQpkZWdyZWVz
LCBhbmQgKEkgZ3Vlc3MhKSBvbmx5IGhhcyB0aGF0IG5hbWUgZHVlIHRvIGEgY29uZnVzaW9uIHdp
dGgKRExMX0NNRE9VVF9UQVBOVU1fOTBfREVHUkVFUyAoMHg4KSwgd2hlcmUgdGhhdCByZWFsbHkg
aXMgOTAgZGVncmVlcy4KCk9uIEJsYWRlIDMsIFRYIHRhcHMgMHgwLi4weDkgKDAuLjEwMS4yNSBk
ZWdyZWVzKSB3cml0ZSBmaW5lIGluIEhTNDAwLAoweGEuLjB4YyAoMTEyLjUuLjEzNSBkZWdyZWVz
KSBhbGwgZmFpbCBvbiB3cml0ZXMuIE1haW5saW5lIFUtQm9vdAphbHJlYWR5IHVzZXMgMHg5IGZv
ciBSSzM1ODggKGEzY2FiMjg5ZjZmLCBKb25hcywgMjAyMyksIGFzIGRvZXMgdGhlCnZlbmRvciBr
ZXJuZWwgc2luY2UgMjAyMi4KCkVpdGhlciB3YXksIGlmIGEgRFQga25vYiBpcyBuZWVkZWQgYXQg
YWxsIChlLmcuIGlmIHdlIHdhbnQgdG8ga2VlcCAweGEKZm9yIHRoZSBrbm93bi10by13b3JrIGJv
YXJkcywgd2hpbGUgYWxsb3dpbmcgMHg5IGZvciB0aGUgYWZmZWN0ZWQKYm9hcmRzKSwgdGhlIG1t
YyBjb3JlIGFscmVhZHkgaGFzIGEgZ2VuZXJpYyBvbmUgaW4gZGVncmVlczoKY2xrLXBoYXNlLW1t
Yy1oczQwMCA9IDxpbiBvdXQ+IChtbWMtY29udHJvbGxlci1jb21tb24ueWFtbCksIHdoaWNoCnNk
aGNpLW9mLWFyYXNhbiBjb252ZXJ0cyB0aGUgc2FtZSB3YXkgKGRlZ3JlZXMgKiB0YXBzIC8gMzYw
KS4gSGVyZSB0aGF0CndvdWxkIGJlIE4gPSBkZWdyZWVzICogMzIgLyAzNjAuCgpSZWdhcmRzLApS
aWNhcmRvCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjIxMTEwMTUwMDM1LjI4
MjQ1ODAtMS1hZGVlcEBsZXhpbmEuaW4vCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2No
aXBAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJvY2tjaGlwCg==
