Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BF7606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 23:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OC9Ickbj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBKuAzUG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j1wWCJr+1Ay1nQqy1NQ/BZUqyfbPUDFiIWUoxerMSJk=; b=OC9IckbjeW7OM2fudYXPgLvHn3
	RkdVNEKj5AnCf/EfMY/98eaJuoNK9+yaDkyiP2jt/Icb9h+/q+Y9BBYYgMPiIUnc28xWq7GOqbUxF
	F30wKKSG53bDjNmg8O1++UBYhMEZuQoIESMj8qV+ggChYgMeWDALf0+WlPPN47Z/SgbhoCbXmCTJp
	ourK2NP3srAP19ViSFT2UQ6ZterlnIJFFm+Z4V/MfJmx8Hlx3XkPgLETPSAeqRFy8p/SnOSlnrdED
	UX/UTYExK+xIBmFeh7tHlCReVaM5eGXbgF5FPLabtTO0K1WtyK8gFMRfiQq+vbsv11m9RdwoT7GZ4
	gIYbcg+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWZg-00000003kQr-3YVg;
	Sat, 12 Dec 2026 23:32:20 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWZd-00000003kQ9-3n39
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 23:32:19 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55e0e8bdd43so13041201cf.0
        for <linux-rockchip@lists.infradead.org>; Sat, 12 Dec 2026 15:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118336; x=1797723136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=lBKuAzUGjp2jS2gpuhi4lfHSEGnmKchj0beW0eLeu/4SEtN9v8os7JKN9J6gnas2Kp
         G5hgBJf1BoHjf+bL6aOpDewjW8fWHcvqxHY7fa5LUZT9qsV3CQa3T+1sdY4Obd6EOLTq
         1uJXtJjLxOLXdDjLFfF+tQSxRrNwIDkae58BmozO0K/gCdUK/S7F7CFub8LsRYmh1o61
         PMzpiGZ9ZQLazj9O/OftRGhma5vN1bs2jc4vsUHiAvdyGcqSAv4MFCqHmNQ7sk0Kyj1t
         +jcQ4Di5+FRL/flhTijLWBydhY0kvA4IgjN60Hg+a6X4QDKqteNd+vEtpSRE7+w1zycN
         s6uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118336; x=1797723136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=e+3ystxd+zRYWComqi5VIzv93R+e8qbIpUgPAdizr7bt0DobBnYWQ9Yb4v6Zd1M2iq
         h/WIeaSSUr4OHvDpX3zbGsJCmZgc5f5Rzym/0GIJ9tuR1mKEM1kzJPtQQsy6GwvVtYkM
         PUFAWSLgc+rzCcM/bFT23VPW4tIne93bQjthpydF/E8OmEjhlkxDdSyAjgjnK6gqGw3v
         S0lzFecX/sZ0OZI8EDonRvmfz3YNdkDWrMLNhgMt+LfA3B3wQ7i7gDVSjQZQoOaFzHSQ
         vMZIbFhxjIQjU9jUuPyNOSfBR4wIY9GSutd0IKKitVH0PVXNbWJTs0NfanpjjSEG5abK
         ivCQ==
X-Forwarded-Encrypted: i=1; AL+hErFRzWx/0oi1Q+Q0I+0f2LBeqcnGqFf79kMrZZLB/eFwJyV6EwvkvrcfOY9/txQe1+ko1LxoVAWcuM/YZxWFwg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/0Q49LetTYvXkdNRf7elUM4ka9JHacDpraJuSx5hOKr11Mk/rb
	x5ZXFAswTXbATIi5ITdw/FseM9W61FLvPyXd0EqIM0Y7IBxyeJ3ZzGet
X-Gm-Gg: AZFdTZeycfBrQCwPYv25rR4DTQvDqZAJ+HX4h4Vnux+hfIiRfFlIrq5PdxTcZcZfWG2
	mlUewvTZMZQuhpYzJl4X7dIVtwL2rXA93qQ/H5rgDwlWXjk8OqhQ7F4KP3HMvD0QcrKOJDcWrCJ
	Ud7Dh7jvlNEL8Nh0ksyddssm/WLPKr3wTNwzqGrkWbdgPqXT8JqWTgNo/BU+1ODpiNdN9ZqHlpp
	/Hm+f8iXBdQPUleSZRG+QlXkp1Bj4yUaqSNmwKZsev9dfSqj0VrsbH/0ISYHkuMc/EDGnLVqw7y
	4tlw4Z5FqrXTnkXrDjg5obdMu6GqanmcA/yxrFXdM4WWyxy1+LEaHPaVLq2MGw0QlMLTc+kBo7w
	suNZSpdQj4arll1NlZWo5wAN3V30DVfikbrehwqqax6rb/uJbB6lpG5jjnr9ywdvLG1cHV1xDyK
	UtYEHdJS3Q+Vrlr3xPL5+JWLlmVreY29KpPasNEPPBkIijIfVrYs/UYhLXDi/tnDT0HLcEnaxVB
	veniVZ7eQQ469KGeXebJntYvZfmws1lwvwBjske3eQl7Xv5IQKJ6ZXRV0AUke/XjZxrKJ0jQAYQ
	CToGiMQebBKl90PVJm2GaOoRYWq1POr7WybFTSPRGsQ+gGv9n95qK/UGpTZguPaX4GdhnG8avt+
	tcvHh1xu/Cgg/yIBVgc2qA+26u+aCJzxHeHZAtM7s/g==
X-Received: by 2002:a05:622a:7593:b0:55e:af3a:ff5f with SMTP id d75a77b69052e-55eaf3b033amr23689481cf.5.1797118335920;
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
Received: from p620.localdomain (modemcable175.9-80-70.mc.videotron.ca. [70.80.9.175])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795a514sm1458686d6.3.2026.12.12.15.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
From: Alexis Cuglietta <alexis.cuglietta@gmail.com>
To: aiyengar1990@gmail.com
Cc: badhri@google.com,
	heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	linux@roeck-us.net,
	heiko@sntech.de,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: tcpm: Don't cut a pending state delay short on a re-queue
Date: Sat, 12 Dec 2026 18:31:22 -0500
Message-ID: <20261212233122.2815174-1-alexis.cuglietta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
References: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_153217_989865_F9030EE5 
X-CRM114-Status: GOOD (  10.24  )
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

Hi Arun,

I independently reproduced the same TCPM timing issue on an
Orange Pi Zero 3W (Allwinner A733) connected to a UPERFECT
18.5-inch USB-C DisplayPort touchscreen monitor.

The display remained black after boot with the USB-C cable
connected, while unplugging and reconnecting the cable restored
normal operation.

During debugging, I observed the PORT_RESET to PORT_RESET_WAIT_OFF
transition taking only 8 us instead of the requested 100 ms.

I applied your v3 patch 1/2 without modification to the Orange Pi
vendor kernel based on Linux 6.6.98, without applying patch 2/2.

Results with patch 1/2 applied:

- 10/10 warm reboots and 5/5 cold boots with DRM connectivity
  and USB touchscreen enumeration.
- All 34 observed PORT_RESET delays respected the requested
  100 ms interval, ranging from 100.023 to 100.162 ms.
- 5/5 USB-C hotplug tests restored DP Alt Mode and HPD.

One hotplug test still resulted in a black display after two
USB-PD Hard Resets, despite subsequent recovery of PD negotiation,
DP Alt Mode and HPD. I am investigating this separately.

For completeness, the tested vendor kernel includes pre-existing
local driver and diagnostic changes, as well as Device Tree
changes including the self-powered property and a USB 2.0-only
PHY configuration. These were held constant for the before/after
comparison.

Regarding a possible stable backport, I also verified that the
patch applies cleanly to the official Linux 6.6.164 tree
(git apply --check, exit status 0).

While I have not runtime-tested the official 6.6.164 tree,
the successful tests on the 6.6.98-based vendor kernel provide
additional validation on an older kernel series and a different
SoC platform.

Tested-by: Alexis Cuglietta <alexis.cuglietta@gmail.com>

Thank you for your work on this issue.

Best regards,
Alexis

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
