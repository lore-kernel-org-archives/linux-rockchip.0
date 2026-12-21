Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2355C606A33A
	for <linux-rockchip@archiver.kernel.org>; Mon, 21 Dec 2026 14:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0bNOooSg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sowm/dlL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cR3yfkGqmdmbJNehi+Klr8e9sKkEV6axqRN/sv7huxk=; b=0bNOooSghfcNailExHbeWTlmb/
	/iC3iWDKddOjlQA3MAhTWt5s25tgyLAFFg3oHqKtKqGjMBsiO4cOI0kWXD9dt8VWD1B8krpTMw58u
	Cj96u5PNcjEq7YUnFJCpPqMvDMzNKftMcTs3HqgpYzp367NV5/1feow61UEia3JNUdFUGFba+F7qC
	Eemb/LplErLXd4FHXttypDOtDO0eqk6rEqgmgI5waxYenh4XH6Iia4fDlX5zIEpuNr3a8mybDYMmc
	HUjtI7zLG2/tDf4G1EbpoMIfERTqps+c20dxa7HcQKi+IK4wt7dhVpohDZhe0n5D/cSDOurbWNd28
	o0LjisUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfelj-00000008KJu-1nPY;
	Mon, 21 Dec 2026 14:53:43 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfelf-00000008KHX-05mj
	for linux-rockchip@lists.infradead.org;
	Mon, 21 Dec 2026 14:53:41 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5332880a12.3
        for <linux-rockchip@lists.infradead.org>; Mon, 21 Dec 2026 06:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797864817; cv=none;
        d=google.com; s=arc-20260327;
        b=ikcxA9Z4oCcu3ZNdw/BmqfY2ZYlZv0BSIHcs4RuBPdi5mBUYfRGvgFDLIj8TotZD9q
         Ca6rurKlSkqircZUTymsVPFJvPfvZ3U9WwfL5NttrbE39QaqK8912bL3KhTYvhIm6/5w
         4yJL93YMzNu5dCeO4E4GIaW+ujM9ULyAEcA1Gxv+q3U7HEZ8uR9IY7fS+YYRDEArAuqw
         mMdbSKWfKETuf/bHacBv5fK/oP5PlWD09pqq7JJsQ++zz20ekZuxgQefqrLqqYMhQ/uy
         tV/3hypEU3puJfmXNvHCaIptEf4Q/uuIjvR2td5WtBCZmyxbvfLcy2XEK5OSnGZQtnye
         PV4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        fh=52MNvdGgTG4uEX0L0Zdj8b6R8WBmbFJiMEeaZ40ygNk=;
        b=Zv0L5Mjrp8xJoF6JVMG02+tgZ7THVQA6k0kfd4Zz2GsF1ImX21ESYfE5w7FeIFicfo
         IouIMsRPlQ46FtI51gQr4vhbgTOwm9BBbghy5j6UCEywtacJfMKkjuyIqBMZ9cMKLE66
         1DSwynycdOv//q4nJhszFjUCjdJEQra/Awx2RV1tznVIx/xo5uzlcn43X1hHKOJ5hhqD
         CTX2aiY2+OlJw83SHrYQM0tTl95GdO06j4OxYGLpsY6TZJLadYA80CY+tJDFAi2Ee9Oe
         TJaCsEaQBgiReW4Y/zaJGKn/fEdnVvza/JoFbdCMLv8vW3geUUBby741L2UgsehJeGRf
         1+Hw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864817; x=1798469617; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=sowm/dlLPcCNtpUBGOt9Z0WpGI5HK3dbprhNvWPQMEEh7FUM0LqEdxHeQV01Ppgvu3
         Gx/bsJbJsybanUJdbB66aeY46FKZRu7MQiUXMicsSl5Ag5MJA9BGQKAVahNfr+nURezw
         ntR4SuurCVFLYNb3aDHD8ogPEyp/RX/r31+gW49LSNe9o6Y3xYpMfxfODGWrBGUxbWSI
         hj+MDfu6Io2enneZH6N1nY6Y8OemYV+RZSQaLbuqRu3b7mQ8CnUKhCw5rZusEXyvxCYP
         w02tfThJy9mCnVKjVoJ8y9fuHvScBR269hhnsfNtxYcSq/T2Ym1mpDqOSQvJsQq1U+Lc
         gRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864817; x=1798469617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=MW0plmJ0wPmKn2PxMBa3gkAxcQN9sPL7U7cNK5vgUY/PW1yGDm2SvyQ1APLL/AWlzf
         xsO42su8vFAzjpcQahatMAidBWqRKTbz3Xd8ZZwFxLcW1va4UOegrJ5lgaP0bpgdqM+p
         9wTlTvH4blJCrnyTtFZLjsA/vO/QbgoknH1K+3XqH/VSbTC+k7lNtK1axNRdFtKg053X
         zsUyfJ3COwJAltI/YH/u083l/e2REDOzT9lrYj4udTzhrPHlL0i0GOyBWXPhGtXxdjx0
         O7yRhQtRA1Ft6WnBX2sRzNVmEV8xKzfVRiKqEEgdlT/xrPPB+JF8P7L1bSxmwNjhzPBO
         5gJw==
X-Forwarded-Encrypted: i=1; AL+hErHRmTKOKATR9wwZSKlPw2IBf43tYlklC3pc8T2449vb/3y4tuG0LN4ou80xZa1tuM1SODLpWQkI4SLK5zI6gg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGEg5zcq3IUyNkYTgk1GdGc7Bu6KWo1izshK1dNd9kRcE42WsiG
	+i6pO5qACaNuX7vdvmQ4pFbLdya18O2eMCMMdWXcFpciIrLZBkvvugexwycJkAA9ofS5//me9nY
	SHEPE0P5kA6eWyh51BtKV3LOCjvXiwFo=
X-Gm-Gg: AZFdTZfZDlN266ObFU//FJidbAiMZ1G01pFc8SjcLzHD4hwQk4Q7rw5UvkU+X3IUFhC
	7Pql60tWZQXsSrOTM/lh3Xr3154q0dov0pBFlGQVBn87Gl70ANZb4lRIreDoVEz1Alcy8C95trE
	dKchl3hxway2KzxaOAc8i4aQ0OqgTFzkmb0lj7UZVsl8F66lfBTzc8H9Nae2rq5zFTYE1RG2zzl
	DKbOLd+VOIsZ+a4i61NYOE24WBVsAC139LmwqyodUJSOGRBCp3pYJzpAuVRkT1Gw+gBiFNSDLCR
	yqxotWUJCf0tkMPYTQkGETCfYrGjIGPWfB93GDbevMl33XCQeSJpPURIFTL6VSqo0i2MkIq4hsH
	YzYRePrPdVM4IO10bOhoOfKMM1t6lvTaK/5H8XaKf+6Pn/7Rm1rhXW8XgwFdEi2BfjLNdbwZ9b0
	rvwE/0cRxsHCRBO7CWqw==
X-Received: by 2002:a05:6402:c6d3:10b0:6c1:e2d9:c7ab with SMTP id
 4fb4d7f45d1cf-6ce63da7738mr2432462a12.30.1797864816439; Mon, 21 Dec 2026
 06:53:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
 <20261212082629.81478-4-jerrysteve1101@gmail.com> <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
In-Reply-To: <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 21 Dec 2026 22:53:24 +0800
X-Gm-Features: Aa3M54rnhZyXCXEvi3JhKI-lx1TGdGSHGBJX0-AgvbCn9Ock6OHXh-LqbpI3Wrs
Message-ID: <CADOC9A9wTGoLkue+Tzrk7GPQdaat9Vfgt7dvENq8-gUGViqDww@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
To: Andrew Lunn <andrew@lunn.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_065339_087642_984E5EA2 
X-CRM114-Status: UNSURE (   7.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5kcmV3LAoKQW5kcmV3IEx1bm4gPGFuZHJld0BsdW5uLmNoPiDkuo4yMDI25bm0MTLmnIgy
MOaXpeWRqOaXpSAwMTo0OOWGmemBk++8mgo+Cj4gPiArJmdtYWMyaW8gewo+ID4gKyAgICAgYXNz
aWduZWQtY2xvY2tzID0gPCZjcnUgU0NMS19NQUMySU8+LCA8JmNydSBTQ0xLX01BQzJJT19FWFQ+
Owo+ID4gKyAgICAgYXNzaWduZWQtY2xvY2stcGFyZW50cyA9IDwmZ21hY19jbGtpbj4sIDwmZ21h
Y19jbGtpbj47Cj4gPiArICAgICBjbG9ja19pbl9vdXQgPSAiaW5wdXQiOwo+ID4gKyAgICAgcGh5
LWhhbmRsZSA9IDwmcnRsODIxMWY+Owo+ID4gKyAgICAgcGh5LXN1cHBseSA9IDwmdmNjaW9fM3Yz
PjsKPiA+ICsgICAgIC8qIFRYIGFuZCBSWCBkZWxheXMgYXJlIGFwcGxpZWQgYnkgdGhlIE1BQywg
c2VlIHR4X2RlbGF5L3J4X2RlbGF5LiAqLwo+ID4gKyAgICAgcGh5LW1vZGUgPSAicmdtaWkiOwo+
Cj4gaHR0cHM6Ly9lbGl4aXIuYm9vdGxpbi5jb20vbGludXgvdjYuMTUvc291cmNlL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9uZXQvZXRoZXJuZXQtY29udHJvbGxlci55YW1sI0wy
ODcKPgo+Cj4gPiArICAgICBwaW5jdHJsLW5hbWVzID0gImRlZmF1bHQiOwo+ID4gKyAgICAgcGlu
Y3RybC0wID0gPCZyZ21paW0xX3BpbnM+Owo+ID4gKyAgICAgdHhfZGVsYXkgPSA8MHgyNj47Cj4g
PiArICAgICByeF9kZWxheSA9IDwweDExPjsKPgo+IFRyeSByZW1vdmluZyB0aGVzZSB0d28gcHJv
cGVydGllcyBhbmQgdXNlIHJnbWlpLWlkLgoKSSB3aWxsIGZpeCB0aGlzIGluIHY2LgoKPgo+ICAg
ICAgICAgQW5kcmV3CgpSZWdhcmRzLApKdW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1haWxpbmcgbGlzdApMaW51eC1yb2Nr
Y2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
