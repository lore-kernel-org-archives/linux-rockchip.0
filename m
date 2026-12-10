Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FEF606A338
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2pZYzo8Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgZmFwBP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LYA+Sh9VZt68c50+onkyeGkT04mRU6vc+qAet3/OAL4=; b=2pZYzo8ZtNTLABRzs0IIxhbE8+
	YNMNC1aX0x9VmcmTPdDsDmhyytGJTFfMBRYOata9n6atEzNEiovPg0wYtEGaA2Mx+4w9wyD/EiHG6
	UZsECdg58/b0DYVSJfIDNuDh+uL0hS5hbOHswmA9aRjAOSHG66XyBuMiJiSLVUQk2dof9muOWbv4Z
	mavFjVb1AKsuNbsFvR14KB+A2LdAHG/rDB9XyACtl9hJitMZ3Y3ER66tpy/Lw2McOGaitw1MLebnU
	Ip+QjAnWuIGV6eFepHarYJVJliwDEqWDkIKgvHZK+48i8vDEKChSKiffgxZp0UvjlYV+x0CBYeIk9
	bNUxDg4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4U-0000000FjWM-0M22;
	Thu, 10 Dec 2026 15:28:38 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4K-0000000FjOc-0WgM
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:36 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-3869f03af6aso1207420eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 10 Dec 2026 07:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916507; x=1797521307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=HgZmFwBPSar+b3Gs/0vVxqxLnhrafOlMEMsV4M/3ek0R5w5iQAltDrQ5/fs7ktYe3E
         NQXu2EDakFNMfCtWRrRuNhRmnjYYPeKlUhgDNnwU8uLJjuH+8ehtsyeXWbRrMia7wnsY
         BnKYP83H0WqptHFnXbRsLtPux4KgAFDOFljv4Z3SsxnLhc0iXI+LLPP4G19OuP36PQHU
         00rPu+BJgnG/YM8RaHWebzM2cgbTF63yvhzXPGX/RByu8cow2OcFnf3sakGyNpksqRoM
         QCewwBteu6fogH5ZuQUyVpap8U/+Dg1bGB1ZYiUs8ZPBAWBzZ9Eny9lVrcudx3my5N3b
         EIng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916507; x=1797521307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjmflsmW3S/HAOUIWLloYC8ea3bB/cYYpDKpzKUBadE=;
        b=M/GAu0sD7n0C4POKhQ1y9aFEl3kMxNt/IoHvwS1aZQ73jQYRtu+Ni4Y0yLM79E3mO1
         3DuXp4raE3gQS71Onx0aNXSusEx5eh8lgKmwWzIBJRgsqqZ+RvBT7EXWIRNfabaU95Ol
         MD4Quzr+wVkBrKIo7/K036j7GcKFvbPZfp8vJKSpCw8Y3Qkjkbh3isfqS6nMmE6UN0py
         co3BF9k1tGOUMweltQNh7B39GCT/OlosZkFFljaSxxGApMDFfsAq/6TASt7b3OyYLBsG
         qR0nW6iwNQftW+KKFHSRLyCeVXPfcnfl291T+BKXxx/jKYqR5hAnd1c4O/S1c6YBxtEj
         o+0A==
X-Forwarded-Encrypted: i=1; AL+hErHEGwqTNsHDqknlH92yfoOugFnKleKQiqIAjLP2GwiAZOZi2HU+xTD9PmC1uwDeVYYECZgq6jHJ+XvwOCThDQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/IfN+XYDPNrK3RxEnQIgCkQJ92g7jD1A/yQuGHV6Pyl27+lDtG
	3UOzMFkunhETUfyi3V2Ps/5pxchA4FjXt90K+5IZKt9TnoiSNIKPMLgT
X-Gm-Gg: AZFdTZcnAsBMlR+D77h9etVmmItBFa0brR0TVYMGULTh+czrRbQwAgCqeC98e/ZhofY
	w3wMxocTQsL7oKN+MqUlWXIwwX/pCZhSJG45/ACbkhK/x6mMuFYf96pPzylYQNUjlrCe/SbGbkV
	nae4O8w0DcklJp6MAdgvH/n1WUyxWwle8vw6/V7vFEfJbZVo3tCh81s6WKVukHwsjV8rxkoy5hH
	/25Wuq0tRazemzjHTIlJiQ9PiGoNsirxUyPY0Quz/tVITEurpGO++Wwxq78LMs0SIaS5EMmSevk
	WtSG53jAuqtaTQY7k7ohxDhLdKCB6XxTwZng7hLFzb8S24Qh3K0LMyApq/hsCagGAVm4bewUkF/
	HsahC52TGQtDcCfbYccgb6F3sjhU5dDgPPsmbEG0LZmPLBhHQhwpJtIomiL9UXC0Z77dsVXM/BF
	k+qMY9v5fnRDD78fdoBcz1VQArNf3Bq98woSUJTYqDeEAh46IC90NisyOrPr5i9Nq7uBwYBONc2
	DSM6zSTeJLzviPjsl9KM9lXWcoco8HD8BgYzUQ/BxDECX0JkN+yOHbQ6WwfaKF+UDSq3iLXXN1+
	QVtz/1vQHc8I2Ec9eJ6AO2hUTQcJsCOcLULbnNoHpV5+X5KjX0oW5nbnfEREnaPGv/4oyHW/u/p
	4
X-Received: by 2002:a05:7300:7c13:b0:36a:79cd:12df with SMTP id 5a478bee46e88-389ccb01989mr4428556eec.9.1796916506776;
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20780654eec.21.2026.12.10.07.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:28:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 15:28:09 +0000
Message-ID: <20261210152811.1489983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com> <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072828_166042_EAC640B1 
X-CRM114-Status: GOOD (  15.67  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Thursday, 10 December 2026, Angelo Compagnucci wrote:
> This partition runs to the end of the flash, and that breaks the
> second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
> mode). The loader reports a flash of 261120 sectors (rkdeveloptool
> rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
> to there and never touches the last four blocks.

Thanks for testing 2/4 and this one, and for tracking this down. I see
the same limit on a Luckfox Pico Plus (RV1103, also a 128 MiB SPI NAND):
the rv1106 usbplug loader from rkbin reports 261120 sectors there too.
Reads past it come back as 0xff without an error, even at sector
1000000, far beyond a 128 MiB chip, so reads through the loader don't
reach that region. I haven't tried writes.

> I end it 1 MiB before the end of the flash, which also keeps the two
> blocks that are marked bad on my board out of it:
>
> 	reg = <0x00a40000 0x074c0000>;

I'll take that into v5, with your Tested-by on this patch. The reason
in the changelog will be the loader's limit: the partition then ends at
0x7f00000, 512 KiB below what the loader can reach.

2/4 changes in v5 only in the SARADC's reg size (0x100 to 0x200, from a
review); I'll keep your Tested-by there unless you object.

Simon, your U-Boot series for the Mini B has the same ubi partition
(reg = <0x00a40000 0x075c0000>), so it would need the same end.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
