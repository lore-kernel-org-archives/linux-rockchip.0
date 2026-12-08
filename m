Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3F8606A330
	for <linux-rockchip@archiver.kernel.org>; Tue,  8 Dec 2026 17:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=loLtY9VF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e85TZLmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8qdqXoABkcX7c3zL9gOLPTT71jqzJ13kOsCvTWbuwhs=; b=loLtY9VFL63FLdqfUHN3fIEIkA
	7b77OMa4QvUgZV1yBrLoAbadM2e7SF+Wz/Kzozu8LOqD79NrZMQ65mCfFuPiOLVhK2uXfDbb1xcZI
	MhEWN483Lf7hBgVjFOIiZx44Bx0o4sn/k4Agi1e/w8zRXCGTBdII9r6MxdooeDSdVEuFngvbDoOFP
	Iq6YZ8oLrU75kxMogNb4s360+NqhXCSdqaT0KJGBWCLGW+7xog6hzQhP8bFE+Z1s35Gy9q92gCmgw
	ZtNK1C/ty9TBhMwpiSnY/rMPwRtLL7zamLeHn8DMyn2buSkSsp4NupPFWn0ZQJZLModWK1T5ZxJKO
	8Gl1/PBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaybe-00000009lgo-36nO;
	Tue, 08 Dec 2026 17:03:58 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaybZ-00000009lg2-23ee
	for linux-rockchip@lists.infradead.org;
	Tue, 08 Dec 2026 17:03:57 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386bd881d39so8705285eec.1
        for <linux-rockchip@lists.infradead.org>; Tue, 08 Dec 2026 09:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749433; x=1797354233; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
        b=e85TZLmcljOZL+tLz2NnwQKzZaB5FxSQ7ccKSTCrH9gMs9xMp2ttYQvfYgwmLVPns2
         y2vNk4PpRziLjWL+ZxOOiFLfRUeJMoefK8d1aTqEgKKW+JJrY0e/97TsPwp0+oQT/q7M
         iKdWKA2OLsIeb8zhaRxVxsnxmbIg2JMQ71+A3p69UTkq922t0iS5yZaFu/l6oEDKzFGz
         6snzLNH9Atc5lRZ9WCk5306xgArZ/fqSh2Kwxf40iZucsEWbg6TQGgr64caS/Ktud24z
         dx4tZeIFFw1rL+7XG4K9PNHybWU/n4LE0S0qIcEvQLY5/G0nsiI0TJbxiPlcdL3Evk3K
         Y2rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749433; x=1797354233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
        b=pIWT0hf/Lcl6E4SZ0UyMsFo1W7MwGdBTbFEESxNGNkRGugWaxd/4Hs0aDox9Y/EVec
         LuN4WgxUU2SienyB/rtcwSEnmKwM8X+aOWA6WsoVsaq9HCm/SUoYpLRC9tML/nJ96rZS
         kIfrpF+ltOS796SPdSjH9xgYIv+vnl4hKS7EzbupEgDj83N6xU533mn9McRGn5FlJZKY
         TNmLOqwj7qSZaDcMUJvRymmExtBpRAmQOI/1efxlSQO+E+cZY81pURVgWtUyyQcs6CyL
         8wa2fUZrVdJMiQUGB1dNNaGGCrr3E+zdlbqDwmFMULJe/QL6On5xb4urgaG48ds/YxX5
         okdw==
X-Forwarded-Encrypted: i=1; AL+hErH4hdOnqgsqnWyak2EwvWhEXggNenOz9be4OVpkTBsAtXEF3K3mGgwYqSkz7rixTq9vbEN5z1jzkwiHTvK8Mg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/zP9s9wDy3GIgHZevdixJ9i6jmFRl1zLKXXTmgEEI9sR3X5m9J
	8iDl33d2WuyivaMgGX6OPkU1zYiHHDgHJARx3NQWMmOfphD/p5oQ6Pm+
X-Gm-Gg: AZFdTZdOCSRYshtUZOAU8TyFHkIz7uU7W3D5Q/inVvY/Vd8aU9bjNBtoEvYLb7eZKQD
	u2Xlh+Sf/JZw5E2H2wxA0JNPWZWPBHScVpQg+V9PcHV9tAmk+WSMKFmmWmn1N1erhjb49+MXh3Q
	KvMpujJN5z352kGL2bFpXzEh84X1iGladpLp3ylZTAIoHUE0k6rcyHfYOtMgQa8oexfuGA38SvK
	paPycIP1htLEbsWeAU2qGZb1V9ECDva+DnldNZX+q6c0SPC8TvEqsl9bWsxqUIK5frfH+zMYUzh
	tHAeSuxur5FTOf/F+Cicdeuh3Y2ut/9ogoWgzewk9VDs9uby6To4H2ghWwOHrlM2gb6QAmMnJUi
	C6/+nh3lOdsK0/bRz7Uu8cEPp/6t09rXah0KvxNmBU4j6SKndvRiEW376TO3TwOOdyYMb4OrpIO
	oRaPY02190/ikZPnjCZRrVTqqe2t8RhpPdfocGEYmttIu435aWWNqMS2LmZsCPK+m/z9BU322sO
	oALgKQ1S6ti3hfFE8WJxGhsHuBrFdvGNlZtm+B/6I562mdilIvZMCJv4FVnIMxkXS5GSJ6Ppq+J
	a8GD/jMKXGHw+p48A6blv8pEYJFmwdlvnDQJnjWRLh+ue7yfbK/QGNCKQVtcSzz9s1quHqi6n/E
	=
X-Received: by 2002:a05:7301:da86:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389bc5e784dmr81642eec.38.1796749432745;
        Tue, 08 Dec 2026 09:03:52 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm58512514eec.28.2026.12.08.09.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:03:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 17:03:47 +0000
Message-ID: <20261208170348.1280760-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com> <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_090353_554392_24D7FDCC 
X-CRM114-Status: UNSURE (   7.05  )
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

Hi Angelo,

Thanks, that helps a lot. v4 is out:

https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

I tested it on a Mini B from RAM with the root on the microSD card, so
booting from the SPI NAND and the Mini A setup are the two cases I
haven't covered; your Tested-by on those would be very welcome. Note
the NAND partitions in the Mini B dts are those of Simon's U-Boot
series, which matches your setup.

For the timer: with v4 the kernel should say "arch_timer: cp15 timer
running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
clock (date, clock_gettime()) can then drift away from the kernel's
when the firmware leaves CNTVOFF nonzero.

Looking forward to the Mini A patches.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
