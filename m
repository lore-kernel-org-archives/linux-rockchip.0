Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1345B606A686
	for <linux-rockchip@archiver.kernel.org>; Mon, 28 Dec 2026 19:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HEiJ0d4a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IXTr3v+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x4Grwwso7rAfEa4nv8c4UeKDY58VO+i+HnY3Gg+m5F0=; b=HEiJ0d4ahG3AKl7FdXSSf0/8nc
	J/Bpt0BUMVINXrhaomFa5rQtTdaVGa5Lx47xR4ezm6PCsPLqifFN2UOmUNsmGFLuLJ+zPaSs6vunz
	90yd+BDmG1jK0ZBRNRxpzyf5BLH0ZSwcZXqr94vQjT9ROVallbOGSVjIFDPMmj8WkBwUpdRD8rGsW
	o14ZBRSZ38zUyrS15aQtXlZtlv8YQXd0zKPaBt4Kpuma+wghlHGotLDcsGn7WuJJWW2f2KjBbmrW8
	tT2swc6wzwO4yiCf4fJ0jf2zfQlxaT/CqsFuFewwGaSTIlQQmp2IiFrdQpMPuPDMwvPXA0kE2/wsp
	g3ytYkIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGSp-00000002mgy-1ivu;
	Mon, 28 Dec 2026 19:32:59 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGSn-00000002mgL-0I84
	for linux-rockchip@lists.infradead.org;
	Mon, 28 Dec 2026 19:32:58 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b8fc7740fcso49822227b3.2
        for <linux-rockchip@lists.infradead.org>; Mon, 28 Dec 2026 11:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486376; cv=none;
        d=google.com; s=arc-20260327;
        b=ZjvoimH7w1HUUIcZ3H0htItSXNsIs7PdIVuKA+dFR60iZh1XYRKLau0eF1i7F5c/K3
         4owH9HKsIFc1i3m4sqi/0wTWs1gU+CkOfQ0GSN/LISlyN3HDDWU7S6LUVB83DlkEN2tm
         3hKLyGTYfrRb3CRGGYbvBCkCYaLkzBTOmFn2cXbpZKSgqA/bixdeuL9VYuWxCMAj9N+1
         mEdfn/M69fuP//r2K5MPVT53yZESXsEbrSfRDacubBXOEGdUrqW+tIbQhq3QHvRKzjmk
         bNXZXg8kHevSIBfd7IZPB+994BOx481izwcgY/UNvdE8b5H1sNDjHI0964c0VwOZKnNs
         Abaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        fh=U9SlawKnznbclH3jIoX9NpjAdZJqOVmXJ51LnW74tnw=;
        b=OJogpF/F/lwlAt6dosub78WgsZCJO5qjspAWy8I91PCCjL9MdTTyzLiP1EzXKKGUNt
         86FB/Zy8teWoO3q0pKhWXmlSsIwXU8oLJrrFt6CGVWoOseREtLigUHZufyV0Q9E1u+TG
         LER5Ya9SNdxIurtv6PIcgKOj2RBvj4tG7dSR+CreNjv1H3PAXq0WeSgaQ90zk70OJEwp
         IFWOUt5K+Bh2plj7MLifCKJi5VcJKYtm5KooexD6cT88k1lOuHmZifmqzo7kX7DY7gfe
         bJ5t/jgacegOLhVsjKsNaD1wtC76jMuAKaTLIRejCVLYmdEFDB47IDZ1Y2BMhfjYHUIW
         Il5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486376; x=1799091176; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=IXTr3v+WquGQuh5qfOj0Ea73rwgwn0W4ST9tuCq0LJFWNF6vY4Th/dsZw5OPIp7ET3
         q1stF7XIWEDrZmMnSkd3ML2zUmghoMFj0Mp+stL/MQfzctx6hG/rSZ/46ki56dHiuAQN
         QZzwVmycTGqh1iBtWq4PQDEKFJLXu4eTAGHIfSkcrcugSi743MZzNc63S5byb1efWhwa
         PcqrOGg4r8i3vMd4KYwuVxi620oJxEovnbCde4KE9L2IZnBkdw5vg1seK2fBXyJ+CcVm
         eGHBHEVA7oZPEifxhraIZeuU95Hmgp0kF8xyD+8FFCRQG3i2cuK3hWU1CSQeMc5y/SUV
         jSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486376; x=1799091176;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=e6NJPsZtYpjnq5isnxcEQuwnWeQS3zfQZa53+AOQ6OC6pz2KiQ5PID5vQtdFezh3T/
         UgHg1p+tzrXLixZdywUoJa+WxbLSxX88KGHVKQ02HthYbcQ9pNnU56LjoySWZE2gbE26
         2A3wn+xki1MhgjdWKqt+fAKerRvAvh2eEWIgIE7mrXeC0YiB6y8Jy9wZ+d6Gp1zKCcGJ
         SQj1XMYcOh670XvkfqEWlXsQYtZ77rftx8w2ginOLsqffa9XcLXMc2EvhxlBhBHQ5dTT
         qmNs7B+HkFdH+/f8BGj+eIqkz7O+fEFHQr3fTZjBrEaxU12eUEGOY6iBsi67Hez2gvci
         4/sQ==
X-Forwarded-Encrypted: i=1; AL+hErE3sZOguw/ZDB7xyHg5/1in8Gv8lMhp88mWQX/aFN/xHtzfqfJwTej9XhSU4T3lsBS3RRgGMBDQO0vIKZXabA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG7G/+bA7suNH26nlQS9/ZSEDWTlhomxLL8Y7/gRxNEn82Y84cS
	ukMXMfIBA+TfdYQKINS/LZmEnxzCIW9OvABzwYtcnKVIxu/JS11K7/T95wUYwpJ1n0tMeo51GX6
	CUXFOq6nnYb5wn9hi74vkJtdzOM12eDRh6+dL/cSNBg==
X-Gm-Gg: AZFdTZeXRT7dKNhiNl+02Z1gcV3Enc/QfDA8+pd0bnN2yMNzh9dnt9MtleLRLHbJwj5
	uUFt0YKiULe/tcQn3m+sLuTKw4ZpYNASuspwTf4k8zT+xNuETO9dmbFnOxFuK9iqP19n6LckuNs
	CNZi376WHq1xGPnjoVWukQDL0Ak9no31sEufZbZzkGVXkZ55jNMWZw0uH//SDpQyhTvJvIDLtjh
	ZYCugNprbhbsBZLu9gVH3flkMNNYZ4TrwGwgsA3z5YPK5gCGAOPxq9vjls74ZABV14Uq/tCsZOs
	AL0/Qt1MadDjr7d6UPbWzbOMC7TJ/0BnbxiVLZiKqTaGDySHFhlejUtGP+ur0systXm3jNUwn2w
	aKz91BkqHiJRbMgZ+nqWiLHcydCw0WI+KDbpPsKivHHzXqZrJ9Z4aBcicwGBcsavpn+D8KFr2/9
	UPZUCbmZNwfguxMk0=
X-Received: by 2002:a05:690c:e147:10b0:8b9:2e8a:dca with SMTP id
 00721157ae682-8b92e8a12a6mr34154877b3.32.1798486376119; Mon, 28 Dec 2026
 11:32:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:32:20 -0400
X-Gm-Features: Aa3M54oCvsp565dsw2Z4UqhMOSzKiN83hyKZH5YOy5c_69Vb7HO_oKLR2nPHa_4
Message-ID: <CAPGwodo1_VH4ttKz01kQwXF1sA_NeTJu6tp2ybsd+DiJzA0mnQ@mail.gmail.com>
Subject: Re: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113257_119456_8358CC2B 
X-CRM114-Status: UNSURE (   6.52  )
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:30, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> This series adds RK3576 NPU (RKNN) support to the mainline rocket
> driver.

Tomeu, pending any final comments from your side, I think this series is ready.

Thanks Jiaxing!

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
