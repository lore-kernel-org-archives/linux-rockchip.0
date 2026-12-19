Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A070F606A32F
	for <linux-rockchip@archiver.kernel.org>; Sat, 19 Dec 2026 16:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yf3HSD9y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knPHzLSx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Wp/293ugQuNfoTxJn6P6w01vdro62wB/xyH7W0F83E=; b=Yf3HSD9yYXNIkRNnpMRbFBH2Vl
	51yO+850c/DqnIz4wcy4Yr1vBfAOUGbQBU56vGErZXF2ZORSHsylom2Wl/ScBbWRVa7ysenzpeUkR
	zgtw5LHo4zvkA+Pq7hzfRAHdqQeML0d2e/rb5lFYyBmgDvAZ2nPTkJz8a9a7S8yL05qciSjSQR7Vm
	1/+wcDtgOboHrMLvD2iZ85cn8wyG3l59rGQmCSD+/E69XzX7AIKxlFdTi2ydfSL09W24ugeBbkayM
	Q+y5+F0QusIm4HBk0ss8a9x8qPsBaRPjxFGvEiAgm90gcU67zGSVjJ47O8nBWje+XnKEEIN5AKE/S
	macAsZSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewxE-000000056Ra-1uRi;
	Sat, 19 Dec 2026 16:06:40 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewwt-000000056K8-1fCN
	for linux-rockchip@lists.infradead.org;
	Sat, 19 Dec 2026 16:06:21 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-387486ad5abso5105502eec.0
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696378; x=1798301178; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=knPHzLSx84OHUQSjQDmFsNYNCFFwZ1E7Wsnro1q5+MoLbE+DHAFBFeuSo8SQtJzQJC
         1oJdJ6NQ2FnwQwUqonxo76ahItiW+ySoqvJrlN2zbLevKYz4ZzeTvYCrPXu6ISXogGxP
         8DZlljL3j82SawWQsF0M8h9PDGd9YL7KWg7dqgkwFh1ni1Gtu9T0NrKVISPhs0F86Cvg
         9eK3LTIOUjNdyyLZHnIK4oQ7bWp+iCCX/FjxJX9m7A9fYqG3rxKj11rUpOUIVLcxfN9p
         Jo8lmoMMJdRKxf0dXu0KTdEpJhVjGv4wv42E+4Ejh/JkQ4sEFK6lHxHp9oQSw7Kv0x65
         duFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696378; x=1798301178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=Xu5XYMv4x0JRK6EbOt2qGsS89SzzE0/4g+a3hYUVc7zCCzE2wJF5AyzOxLLZATWuLo
         2MlvgTYMmpq3kbot7AOz9OSZwAEELIwUzE/TtyLxgjiwnBdz/31RNC0ou2k8OSTnx2uk
         OMQDb4Jip28J/jDiTEGMAj/2MbIF/I+x+pLvksLq9ApDBpFO7xUO5ry3BARZ17sh1WMA
         Lrkng/3GcG85JTYnoTANHyYwiL9kPEJSfl2Ky/M98DgNzwBlwYA+13AlIu90Pnuwwep5
         CsZsDn4u5fqMFTtkYPEYhK4mO5bgx8wdejRtu8KXYJkK8HW6HuXennyReAllt3AAVHuz
         tddA==
X-Forwarded-Encrypted: i=1; AL+hErEu4FEH5vr7jjMGks+rTfseL2bWuaDMUg8kINtxnZzqYceUGjTikZN861sYwJlVK2xqkkBxqzT71sts4JlmxA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH3+ociEVd+fnowEBvT+S7qe4r+yGQmjrpgy/47wzLDGUx10XZX
	pooKkweJX/EgXD//0F1Q4SivFqRnc4O8bkbPQpIvBVgh4QLnAcBsGlB+
X-Gm-Gg: AZFdTZcOBUVFkZQYC1HQa7Dy4iaHyPkzsLLvEmSZ4U63vYwxtoOY2iaybwTUKxl5b4l
	l1A2FWyaI2Ok+Lpmup4920JuCO37ZH0tODK5MiObW3eL2EWFXtX//wCxful+xaW3hzWDQCGvsyM
	wenSgb6OlxOz9Qn9EKwbmsy5kzENRwizvCNkqR0bA3pGPkE3jHxI4cJ1QQAFZc8HMoLzw9aB5Ee
	p8uGVdnxy/wnvTajE9kifwBDVTa3joRDO4DnCXdY/j3Q3eBM3UKDpYAxtXwWqRtOCF6v98pR7a8
	N8kVwVKSK5kaodtyzIrIPvglJGDDuhjUMV/dYEpg5s9CGn1jGwhZ+oTQR/29qDq0VdEJULvU8v3
	lvo+UWGhecvwzcXa1Gzr4beW3+Iv29KpNvwC5xFgJSsFQYMVhDvlTKEAdZ9Poa8KIQqFJexVEAa
	vsYCD2v3MYI3liHzi+zRJfyQwk6Kjd19OSXqA75BJpbbzY4KFtHJw2EPdXg+bjTGH4+UDqDZ6eW
	3KfqiQC/HYeJcUMlCxaH09xdFhfFoblUrEGUqvEkklMqCqgxwWihLUIs9KqvBheY6I0ERB+Tg3T
	m2X1bGCH813PKNfdVrc7V5rQrKqTi5GeBEgmUhj3POxGIA0YeJ/B+NKzZzlgFMZ8BiqkVjl73iv
	gCOlC8HYYcaUgSVVoVuMw
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr2992400eec.2.1797696378156;
        Sat, 19 Dec 2026 08:06:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] Suspend-to-RAM fixes for RK3588 + SPI-connected RK806 PMIC, enable PMIC sleep on RK3588 Tiger
Date: Sat, 19 Dec 2026 16:05:48 +0000
Message-ID: <20261219160550.2496966-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_080619_635066_6F955609 
X-CRM114-Status: GOOD (  20.03  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jakob,

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Patches 1-3 apply to all boards with an RK806 PMIC
> connected via SPI, which includes most RK3588 boards.

Results from another such board: the YourLand CodeBook, an RK3588
laptop with two RK806s on SPI (its device tree is in review on
linux-rockchip). v7.4-rc6 plus the board's DT and driver patches, with
patches 1-3, Sebastian's dw-rockchip system PM v9 and inno-usb2 v5;
mainline U-Boot v2027.01-rc4 plus board patches; upstream TF-A
v2.16.0, no Rockchip BL31. For the NVMe, the PCIe SMMU is disabled in
the DT and the kernel runs with pcie_aspm=off.

With `rtcwake -m mem -s 180`, 5 of 5 cycles slept about 2.5 min each
and were woken by the RTC (HYM8563), the NVMe came back every time; the
power key wakes it as well, and its press is reported after resume
without "Failed to ack" or "Failed to read IRQ status". CPUs 4-7 were
offline for these runs, see below. Tested-by sent on 2/4 and 3/4.
Resumes also log "xHC error in resume, USBSTS 0x401, Reinit" for one
idle xHCI controller, which I don't think is related.

No tag on patch 1: the power key does wake the board, but
/sys/power/pm_wakeup_irq stays empty after it. Mainline BL31 enables
every GPIO0 interrupt as a wake source (WAKEUP_GPIO0_INT_EN), and the
RK806 interrupt is on GPIO0, so the key wakes the SoC whether or not
Linux armed it; these runs don't show anything about patch 1. Happy to
test its v2.

> 1) Upstream TF-A does not complete suspend-to-RAM on this board yet, so the
> tests used Rockchip's BL31 (rkbin v1.47), configured through a small
> out-of-tree driver. The plan is to get suspend working in TF-A instead.

Upstream TF-A v2.16.0 does complete it here, with one catch. Since
d2d6928641 ("feat(rk3588): report actual measured PVTPLL clocks", in
v2.15.0 and later) the SCMI CPU clocks return the measured PVTPLL rate,
which is never on the OPP table. At resume, the first A76 CPU (CPU4
here) starts its cpufreq policy again before the SPI controller has
resumed; the cpufreq core's initial-frequency check (cpufreq-dt sets
CPUFREQ_NEED_INITIAL_FREQ_CHECK) moves it to a table rate, which needs
the RK806, and fails:

  CPU4: Booted secondary processor 0x0000000400 [0x414fd0b0]
  rk8xx-spi spi2.1: Attempted to sync while suspend
  cpu cpu4: _set_opp_voltage: failed to set voltage (725000 725000 1000000 mV): -108
  cpu cpu4: Failed to set regulator voltages: -108
  cpufreq: __target_index: Failed to change cpu frequency: -108
  kernel BUG at drivers/cpufreq/cpufreq.c:1536!

Taking CPUs 4-7 offline before the suspend avoids it. With the four
CPU/DSU get_rate hunks of d2d6928641 reverted, 6 of 6 cycles resumed
with all CPUs online. Reported to TF-A:
https://github.com/TrustedFirmware-A/trusted-firmware-a/issues/203

The warning is the SPI core's check for a suspended controller, and the
CPUs come back before the noirq resume phase, so I'd expect your
spi-rockchip runtime PM change not to cover this case (not tried).

> 3) The GPU and NPU domain supplies were kept always-on. genpd powers
> these domains on in the noirq resume phase, when their regulators (on
> I2C/SPI) cannot be reached yet. I'm not sure what to do here, yet.

Same here: four "spi_master spi2: Failed to power device: -13" at every
resume, with this stack:

  genpd_resume_noirq -> rockchip_pd_power_on -> regulator_enable
  -> regulator_balance_voltage -> rk8xx_is_enabled_wmsk_regmap
  -> regmap_read -> rk806_spi_bus_read -> __spi_sync

The reads come from regulator_balance_voltage(), which the regulator
core runs on every enable of a coupled regulator. Here that is
vdd_gpu_s0, coupled with vdd_gpu_mem_s0, both already
regulator-always-on, so always-on alone doesn't avoid them; vdd_npu_s0
(always-on, not coupled) shouldn't reach the bus at all, from my
reading of the code. Nothing breaks here; the GPU renders after resume.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
