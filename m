Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37846606A31D
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 11:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dLU2uuFr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyIb1Kg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qr/ZxDUUltG1jHCHm80Fnv6e4Su7frQ8tuubRrn+O2Y=; b=dLU2uuFrAA6PG+qtfc/mH5vyCu
	0ghZzgGMi1qSP0YU05v5sYfdDUV66gOpfpeJJHnH4rMGFCncqUGyxF/MT7ALNSYPnxE5pUTcRlA4j
	mh2cewcoDApzGMCtCKe3qsZJP91QEIwxWb3soPIHtj4VAhOSUhTlqdRlCXqWPszGxdQSO2wTaZBZO
	6ggLsPnPN8I000ta3xOE6qr8v7IeJ4+UYNrIdr0FTjyPr8urv7N9v6Vzxn5sOJKZQnmdS5JD4IoQS
	4UPT7beCSyx9vNY2S8v6a718qxYKqHQpAHOzv0CbyzGfiEuONgRky6ewSdIJCWDl7dfzitsmGdg1f
	ukPfphGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG0f-0000000Bsza-3KTn;
	Wed, 09 Dec 2026 11:38:58 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzy-0000000Bspo-1QcR
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 11:38:22 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4b467581b98so4390945e9.0
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 03:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816290; x=1797421090; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=tyIb1Kg7GVCNGTLf/0Q41Vujbe8SiCBOhI/OhRYr4/sNnPripEl7D0L8gImwDfnxN5
         XA6JShfyO+EQy99pwvnQ7dx+AULwF5PLRrOULvZi/RtkSg/J43X1eS+TfS35Va+bkyXz
         47Okg3v31ds//h8JrfG5hTt0nDe1K8+IR+hMk4WHDXKTaAYq8//uXI1kA37LNFh5Qk1l
         SS4dujyGEzX38u/5n8pgD7CNSDX1q4Cl7lWbdAGHZSv8Fs94S4JLd3+MXsGSi4qIeoYQ
         WcWilxWmNPK9Vc/PFZpFNRR5VcBsdUNY2+ef4IlEQKxiNqctfs4Rp+DG2dl0aa8xiyjY
         7hSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816290; x=1797421090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=UCgVu7QfQiOKLA2GjqGVQOS1R5x2TImy8g2NCDghnNVUdDHHfQDNRGwKfx9v09dP35
         pLBt9+zua7vzeiLG9Xldr1LSZlWfqrvhaR66FybXIzHS8AkropimncTM7obqwATMUmZl
         zNREPkXWPGDahPOvW4kLQSpCNUSFYJj0QWeRvgvnvh3Br+TdM94aLSZlAGJoaHGe2E2t
         TQwAbriwuZJmIhO9R5Ctprggu5WSYpM+Bsv21nXzIDNIq2gPNqnjPZADe3WfPBHENU6l
         rVaXG6k1iJW0DQRgeUt4Mp3gaZfmoa6gHgj2rwOEfFJPQX5N913/pDAJ69CGCbIBE03y
         IogA==
X-Forwarded-Encrypted: i=1; AL+hErEsWydTW9U4HGeVGW53ATWMhNk0S9Pp4+h9phK5aN/CKZDdydSfDWvVpd0RIUPVu5ypV+uulxzWywSTKtoj+A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9O/Nj94pswVOPE8EFT/n+6HnnHkr1STcd7UlHPqlXA7txaPbaM
	wMaDuWOini+OKb2J8fqIkQqATlX4hT92GxmED7kVnu/OKKX8pdQX87fl
X-Gm-Gg: AZFdTZealYY5oSGgR8PcZeJE2nZt1TMa3sFB2COEQNS7iNDMCb0AFaykVlidcHujkjE
	F05tyZ7qUDVoD/mbHyQLD82YPEZoqQ95xDMTj1ceePMXBZoUaybMVfjjyuH7WU5U2wNeQgrwOlE
	Y1/fhxdUBNM81+dWbJv5jmH0cWPOXf2Ilk/yA/dhVgaTFc5n4akg51eMstHEH0pt5Wd5myNBQnH
	8DjwiyqL8Mj3a1qElDJQ/5BqDiPDk4DHxd7aGmk8kKa1WsN502U3PVJVTkzO106MhjzXP7YUGCV
	SEStSp0kVuJpKXUmhFDCAlwg7jOTd31QZCLgYAbPHrlXr+0GhI5Uuob4Z1w1efPIMGoAk8+DEo9
	UAww+iajr3rLIrhgCjlwpzHUeQ+AhpP1gIlwWYBYYHhB4L3C2V6MOylcBFHN2EjJCs2XCBw6gXU
	mh9JPm2w2Djja6NA2ZQVNJCdGNCnc9DXYKTsstRjNhdppAcJH6fXje8dLmA4Sam/3Gny+WO6pQ7
	tVhxHyRbHzSf7642AnJgFtY78RCuORnu7zxebrRVIy4+hG9PSNxp1hDOYTgT+bTN92qvDscRwvo
	1BK2u4a2PDBMZTyB0JvywETkWo8=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bc0ecc557dmr39210505e9.2.1796816290087;
        Wed, 09 Dec 2026 03:38:10 -0800 (PST)
Received: from Fedora ([2a03:32c0:f001:923d:922b:1921:2b81:8045])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm25950545e9.14.2026.12.09.03.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:38:09 -0800 (PST)
From: Yuri <urad3010@gmail.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: Arun R Murthy <arun.r.murthy@intel.com>,
	amd-gfx@lists.freedesktop.org,
	andrealmeid@igalia.com,
	aot.lerwin@gmail.com,
	bbrezillon@kernel.org,
	chenhuacai@kernel.org,
	chris@kode54.net,
	contact@emersion.fr,
	dave.stevenson@raspberrypi.com,
	dharma.b@microchip.com,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	gustavo.padovan@collabora.com,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	jeffbai@aosc.io,
	kernel-list@raspberrypi.com,
	linux-arm-msm@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-tegra@vger.kernel.org,
	liviu.dudau@arm.com,
	lumag@kernel.org,
	lvjianmin@loongson.cn,
	manikandan.m@microchip.com,
	mcanal@igalia.com,
	mripard@kernel.org,
	nouveau@lists.freedesktop.org,
	wayland-devel@lists.freedesktop.org,
	wuqianhai@loongson.cn,
	xaver.hugl@kde.org,
	xry111@xry111.site,
	zhengxingda@iscas.ac.cn
Subject: Re: [PATCH 00/12] drm/atomic: Try to make atomic+async usable, and clear up the "async update" helper confusion
Date: Wed,  9 Dec 2026 16:36:51 +0500
Message-ID: <20261209113651.30246-1-urad3010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
References: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033817_948185_50EE85F6 
X-CRM114-Status: UNSURE (   8.35  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 11:11:18AM +0200, Ville Syrjala wrote:
> The weird uapi semantics of the atomic async flip support make it
> really hard for drivers to implement. Try to fix that by filtering
> out the no-op junk from the commit that userspace likes to put there.

Tested the whole series on top of 7.3.8 (a linux-tkg build: Fedora config,
BORE scheduler and tkg's misc patches; in drm those only touch amdgpu and
add an eDP sink wake-up in intel_dp.c, nothing in the atomic/async paths)
with KWin 6.8.4 on Tiger Lake-H (i5-11400H), eDP 1920x1080@144. This is
the KWin case from
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13834 (KWin puts
already disabled overlay/cursor planes into the async commit, i915 rejected
it, KWin fell back to vsync). Arun pointed me to this series there.

Result: tearing works. Async flips from KWin are accepted (1809 async flips
in an 8 s fullscreen mpv test; 0 with the stock Fedora 7.3.7 kernel, where
every frame fell back to vsync). No problems in normal desktop use.

Backport notes, the series did not apply cleanly on 7.3.8 in 2 places:
- 02/12: the amdgpu_dm_plane.c/.h and tests/amdgpu_dm_plane_test.c hunks
  failed, in 7.3.8 amdgpu_dm_plane_atomic_async_update() is still static
  and has no KUnit test. Did the same rename by hand (no AMD hw here).
- 11/12: the hunk adding __drm_atomic_get_current_plane_state() to
  drm_atomic.c failed on context only, inserted it unchanged after
  drm_atomic_get_plane_state().
The rest applied cleanly, full build without warnings.

Not caused by this series, but noticed while testing: with VRR enabled
(KWin adaptive sync "Automatic") the panel drops to ~48 Hz during async
flips (vblank counter, panel VRR range 48-144 Hz), with VRR off it stays
at 143.7 Hz. Reported separately: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18051

Tested-by: Yuri <urad3010@gmail.com>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
