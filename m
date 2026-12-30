Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FA0606A682
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FXrdx55T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOJHQLX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oA/OUY6xZqtTdEUlnDax3U3SzxuzhR+atcC99GgjthY=; b=FXrdx55TUUEocuoQc+4GOrX52D
	ps93YtqyXrGSUToOZvhUpKGHqjNsqvpK9O2hd2WA12KypNRoHoyr9BYlKWsOjbETQVIr0QYi7jtTX
	sMy9lHpKBZQsDn+8iOtUkNMqyZNpVSWKK/KVpBpawWIDGr2BTgkWk3yAQklo9hxuOSM2hGWqn3Hg8
	dmJLHvNscWyBd0FNXQHukSEZ11543m20zaI/n0PN30b4Qi2dHy6aOhyd0UYYXxV0wFspolp7I8FFu
	tC+dXE4reFP+4sZe5Jk3SVChETIUAZ95dVCo+PsCjbhVCcVUQAUThndnTLqXldpUoRdD4OQEdfqY4
	vDsO3e8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCd-00000005Soi-3m28;
	Wed, 30 Dec 2026 10:46:43 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCZ-00000005SgB-01vy
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:42 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38ab8092b33so10810927eec.1
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 02:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627598; x=1799232398; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=QOJHQLX90huGkJ+9Z0djQBSgDLbSzmVtuxxk1snmyiqt+jBAD4FF291EQaLuDSwiN3
         uDzWt+FSztp1G6BdkEYjbpHexi7zvfQJggSQU+VsbmZcdeiIo38pxI3SLODfyVRgyCqa
         G67PebTFoOvcBDiDhnPaxIO0GV3pIVIESq/vgf/BydsYGJr6mx5+GI86o9clNP8zwl5q
         rUd1W5fMH5gbrJDM+N+jQT+xa51k5FrBTuOxWRP7vbHhu0E035dZNCIcfCRbTXzRlWzk
         sgungNjYvPBja+3Ogp0OVu17a/Sglf9FGH/uHsvNQWvINHDlurtgqovO4G/D/n++3nl+
         llZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627598; x=1799232398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=zeIR76xP18RkyV2BlwIvUu7I5UVp/haK1GZcvI5W0WFKUx/6Sx0f5b2VLjZMoCVQQH
         qk5QQ+EFIGkMGGw0x7MY+og9yxrBsW8ybv2efrb7jLJC3GKwAiYajo6rjS6+AF4GVvkY
         Z8iTFD9IoS6DI1qoCXWlYSmEpWCUQJiNMbkEs9sNOhR1Y/DNOIK/VHqkpsUpC8GDza/p
         4+5XLlhi/X4xTjsCN3RCz48q37o+Kye6Tfy1psYH2MnR7/4BISl8n8FI/dyD0lO6DzMd
         bDnuVeXj5xoFGESE0AMY5owJWeyJN4fPV1RiFa6NPZiKUUZTJMPtKgfDQd9J8DRuGm5u
         JiCQ==
X-Forwarded-Encrypted: i=1; AL+hErH/6tYpywNVSQDyCV6XULjTSGFtAxmyS5TySU/DSEE338qOjxq2OtWtKg495mzR1RuKs+BvUiGG3wJLl755bg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG42ZD6fdj6+XPDQPErjRooK4CSzZVxy1OxEdaHUbZUIPPlHyhw
	yiz9ilu56NNB13tfOwcC7HI/kd9L09jYPPZdnQ3EaQjSm8LLSLTpZ+BQ
X-Gm-Gg: AZFdTZfA9CT4lBTBXXBHk5nPnWRDbZjFoCyO3UIhyNVjPqkPEmCpGfRX9XKJLJVNtVS
	idN/mn5b2B8XnADAQvK2+x3c94wWasd7zmijRmZ+KwchNDeu1cfNuXzilr1qh/JxrA+85oV15X9
	WZzzq3RMNDBWFWbaatxkvbYTy1omtfmUjIgD1255pB+PIlJfdu8n+vRgJfRb7up5FTZauPDgtIK
	hdIgdYBvFv8hvHueyym4gspAX1HLhro19v77l8wlzZhJcHOutYdAiwVE+9DVRIdCVV5FO1kXL+S
	7vLItdbmPj0teCZyQM90554WoXG/quPSYbMBTxGbymiCBnLJa1SluO2QwNoEGOwms3HNCNlL9lR
	vK1JkLYugCNZAwP7xGfB6R+PuQmEMogoUs/15J1mVayqD1ic+ZzU1Kxl5mdKjnDfK7Tlk61x8Lu
	4nF6vHkJGvF58yUFbLQk3atuo07h338zTx6gbgTCA+9i1LKjUKSZyxE6Ftl37bfdlQctZdw94jw
	PL+gxHcbFReAV/yoWL3Ysxuf0KvqVgOUHUo+Y/oeUS7oS1CdcbTQdsHJqbObaZQGCAq9zioRhm9
	csZNJLkYZvtNlt7u7AL142uNSb98c8Z4AqAAfNXVZ+UPlOmAhKGuZZhjU7SzOkdScSzQFwYwfRO
	QT+ugjD4JTLq89UKQ
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr36392198eec.22.1798627597861;
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rkvdec: vdpu383: Fix two cases of wrong H.264 output
Date: Wed, 30 Dec 2026 16:16:29 +0530
Message-ID: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024639_613130_4B0A695E 
X-CRM114-Status: UNSURE (   7.96  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for H.264 on the RK3576. Streams with a PPS id above 0 and
streams with 8x8 scaling lists come out wrong since the VDPU383 got
H.264 support.

Results on a PamirAI Lapis One, compared with software decoding:

                      none    1/2     2/2     both
PPS id 1              wrong   right   wrong   right
8x8 scaling lists     wrong   wrong   right   right
MPS_MW_A (JVT-AVC_V1) wrong   right   wrong   right

Tested on v7.4 with other decoder patches on top. Without those, all
H.264 is wrong on this board, also on next-20261221. That is a separate
problem.

I can send the first two clips if they help.

Utsav Balar (2):
  media: rkvdec: vdpu383: Write the H.264 parameters where they are read
  media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264

 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
