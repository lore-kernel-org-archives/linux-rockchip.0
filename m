Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC443606A698
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RuEXLJ9X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jk03Aa6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MMKpJypbYGw/L1H493QrhTo5NXK8NHD9kk3PHxmpCqo=; b=RuEXLJ9XFBiEOOBYEFcTm7bKQK
	j82nIjTlUbG2aI9USZt+DsggvmMlnIG6ZoqAdbsFAL8Q3UMwkFNG0nu7LV9I8BEzZ+otRC/AutEVa
	wnvlnRTVxTaGhQGDQzjOw4Dyoz4BGz4yrNiWt38fp1th6E4s5bMy/+iHHnShMf8pGwar7ByPqKofn
	eU7r+dd1t7CWKSikQ6OvWRpkuxPlubgfDvBch/Jl45RkmawQL2QZ82kcNQxig6XIebsP/G+JwpUpu
	1e1i6Ra39FcTRoW/n9pH7WFytQjw4sbACdutQTVsNRJD020CfeYHdtlt9OXM051vOF7AXn5x02FLO
	O4RCFP8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EV-00000007UCn-1Y2h;
	Mon, 14 Dec 2026 12:32:47 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ES-00000007UAt-2GiI
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:46 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386bd881d39so7095045eec.1
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 04:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251564; x=1797856364; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
        b=Jk03Aa6IVhZTK8AiWfKqrO+AFiRZocNQjW59pEwTnhc61uj4NlOjqzTK55K5dMATOZ
         /fr6Qagax3yP8bvLSLYhZ17+DFsBepISuB7Z+rYnFtBMxDaqj0Or9ENPyDQw40bX7uPz
         dAKY/GONpW8Iei/x3MtXrJBGHvjq0m7iYBoRwSs2jp/XzneHHVl6uJL/IufVjr50mHOS
         EgMcO8jzedUZ22jKNFSd8JvL5XFOY6DJJSs7UqmWSxgFKPTU8R/2UHVsc+hcmgJKwFTF
         4Mp2chGEW9l+trjBkPXZVE/1Dxypp5gyXYzm2xLTjFthNizNMCYFMOR4s7yalmy0d72B
         nCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251564; x=1797856364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
        b=awGJ7yRwyBzkDM3l1LDDwYL/YPLatN03FO6lsed+wXMjrRwHDBVX6VS0s5eFpIzm9m
         X6cJG9W+O+u8XNqgePdj38iZVNndfYYK2h62/RjrUviNqJx1+V9EuE2woXDJsr16+/2M
         /3BrWBOtk9QwgJ2Cc+ccbymjdweXd7w+q3k3TQYVMjHR7AHVuVEx5NfpIMGbabzrDSzB
         LLV1mluFmKh+R5Dh1Q8MMmUag6VXGHJkCAfeowi7xMtKb7xjWhtJ6H/eckEiPBmNmOiI
         4vBeLivBYGLXsmIsMJT+lzoNM+S2A2spybIc4N0qhlX4VdCHqNwGsv74/eL1KdPH1Suk
         +wVQ==
X-Forwarded-Encrypted: i=1; AL+hErEiHqqNvgTwLPa9JZl049gW0Qn0seFCsOpixn8SaJ+0flgIUJ034Ol5+lLDIPuX0HGrJtphP+Hg8aGEAhXDDA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGXfESTjP9M0oRoMr5eROuEcJlcv9EHw+xJA0ozCpudwpXMWVhY
	smIiMBKEQP1KT1qPVSBxEazRnoQWOBDQdlQTMLIyfWDihPB4r74t4NMx
X-Gm-Gg: AZFdTZfAseJYgNBibzrXdt7V7jJgTRnib8I20OSlSrtFCIEAhr4P2WGJMyLznad8rd9
	lzILXF5WqPT3SsD+/awqJzdQnUptJM1z7hTjjSGCiJ9woDf3SePh1rXjRtvB6KGaFKGG0WzavXj
	rXLFh2cMwoeVvw9cj5CSAx1WjQDtpIocEjjFqs/gkk9kwqA6wtjbAnIcQzvIVHDtgwSz7o4BjWi
	lupb2Sw5njcz8n2ndmyWusVB1+rDhi91gKv5bmxd1CBPL5fK9M1d1Z75xUlpD0lUMyavLXpgXpb
	/kwIBXOA3Yht5p3CBbv+sTlVLmhjEsWu8qkyZPc+lxnYuA3FyAZWoOGr9vprNm8RdV1cdyU2xIl
	TIe18g1/NnB5mZpNJrkaAkQDoT2dedWM+KR6jdXi66fB1UrS8eFZo0JxbEDWY+drZDfvkO+JO3f
	LqwhjwO4c17JvuVmDntZykNApImRcTF6R9Vw+/1eBUuY/kpYRWeuszWiU6yFAK0UJkFijzfUMWV
	IyOPRN2XjcVYbn2cqNUJhOsVwtG9Ew90iU01We8tMznOxBAQ9NsSM5cgukUVOEPaRivUZZ3T+bg
	Y8Yk4IAOZBblEraiALAFUWVrAGvJbjJ9h/5o0MGuMMP6zX6QakGgr5/fNsdNijbaXEoQE0z/W5o
	=
X-Received: by 2002:a05:7300:8cac:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-389fc95355emr7129485eec.26.1797251563295;
        Mon, 14 Dec 2026 04:32:43 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:42 -0800 (PST)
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
Subject: Re: [PATCH v2 00/11] accel/rocket: DVFS for the RK3588 NPU
Date: Mon, 14 Dec 2026 12:32:26 +0000
Message-ID: <20261214123230.1896182-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-1-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043244_603435_C6F696F0 
X-CRM114-Status: GOOD (  16.99  )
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

Hi Igor,

I ran the series on an RK3588 laptop (YourLand CodeBook, all three NPU
cores enabled, vdd_npu_s0 on an RK806) with mainline TF-A v2.16.0 as
BL31. Tested-by tags go in replies to 7, 8 and 9, the patches whose
behaviour the runs below cover; details here, with data for your Q2
and Q3.

Base: v7.4-rc6 (292ac9b693fa), where 1, 2, 3 and 5 are already in, in
some form. 4 and 9 needed hunks moved by hand, as rocket moved under
them since drm-misc-next 8ef59ee79407:

- 4: rocket_open() now calls rocket_vm_create() (was the IOMMU domain);
  the probe error path keeps devres_release_group(); rocket_job_open()
  already keeps its list in rocket_priv->scheds and frees it on close,
  so the n < 2 kfree() was dropped. Not exercised beyond rmmod and
  insmod, so no tag on it.
- 9: rocket_devfreq_record_idle() in rocket_job_handle_irq() went under
  job_lock, after the stop that now sits there, and in rocket_reset()
  before iommu_detach_group().

The rest applied as posted, rocket built as a module. On top, for this
board only, I deleted the 900 MHz and 1 GHz OPPs: a laptop's cooling,
and 750 mV is what the rail ran at before the series.

User space: Mesa 26.3.1 Teflon, LiteRT 2.4.1, MobileNetV1 quant 224
(Grace Hopper) and SSDLite MobileDet (COCO, QAT), one process; times
are the median per inference. The CRU selector (CLKSEL_CON74 bit 0)
read through /dev/mem in the middle of each run, as in your cover.

Pinned OPPs (userspace governor):

  OPP       CLKSEL_CON74  vdd_npu_s0  MobileNetV1  MobileDet
  200 MHz   GPLL          700 mV      13.46 ms     39.06 ms
  400 MHz   PVTPLL        700 mV       8.47 ms     24.99 ms
  600 MHz   PVTPLL        700 mV       7.20 ms     21.68 ms
  800 MHz   PVTPLL        750 mV       6.79 ms     20.37 ms

The same top class (military uniform, 230/255) and the same 12
detections above 0.5 at every OPP.

simple_ondemand:

- Three processes, 5 bursts of 3 x 800 inferences: 600-800 MHz on the
  PVTPLL within 3 s, all three cores active, about 7.5 ms per
  inference each (some 395 a second together); idle, back to 200 MHz
  on GPLL at 700 mV with all three cores runtime-suspended; then up
  again. Five full cycles, same output, no SError, no reset.
- One process, 10 bursts of 1000 MobileNet inferences: it stayed at
  200 MHz throughout, while your cover had one client at 232 a second
  under the governor. On Q2, maybe the reason: here one process's
  jobs alternate between two cores (12943 and 12900 interrupts on
  cores 0 and 1 over 600 inferences, none on core 2), so with the
  maximum over the cores each one shows about half of what the NPU
  does. That's inferred: this build has no dynamic debug, so I
  couldn't read the busy ratio devfreq saw.
- rmmod with the clock pinned at 800 MHz and the cores active: clean,
  CON74 back on GPLL, scmi_clk_npu 200 MHz, 700 mV. insmod again binds
  all three cores and runs at 200 MHz.

Nothing from the kernel in any of it, and the board's serial console
logged no reset. The cooling device registers (devfreq-fdab0000.npu);
the NPU zone read 31.5 C after the pinned runs (trips not checked).

Two observations from before the series, with Rockchip's NPU driver
(an out-of-tree port) on the same board and firmware:

- On Q3: with no driver bound, scmi_clk_npu reads 750 MHz at boot on
  this firmware, not GPLL's 198 MHz, so here the firmware leaves the
  NPU on the PVTPLL. That driver, asked for 800 MHz from the DT (read
  back 750 MHz), reset the board at insmod, with nothing in the
  journal (no console captured that day). Rocket powers the islands
  after assigned-clock-rates has set 200 MHz, so on this firmware the
  property looks needed. I haven't booted Rocket without it.
- Powering the islands down on the PVTPLL also reset the SoC. The
  driver set 400 MHz with the NPU powered and the NPU ran; after the
  probe, when the driver powered it off, the console showed nothing
  more from Linux, only the next boot's DDR training. Once that driver
  put the clock back to 200 MHz before each power-off, 400 to 800 MHz
  ran with no reset. 8's message and comments give the power-up
  failure as the reason; here the power-down needs it as much, and it
  is 9 holding every core while raised that keeps the other cores'
  islands from going down on the PVTPLL before the last one restores
  the rate. Maybe worth naming in 8 or 9. Not tested: whether one
  island alone going down triggers it (that driver powered off all
  three).

Not tested: 900 MHz and 1 GHz, thermal throttling, system suspend, the
shutdown hook and kexec, unbinding single cores, RK3576.

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
