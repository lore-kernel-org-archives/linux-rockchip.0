Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434B6606A330
	for <linux-rockchip@archiver.kernel.org>; Tue, 29 Dec 2026 07:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NW8AApZC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgJFOSLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S5qHthqa+YVW3XDwYVT+WDaXGOEnW5yi+FEiDP0Mk9Q=; b=NW8AApZCiuuoZHC4+RY3KMBt0m
	ECaJFVZ5g1rc7llj2HxKny3aS/hf5FwXgj4KuOjOltrRnmJAyITlAh66o8vlrWP77YvwljD5h37If
	Z5YTogP/Bdym4dKZwodrmiImvJM0gbSiNN/8EZW14VseCInkCmMU7w7dNoKXs9RPsAjdor3alpbnD
	5mvkZaLN/sxZzPFyYRVWavlHDjnORBYh8T7nm9qY6chsdfj2ub656+31+jIPjDijmbQvl01yjlAQ2
	sP50FW43gtR00L6WHgLqkNOA1xVOz9AjtaiiIW4I8dp8gKRQkPO7qYKNgq63J1u+4epX4UC2qwAbd
	WbeoSa7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCc-00000003V3p-0euU;
	Tue, 29 Dec 2026 07:00:58 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCZ-00000003V36-0xwV
	for linux-rockchip@lists.infradead.org;
	Tue, 29 Dec 2026 07:00:56 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b546061d58so7411549c88.1
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 23:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527654; x=1799132454; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=GgJFOSLiEu2mnm2/lBirPuHbaRV2RO7dRUcwariqcTrpgL8EfVbInxqsEeKOt/n45P
         E6H+4X61T7JTWKCMFHzaIldO6u/oAXEWyBhV6Bi1uNqQ6a4WUgqZlRv9vVjvnOAX68DK
         IUp3zaEryr+ap3FwZvmownt76ZYoMW1R+AT9lfyEsgCRdvKS32ygqJ1DVVDqH0oL0/xe
         +zTOauMdyPcjq2mZzlRqlVT4IWh4CyJM6U5LcL8EmzGiKEDyqbXppAGnDnrPzDNhjTo6
         2PLxV60XOtgIt5qjg+odzC/zysO+D07D0S4K13MISCYZCsMBmbzrbinQSw+thY68rTHe
         gD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527654; x=1799132454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=zO6RFW7mA6kFEUNJvdDCNQdy5RZMtmtsNjPhAV+Yu5fSqMvqR2jou1rgPc499C/485
         6EzjqtlGX4ASZeZi+b24Ly6m7k2GYTpwU4J3MF/YTf+z4twy8YF/4NN4pzr4+HC/ECWb
         Onl81HqhA8b6M7YOJSrRTJihbqnjy/F4LyiFr8KQnOEBRSIj7tCyKsjV14o0GkrUuq/4
         KFN2RGbsIAVIaj/VDK8/ZNH4WuN6PoSyf5N06q+GsalowU1BE/wREEV9hw2si61DnqzI
         ltdS9e+itxkAUa1UjxxqJ7wZvnObBxsQsDn4a3phfqAAhuVuuA8x/adoQTe9i6jS+LWi
         siwA==
X-Forwarded-Encrypted: i=1; AL+hErE9nfoyx6087pg89Be4iN+IhSBZgvsd5zLq/ajvIj5s4iDBKtOf0D4vaUCi1dWAnoMErwrlbOBhZbjFMi3DMQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGXPp2jRxi9P4fZ1pOSLx3UOzfq+b5/zjGhuYU5SoWl2m4HYHVQ
	7/Jjh9C9G7WPR23g37iIg3zhM8YbEqs3H9xbF2T+9HR5+kqDG0HCNfA1
X-Gm-Gg: AZFdTZfkcXYN7V+clskbqC/krKO8QlEonY3qtg6f6OaJTtN4gaf8vUVVXZeDtaDw7h0
	0ICEeKcgEIEzgpmnRFuq0wRysAyuTZ0f63jP19UBMfezKylN2bW16/60NN+Klnn6oihkHalOaF2
	kfqMAri3WqNmvIuPNy0qklw9KiadkyPvhhW7wO5nJJrNe9XzyAcdWtWOhBSQkPUr3gsoLRe9W6K
	HAwJvt6OgVuI+lVwTOdv9zEkKUTeqegOK2wj1LN34/rSUxTGQf3Jw+GsDG6PFbQrvHRLr9K12fy
	XAujl6hh15kGUc2BfDwWxh6YPLTkp2Yr832qsUQELexI+YwmS21y8vMfc/lcIGY0296q/1K42u6
	KzRXhZ152WFPHrbiomC1aj6SsT1WApveJqHljVEbPTrIiy3p86jDD3tKgqMa3tFCBPuiGHHQEEm
	u1RijnbdHfDMbbAsagpAxZLu2/JTHUwChQYQaUTkC4AYTdbDS/TMWAVQ3+w/7p298p91fkodwtX
	4/7ipQTo6fhiv+EbgpFdVl1tfy3DwRx1jidsE6eo6gBDoiLBOaqXbxKHxOylWHe1yzKWpQ4FbTJ
	06o2p0I5pB1yRGyIysyRqRF/A3hd0i+eN0P4wwK1eAtl2HaB5TTqHTEnHPumUE7VMiYu
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr22009562c88.27.1798527653847;
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:22 +0800
Message-ID: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_230055_273405_A61E87AB 
X-CRM114-Status: GOOD (  12.17  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Firefly-RK3399, power-off can bring the board straight back up.
Release the board's power-hold lines in a sleepable power-off
prepare handler before the final RK808 shutdown write.

Changes since v7
----------------

Sashiko pointed out that v7 could leave GPIO1_B5 asserted when
pwm-backlight never binds. The Firefly-RK3399 rev. 1.0 schematic [1]
labels B5 as PWR_HOLD, A1 as BL_EN and D0 as CPU_DET. B5 feeds the
power-enable circuit. D0 goes to the board MCU.

Patch 3 moves the backlight enable to A1. The PMIC owns D0 and B5
and releases them in that order, followed by one 200 ms delay.
This follows the BSP sequence. The minimum delay has not been
measured. Patch 2 is unchanged from v7.

Patch 1 now limits power-hold-delay-ms to a single value for the
whole sequence. The driver reads only one value. The v7 schema
also accepted arrays such as <200 50>.

Testing
-------

On the board I used a 7.4-rc3 kernel with the same RK8xx changes and
the installed Armbian DTB with only two properties changed. I moved
backlight enable to A1 and added B5 after D0 in power-hold-gpios.

I booted twice with DC connected and USB Type-C unplugged. With
pwm_backlight_driver_init blacklisted, pwm-backlight did not register.
In the other run it bound and owned A1, which read low. No panel was
attached. In both runs RK808 was bound and D0 and B5 were high outputs
owned by power-hold at 2, 10 and 20 seconds after init started.

Both runs logged the power-off request at 20 seconds. The work LED
stayed off and no spontaneous restart was observed before manually
cycling DC. The LED driver can turn the LED off before the PMIC
callbacks. I did not measure the rails or capture the final shutdown
over UART.

A separate run with the candidate DTB produced no usable samples.
The installed tree differs in its CPU regulator settings [2] and
SD supplies. I have not isolated the cause.

On arm64 QEMU virt, I tested the RK8xx and pwm-backlight drivers
with simulated GPIO, PWM and I2C providers. I used the GPIO and
delay properties from the compiled Firefly DTBs, with B5 initially
high. With pwm-backlight disabled or its probe deferred, v7 left B5
high at the simulated RK808 shutdown write.

With v8, D0 went low before B5 with the backlight driver disabled,
deferred or bound. Both GPIO writes ran with IRQs enabled. In nine
runs the interval from the B5 write to a lower priority prepare
handler was 203-216 ms in guest time. The final transfer used the
I2C adapter's atomic path with IRQs disabled.

On ec4bfec84a86 I built an arm64 Image with CONFIG_DEBUG_ATOMIC_SLEEP
enabled and the Firefly DTB. I also compiled the RK8xx core, I2C,
SPI and PWM backlight objects with W=1. The binding examples and
targeted checks on the Firefly DTB passed. For all seven bindings,
the new constraint rejects two delay values and accepts a single
value. A full check of the Firefly DTB reported the same USB2 PHY
diagnostics as the unmodified tree.

Claude Code and OpenAI Codex assisted with the schematic review,
patches, commit messages and test tooling.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
[2] https://lore.kernel.org/all/20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com/
v7 discussion at https://lore.kernel.org/all/20261217041427.926-1-yaozhonguwl@gmail.com/

base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
