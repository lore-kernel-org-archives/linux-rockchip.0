Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8C3606A322
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 15:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mGo3SJpF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SH7PSlgR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sigLu+tegGaEpQMABtfYLMQXN+Vsg5ezTXUN3XKTESo=; b=mGo3SJpFLSPk3pLkFEHo4RmOS0
	dY16IdNA5B2RjOCxzjE9OAFoknI9mFW+mGdWgMfblbggBJBPw1uclWJjbhEJi0TNBECCDTOhsG8WZ
	z+4UhgxoDK/8XVAyUMbcbNUfa27VhNnisFqsq3v35GqubGkFSenyU/1h5MoMuhIakqs18dAPt3C2s
	owD8VkIvuEbjdgcRNz2F7IYIoz5WeYDIUMEYDuSEiAS2Z99a5bhTqXO+bcIrHtNMZtEBF/DZvn6v6
	zrMuXNNOQXhTpHcVE4fgfzLWN59gcYVG1MF0UKGVpu+XF/f1PGEed08SoPnDM6bf3NjIArmjxD21J
	3el8QBAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ6I-00000008cR9-0W5A;
	Tue, 01 Dec 2026 15:49:02 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQ6F-00000008cQB-3yVi
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 15:49:01 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2693496a12.3
        for <linux-rockchip@lists.infradead.org>; Tue, 01 Dec 2026 07:48:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140137; cv=none;
        d=google.com; s=arc-20260327;
        b=oOtrsSeb9F7seMscqCmUCoDnU3OpOdpPKl+cjt/eWBgyacPa97l1RBOqpwqodA6uOQ
         nUaxCQkzXtFp7GB3WRX0u1oGH7ec3XVDsTQH7biIw4lOkwxIbTeGJ8P9yOyu0Z7AY+IM
         6d8bNV0pUvp2LQfqRzTiVGQ4fwIzNqxiVMU0Fv0gOOOkB4HYjw8jzlAu4nERJaKkI2R5
         0qjmEP4apv/yhs+vxJ4WFvI4Fi/024n5B5PD6GPvPKr+IfpPbJzVW3YJSifqkHFp+oFG
         T22ezWqiLI8WoaCBJIgDzLHybzXZjsO4VsVgCC+fw49uy7ymyyIumSi7Ky21dQU56J4t
         ktjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        fh=XZBdHGzkHuBz3E1LHuCa+TL2XCuswjfw2zXSf7nPPRw=;
        b=hhqypQxxWUQCddGQ7SSdqUQ81PX9X+j+sL6GWhvlKEQCVvDcO1FxYVdUVM1KNzvxx8
         pxMYzq79UJGugMuBeC8CUrCfw1lSOM2uS0GULyZzfi84wMCpCBSDwEqSPabUr8nSGuQw
         dX5a50+pLauVJtf/UyD9b2hK58Mqgtt8SAd1sn0KeHJhzBYkLhTYRIDWw0oVoNHrSfMj
         cnza0cXIQfBs2hykgJML0D+SS6hZaCIMw/PUJO4jU+mOMRPXrMmxWvTUy6xYwe/Xe0tE
         dNsnByh0ASv1OfMBltkD1DscU+fv8g2fQv/ysEOB8ibw3UWyXTPBncmgJaYxr7gJuSh6
         2LKg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140137; x=1796744937; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=SH7PSlgRH48TdLv0nvVx38YDaXF0tVyC3nfXr0VCRvtwwboK09jg4z/RCPHmBSkc0j
         E8qCgPk0EScSkDXu9voHv2tMofcQCF/OIRwsPbPInheTaBZNUmXPkvuWewhC8+XZ0aLG
         oN15eVvYdmBTEHwcTb4fbzvXRlhZq9VJhOBJm6+ozjbuegH6AjkY4Uq3GaZXBEK2EQKY
         DKRvjw3R4ueriJVj7wEorY+B2Ynx2jFjVazeIdeNl3bQvAyvu9OavCqhZ7/8Z8oJwk8H
         TVhr8Ar7k1pJ389X5NT1sGTGeMevmQ7U5hxdFLh9tBvvyr3ojZZEIf4fsI5Y9JwJEsWz
         PrbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140137; x=1796744937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7SC3lWJ9wuu3H+d2K55/FDy6GovIHQl2s6O8ASQvOk=;
        b=tgsuoKzt1PCV0lNDOkoR06HTGPmbrVCuWmQqcfGqt0K2p9UyzoNh/j4HCNsiv8bRTB
         6kG3mzS6ctwc38Kf2l7GZcDZY7I1gdQxubCzvKmZcEC8KtRMnrZX/KUYxtJ1wpwxz2VD
         l8vAatnFGHqtW1HRGRcw0smE1LuZ4RfWibiJr2V7VYloDtmMbckMf0VJJGtB27HBXfqu
         tW7IP8018IknE7Ti/D8krVe89s3FO8Ry2aNYjuMg++eZULoB6097gRxHJ2PcS4LjJUpW
         jK2P9758THEzHY6wKI+f8ZRR69r4hJ4BHzn41PDGMq9p3pCkboGmqPqDpe30q4K5pMVB
         4JfQ==
X-Forwarded-Encrypted: i=1; AL+hErH6JDZ+byrMCZxONTzdHR6qnXzcaMn/anR0LPyElJH+VnkhIl+jxUx/rrAkvKjDPVG88wYq6+OA6hmOAi2Jhw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8w/ze2I3f0QgsvZ3Eii4aISCDRClOIq+zfh/yGBqesw5K+6Xeo
	XPq3F7jxV6cveWycHq0UqCV4k5C9+jI8Sl4IuDBbxUQzadW7Sivo/lcIMt4/shwmAoYhllXqnYR
	Y66TsYBtEBZExGKJ2ptqnXPzYWPhId9g=
X-Gm-Gg: AZFdTZeU/HWgDyo04gyjFpDKmHay4gGfAWTs+xMyFIjIyTtCZ8peDWTz6TOO0jG2WEi
	L2ExlLd85ODY87JtsLFRkzH7NsSy4Msv/U8wIN+bf4EvqLxgu7W98KEHcj6h0v5CL9Eo1+v4mGP
	3Jm27VrDPNTLBKmu5hS3hP701lc001s2LNlcB1QZbwdu190yfq1hlBQo4yW0cFtvn34n7OfxqJj
	KVCLC8Rd96Rpkew3bfs64xSWzngp8rc2qUD6xuQVtgHOR9PJCxa7sB09PL/zBoUtS94PRGXJe5h
	OHDZcMQnYLSwev8Lb2AmYhAutq13qOPhXnS4B7SEihA9uSwsQ1HVOVQsluMQsDAp3u/auLqSpZP
	6uWcNXiFKqiRMSRCtUSujIbhRvFxwTu5F+YWSk6DQLPelt4KJSuaYGK7J
X-Received: by 2002:aa7:db4b:0:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6ba37c7bea7mr18823509a12.4.1796140137370; Tue, 01 Dec 2026
 07:48:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
 <CANAwSgRaHubdh8o5Zd3k5Sa_jf5fWuEuCXqbQu7gGL71MwC+8g@mail.gmail.com>
 <20261119-re-anand-rockchip-hib-rails@iav.lv> <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
In-Reply-To: <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com>
From: Anand Moon <linux.amoon@gmail.com>
Date: Tue, 1 Dec 2026 21:18:39 +0530
X-Gm-Features: Aa3M54r5Fj_kTFXof30h4-4Olweua9OHWb47UKVSSb3Cx0_If3yCoWgWm9WOlzg
Message-ID: <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints in D0
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_074900_047322_54616AFC 
X-CRM114-Status: GOOD (  25.58  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor.

On Thu, 19 Nov 2026 at 13:33, Anand Moon <linux.amoon@gmail.com> wrote:
>
> Hi Igor,
>
> On Thu, 19 Nov 2026 at 11:54, Igor Velkov <iav@iav.lv> wrote:
> >
> > On Thu, 19 Nov 2026, Anand Moon wrote:
> > > It looks like we aren't disabling all the PCIe regulators (0.9V, 1.8V,
> > > 3.3V, and 12V)
> > > during suspend and re-enabling them during resume.
> > > Shouldn't we power down all of them on suspend and bring them back up on resume?
> >
> > This patch keeps the rails as they are: suspend_noirq() already turns
> > off only vpcie0v9, and the other rails stay on from probe to remove.
> > The 3.3 V and 12 V rails power the endpoint; cutting them in suspend
> > loses the state that the PCI core and the endpoint driver expect to
> > keep in D3hot. Doing that would be a separate change.
> >
> Makes sense. Thanks
> I will check the disable and enable regulators to help with this issue
> and will update you.
> > --
Since we tear down the clocks and PHY on suspend, we should also assert PERST#
before cutting endpoint power and clocks, and disable all PCIe
regulators to keep
their enable reference counts balanced across suspend/resume.

Could you give this patch a try? My RK3399 dev board is currently broken,
so I can't test it myself.

$ git diff drivers/pci/controller/pcie-rockchip-host.c
diff --git a/drivers/pci/controller/pcie-rockchip-host.c
b/drivers/pci/controller/pcie-rockchip-host.c
index 5b071bdc4f90..ef5626c145d6 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -841,6 +841,16 @@ static int rockchip_pcie_wait_l2(struct
rockchip_pcie *rockchip)
        return 0;
 }

+static void rockchip_pcie_put_vpcie(struct rockchip_pcie *rockchip)
+{
+       regulator_disable(rockchip->vpcie0v9);
+       regulator_disable(rockchip->vpcie1v8);
+       if (!IS_ERR(rockchip->vpcie3v3))
+               regulator_disable(rockchip->vpcie3v3);
+       if (!IS_ERR(rockchip->vpcie12v))
+               regulator_disable(rockchip->vpcie12v);
+}
+
 static int rockchip_pcie_suspend_noirq(struct device *dev)
 {
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
@@ -857,13 +867,17 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
                return ret;
        }

+       /* Assert PERST# before cutting endpoint power and clocks */
+       gpiod_set_value_cansleep(rockchip->ep_gpio, 0);
+
        rockchip_pcie_deinit_phys(rockchip);

        rockchip_pcie_disable_clocks(rockchip);

-       regulator_disable(rockchip->vpcie0v9);
+       /* Disable ALL PCIe regulators (0.9V, 1.8V, 3.3V, 12V) */
+       rockchip_pcie_put_vpcie(rockchip);

-       return ret;
+       return 0;
 }

 static int rockchip_pcie_resume_noirq(struct device *dev)
@@ -871,16 +885,18 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
        int err;

-       err = regulator_enable(rockchip->vpcie0v9);
+       /* Re-enable ALL PCIe regulators first (12V -> 3.3V -> 1.8V -> 0.9V) */
+       err = rockchip_pcie_set_vpcie(rockchip);
        if (err) {
-               dev_err(dev, "fail to enable vpcie0v9 regulator\n");
+               dev_err(dev, "failed to set vpcie regulator\n");
                return err;
        }

        err = rockchip_pcie_enable_clocks(rockchip);
        if (err)
-               goto err_disable_0v9;
+               goto err_disable_vpcie;

+       /* Re-initialize PHY, release PERST#, and train PCIe link */
        err = rockchip_pcie_host_init_port(rockchip);
        if (err)
                goto err_pcie_resume;
@@ -899,8 +915,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
        rockchip_pcie_deinit_phys(rockchip);
 err_pcie_resume:
        rockchip_pcie_disable_clocks(rockchip);
-err_disable_0v9:
-       regulator_disable(rockchip->vpcie0v9);
+err_disable_vpcie:
+       rockchip_pcie_put_vpcie(rockchip);
        return err;
 }

> > Igor Velkov <iav@iav.lv>
>
> Thanks
> -Anand

Thanks
-Anand-

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
