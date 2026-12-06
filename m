Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE0606A31F
	for <linux-rockchip@archiver.kernel.org>; Sun,  6 Dec 2026 18:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPCEjrZB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=ZNUG/P1k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ybkNZX5ZFeVE6EdD7c1ZQeYukQip+6xcrspobO1mJow=; b=MPCEjrZBpCn4ykn3dihhPLrztU
	ld4cfjyaeIz7pW7tuYlWbY83Bih0t8e2SmsdBvcUJ0/wOAEW2RuNEPG4IqadqWq1DoOB2LId93CZ0
	b+2KF4hjrHlYdf35Y0IudwlNWerR0NwcFksm5RoWBQmr2SbQ+t9YbenYVNKnNZin3xVchTYB54wNs
	/jsCb0+CBZlqz1SHzubslo9OvQOR1/3drDfOMOor/eQOFHQgIEYrjrBkLjYR2S/0cyaVr5kk6vOgx
	prPxvGIruWgykJpM1LFdNdAxsEpgdGzbkphbo3FsABb4KZe57J6TOilSMzSCP7KNWFbph8HofxMvG
	Ck1a8eJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaH7d-00000003xTL-0mFj;
	Sun, 06 Dec 2026 18:38:05 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaH7a-00000003xSI-1IrY
	for linux-rockchip@lists.infradead.org;
	Sun, 06 Dec 2026 18:38:03 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so194721166b.1
        for <linux-rockchip@lists.infradead.org>; Sun, 06 Dec 2026 10:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796582279; x=1797187079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=ZNUG/P1kM3OkaUwmB48Z0gYWbUbJGA0zb2pISMEwC4y87EYNE56vGNzy5PXvYKVEJ5
         Dzj7GBjF4LO3jQeZGum3/3VwS3dqaQw/1Jd/YA9Dz+G/n5jnbPUCty8P7WIINM+7LHNV
         DfPxBbjpuZy0ZehonGwLDgKZwKv3xcohozzW3rcZKM1EH0ucXEQoww1TGU3NDc8FP2X8
         npXwsNcHZns3JW04PMzJYLkW7XNFCctcSK+CjA6/rhmrY7ss8yaPMeJhYPxkvrwhUudk
         KX68fOu1h28FwaY/unsxkOlT/Mx0QKBtFeSx4rdUTrO+1J/Apc3kUe2I+XvrP2AK0Q94
         ifag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582279; x=1797187079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=k+7LMGOOGaFL0JqKMlkb/lqYteeGoRqOVqChsMiioZsKumEiYmLZQ+aVBPhzqluMzE
         wBbP/a9t8Wjl+xlVtwrv5nmMCYwd8F9ZuEnEsgDwJ41BG1jlkoHjQSlmFNERKXaJ0qd6
         bu8fbhXpoAVWHoEP6VTvcXzh3xVq6WXtv1kImd75y0dpTSu2oNUDkyNtqroEFZ+K5vO6
         JvVjn2uv+isq5WCjfecw21rx+CYVWheFwuP/uN6bofa0vMnpbniRq8Vwb24pTfDDeG5B
         OVZrb9q2WA2e1136C7gQ3LTg9t2WuCWIzQFBGeR7sga7oLXxAKN/8+WFJK83dAPFoiFE
         j4Gw==
X-Forwarded-Encrypted: i=1; AL+hErHt2uyJ4gitKrLqLm7QS9jJ7qeNQIORakhOnDlF0yWV39kIF7rUJ17OMamRqZaocQh0Y7w58pOS6rWL64/GxQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9SrPAoWCmqoECTJB3bu4hOc7oJMGR6cz/uxT/UfBS4XTxAhjF7
	h4R19kAUOo6QoqDbLqiWkmy5TpUrc6LgLgGjSRu7b7rXnW4mi912S2upjR3drt7rMQ==
X-Gm-Gg: AZFdTZdoVjlkQPalW4rC98ulx2vwnaiMtH0/wzkjDIOOuqighQLblh6iOBngjAjK1S3
	hIqrvOfI01I13tZfxYdGR+zIRRwhnrbzKU2xOm+v0yQ41xKeAQSvaJZbXxN5F/pw8xk27tAsbDn
	EwiJf5iqrB0+PKWOhzuxdMp5emCGCplFArvcASFAE4yAoMgHO74ZM+otKoLwItrqe/TtMRr9Ex1
	Q4EquCHBBonGzJdzwuLjC6rZOyUQp8Nw1lYGXTHkAMa0Jroay7eKsAZsAjsp84o/sMzZ2NGyNWt
	pgEK/BBepIzNMdIVeaPnWFq6zXLeBTAXRvOFzuPWayng2XXilGvtydqq3QW/SE3RDGZDMs61zVl
	yFjdL79tpF1OTqIJGI2nMWhuseh8wS0xRZccB2VbVRjIH/q9JVJH+uy++KwEXudhXhCDFONF2P6
	ou7s2sHCSx0Zz1uDlQJNMdRJ5rYkeVNK+tH3tUSZlakKIiQHzlhIRKewqaXQnLogDQP6HMYMQ9e
	1gVQHwuKh9yJ56q1BbhRrb9ozEJwBtdbKBuPZBlZGCbtLoSbkynuSJJSrEinDKHgVIbW5wm2n5u
	qQSTTl1aVGkgo65Mb/oWfU3BZ2yI1GCa10Gj4yZv2YMg835elU33d2bKbIwkpg7Kvf20kIvqEDA
	DH+W+bBpJxW31D2KjyvT0hMCfUkLECsVTsfEfcraK5HMU5MK2dtwPzCY+3CK2UGMgfCX3KVFY
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr353308166b.30.1796582279415;
        Sun, 06 Dec 2026 10:37:59 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:8c4:d1d9:9134:b015? (2a02-a466-4d7a-0-8c4-d1d9-9134-b015.fixed6.kpn.net. [2a02:a466:4d7a:0:8c4:d1d9:9134:b015])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm357124366b.23.2026.12.06.10.37.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:37:58 -0800 (PST)
Message-ID: <b5671e2a-c7c5-41dc-9b17-3f2f4d784a9a@pardini.net>
Date: Sun, 6 Dec 2026 19:37:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_103802_389353_0387B7DE 
X-CRM114-Status: GOOD (  11.10  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 18:38, Ricardo Pardini via B4 Relay wrote:
> This series adds support for the Mixtile Blade 3, a single board
> computer based on the Rockchip RK3588. It's notable as it has
> two FUSB302, and a U.2 edge connector that, with a breakout board,
> allows for PCIe endpoint mode.
> [ ... ]
> Patch 4 adds an overlay for a board-to-board PCIe link through the U.2
> breakout board, with one board in endpoint mode (tested Gen3 x2 with
> pci-epf-test). CHECK_DTBS gives one warning for it, vpcie3v3-supply on
> pcie-ep, as for the ROCK 5B endpoint overlay: the driver uses the
> supply in both modes, but the endpoint binding lacks it. I might send a
> binding fix separately later if you all agree.

Actually, Rob has already sent it [1] and it's in linux-next.

Sashiko flagged it as I based on v7.4-rc5.

Thanks,
Ricardo

[1] https://lore.kernel.org/all/20261109184948.477095-1-robh@kernel.org/



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
