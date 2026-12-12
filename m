Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD92606A31D
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 14:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oy9IbH7l;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=c7ZbD+Q8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:Subject:Cc:
	To:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rIKDVH4x2e5BiRSm0B/pF0CE3N0/JshVoXIOghxVAZc=; b=Oy9IbH7ldMrwRKeLrEInDIlDD7
	uoW21VjHlTxOShJ+GU3I34L1hH/udSmsEx8bS4ZaPTa7jP0h0b8k4vg88hD/20ZApKJcx4VPQ5ZC7
	8pMnZ9lpJ8oJmZGSDkvedL5ur9YQXHxhp7SvzJzpb8vLzYnaJx2zrjhRA10hWmChA8BD8zLTzrjdg
	fx0gZnf/ZkrDtU0R5QRrwD5lKfHfl0lN74R/5ppemVQ07IEAzgyiYHm0R+jbIFaqHrtvD4VNaz7C/
	JVVsWEB+d4SiU4KihtPgpBQorYuJukhXoAiNneNb6jouc6obZBRhNsO7VZ6hZb192JEjk5XsJalPY
	y/P340NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO4x-00000003Awe-0fLZ;
	Sat, 12 Dec 2026 14:28:03 +0000
Received: from out-115.mta0.migadu.com ([2001:41d0:1004:224b::73] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO4u-00000003Avy-09rz
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 14:28:02 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=FvExjAh/OEdOnHt0/dwJT2K9luwXGRbqX0ZiPSu0GrY=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797085674; v=1; x=1797690474;
 b=c7ZbD+Q8c2VJbVojxi8X/ZrcmJL21QWM9mOUtpcub3z1E5l59K0beZ6wP8w9KmGiYeYr/vGH
 wFmSWakU97iELEPQZywsoPuWyPZHfzh7M/o+8mKKggSrSnjlV3KCMvTbi/D7YkwiP7miGocKD/k
 9e+ziKF43tuchcAxwmNQdCCWktyE4PdL8vjtFNg48TswXFUGqTkHu1XuCvV6RfYLEjr6yHmEp9K
 vjp8/j6ntz07UAnyESBRpzpMdXvWOL5m7DVp6tShczr4AsUriTduiywdGwyQHG1lfux4Zn8E+rB
 U1ltRTYI3N8evDTQaPrqxBjyJ4T3vXIxt6kZyEfpAQJKg==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 03507c364a4b3dd6;
	Sat, 12 Dec 2026 14:27:54 +0000
X-Mizu-Trace-ID: 03507c364a4b3dd6
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sat, 12 Dec 2026 15:27:53 +0100
Message-Id: <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
To: "Sally A.haj" <sallysocial-int@yahoo.com>, "Eric Anderson"
 <ejona86@gmail.com>, "Lee Jones" <lee@kernel.org>, "Heiko Stuebner"
 <heiko@sntech.de>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_062800_700857_7C212A6C 
X-CRM114-Status: GOOD (  10.65  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
> Hi,
>
> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
> completely.
>
> Symptoms:
> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>   display turns off.
> - However, the board remains partially powered: faint electrical/coil
>   noise is audible from the underside of the laptop, and leaving the
>   laptop powered off for 2-3 days drains the battery to 0% (observed
>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>   completely (completely silent).
>
> Hardware & environment:
> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
> controller)
> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> - Boot: UEFI + GRUB (Debian forky/sid arm64)
> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>
> Suspected commit:
> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
> phase")
>   (backported to 7.3.6 as 725b4ba6e592)
>
> In 7.3.5, rk808_power_off() was registered in
> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
> to power off the RK808 rails on Pinebook Pro.
>
> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>
> Happy to test patches or collect additional debug output (e.g. console
> logs with `quiet` removed) if helpful.

On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
with 7.4-rc1 (it actually uses more power then idle :-O)
On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
my board again. So that seems to confirm 128115b520c6 as the 'offending'
commit.

In case it matters: I'm NOT using (U)EFI on this board.

Cheers,
  Diederik

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
