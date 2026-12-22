Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F15606A336
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=stAkVP+x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXSHae6e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F4IM9J7DZOZrXRkK1ApedZfHIUuJLAngBQASqEfTEG0=; b=stAkVP+xQYDEpU/igko/NyPAXp
	e0ACcNY+woj+ldLOlMFKQEDUViSZowKkXAHCHQo5ze0Mnq8IWdJf5uD/S1xi2X8dLILMulp6+9hQi
	5LUDnmQKOHAo5IX7cb92LBVbhMY4EbGjXibyUnkB6wBeUEl36sp18ZdbTY4ZQnikMwaaWt8gT9gnl
	1ykkNcjADqzWtOAyKw6RU6bV+n+0RWTICOsFfn2zjwOI85MU+sSr9blhJha/gr1DAY7YTwEpXWNJt
	GZ7XTPyylm+cF2w0j/HAv+sRXVTBUAWJSgRza/HBCfuBbRYqI6Or09ItVNbJF8WMaJS59IT7Lop0x
	cUhrD1Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4M-0000000Admb-0eIz;
	Tue, 22 Dec 2026 12:34:18 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3w-0000000AdKp-1XCr
	for linux-rockchip@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:54 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so140893f8f.2
        for <linux-rockchip@lists.infradead.org>; Tue, 22 Dec 2026 04:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942831; x=1798547631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=kXSHae6eBplc23K+Cs8xTM2WTSTPeQj4p+lPSv/mhASXd97LxvEAtJdHuUk87A3ERf
         RRm635hjWzCxeKoQloDjANIqdRW4ZVLnJl5wDX39QRZSYba3Kz5NxEv2MiSn/XV3eG7L
         dUe3TeUGBeNuN7M2h4s7sQ/JdsTuLV50QQsDXl4uHqH3Ctab4mhWyr7zYEMluMcTU0Qv
         DyaJNu09zjV80m3ZIRESAIZQ9C+aYkHOAEewzI7BKqiGzHBNTU6oOs79VSN/AwD1VDCI
         9rnyLVvOv0q3F9UUG+kU02ftFd+uiK/3om2B/qTHk1kwCLt5OvQWCba/ogC8CnkudGC+
         UlQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942831; x=1798547631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=xTaChIQt0Lz2GIhbk/fvXTscyNWTi+SH8JTr7iTGYKW2j6In68O+xO6EXQPCFcU8R4
         FAom/HwkVLYCGQPm6aa1pj6byrlP5sN9xbd8+yYmdLEB41Oq565xePNBpCtLqVgruTB0
         iaPkOY2E3JyWqArI0NlK5GiiA2uCf0pDi0u1MngsIw7LpAiqOiKoMfIAaHjNR/41HKqe
         Pl1pHvsQx1E4cpMr4dKb0zUExj02tLc/QVb+BT/2whh1VjQaDb9Rkp2CS+y1hQTYZOPi
         nAztUpao0FW0ds9gFNI0XCCUd4gCE1ja74IkabDPIcM40Azl8zeaJj8kKYQOrOwlUg/z
         LfGQ==
X-Forwarded-Encrypted: i=1; AL+hErHhScS+KLrG7h8cGxZI/dSzdD5v/JXEoJk1VhD03VzQI1XiMRNZ+8oh9kCoo0QLNyWA8wbUNGGjpqQuOYi9NQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFgSSggxkoqCRwPZTeMxP0/w9ui3PBoMOGHN+ZOogbHbnZPCy3C
	vBP2IQqaVhnshC1LV5V7rIsUTyYYtjrLHtRISWqsLWXasZAQ2jjgeYcb
X-Gm-Gg: AZFdTZfA6mvJH5IuyV9i9Hj5bpzMpqx470YJJjUyDrKUNmXxeIWY4pHEnyqoa6qxPc5
	RWD+YoFOIwUi/B4U41YNmrHAroPB4bq4UpqmP+lGFnkGoRk6/JK5zfgog/pZ92wsordA3Q7gBH7
	zDoAvb23Exhtq0uNHBcTUDMTxIhJ6K3BmvzNr03zyVqEp8H3hllFeS467886GmRCcIZNoMNiSHX
	i7/VZIVQ30JOv+1YSxCgssMZ5xu1jESew/XSiTEhCHvUpie5TvVDQciYi0FNahQP/Z24DIug/Wa
	hUga0UK0uBT7Ar4pPU7rkK+Q+Z5KQEfYjiVd8ocCU2ayAxSbweAadRtyKHnvgYl4eKyWCKaRmBr
	HHrqTIoSmqCv/PYFxY/5S1kcPJhiS+sZJD8ANqs6EresKzXSn2RtFqjdxCcwiblLbpYYahWLf9F
	eZROHlBA90On8fJCY9P7DccjHaeGKqZIqMjFW7Qr3OkzJewKWCkP+zF6HqYqlU9kc2xmQzLn8/5
	P2IyNcdRgDU9w7zy873r+BkXBzdiR4dPmZAkbPLid38LISYIGJAgwfABSutzrI6k3wJ0Kt6lTof
	yH2c3QHqZG6a2HjPjBWANoNttFPstQuoDcdGhCGv8o03USKSWDwZENZmzMEqb3QTKblyziCy99T
	gWJiCjOdGcccJN1P0oA1/
X-Received: by 2002:a05:6000:2990:20b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4effbcc0e71mr2506529f8f.22.1797942830665;
        Tue, 22 Dec 2026 04:33:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 13:33:40 +0100
Message-Id: <20261222123341.89205-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043353_230238_A67EA43C 
X-CRM114-Status: GOOD (  13.14  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
