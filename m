Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1220606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 07:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zc9nNetg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+Az5Cwb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yL0tsV8vir4DdB26g6DDrYVO/p3CmdOA2UOEvKTeSQI=; b=Zc9nNetgrULK5GsTOVH+5Uavkc
	4KIM20lIFn7gB8cccua6SdSd8v/KO5nwpKAg1bXtitkwXpcvYjYeZX//gIU/wu0kysWCZKn6XKn1n
	7nPghqTxY/6pkR9SOwCYWWqoOBF+C/u6uu0xsJeoEXjDDqJoP/w7+t0/LVylTDjDYzAmybnXkR9R3
	s2SK/VqumUMhJG7EmtX8t1AO8p0tHc/M5RKn0mu7NGgv6fb9K4SWUaPeajc/Wejn6cBn0atopbnwX
	eWSS4UGLLxe9B3WQemNhJg4P0n3Pf+UcmUh29zb2EFiCNIf9HlrlVFW1Fag7KRec35IQdne65foLh
	8WusGhKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCVA-0000000B9Qu-0UEg;
	Wed, 09 Dec 2026 07:54:12 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCV5-0000000B9Pr-0QhJ
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 07:54:10 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-387486ad5abso1224447eec.0
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802846; x=1797407646; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=J+Az5CwbX0Y27sOA49ur/0T8ZeHWQHAs3bru0NlPYuh42F6Y5Fz4ZwAz+JZ5yh5ZuX
         0HfD6lK/zYuSCCyNB7R9U3I3mcboOES2fctkPOXY1CcUowVOx+UbZQIEjjddrBVzSGkZ
         DcxQDoYhxQCDJil8OseWTrsRGS6XaYNFuzXWRSn6yyHFZyYaWQrZMHkcQxOOH319Kb2r
         0arjGo+iIJk2bJDoVRfmvfUz1juvwpACYf4v8jtNDf6u3eUU95qpy4uHaiEr8mRy9ONZ
         fNIdcRGIkfKqR3hbajZjCxe6gPn1D7jgk7sKm0LHIuuveHdq5vpTD1DXPyprrPkSUWin
         xanQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802846; x=1797407646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=OKB8vIuU6X8YYYd4msrAqtpOw6hN4DvsZGrU/2D4BY9zofmViQ17CaPEXqWAcALAQj
         xAEUhTp5uWYTOLs+9P8KAgDBazsRHMGFLrW0bdsqoiYVo8s68hiwKBL6uC0pfEbXypUl
         zW+WDRIX0j42QJAeqFMq2MRCXZ29+e5rMq+XK86kkenFrqyx6qEepXOGxnccMzwa1Hv+
         P6Vz37ndMUnP+tqF4bqIHcQPRDqDUr7rrN4Twr/j6nmpHK7lJwm0fO4XzJTRbfMsXMF1
         Lo1dF4A6jA4dzbZT3YoEn95mgrTitWrnMB0/p9sgQGnZuLWRahHariPIz/YlXeNjM2m7
         o6Nw==
X-Forwarded-Encrypted: i=1; AL+hErE0WnQi795qEC/09Tzpx8ZZreDpKORZiq6ZUFyiBmQ6LPtZJHRrIx55hvKdPA2oNqdbeVZyd5AFhn1bZg+fSg==@lists.infradead.org
X-Gm-Message-State: APuU4Z89qQRJBNv+jAUkaHCiYYaB0O7iMm8I1ujS4rCLSBR4SwgK3NuA
	5nxxTOOE/9yd0cIr2x9yAaVPYdV1RlSRk9/JZwnxm0GTGUYBnB8/eXKm
X-Gm-Gg: AZFdTZe0JMPI+2qxBtJ2L1aUPfBn7v+X3kL+Ze7Iq9NnfC8Q0Q39oBmrU1vbAcz2ICz
	NS6DNSWlyOAuUQsSaOMvQRQM6ExB5t6ifpdVfBAyciJ5Xrc0acunT2ccxersHlp8P0d+RPXxWHU
	uZKCH6RUm8DYbx5pg4/+J2lUoDtkjkDrs1v0lKCmItYYbLrGShU+LK0QXTbZIfWQLFdePSOpv6P
	Kkbo932BzxuHwVyVO1m58Ir6zZacddywPc0wnTrEUqvY4DmgtIIssr9pltd6zFdhZbDtgb8JZ5t
	C5jQUMMXFrXwX0GnAWDLWmJ18mWbR6z6iYxl8N4DOkmeAT69MJJ1agx1MIZh8R7rL9vLb7HjYIU
	+ven1N8LW2U6MBkbyRX6iYrLFErCAf5LySUE8CfIUUl/CTJPyyfAbnMSofRlmr7D2f4y6fJbyHo
	jZbiCoGKd4UMeAmIG6UvfJUhCM0aV03L+ywDcm5/rRXO9ocVWYau+mTnzK6lMKAwwtCLqsmEF/R
	5eE4Jaxb0GWrar0TSNNcEAPq4G9XEB1W84zP8u2X3a3JpvjqFoV3X/GfM9PT49wxRddx0uTL+ee
	UajqoJ9FwIbbI/9TIX8iKxIAs1Fkgjq3jRHmD1jkun6mT04IkC6NvE0d+7v2Qh+atwC6F2SvzpE
	=
X-Received: by 2002:a05:7022:3f0e:b0:1b5:f27a:da42 with SMTP id a92af1059eb24-1b5fe8350a3mr1705447c88.14.1796802846222;
        Tue, 08 Dec 2026 23:54:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm5136082c88.9.2026.12.08.23.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:54:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Wed,  9 Dec 2026 07:53:44 +0000
Message-ID: <20261209075347.1336619-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-2-weihong.guan@gmail.com> <c649bd74-06eb-43bf-a704-1d5f23bd3bee@kernel.org> <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_235407_141415_F247B81F 
X-CRM114-Status: UNSURE (   8.03  )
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

On 09/12/2026 07:55, Krzysztof Kozlowski wrote:
> On 09/12/2026 07:54, Krzysztof Kozlowski wrote:
>> Please drop the tag, this did not happen. In the future, please add only
>> applicable tags.
>
> And to clarify - this was completely fake stuff:
> https://lore.kernel.org/all/20260804083856.11447-1-vlad@zlab.su/

Sorry, my mistake: I carried it over from v3 without checking it. It
will be gone in v5.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
