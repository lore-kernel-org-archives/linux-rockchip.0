Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC11606A32D
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 12:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLsPzkTF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=RykYl0jz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xDw3Y1XIKyK60ox9cMV+xrtXJrq/PJddDgI3FUaIeig=; b=iLsPzkTFOqXhtkgJvTne6WXPPe
	KgVpFttpTHYpWDlW7ziUUH6RDwMt//V8oCgGWJb0QBaIDWSLSngbeGmjauMqwOWbrA5bfQH3ibxAx
	Lvd2Trbve0hi2jtUYKqFKhL6hDrBcyZLUMWEJARf8f1v5ZG/gLppS+VJT8HbWM8w9vRjT12JfRA43
	gnvFx/1ozZOWj5T9qhGQU/ZgTQ2NfIcXjHCJMj7ECRbA044gUr/Ie+dVHl7DScKgZY8xpDQfcqjcR
	5zqVhXh4jlm2KKP7x+dtFy+OV2zCN5wA/Yrrzd69urFEqGhHBqoe5yCKkRyDByT8uTNVQBxH2u46y
	Jc+NrnXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzdT-00000000fLT-3D18;
	Fri, 11 Dec 2026 12:22:03 +0000
Received: from relay.yourmailgateway.de ([188.68.63.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzdP-00000000fKh-33R0
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 12:22:02 +0000
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jm7wx5nlvz6QVM;
	Fri, 11 Dec 2026 13:21:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796991713;
	bh=NIARvfK3irzZEpNxrFVTF5RpB92nM53d6kMHUVBQxx4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RykYl0jznrgFW2xtgZT0Apnwifo+N+4AjWrXbGGd7okbZaX+YwmSkaLc+9/7X4ZO8
	 NC6PaF0gymPARorxNqsGLgVHr/nDTnL32Uht3QGguXMjcN+VJGU2xu1/U8qftM0w4g
	 tCtTc1H7WRuqZNQjdhJA15DYF6viT/MbsYyzMtXHIOxYYN4ZCPW3+HtWH0pKb1sWZH
	 qg1mvUPNhUvLB/K3K6Jmaj1Le9zYxGY97zIM91mx5Byosoq9/OzH5x91Jnvey9IxKE
	 DsQwmPfBVl/oUt1VmqaY4FgvG7AiFZD3O2fe/1vGX3UhmOE4mwWcRPA1kRQLqihoZ1
	 B0hEHTVI6UPPg==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jm7wx4xxKz4y0M;
	Fri, 11 Dec 2026 13:21:53 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jm7wv6ZPpz8svJ;
	Fri, 11 Dec 2026 13:21:51 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 663265F791;
	Fri, 11 Dec 2026 13:21:26 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <3f537a73-0167-4343-a000-24eeb77c2890@leemhuis.info>
Date: Fri, 11 Dec 2026 13:21:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
To: "Sally A.haj" <sallysocial-int@yahoo.com>,
 Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org, Pavel Skripkin <paskripkin@gmail.com>
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
X-PPP-Message-ID: <179699168688.2547393.11830410467236300912@mxe9fb.netcup.net>
X-NC-CID: byNtbafttdMX0f+M1DgNTKSiBSQ8kGRBxgGGzKHi8ql4aARXzf8=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042200_256451_0A077B1B 
X-CRM114-Status: GOOD (  12.39  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 07:21, Sally A.haj wrote:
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

Not my area of expertise, but FWIW: Pavel (now CCed) submitted a fix for
128115b520c6, but that was not applied yet anywhere afaics -- and I'm
wondering if it might be related.

[PATCH] mfd/rk8xx: fix sleep during RCU read side critical section
https://lore.kernel.org/all/20261029192223.462367-1-paskripkin@gmail.com/

Ciao, Thorsten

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
> 
> Thanks,
> Sally


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
