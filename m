Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C07606A31A
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 12:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0aXkLHDh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWzKxZZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:CC:To:Message-ID:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wFWWT4BCq7HLwMZ4dFT+AUUblXOYme8q3y7aIxO15Sk=; b=0aXkLHDhugPkT74sRKimN2R3j/
	s0TziEU3ymU+U1KEiHGOP6VozdonBVMfwjI1LOOq1OnP1Z/rhoAaZWoW5B+6UQSbVgPdnKZqcN6nE
	s1ETithKv+tMCQtelP5jEpZgiZmI2u6QgVjY5JE2pik7TsAKCAuNvHIJG889u+bMrCf14t+f0Udmy
	TMga4YwPFYVUIGVOu2GMEB6Erxwl7GpohmdF/N3i+MVEy8+rR3LbXhBydHj6lD1vO8xkkm0KG12nn
	6/voBZh8j1+HWsM4m9ZSXZd85HheJL9gHzehkZ8F2rdYqrRSfEiMlXixfCuLV/QynAdd2qeobWYXh
	shRhOkZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGSR-00000006CP2-0hwf;
	Sun, 20 Dec 2026 12:56:11 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGSN-00000006COL-1tVP
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 12:56:09 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso33664301fa.3
        for <linux-rockchip@lists.infradead.org>; Sun, 20 Dec 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771365; x=1798376165; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
        b=VWzKxZZF0ziJxebFum2hxPsIBoYFd2FqjyQTO6yqbkYGpNDRS+Rj6Cq2FA8D0n15vy
         dSeB7y1IqQACOnfDX3cS1ybJobz+Wzs1Q3NxmJKJ3w9KQq7fJ8KlRnkzXVCzhPLXEDma
         7FrvxSkZ1wlIwlygph/D2b1s5AesP8iR6m2ovFSSt4MNKHmLWqCnY6y3IEE6hs36dff7
         TQ2ZEJWNlrkPh2g/IHRzku/6rbifahXup9gbOPBkKWidd8nqeZGxM+oDtxLmvLUlbSED
         NuEqVMPW2mq82AzDMRCTEMsfke4HcfS88MnD7pmZMrQI7ZVl/jcbBLaio67NkPF6cXl+
         6IGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771365; x=1798376165;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
        b=2QolxKrzJFADTXC0hh2mstJ8yInoy03KUhWs2Q5gLQVPBlJNofiXjC/X6n4A5vSlcw
         vuaXGItCPjK/aqqJVglZHvNw3HOuEZYmBK5bi8psAiOCSP/CZ4KXTZUxSPm6wTS/AJ84
         gNLC+s0y/tEXPf5gMG+SSzB8XTwZej6oP5PbRu8cX6D4T+DHcL8yghicsyJe7iQiRcmQ
         N2h+XI56tbutZe1SvKylNWZ8MP1LusDmhOcUJBP6hAGfawmvDNchfwuloa9ZyWS7HlFi
         swWQgct+lcsq7RJtta8FOa49xAy+gpwx6Gg8HaxH9HIPXLvYTjLPccPM5/0P9OzNBxbg
         qzNQ==
X-Forwarded-Encrypted: i=1; AL+hErEy3QsHracp9lGlQznf4MmbT/S6kR2tOVcQohRvA8nu2B55mxOwEKohiD4JFbQJPO0wJ4zLo72m/gNTiUMx+g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFH2a2ihacweMw/wm7u1V3To3YZQcnswZpeEj/2byY8LPYiaOju
	oO3m7fbIbqJk1E69RwIz/flj3nrVsnlYbRgkPfDz2PjRzw9666LRToNI
X-Gm-Gg: AZFdTZdxGNqzC31P15xMtEYadjd5JXdRe/U/UDuNVhRKaeaMW6445a2jj+pqQ6LSAFn
	SN4QVT9yeLaJwoN4qkiKPNptSqI7TSHzjmdREQ/5W24WVCCJ7oXm4QODY/RFjxw1ynCsOwDc15i
	FXJO7dXu01LDVtrlNOxlebF1Ys5dVKboJJADy30Qg0yN5pwcQHlU2DLe5WBy2mvc5+xDTAHxLt3
	Tsov8SAwxanz7TwA0CFqBDIZLlkIaekKlM8hftsS8fDGad5NayaFlmwZ40Na37RD8XS+BkksUyN
	YVjd4azhTUkcRJkxSmqpMhRXjUTas4QBeo5eXOyVj3iuDmMpIFZV3LuhvjlZFRBYAPY+hY8ffWX
	olf7/J01w1W3Ss4IpxsNoiRd99h9UE5dB7e6kAVeRPA1uciVSj0BiPMfY924QiY4BAE0skj1FF/
	qCiv9RXsnScco8jcNoiTqvdPAiotkurTXNiwHR1I9zKD/mKePhMBLxLmFVbJDHzk7rCfbN4kkBG
	G7cokkEePKi17P8jt5667uo1xxcFb6wbtBicv0sR7dL4gYlv4EFNhDUuTqT10fUEHABsQ7/RJP8
	EWmhTiC+/jGwjOLZmgoh11Oyc+2WIhkvc0urKouBTLxhPkeuNntDnO7Zm1F8S5kfWDjRjET1wlp
	bnpY=
X-Received: by 2002:a05:6512:a83:b0:5c5:7a60:92b2 with SMTP id 2adb3069b0e04-5c5808e493dmr760551e87.5.1797771364628;
        Sun, 20 Dec 2026 04:56:04 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5cfcsm939239e87.45.2026.12.20.04.56.01
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 04:56:03 -0800 (PST)
Date: Sun, 20 Dec 2026 20:50:06 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <1095889107.20261220205006@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <153806355.20261217043224@gmail.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>  
  <rLlFCASIQq-NxJPUcGQkCg@sntech.de> <2810628439.20261215224919@gmail.com>
  <153806355.20261217043224@gmail.com>
X-Bat-Referred-Message: msgid:153806355.20261217043224@gmail.com?to=Heiko%20Stuebner%20<heiko@sntech.de>,%20Ulf%20Hansson%20<ulfh@kernel.org>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Nikolay%20Vostrikov%20<anergo@gmail.com>&folder=\\anergo@gmail.com\Sent&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261217043224&size=0&uid=17&baseindex=16&action=reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_045608_584864_F7A78DAB 
X-CRM114-Status: UNSURE (   9.19  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

> It is still unclear whether the VO bus must be active for the CPU
> to read BUS_IDLE_ACK on RK3528.

I reproduced the abort before booting Linux on a NanoPi NEO3 Plus
(RK3528A, PCB 2601). After requesting VO idle, I could still read
GPIO4 and SYS_GRF just before the CPU faulted on BUS_IDLE_ACK.

U-Boot 2026.10 loaded a standalone program into RAM. It ran at EL2
with the MMU off (Rockchip BL31 v1.20).

I wrote 0x00800080 to BUS_IDLE_REQ (0xff601110),
issued DSB ST, waited 1 ms and performed four 32-bit reads. I saved
each result to RAM with DSB SY barriers and no intervening UART
output. Each target had its own cold boot and a control boot with
only the write omitted.

The first three reads succeeded on all 12 boots.

    1. GPIO4 VERSION_ID   0xffb20078    0x0101157c
    2. SYS_GRF SOC_CODE   0xff380180    0x42554c4c
    3. GPIO4 VERSION_ID   0xffb20078    0x0101157c

    Fourth read          Address       No request    VO request
    PMU BUS_IDLE_ACK     0xff601120    0x00000000    abort
    PMU PWR_GATE_ST      0xff601230    0x00000000    abort
    GPIO0 VERSION_ID     0xff610078    0x0101157c    abort
    GPIO1 VERSION_ID     0xffaf0078    0x0101157c    abort
    GPIO2 VERSION_ID     0xffb00078    0x0101157c    abort
    GPIO3 VERSION_ID     0xffb10078    0x0101157c    abort

Each target was readable before the write. In all six request runs,
ELR_EL2 pointed to the fourth LDR, ESR_EL2 was 0x96000010
(synchronous external abort) and FAR_EL2 matched the target.

Each of the six reads also faulted when it was the first MMIO
access after the request. This included reading BUS_IDLE_ACK
immediately after DSB ST. In separate boots, reads of CRU, PMU_GRF,
PMU_CRU, PCIe_CRU and VO_GRF registers faulted 1 ms after the
request. The SYS_GRF BIU status words at 0xff380030, 0xff380034
and 0xff380038 remained readable and unchanged.

Since the ACK read itself faults, I can't tell whether VO reached
idle. These results suggest that CPU access to the PMU depends on
the VO bus being active. It is still unclear how to issue a VO idle
request safely on RK3528A, or whether that is possible at all.

Thanks,
Nikolay


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
