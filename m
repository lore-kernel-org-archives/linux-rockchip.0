Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF02606A685
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CauCuGa2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdTsqeRP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z4akgav+E0p0lzcODkykVQuJbLwmzY7rsG2kPJdVvRs=; b=CauCuGa26t7beB33OwHg4XJiZd
	Ii3/jfpogs4pBt2mXmfLKtS092aMdBTjfewbpR5lfNTzobP0dp+lIeyTWk1t7bcsxOPIxTsZ97pNF
	ytCOXEmWRWyhM4iBKUgnj8qHnUd3iCELvFAHK/P9kn0ViLuVVd35Dvs++fIuqNhu3KnAM1nu/6d1D
	IWD1tmi3doiSRqbP9C6kFw3FZTxoh8OYVvpM1qfLG2Uto2NQdFlPDuCWe5uN0nk2Ua7oF49xK+hnn
	oCd1yiqHpMzVrwscigjrwgTeu0n7HzGTu8kOsarLDtWu3qEHHr4aJptbeg+zjLkSp67a3c6S7ui0r
	sKyvLF6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKg-00000000j1p-2PyH;
	Fri, 01 Jan 2027 00:17:22 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKd-00000000j0T-3AqU
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 00:17:21 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso64293705e9.1
        for <linux-rockchip@lists.infradead.org>; Thu, 31 Dec 2026 16:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762638; x=1799367438; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=XdTsqeRPS1MVjlNDnhbkBfaTnUN6SD8dGh+u4GC4O73vsDROM++hWO9SJv8Pa7K28t
         mUCZMT64Jy44Dac5HY8OaXbwsCGA0Vc9FP9zVnnSR2hSpvShfOQ5vuIzsqHikVwTu/Oi
         t9oT3f+VJbd/8nQDCGEIiWXS2v8FQ2jUdpgfrzb+51bbz2cRsT1SuD+mVwIarrr1Ul9V
         Yt3fbVtUw1lGQb8ANiId6SFHcAPSUm7Llmpmbg6xInL6skJt2oNbrtiSrBu9wnWIEf9e
         eWx8JR/JqbnP8f7fr0jGh/gSIKWpEdUeOcIsAVwTd4FP+h0nN13yEhTR8spYTbrK71Ie
         jBRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762638; x=1799367438;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=mMk4rApJNyIqm7y/XW25SUbb91JXCscKCmhjAopKe1VhcTH6IsLsp4UukQUAjXnLLQ
         MB+D751Oific4dsWEPqcxu8ncobit/Hm7voDBvA1y+Vin8qushZw3Qb3L/+v2uH3j3jL
         abqMY4BZN98dpB/M7Kc6nyOu1PSNhq/ueQ9WVwS/PcCgzPGZjwmPM+8U1tnNn2ydTxss
         BYGsiuTnvFo7yq7oenCG5okba8edZPJTiCyifiLGia9sjfO+8qjWD5rQphGbO1lhsRZm
         Rqpvc9w5F6wxNArs1de0OYOKLzSAR869Z1K5Uc8saLobAdiSzc8PEdsPiS/wPu4Sg+HD
         3I0Q==
X-Forwarded-Encrypted: i=1; AL+hErFgJpkPVN4xIDPsp4+5WdYzsmzJuIGjsCzAD2V2TbX1mK2IlqqKaSpto0JWqsHlb0gcdZr5yjgmEblOqSMpIA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEnV8kcGxg9/VV29hI22vjGJUtLrlTXfSY8vgFOwuD8RfmvmN4i
	LA/s8+xEMmdxScBTlHgk9bwlUQ8HqubUcle5dw+mnkog9vXE4PmPQG+n
X-Gm-Gg: AZFdTZcBQaxk97ALHrX7/KALY11XfEtriWvFhm80xYMNJ+jv4GcpvXz3YBzpFyRTeC+
	ut6kTDzk2u0Qo7PBygMQMZufau8CzCWrlIt8oBsovy4gL3WPNhTmsZvhxFlq9H5TRqldz3LLI7b
	z/Xa2uEhWLLrOuSWx5jfxIT7SaD0EnfQPVOQsyKbB+FpjKuABbvBR3ckaf86dNd/jeQUGN3O9CN
	qUQoS/LRuCpre58eINLWRQis1ExoLTOXT59RroER3bh+xTVgM1rtKzYJQCUhH5D1U91NFVNMjku
	ItzfLktIgaDjvUcU3CFW7xBdjct4yAJqrrhei4ExNVVmCWrfB1bW8hVOCLaXGHj+53EkmNT51Lv
	QdbYgU9muUQK5I6E2pHEhA7lait3emuwCJC4iKdHFv/x2vfKqbupxJGq7mQSjM6EomJLtN9sHal
	O7kZCHGj0ewcf4L4VlHoUasNtCrTHVBcBfo55FwZlpcuJ7bdSzeEpXEVlz4PNdGCaxpDkffQGd9
	7uwJkxfSDUzEQJqqw2Wr+45p1RR6kBlBLxWSqnYnhUxUWj2ZykEPKvKrJIw6dCnndWmXCiGcrYG
	FGeTR7rcI6xp9tOH4EWIMv+67rD0VXpktC6/Y06uqaoV0N7Kqc6lTiTGkg==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr412347675e9.33.1798762637485;
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] media: HEVC: don't index the DPB with a missing
 reference
Date: Fri, 01 Jan 2027 03:17:09 +0300
Message-Id: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw5AQBAFryK91gkjPnEVsaCnh7ZAZhCJuLvGs
 t5L1QWBvXCAOrrA8yFBllkhjSOgsZsHRrHKYBJTpCZLcOSD0LPT/US79mgduYKrvKKuBNVWPeX
 8kk37c9j7iWl7O3DfD4tpJnd0AAAA
X-Change-ID: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=1814;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RygpTVDBrVi4g8YXCKisiDhdL7HS6cpKaLVqC72ped4=;
 b=8cCQnVJCVKq+mJz+XB+sKItL7ms04CFE6LNzq7E+BnmUln7gDxQgy5CpQ/bLdHgYqoim+8rnP
 Etov/X+EsgVB41UHqOZ34cQRnOkX4ewL3IM3AZ5/rEFrlaDtEKKhWnX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161719_814016_6007F9E5 
X-CRM114-Status: UNSURE (   9.03  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29tbWl0IGFmYmU0YmMyNTJkOSAoIm1lZGlhOiB2NGwyLWN0cmxzOiB2YWxpZGF0ZSBIRVZDIGFj
dGl2ZSByZWZlcmVuY2UKY291bnRzIikgYm91bmRlZCB0aGUgbnVtYmVyIG9mIGFjdGl2ZSBIRVZD
IHJlZmVyZW5jZXMgaW4gdGhlIGNvcmUgYnV0LApvbiBwdXJwb3NlLCBsZWZ0IHRoZSByZWZfaWR4
X2wwW10vcmVmX2lkeF9sMVtdIHZhbHVlcyBhbG9uZSwgYmVjYXVzZQp1c2Vyc3BhY2UgbWF5IHVz
ZSAweGZmIGZvciBhIG1pc3NpbmcgcmVmZXJlbmNlLiBjZWRydXMgYW5kIHJrdmRlYyBzdGlsbAp1
c2UgdGhvc2UgdmFsdWVzIGRpcmVjdGx5IGFzIGFuIGluZGV4IGludG8gdGhlIDE2LWVudHJ5IGRw
YltdIGFycmF5IG9mCnRoZSBkZWNvZGUgcGFyYW1ldGVycywgc28gc3VjaCBhIHZhbHVlIG1ha2Vz
IHRoZW0gcmVhZCBwYXN0IHRoZSBhcnJheS4KClRoZXNlIHR3byBwYXRjaGVzIGd1YXJkIHRoZSBE
UEIgbG9va3VwcyBpbiB0aGUgZHJpdmVycyBhbmQga2VlcCB3cml0aW5nCnRoZSBpbmRleCBpdHNl
bGYgdG8gdGhlIGhhcmR3YXJlIGFzIGJlZm9yZSwgdGhlIHNhbWUgd2F5IGNlZHJ1cyBhbHJlYWR5
CnNraXBzIG91dC1vZi1yYW5nZSBILjI2NCByZWZlcmVuY2UgbGlzdCBlbnRyaWVzLiBPbmx5IGNl
ZHJ1cyBhbmQgcmt2ZGVjCmNvbnN1bWUgdGhlIEhFVkMgc2xpY2UgcGFyYW1ldGVycyAodmlzbCBv
bmx5IHRyYWNlcyB0aGVtKS4KClRoZSBpbmRleCBwYXJ0IHdhcyBmaXJzdCByYWlzZWQgaW4gUGVu
Z3BlbmcgSG91J3MgIm1lZGlhOiBjZWRydXM6CnZhbGlkYXRlIEhFVkMgc2xpY2UgcmVmZXJlbmNl
IGxpc3RzIiAoMjMgTWFyIDIwMjYpLCB3aGljaCByZWplY3RlZCB0aGUKdmFsdWVzIGluIHRyeV9j
dHJsOyByZXZpZXcgbW92ZWQgaXQgdG8gY29tbW9uIGNvZGUgYW5kIHRoZW4gbGltaXRlZCBpdAp0
byB0aGUgY291bnRzIGJlY2F1c2Ugb2YgdGhlIHNlbnRpbmVsLCBzbyB0aGUgRFBCIGxvb2t1cHMg
dGhlbXNlbHZlcwp3ZXJlIG5ldmVyIGd1YXJkZWQuCgpCYXNlZCBvbiBjdXJyZW50IG1haW5saW5l
IChmNjkwMzVjODFkKS4gTm8gcmVwcm9kdWNlciB3YXMgcnVuIGFuZCBJIGhhdmUKbm8gQWxsd2lu
bmVyIG9yIFJvY2tjaGlwIGhhcmR3YXJlLiBCdWlsZC10ZXN0ZWQgd2l0aCBMTFZNPTEgVz0xOgpy
a3ZkZWMgb24geDg2XzY0IChWSURFT19ST0NLQ0hJUF9WREVDPW0pLCBjZWRydXMgb24gYXJtNjQg
ZGVmY29uZmlnCihWSURFT19TVU5YSV9DRURSVVM9bSkuCgotLS0KT3JrdW4gRW1pbiBTYXLEsSAo
Mik6CiAgICAgIG1lZGlhOiBjZWRydXM6IGgyNjU6IGRvbid0IGluZGV4IHRoZSBEUEIgd2l0aCBh
IG1pc3NpbmcgcmVmZXJlbmNlCiAgICAgIG1lZGlhOiBya3ZkZWM6IGhldmM6IGRvbid0IGluZGV4
IHRoZSBEUEIgd2l0aCBhIG1pc3NpbmcgcmVmZXJlbmNlCgogLi4uL21lZGlhL3BsYXRmb3JtL3Jv
Y2tjaGlwL3JrdmRlYy9ya3ZkZWMtaGV2Yy5jICAgfCAzOCArKysrKysrKysrKysrLS0tLS0tLS0t
CiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvc3VueGkvY2VkcnVzL2NlZHJ1c19oMjY1LmMgICB8IDIw
ICsrKysrKysrKy0tLQogMiBmaWxlcyBjaGFuZ2VkLCAzOCBpbnNlcnRpb25zKCspLCAyMCBkZWxl
dGlvbnMoLSkKLS0tCmJhc2UtY29tbWl0OiBmNjkwMzVjODFkNzQzNTc0MDE1MjJiN2U0Mjc1ZmE2
ZDdmNDgyYTg1CmNoYW5nZS1pZDogMjAyNjEyMzAtaGV2Yy1yZWYtaWR4LWRwYi1kZmNmNmU4NThj
YTcKCkJlc3QgcmVnYXJkcywKLS0gIApPcmt1biBFbWluIFNhcsSxIDxzYXJpb3JrdW5lbWluQGdt
YWlsLmNvbT4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eC1yb2NrY2hpcCBtYWlsaW5nIGxpc3QKTGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXJvY2tjaGlwCg==
