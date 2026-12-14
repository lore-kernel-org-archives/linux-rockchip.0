Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4A5606A68E
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R1OtC96r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xi2r9mCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SKXQvBWDMIUqahGpn0BcoPYH9Q6peI/K0sb55gAvr4I=; b=R1OtC96rMj4qARh3XJRBCLLsZ0
	tRyd1MVQeeGvR7XmKqO+uy4JTYk2c9HZnApsGahiehAsO9g9v94NHnUj+FYwMDV+dKdKe8KSI8A0o
	HaTZTSggnReu1kjtDzl+27nv19VZwABzrDOEU+gWHlzg43ZA50CChaaQ+Yt2ZGPnAQ6Cy+wfUAjP7
	PrLRJmx/3j6hY5qad/rkiUsqvIq6y178In1ZFdsgpdg+3bB6B0i4mF0M0VSB54iDHXwG2Hp71ZixW
	9inTfVbtahcERpsk8Feo3MMvq3z4gsYBD+7+KvY/rw9E0VzntxeH4M0kBA0ETLx1vYUjnn9oyxQsd
	KmSXDVgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EX-00000007UFG-3JYT;
	Mon, 14 Dec 2026 12:32:49 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ET-00000007UBW-3Eeu
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:47 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-3282db206d3so7537291eec.0
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251565; x=1797856365; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=Xi2r9mCsgtqQMTEFCOGR7KVm1jFmaKyQRPRnTvp66XsQtVHpA6dMlmEDNA8NHSXfL0
         e2rVsmu7eOM6O4FEYw/1fYok7bogO/0UGjJHfQQkvYhVrCxbt8NUZ+DZNIuNliB8EREM
         pKb3OG2IIu94BsPNxd9xQkTfGpkojk98gDro3e/omfUH546KOIeSguEPgx86Qgjcff63
         V7Sw0XtdAnxM+l/XicXX+P9xcKM37aPNYgv3JFJ8Bv7ftFPkytx31rP9nAlPzP1VXkRO
         QPU5J1mT4rPEEWdjGA/mOSs17p2azOu3S3ouNPf2XD1TjE/+LqfbfNZEUpUShWZHUgEP
         zhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251565; x=1797856365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=GVBVJVR9jd41JUGZ5FKQle5ur5K7E44rxUSApQyZMUDjFU0EL1o3qdyeneonGygBvl
         Rn0O/8vUOGeGXDbreQAQ4r9bDBFz6ubtdZfvhvtcm/7t9GpMjtwcma31nTeShdZ+0YbK
         AhK6Ko8R+rGxnkOPSogPZkZN3HH9LObtZYu+d5nNUAGDSQW3WX3w/W0GOI7KDOkEm1hT
         XolarZCzFdid+MYUj5C3Pjb0pbm9y+zJ5uS9BTFU/KaN+QuEBBKA0AqY+QwEwjOPZ/S1
         4Ru1/3ivFzAiznTLNkxs651EBAF5MkJeq6h6i2V7v6ExjINg448nXuK0XiywMC6VMNqN
         GZKA==
X-Forwarded-Encrypted: i=1; AL+hErHHFzLCBF9OQS2mr67x2em0/Uuv7Xl4cml2OAWIiG2YAfAKgEDgztU6eX3vsWyOu7LzrG4Zjii4MegUJULuEw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/G0zFi9UllGj6nscH7Z0VPDw4aGRnBQ0oTGNljTV0r9+xMAHeE
	ZBIUDQfiqGAhDngKvW9RpkUmt2xl2oQDhAaS8/gX1D+hu2PzbiDNV88j
X-Gm-Gg: AZFdTZez6cXxp1b4YsLYq3wY6PacqM1R84QgOO/PH2G2XVBf8FnoUg2pwZKa/Js5mwj
	7DqflaKT1VcHK8Cd5GrblzmkTJrkPCvMFq7dmxxVG2RPeOfRgwrArYZ2f0zPIAGuQMkG0JzBi4p
	90TTXdT9fvTJtYXYcSHJluZkjeVrvzto00bhLlWpFyLrFgDMqJfk15TakMgm1Q220y0nyThpeTz
	UJUI5wIDlXQzXixcQ7Fc6Q+ImOWKNTviDWUZFkRNleVswxZ0x3u1uQhfYGAhhbVNNSuA/GcYIFG
	Ltl4m4hN8eC7sTR83ht2yjf09b3zE71N3A+taPX1u5omyNDPCuLc7fbpGlTV4DXs3axZPhx9vdN
	3c263ZyJrS4cWxnKAVR9inb/0cq+aUqlUAO1iS+LWgu+qLEvA/wJxAUdx6L2jmxEnD255a5LMk2
	dsQIh/mGHxKUHfRJ3wmTLaPYiErKb7B/dqRuWrQGoHNI4P5Dw4TtjDM8Z/giROPOhhWoq5bmZ3/
	kEVmaqBLe6oQoWi5oz3QvAFqxByLkXDpC5/F10QoojWXKeIPL+s0CbNvC/N4bwWVxw6re1MN3N5
	BWqEZF564RYn/cDMIWAIVGlocajF//KQs8JM/VfuzSPKTqOsc5CAGaZXSAo0bZFiK38qyzacYqb
	tugLV2HbBqVM6YOKZ5AXJ
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr7280914eec.25.1797251564757;
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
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
Subject: Re: [PATCH v2 08/11] accel/rocket: restore the NPU clock boot rate before powering the cores down
Date: Mon, 14 Dec 2026 12:32:27 +0000
Message-ID: <20261214123230.1896182-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-9-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-9-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043245_837943_331C7A08 
X-CRM114-Status: UNSURE (   7.18  )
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

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (report in reply to the cover): five governor cycles of raise,
drop and power-off with three processes, and rmmod at 800 MHz, all
ended on GPLL at 200 MHz with no reset. In those paths devfreq had
already brought the clock down before the last core suspended, so the
restore here found it at the boot rate; I couldn't make it do the
lowering itself. With another driver that didn't restore the rate, a
power-off at 400 MHz reset this board (in the cover reply). The
shutdown hook wasn't tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
