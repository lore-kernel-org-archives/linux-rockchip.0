Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EFF606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 19:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1kwSscfv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=VMQdhqoX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JyuoepAsw8+/l8AV50N8lOFPuWvmEcTSJbWnCUaDNT4=; b=1kwSscfvmMyTTcC52atDDaUQGO
	UbmvJXihQo7eC4oFcm7BIZjRtzSO5xUUou2jZXtwgH6PF6Us4GNyr9TvvgT1F+aiFhexMZwYVnRqZ
	wmTBt9YALvVUWvtXsBdjyr5+CI8GcwmUtx/0HmgqTCmQOsRmQ0YpDOre+uMiM6wIDBl0UvR61Z6xD
	O9ii2F8m/lzAHyECW9wFwFntLlN1rnyTUx7B8JF2OWUl7mTSw22PKDL/joqeaZXuzx0nIgn9EYOc2
	R2Vwf1D/NzIvmfFUrztV2r2IYD+61BSlSEJ1crqR0xV918dPYKa9pyV5beSsN0tBnGOafiJLSaEl1
	jhg1gZkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSwf-00000003XKb-0FTI;
	Sat, 12 Dec 2026 19:39:49 +0000
Received: from out-241.mta1.migadu.com ([2001:41d0:203:375::f1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSwa-00000003XJo-3lA4
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 19:39:47 +0000
X-Envelope-To: linux-rockchip@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Vlaq2CMZ9kawSH7KWXcqCkJic5jnmm2t5BmI5opoYs4=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797104382; v=1; x=1797709182;
 b=VMQdhqoXKTm+NP3wiVtAitNCoywH+JzjT5xf7B2JbWVAUbKFqofL6vnuVQdzj018Xu0gSsNf
 NVnxUWiiCneHs9OZo5fQ8DiM3H3Hu9ATmj0jc7XYy5cpRjz2vprbx3Mhu3i5NStxAXEBqnkIuRJ
 bOz+9hbo+HAT/FCPyqaTDpFVULINjfRRilNMx7CwJ+ZW5cL+DaqyaqqZU/QoQ3wwVMeuQ68PMvs
 pN6kx1FmQkidF68Ao51UZfxlUy2JavvS6sLhXpoh+BKpWHpbDoN5xYO7wMh1zJBzCvXQ3P48rdT
 YLCgnyIZOzg2EUnZsF/ApDOqEQBvjEQhfp62YXUAyQi1Q==
X-Envelope-To: linux-rockchip@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3e67b8941289efdc;
	Sat, 12 Dec 2026 19:39:42 +0000
X-Mizu-Trace-ID: 3e67b8941289efdc
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sat, 12 Dec 2026 20:39:41 +0100
Message-Id: <DNJ0C3RQWO8T.2U4KCRNB9VKHB@cknow-tech.com>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sally A.haj"
 <sallysocial-int@yahoo.com>, "Eric Anderson" <ejona86@gmail.com>, "Lee
 Jones" <lee@kernel.org>, "Heiko Stuebner" <heiko@sntech.de>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
 <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
 <DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tech.com>
In-Reply-To: <DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_113945_349292_CBBA8424 
X-CRM114-Status: UNSURE (   9.10  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 12, 2026 at 6:10 PM CET, Diederik de Haas wrote:
> On Sat Dec 12, 2026 at 3:27 PM CET, Diederik de Haas wrote:
>> On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
>>> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
>>> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
>>> completely.
>>>
>>> Symptoms:
>>> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>>>   display turns off.
>>> - However, the board remains partially powered: faint electrical/coil
>>>   noise is audible from the underside of the laptop, and leaving the
>>>   laptop powered off for 2-3 days drains the battery to 0% (observed
>>>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
>>> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>>>   completely (completely silent).
>>>
>>> Hardware & environment:
>>> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
>>> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
>>> controller)
>>> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
>>> - Boot: UEFI + GRUB (Debian forky/sid arm64)
>>> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
>>> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>>>
>>> Suspected commit:
>>> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>>>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
>>> phase")
>>>   (backported to 7.3.6 as 725b4ba6e592)
>>>
>>> In 7.3.5, rk808_power_off() was registered in
>>> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
>>> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
>>> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
>>> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
>>> to power off the RK808 rails on Pinebook Pro.
>>>
>>> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>>>
>>> Happy to test patches or collect additional debug output (e.g. console
>>> logs with `quiet` removed) if helpful.
>>
>> On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
>> with 7.4-rc1 (it actually uses more power then idle :-O)
>> On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
>> my board again. So that seems to confirm 128115b520c6 as the 'offending'
>> commit.
>
> Just did another test with 128115b520c6 restored and with this patch applied:
> https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com/
>
> That made poweroff succeed too.

I did similar tests on my NanoPC-T6 Plus (RK3588) and with either commit
128115b520c6 reverted or the above mentioned patch applied on top of 7.4-rc1,
my NanoPC-T6 Plus powers off properly again, which in turn means the 'power'
button at the side works again to power it back on. 

Cheers,
  Diederik

>> In case it matters: I'm NOT using (U)EFI on this board.


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
