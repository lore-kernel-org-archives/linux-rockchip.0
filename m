Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB5B606A31D
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 05:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UnLHlmcg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xb5Bzc29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Message-ID:Date:
	Mime-Version:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=50W9op8zLcBTpwkF+Aj8jmF+qZfK99BoH/Y6cU84X7c=; b=UnLHlmcgeQlOr8vbm9ObDRkLS6
	zamRdRuxqmJCir9J6r2/PFQIWaQs7ST16ahWOJvEmg6HqqPoUwXRr/zC+QfxK2Efy4SFOQD+Kmh+C
	IpMC50Khb8qOllbcwnd1GWn/xWg+50iy10gK8Gurlr37t795oQLanLdJwZ9w0LPvvEMt7JqJmEHjn
	inWnbnzLJMIiKbT2kTNDOIJY7BuDQvsauQJZ0oFoiL/Vmo5XPD5ESu1URZuDGxXWPRkS/D6+VySrc
	qzizgRBhjIki2+ywOXtEnkgTLIuoWVrASjh0CJTW2SYLOn0LKMGHdG1SM4HP1S3YWWVIrHvxtBtbB
	IoaBGTNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQvP-00000001G9d-2Aeg;
	Fri, 18 Dec 2026 05:54:39 +0000
Received: from out162-62-57-64.mail.qq.com ([162.62.57.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQvI-00000001G5i-18gq;
	Fri, 18 Dec 2026 05:54:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797573261; bh=TdtF/RGcu4u+CamlfX5O6c3wkAIbJLzFTmLOL1WjL44=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=Xb5Bzc29pTOYc4VWdtLqQRl9xAbmj7a842VCsn48gOhz/URSOLuV5/8W5EfTq9FYI
	 7ZU+CjDjrxZGIv3yGQnZiflEgcjZpbHL8OWH/zCJ2VxcvHF05QitkkCqrLVg5u/DeY
	 0cCcD/46SUfhPK0Pz7Ygz39u6e9WZQifKj7bLBOY=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-XMAILINFO: NirymN0fup0HQQbkUdFgeW5FDv01dSBRzTrf7y+3ABgvWTGp0833AmEekZ4tdo
	 K4EI8cYRaDcqcLcQA/iD+P1egOTnYIBDC1k5NKRZOvSi5JIINHO12zz1qsZhr2M9w0KJfV5HpcA1T
	 SuaIfBNPX3cQNpvv+d/C8xnmP2XsK6YWqw1xWIABSUkI6XUKThP4Kdf0rA/PIV4Y/jl8V+aLXp6O6
	 qJ1413PMc+QYteRZnkRh3wv6jX0lqUumlsy6TxiEx1aqBLRcfWYBkGS6inrMphdgyNgexU6mpCDNH
	 8puTLo6/2zBQqGNfnvH9mgQFY1JjIkXrOKWBFMXG2psSdeb4uYGJ0HHAbQaMiAoh4AmBdT+HFRbyM
	 G37qvGO8YDqUx15Vls6F0XZrWkFdJWEK3L0Zmw42uXWmNYQVXjVxlMrpZq2PiK+FXbXJEog55Ip0j
	 i8lvPTn3yPucwQovdoOU3Kx2Q7EmMbq5KmYgPlQhHN8SFo/qa9964l+KGID2uuYp3CxLiUgbDtNkp
	 aYsmEKsNaVF8DvnC/zP0VrXS6dPFnnHPxAtcfQIwTMq2HXrmV8RTb3gMJQNWu92AKW+DfK7dmwWQn
	 Hm4K8cT882iiE+SLVJ8U/QpxRYn+JdNhiYdFl+r7BWQ3KPp/zX7Wsqt2gkH2rmv691DaC0YrPWm84
	 m4iuYGpbUDxA/zqnkubN+M4ai0AXuDdJppujCUquSN/pp4XqHLl6qXgQwTTpHoqiPPsZaFJEHOdQZ
	 s7Ve/PE5QhzgJZlbHqZQp+kqGlhqqhxwpa9wryLP0TaH3ZNP1FA9a4S1Ne1xdtFMSIrhULbX6IChp
	 BE2DPNvo+uuWlWMpgD7Mf3LfkyjQhU9Z2TmJcRwf2hlIkNE4CEpX6RgKxfS1XobArHqtEU8adLCyb
	 fwJtvtoiUB+FvndGbibv9jWwxxr8ZNBrW8mMhSYedrDbXOWFr04ixk44yzGkcuuQIYRfRPkvpn8/P
	 dLJCqoRkoKHDopVikkHWwqo5jaaHefePC/dZaLAkjFvux8Cm2SHG0FuwhVPoQ93WeowOUPPxhREvi
	 9CHdOaBSYPWTKSEnghF3RPxGRgA==
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzYXNoaWtv?=" <netdev-bot+sashiko@kernel.org>
Cc: "=?utf-8?B?bWts?=" <mkl@pengutronix.de>, "=?utf-8?B?a2VybmVs?=" <kernel@pengutronix.de>, "=?utf-8?B?bWFpbGhvbA==?=" <mailhol@kernel.org>, "=?utf-8?B?aGVpa28=?=" <heiko@sntech.de>, "=?utf-8?B?c29ja2V0Y2Fu?=" <socketcan@hartkopp.net>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?aG9ybXM=?=" <horms@kernel.org>, "=?utf-8?B?Y29yYmV0?=" <corbet@lwn.net>, "=?utf-8?B?c2toYW4=?=" <skhan@linuxfoundation.org>, "=?utf-8?B?cmR1bmxhcA==?=" <rdunlap@infradead.org>, "=?utf-8?B?d2c=?=" <wg@grandegger.com>, "=?utf-8?B?bGludXgtY2Fu?=" <linux-can@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bGludXgtZG9j?=" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH RESEND net v10 05/10] can: rockchip_canfd: cancel bus-off restart before closing the device
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 18 Dec 2026 13:54:18 +0800
X-Priority: 3
Message-ID: <tencent_B76424808F2C05EC200AF8993581D01CCA0A@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
	<179753141057.3144.3651399345083771000@kernel.org>
In-Reply-To: <179753141057.3144.3651399345083771000@kernel.org>
X-QQ-mid: xmsezb41-0t1797573258tzm9i1ve8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_215434_734325_DB45D358 
X-CRM114-Status: GOOD (  10.39  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_EXCESS_BASE64,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. It
> showed up while looking at the restart path. Can the bus-off restart
> re-initialise the timestamp delayed_work while it is still armed?

Yes, at 05/10 a running timestamp worker can rearm itself after
cancel_delayed_work() returns. A restart can then reinitialize work
that is still pending.

07/10 moves INIT_DELAYED_WORK() to probe and drains the worker before
restart reinitializes the timecounter. 09/10 clears timestamp_active
under the same lock the worker takes to read the counter. It then
calls disable_delayed_work() to prevent the worker from rearming
itself across bus-off.

That covers the restart race in the full series.

Best regards,
Cunhao Lu
_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
