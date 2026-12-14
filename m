Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D58606A327
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UHPZWnig;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOyTzVRv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0s3qVDT50bGBDbvJMMGw0ac+fx8LvWHGjT7YirLpZwg=; b=UHPZWnigeIRWY6SV8A52mSw9rj
	R7aWl6teGWqepawn6pUmKeDJg0ta9g2nXV/LlUWHlcdjKzZ14SlKJ5cRvy6mtL/1ATIdafkS9VOSm
	lvc+KVENTGmTXzQpoTBK4NPwmjAlnZVWlc0wH23bT9BfZIDA+2qXsqkcXEoY5ohcalM+jnkloU5yY
	zY8No/dl0Vrco3rESkNV7TKbUusOp5RX//g8srIdIklcu2N/c/yg2d4SntxORdHszxYPPTO30/cOv
	VJiBi35e3VKmgcDt1c/h3GA0cMNVwL7ElwucqmZLAZ0L1xNNAxUnBnUdzb+V0ABIFGD47ojcVk0of
	X4SD6G/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Ej-00000007UNT-267B;
	Mon, 14 Dec 2026 12:33:01 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EW-00000007UDm-2KyE
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:49 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-3282db206d3so7537379eec.0
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251568; x=1797856368; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=XOyTzVRvYOwQB3TEMRwiO2f7OmPu3qdzfR3/qoZo+3ey016r4Jc9/nreyKWy/nse/E
         cZdMxRQcjBJzwe+ybLiUe1b6zMt7k79zneQFGQZoY7fTl7g9yAHN0k7WrJpsTTGcqIdp
         dX9wozrlDozjnm8v4JkTMIlt+bxZLfCdoHt60ygZ9K9Q/pQj44aBgF1aqTQCOpF7PjAV
         6SSowl6pBgSkTc0A9I3J27t56O4ye4Rg0IG/VLDNGumVXQGCyaJPEYpqtBowI7qpvwu7
         W/kMg7UEiHbXj90RNRn6tCW0spO2sRfJkhFOWxMkG8UheMNLt7sU118tizt9pISWNlyh
         OGeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251568; x=1797856368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=Rv5wZZR4v4WM1M7Svd6ZdQMXgd4ArbNkjJNOMGG2ceCiqKszKeQasVV3RZeKqyitad
         DZLVIBaWOyZYP6jHcVM/ryBcnYjWJZMvuU2CilO2c6Nt0ma3W8FvViORsbnCg5ltU+4o
         gE8BEHRtlcy+C0JGq2PbU+UujhMfihoQgX1OjIJnlr85HnihA3gFSZ5m0jtVWEkp9yUM
         zNPxjQQ8NjQq1DFU62URuoskeLFg7xhq0yOBf4/4p9d2u6qBkdUk8M01NpoyOF6x9D5/
         iOfS/0xrI+Pk6vfjUrpEaqG7xGAbaxwHWi1xz8zTfUmezKfkdrQLHntLM48XGVzm4zGR
         J4sA==
X-Forwarded-Encrypted: i=1; AL+hErHeuZhtVyNtZMYkCnggzD20ABjnH6OgDR7Lv0KufJ4YLy19cUt1wEPO0b2Uqw+fDRIbjCJJaOt0IkAaJXBygA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFARalop4w7Xl6hkqmAllCf8gm3cqkAmLW/Lj4R/v7pYb6IiFVn
	GsgMYQ7U7UAzZCF+nFw/nflMKrXCrZAgW2Klqj/kdw8PSVXGJk6BdmPF
X-Gm-Gg: AZFdTZcS1z0H6Ml1DQ+mL5ieD0p66Q1KCTi0j/8XoHflcmKRPO/BFlMWkdqmSiHwiwU
	wdpwaHlulaDdCkVAp6BWpl14+M+qUOSgin5NLT7Oiw36fBMRjLoUt757k11GvheTohoTbtGDXTm
	DvFXZIG/9nsBToFvL+ivjkeFx1+rmo86QoHTz6ztkvL8WcmX6dW6W2mkdbXGsWMCt7bRYDiwgSX
	qO9ooDXBudKLt73ZB7+hklaXLko8Y5Acfs8angVctcu790IHThx89mCCExoGUf8aTIWwSKhpMz7
	NZH1eYCCzwMXjh/WrksFrCKCPGiXsoZnL2Lh9JXIJKx6nFQt0T4D28tPZFzRP5fLWQwKqHK/+Ph
	9rAHJBQpFyNoRyeB/f/Et3C9cr+peAzsKNyiIG78X/FS0qPCyKYK5xK1PWT9s3xvQZlDe/xv7ae
	X2t/fMwBC7IwQNzY6RhKb8NtMxkDXHYqXqJeDetGknvgoc4bUpYkOBrUcDr/739Cqveo/prMdSk
	xqdi0vUyng8EBhag6cW/fXJHAOIdc+73FwOKelxmGIZZDwMeR+ojqIIZZ+KcB0RkqCegY/djEb4
	RVtVqSw2bCkIgdwNhn5u+LvaWl5bxWYeYp0oy5QSwQvtkJDA2oN14NE8NIVHL+Mbv7zl8a4lVqc
	=
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr7765596eec.19.1797251567680;
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] arm64: dts: rockchip: rk3588: add an OPP table for the NPU
Date: Mon, 14 Dec 2026 12:32:29 +0000
Message-ID: <20261214123230.1896182-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-8-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-8-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043248_620858_844A445F 
X-CRM114-Status: UNSURE (   6.39  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0: pinned at 200, 400,
600 and 800 MHz and through simple_ondemand (which also visited 700),
the rail at 700 mV for 200-600 MHz and 750 mV at 800. The 900 MHz and
1 GHz entries were deleted in my board's DT for the test and not run.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, 200-800 MHz

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
