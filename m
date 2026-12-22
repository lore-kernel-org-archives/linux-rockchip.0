Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDDA606A31A
	for <linux-rockchip@archiver.kernel.org>; Tue, 22 Dec 2026 15:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=omfQtqNe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlWU0K7i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gJJjUjjuasXjgWFJrviPclq5ea3SDzj10H0e5XuYd1A=; b=omfQtqNecnq/L7Jq2202STjErl
	xvUB63UjRiamVGANPkzKDAtCxukqn7ukQ+SUIZXJgdJIVzTb7lP3vMKkBdM4bmwp7ABwKsQXwvBPV
	o/NVR7zi/jPtq4Z5SlfyYyy7m6NlGVga62OoyDETGHEftyp1lWvZ/2q0E7AS77PviuKwW2rWJeisk
	BlzEj5agt/g9HM0Bdikjl5m58rEf14LY0gyuJfrMYfY2NLLF+YEf5qXLi9xo6bhYoV+lNZ87ASJTG
	6QgWwYb3yqofQ29WUxcI5FOSiCYn6SG6hCr2FKzYvm1sev7F7QikSTuPrMcsl0bCvAE6e5kAMJjZ0
	11qFQ+yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2CK-0000000Ayaj-39Ve;
	Tue, 22 Dec 2026 15:54:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2CA-0000000AyWu-3S7x;
	Tue, 22 Dec 2026 15:54:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02325608F7;
	Tue, 22 Dec 2026 15:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797954873;
	b=zxwvy2PlfmTjT2qTvrGgxMU1OgUSwPNW0dbyTb9s7TMYN5f/yL9ehX9UYL7lYZh1EL0x
	 yyuoYQiM5T95ThVjPvbeR/Q6bNt9XJwTRv6S+Sr8QRiWKLyEg4dtNxrzaxksyEL+eJpJ5
	 QBCtvMScahgudpkO+3Ayy/vT8OUhki9I/hXi/kX/vLT78dflOh6+w2n9BMFIeH9YXQAEv
	 fcDCLuTRthcjcw+4omYh4LV0kILOUjNr9eVKdDad4Oo0Gxo735Y2P6NQ7GP/akuz35RDs
	 5bOh3Y9Der8c1Ihxjx4n/nDQaMQeivOZAHrGOLuR4JNGpdkSM+at8G4z59LpjyWNdWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797954873;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KXBQpwYNuT4zPzbCKUueBmGtMvBIeDZ9mtkBoNZanX0=;
	b=1LTadrkOfqth5Ggj7TYeSO3WufXVSSac6bMJ82d4u4FvW+X3rJzFxljlIHAxUkr2v6Wz
	 uypXhFUh4DnbCO3mvSGO3CpoOH/oDqPb1EkZ2PH7UJRcsqZ72PGFZkV81thYGKCKM/wwg
	 yGPRFu8RW9dsmkofEyQ4vqDWwY+ln6Mxc5WWKGUOHGQ1cGF0lc3ihltXyOoW6Hjwq5w6g
	 gynqTt5oba323TcJsR41EzkksrLeKi26EvV3CbE9shNqCYhiMc9uuqpq9h5QH1iFMOHjk
	 v4s9s5zuwWIhDXxXs9JPxUt33VPFNScuEb+Ii5MsTAlsZGXXkDiFP4C+GZwgHSF3bVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33B461F000D9;
	Tue, 22 Dec 2026 15:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954873;
	bh=KXBQpwYNuT4zPzbCKUueBmGtMvBIeDZ9mtkBoNZanX0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZlWU0K7ijI6tMCrU4TK9Mh7Dwn8KbimhwycRbDepbxwrf6Z92YQYQMkK2I4U6Kuy7
	 3r/9XY3sSyWC0MuL/m3fS/fKDj6juyTljKXUuk6PjVU/8pU7W7Rpm6sUfzAWQvnnA8
	 iQ8qvYfbI0rN9Tk2fTHVFRyxdpjcZcpG4tVVy0j9Rs3jb+l7cLRNnpDyFKyMSEmrnE
	 +EFlqgBHyW6jsSTcq45HAO8Dl2Cw6ntS2GMI3EUTTo4gAgrpdhKMZPq0itifd6WI8V
	 lnOCeatfD23XvlUpnDn1wOQ8SdDD8fcNpvHg3liu2ftUMML7O9850/ovQJ3Q4OPj7t
	 V1hUc2qaBvdyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8740B5686A;
	Tue, 22 Dec 2026 15:54:32 +0000 (UTC)
From: Liu Changjie via B4 Relay <devnull+liuchangjie1228.gmail.com@kernel.org>
Subject: [PATCH 0/3] ARM: dts: rockchip: Add Tronlong TL3506-MiniEVM
 support
Date: Tue, 22 Dec 2026 23:54:26 +0800
Message-Id: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEf0X2uQsm3rC/UnzIZa1balqSVATx3
 5uoj2eYObNBIM8U4F5s4GnhwB+XQNwKMJNyT0K2iUGWshVSStQ1xnfVlC3O7JiWGTtDthd9ZZu
 6g7T7ehp5PZyP4eTw0y8yMYtyQ6tAqL1yZsrR5TtSR2vE60zAvv8BHI3m9qEAAAA=
X-Change-ID: 20261222-b4-tl3506-minievm-7ced9193d547
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jonas Karlman <jonas@kwiboo.se>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797954870; l=1684;
 i=liuchangjie1228@gmail.com; s=20261130; h=from:subject:message-id;
 bh=CBJRXoQo6kN8NjUpdoNOE0mLUD/NeKhL62fzDjHnmvU=;
 b=J5OpX0ncNSzCKBvxJL/3hnNiA5AxXw7wctGs/velklT0EB3J72usaNLmAJ9MNiR6K0UV3er8P
 /MhEapIwx4oDxM2Wyt4sBsGe5COYgaGo2a0Hm4tdWQBqS2QOnJXCdFU
X-Developer-Key: i=liuchangjie1228@gmail.com; a=ed25519;
 pk=i6BFrdiJNG0UOwuAiyXtF9ecxYEuqwWBjlQd1+CLrx4=
X-Endpoint-Received: by B4 Relay for liuchangjie1228@gmail.com/20261130
 with auth_id=1931
X-Original-From: Liu Changjie <liuchangjie1228@gmail.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Reply-To: liuchangjie1228@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Tronlong TL3506-MiniEVM with an
RK3506J, 256 MiB of DDR3 and 256 MiB of SPI NAND. The patches are
based on linux-next next-20261221.

I booted the board with the vendor U-Boot and a built-in initramfs.
All three CPUs came online, Linux detected the SPI NAND, and the
115200 baud console worked across a warm reboot.

I wrote 32 MiB to a microSD card in SDR25 mode and verified the data
after remounting the filesystem read-only. I tested both Ethernet
ports by moving the cable from one to the other. Both negotiated
100 Mbps full duplex and sustained over 93 Mbit/s in each direction
with iperf3.

I pressed the Maskrom and user buttons and verified KEY_SETUP and
KEY_PROG1 events, respectively. I also saw the module and carrier
LEDs alternate every two seconds.

I used OpenAI Codex to map the board wiring, draft the patches and
commit messages, run builds and serial tests, and prepare this cover
letter. I reviewed all three patches.

---
Liu Changjie (3):
      dt-bindings: vendor-prefixes: Add Tronlong
      dt-bindings: arm: rockchip: Add Tronlong TL3506-MiniEVM
      ARM: dts: rockchip: Add Tronlong TL3506-MiniEVM

 .../devicetree/bindings/arm/rockchip.yaml          |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm/boot/dts/rockchip/Makefile                |   3 +-
 .../rockchip/rk3506j-tronlong-tl3506-minievm.dts   | 238 +++++++++++++++++++++
 4 files changed, 247 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-b4-tl3506-minievm-7ced9193d547

Best regards,
--  
Liu Changjie <liuchangjie1228@gmail.com>



_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
