Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4442606A31D
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ocT7+LA8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NCI4W3rA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZwuVJYi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fx7jp6L8MviY81SRJ+HkN8CU0hkIsl9Rppq69c44zHQ=; b=ocT7+LA88DmdNAmy42spXPVBHG
	1LFhEFe0oBZl2l0HmI7tXSKSMW3LcaltfHqF3Zy8/nXmCE83GkkUOdSJICXkUliVG6xlBTUTn/Uev
	tHaShYwWe1dLBKGSHG76YMg43pDyo5JfeodRzIIeBac9PAXCLuPTBGv6EjY6A2U1GHVM2i7DpLM81
	YVoOuu3CsMnGzX9/YGrwYpl0YUJbQVrvPdu/jznkWFCLGSpDwLeVjJ+mIAgVjsbRgk99jBqQW2SSz
	ax51I6ROOjStX/qrX4Ew7ldCzFwxvOG1TbfAv95gbKFKLuh3mtvqTJO2b+aKibf2vCE/kegXHTvtJ
	pGC2DJxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzD2-0000000FOes-3Nei;
	Thu, 17 Dec 2026 00:19:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBy-0000000FNar-3svT
	for linux-rockchip@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=; b=NCI4W3rA0TUufBTMYPtubvPqcr
	zvo2Txr79yfyOivW3irzSa1rQa0eA8XTZQam0wvtZlJfVtddcTSYOd/F2H6tjrJFEsNZ1jH6UZJuu
	QWFq9OsA2C7qxwVKZ72XYFZBQ3qnG+SGj5RoNccR2iNDsPAJXT32RjnpJflPXP/Ttk88BJRsg4SyP
	pjXsW0OQ6rkKoO/H6YJjbDaWePm3+qjtvZyjDJGvMWTTlQ/0dI5cB1tG6gHemjAl5r0Zi9mvXBKJm
	hSRel8ZbQKV+dSZ1/rnNJMhFwShr0vF05q0qPFThKxspZtZvqtkH7g9LvcwBmVLyP1uSf2fintkNN
	t5HqyW0w==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBv-000000078OX-0IY7
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:53 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a42b34e930so91426f8f.2
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466669; x=1798071469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=vZwuVJYixw/otmrwo5HVh9C7w06n8O5RuVZJGb5W5BON6nxbVy1viJalE/GxkWQa0H
         cf2fAthDhF0j7JcaNjoBb7bvxqIt8ZMlqNwfQyYJx65q7TC3xZja1MKRzNuph+HHzedR
         0wwaQX6qjIKftKoqcZjALyJYNRHGZzVrKFCGfQEU3tuJmhfx+XA41Z0sTifZP3N0ouAA
         9XBwyjZou8y8KdbTAnQhxoX5bZ9dcLPFmXpsW+bKp2JGXVwi1J+zbg+fY8zsTHobWSRF
         LX3ciU1E4a4NxioAmn4H7xB8XwxFlpSwCSSGgCLlT4bVSvhLCmC31EAIh9BILstNtwbi
         J1zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466669; x=1798071469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=En1aA9rKTcJmeqk4vDNimeetSOBHgJ4c0bo0FzAHUDX6fBIkkGgCSdNdrbjE6y0o+l
         b/gr2HzGcE/JqVexwUGqWwjuxC7XJyZ60wN2cahHjEBFM1vRAEuuHbdeAfv6gZcP1uRi
         y46mX3EAEqwe/Y6rl4MVTi7vgJgkYuyRWgV8AD8cqGLM9uCjkPtmI4SPLs+WFpIzeWvl
         IvnquIaxWyQ67Scsksj0foTbDvhApZBfzWzUpJfcH9HPj0JbSNelGNST11G/4llzjH1i
         eZC9cJGkXD/8vWOI4CeRPycPLOquV7AEDh3DXzeGN7uZrmIca1ZtT2eLYdC1vSCuqGTY
         hAsg==
X-Forwarded-Encrypted: i=1; AL+hErGQ4gL9gP7JVa/GYUwNNritgJImjV/Xww7ZWSj4JlptbTTgSQLCGCKFA+4hslI5YjBtOE5FP1k2LHx/EBjtBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF7KP8n8RdjRKg8MoZETVXbA7bQgleiW2kK1BKx1vzUJ8pLB2F9
	B6b/YlUky/UKeqMdh4hyQty/ebSYlfXB5dWA4m9uEploes5VfVmGrmVx
X-Gm-Gg: AZFdTZcPNryA5v2R191cMuabqIXVHM+YdCF8zdjC/SEPpzzvxwBoc5jOvdwZLXba2Sw
	NVrzyI58HQQiajZq+OF5MjbFsLxFxwgV1/LTNFny4eF4Yt4YhE7FW8PhMZ535axkmiPZmQ2D5uy
	kl5vhEYF4MhmrY0pBSkpj1oXW5EAf1DbcJgI7/AohivPjQ21xFI6QMiH1EWlwBkdL6hULlb40Ao
	bO0/rZvMWFRrYxhAj6hr9NbXBOLXD8rIj7WJxz380qJxOm0WmbrDv1Kk4sAmhZ0tEnzo4rr8XmV
	+tH48mz7OuHOuy56zbNmqb/7XK6K4TKRquvcSUjGCQC5l55OCoZLbr8cne08HUw4V3sbKFnB/ws
	Sm2tpisFiJJodzaUiSTNCDr9z4CawIeMKEb1pgKF/LsOQ0ncIoL9kfkyFtZNFz1/Yz9dXnnH7fL
	uLaH/IiGfoBquyxstQGH4WviOT+l1yxXksxjhzuH6vBaOlJEKP4j7bHakj/m/uoXbnamvlJbpm4
	Bvs0QSf03V3xci9FpFytekdZ4DWpWZIVArlf3213kQVivLpgv0inxgtY2EoFMojoD/aLGquK/h/
	Kak4BXzOIVlHeank3fLWsg9NokKyWv4FZJoNZJKYitklnf/2Pga8Khtp2uaOyra4RANQ7CqTss+
	1AhiZ6iUJBU5VC9sGcOcGntDyQIc6kiIjk97Zr/nENbu8TlY=
X-Received: by 2002:a05:6000:25c3:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4ec1e7ff8acmr221501f8f.41.1797466669339;
        Wed, 16 Dec 2026 16:17:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Thu, 17 Dec 2026 01:17:34 +0100
Message-Id: <20261217001735.3242899-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001751_156985_0ADCC3C2 
X-CRM114-Status: GOOD (  16.06  )
X-Spam-Score: 0.1 (/)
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

Jobs before it have been queued already, so the returned error must not
be -ERESTARTSYS: the syscall layer restarts the ioctl with unchanged
parameters in that case, which would replay the already-queued jobs on
the NPU and can corrupt in-place buffers.  rocket_job_push() ->
drm_gem_lock_reservations() can return -ERESTARTSYS on a pending
signal, so map it to -EAGAIN before returning.  -EINTR is left as-is:
it reaches userspace, which retries per the usual DRM UAPI contract.
(Fully avoiding the replay would need two-phase submit -- prepare and
lock the whole batch before pushing any job, as panthor does; noted
here as follow-up.)

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 570e536f8..5128efe9a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
+	 * the ioctl with unchanged parameters, which would replay the jobs
+	 * already queued in this batch.  Report -EAGAIN instead so the error
+	 * reaches userspace.  -EINTR is left as-is: it is the standard
+	 * "retry me" contract and is not auto-restarted by the kernel.
+	 */
+	if (ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
