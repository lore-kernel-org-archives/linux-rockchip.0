Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1342606A6B2
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 07:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqwqybu/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnMF3Wrh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oAuRO0/+eI2ojuYk6X+jqi9kZOmQrxV1lmdYI8olxQ8=; b=eqwqybu/R4XL3YaH2WQDvJBnfl
	gdYzBZMLEs8YDTLmSSOYgBrAn6WW8Q9C7WSJWR247Y3PuQR7eWVYzMkVHfG7SYry7uaEiViba9TQb
	7taG3uAw3tZqrUQsCmInkKkMFNa+AINd+9Ihdh9cOIODmifUz/BT50pjg2csCmemUAZCNlRrZ9GZg
	smnLOUbmdmGlV1P7O4cv6UqnS22MP+mnSJmVwDJyw9+ueEJb4oRcGZ9AEBzZ1l2qC3r4yF/9go5UF
	j2zTOoLmfdj3eNvQvBF/WzA+w6SlSewW5lY5SsS1LbZ+40HcWi3HBa/qkNYi7FmdnKm9S0cHMTyQ2
	jlqPbz1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIHb-00000006tnR-1zUZ;
	Tue, 01 Dec 2026 07:28:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIHa-00000006tmp-0tpQ
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 07:28:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7BBE40E1E;
	Tue,  1 Dec 2026 07:28:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796110089;
	b=Reti6tHnW0XIbkyr2L2/FMut6hLB7zpFv4oIY/SJFUJk1KQ9mlkpDZgETh7gOAjdMmgj
	 NwWjMXzEXzw4UI0HkR1fqiULeERgCWCO3lTCZfR2Qw2xK39XRk1VznCPjySrKCDjQH11R
	 aOVQCLKwf8/kSVLCOUljOTowT/kwfSExOrw3Ij4kpJnNEa96tJfw/qe/GVhNqGiLYNy4L
	 S5K27I1mnCcV5Rzj7rZehWYrxxnDXf3EkGQaX2m3ay3yjxNlKU3m1dolY/PsrI/pozadT
	 iUL+12HeIs6XbqCg9ODvZcXHKmdZ80/c+QEN2sPBq2rN18UabuMuKeZWEwI/9XJCeXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796110089;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hDCAw1klQU8BucSo2F+q1EVaJATwQyxpCyjN5nCb4h8=;
	b=KkWfDaOSktXArOv7TBfqRusMeCu1H1TKJLjTDM76qvqZaYiN29YKcHi+I4E14lY0dMHA
	 abrfGBLieCDvuv/exzC0KzH0yXe4Jmq1RdhtmihtiYbtMsWrjFSsONvMF/0lYFSVnLZZ1
	 A4jn/IDY3S0mk96mgaabULftyiNa3y7f4bJPlvt5TDGh1JIqy2ljumUh22uOkzLiK4pkH
	 z6hAym0il14NEso7F+DNfLu+wola8fHN7/izEv8y91/Gcmq7cNufLB+UPG2EyUCDKpto/
	 NYdwWh9hoysp+elc4gbNiDslWIGGVY3G6CdS0b/gIDjFvG7OnP+sRbhJ7sgkmJf1ioA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C11BC1F00897;
	Tue,  1 Dec 2026 07:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110089;
	bh=hDCAw1klQU8BucSo2F+q1EVaJATwQyxpCyjN5nCb4h8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BnMF3WrhlTz7oS6OI5gX1wgCtU1SjP4oeHxk41w1/FjcLd8jA3i8qspMqUh93ZVPc
	 R7Xad5CX4pIKdTJrmiRfkSvx0Ln6+YaXKEV87cqE24XhC5sBDkPVjLZa5qr9sS6UZP
	 TujTrGjBYafeJAVqVrF2POsJXArSRV7PZBME5B7u73+U+DvIswjQlDladQa/a/09pr
	 dapd4UHKlSXpELd5NWyvZav412+rVhfRayK7Fm1fKnltX22xCjfpRc1CY0/pKn82qu
	 7aWKI5LKqI9fyESipLfwRBCbTAlEX//Ss2Nu+394IS53M+SjF74F00QLCeK53NoA8a
	 b3VE19J2DDmiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BF544EC3D;
	Tue,  1 Dec 2026 07:28:08 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH 0/2] accel/rocket: Fix file close and reset with a job on
 the NPU
Date: Tue, 01 Dec 2026 07:28:07 +0000
Message-Id: <20261201-rocket-fixes-v1-0-986c3e5ceb44@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBSE4VfRubZldyV5FblgDQ6F9iAl725x+
 TX9c5HAM4SK6CKPg4WXOUDHEbmhnnsoboPJJCbT2ibKL27Cpjo+IQo6tbmrjW0ACsnq8Q2hKKv
 fsjcj3PZ+0H0/8SgZT3AAAAA=
X-Change-ID: 20261130-rocket-fixes-e1438ca23bee
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796110087; l=1043;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=kuGe1XJNYkf5gDcpzyypltnw9shopA6+bAoSOmJTovU=;
 b=8MT+ybocA8p9MZuiT+MCJAldZEnjjWTAEDDhjKfSwxyXz5L1Vk9+RCaQoCkoXSo2ccByxpM94
 IpCrRBh+TSDDMvwkeiwUsjcGLBHdfi9T2NZVvKLkQQNLaDX9oqF24Sx
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 2 is the same change as Midgy Balon's RK3568 RFC; see the patch.

Tested on an Orange Pi 5 (RK3588), 7.3 with both patches, KASAN: 70
SIGKILLs during inference, no job timeout (before: 12 in 10 kills); 10
faulting jobs, no IOMMU stall timeout or warning (before: 75 and 10),
also with the next-20261127 rockchip-iommu.c.

Developed with Claude (Anthropic) as a coding assistant; I reviewed and
tested it.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Arun Iyengar (2):
      accel/rocket: Wait for in-flight jobs before releasing the file's BOs
      accel/rocket: Reset the core before detaching its IOMMU

 drivers/accel/rocket/rocket_drv.c | 28 ++++++++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h |  2 ++
 drivers/accel/rocket/rocket_job.c | 24 ++++++++++++++++++------
 3 files changed, 46 insertions(+), 8 deletions(-)
---
base-commit: 9f333c38eac95cef6e1d54681b010c6531a7dcb2
change-id: 20261130-rocket-fixes-e1438ca23bee

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
