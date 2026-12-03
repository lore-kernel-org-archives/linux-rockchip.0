Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3ED60A2627
	for <linux-rockchip@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GEKgikv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ek0CQc8E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5wwoid38Ouwm7tnQ+dwYNijqGWL0/k3UqoPXalsnHFM=; b=0GEKgikvsbDIa1J29nLRbm7ztl
	xNvSLUsS3tmjDgD6BPLnTJpoeVAwgoo1oZ1M7RvwSVYYEJpvR0n9tPq0Ab+HzsAkWvilC92tt0PGo
	fVogW+eJZSjE7RItuZbYQe0BEWkjOt0jg5/C/z4HkJ0nGFir+PaoajO6Fsq/4nB+z7Uf603rvDOC9
	wcFJxneeWPa+z8VAwJlwYQkl/nezopKNxD37udMiW9X6HYzCRinDPGNhipU/WTNF6musQv3WTcaN9
	kuUMPb8qk7HEyXZmiqCt19kM4UufRPiSgtB//ZJ7E+FOzPSH6/JyXPJvMt53OS8aLwJPLULnr2iOz
	LLXSc1tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I4-0000000F2uW-2b23;
	Thu, 03 Dec 2026 15:00:08 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I1-0000000F2qR-2HpY
	for linux-rockchip@lists.infradead.org;
	Thu, 03 Dec 2026 15:00:07 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386bd881d39so10479760eec.1
        for <linux-rockchip@lists.infradead.org>; Thu, 03 Dec 2026 07:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310004; x=1796914804; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
        b=Ek0CQc8E2qds5u0LhQbQH+eVayZzEY59BYNZ74Cr3N+iyzOGZMp6p9Uvzc38wzR0T4
         FNfbin01UzdID/r68Lf58u/Kx1WA+v1PxxB3wBjnwz6Y6M0fQc7HOO5D9bys8lt9eZWS
         lXidpRA2MSa8JWbZVmOFgPkjSFw/u92aXf3oMJPFCowqVY4dKzL5j2rJ1IO/lInUBKBh
         Q0bbefTpe7AYhUSn2HS3AwFB6c0FrjBNoRUSXMihM4XfCeD0yQ9xinasBfklUIk9Am10
         74aPyD/+nzL+pZy0PmCcom3x4ja4xaN30+fUFgG4YnD4mROupFXnBCCJdz5+c7JeUtHS
         Ng6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310004; x=1796914804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aAHlGH+k+4YJK0qEziWe3WoRgeqHa/IwDz84EHiGYb0=;
        b=0DJKDuLUxE38IP4VdJxcZh6zOK6EspfnWfQCkQkqtytPSrWC7r95kjmuBChrR0Ef6L
         zTlHE62ztFJyI57bmJ33l+Lb3mhEof9ESQm3O4ltbnhfZlfLFoQOmpTMUvNjGzHI1lB4
         G1VIsMn32DJuVnziMX5XF2FAOVlN2MJsiPn5fDoe20SP902Aeaekd9IhM67tzjbL4qn1
         1Y1NTN+p7EdQhtowhi0MowtDl0UtHTbVbEgHuyb2+Zh5Tpi6D0tmkpTQ1YhSb7AKg/QS
         TigntmUUXlHn6wwMHftT2sHvqHgIblY27El45OqzS7yvhkNP7rPHoBs6Z3nWIbxqs7ej
         Fc6g==
X-Forwarded-Encrypted: i=1; AL+hErGfDieA/W7hQg42gydNMaWgojLBInZOGOKhj0oz3fsO0vMF+jlOrWAAmqTC5wDwZvgjRQTvqRoAwIT/QWBr+g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9xPGOA6eypS0DtVb1wKXRQmg2Pqmy0JnN/mKS6WAk63tyeWgsS
	D6DmhKRmuNQLI9oJskEvhRhGgGje263ppH4YAzh3spoCak8b133lg3Dc
X-Gm-Gg: AZFdTZeHyqpw0o2u4hrY+85YIo5/FCFsqltTl4avIU98Du+7XNW3xZnXIFn9DHuBsHl
	jcVUr2vPyqoNSUugR/fcdXLawvQEYItolCHxWrfCRMYJbZEljmevxaW1C89BeT5jl6Rhf38cXYu
	vSmOA1lb+kpUiZUQl7DkcBk1qFRybcOlgr19qjvNsPtGk8A1waYnXJkkgrWYIEce/XJ6R9JTmJl
	dbNN5Go1s03CncruFNHeKWy0UZNDZ7rCTssCE7DDWxWOW4nYKEmkh9f63Dhume3tVn3GfRqEEv2
	1MIUBOwtJKQcBWXQYAdb97Lm8vxF3XHv4x9CdajIxyqladQAVrZzQPiynF+c9CGA24WVFy6rPr5
	1irvOQI/E8TOalN56daOa9tsezHlx39qb50uIOHJpjctMcRXikbjnDksgtBLDQSow9fLY5jek9W
	tllRk4hfWC/99f/+7TNW5FAuPUIz/pNV26s4M0ShEjJIr9wdpAFehJdaakZiAgDuLC3aOp/DMyS
	oHEQzTlKjflI8KkZKqOIZPiV9Al5KDas9cc4t06gie+R2B6qw2gXSUoD79+7GnQ4PrmUhtMrXyl
	MBAvEj5Wxt9tY3CbHwBoAhsapivEAyCo7ehtJZPK0PomNZqbVFa4NSD+C5/tLvNhGQ0NlyNe+9W
	g
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id 5a478bee46e88-385702587c5mr38737520eec.14.1796310003692;
        Thu, 03 Dec 2026 07:00:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm145568812eec.21.2026.12.03.07.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Simon Glass <sjg@chromium.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Thu,  3 Dec 2026 14:59:54 +0000
Message-ID: <20261203145959.700574-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260729133609.3465563-1-sjg@chromium.org>
References: <20260729133609.3465563-1-sjg@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_070005_591926_4B6087B1 
X-CRM114-Status: GOOD (  11.67  )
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Simon,

Heiko took the clock patches from this series in August, and your
RV1106 pinctrl series is in too, but I couldn't find a v4 of the rest
(the GRF compatibles, the dtsi and the Mini B) or a reply to Jonas's
review of patch 4. Are you planning a v4?

I'd like to help get it in. I have a Luckfox Pico Plus (RV1103: the
Mini B's SoC and SPI NAND, plus Ethernet) running mainline 7.3.7, with
U-Boot from your U-Boot series, booting from the NAND. Its device tree
started from Ondrej Jirman's, so I can't offer a Tested-by for your
dtsi yet; booting the board on v3 is my next step.

One thing we hit that applies to your dtsi as well: the timer node
lists only PPIs 13 and 14. Without the virtual timer, a 32-bit kernel
not in hyp mode takes the physical counter (CNTPCT) for its
clocksource, while the vDSO reads the virtual one (CNTVCT), and the
boot firmware here leaves CNTVOFF nonzero: on our board user space's
clock ran about 146 s from the kernel's. Listing PPIs 11 and 10 as well,
as the other Cortex-A7 Rockchip SoCs do, fixed it.

If you don't have time for a v4, would you mind if I carried the
remaining patches on, keeping your authorship, with Jonas's review and
the timer addressed? Either way I'm happy to test and review.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
