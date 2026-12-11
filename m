Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B983606A325
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 12:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uerGWVyI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Q486jO3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xu9brekKt9BQS96V1c0PdT6emzgbkssDZzuI/oz53iA=; b=uerGWVyI1/3K/1sopYNG7BK9RB
	Ji3BAU3Ab2NkIUpXZF2HN6fDvFgTxjQ4eToGDHapK4Rmn3zRWXF9PwpwxphlyD24hhAAiPB30hPpe
	Yv62ZrDM67KGxnEupiCkT30Qfevt7Q2XufBMR5dkRnuhsjy6zJBdFyiTN1ZdZ8PORGVXaV+UDxujN
	Whmnu9ZfQ/wxKY3HmvZizhn5BekGkhtmsvIRghB+lUiAaZ7FwcX3UmxlkMoNowQsQbr5+KIYsxxPi
	kslnlrOxF3q4ktce66FQZV6fQ1VDWfnJCJJR7cfO8McZSVMTYuDJ7+BhtO/17R3yFnR4H2O2zyyHV
	4rYqBDaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc01o-00000000itW-07VZ;
	Fri, 11 Dec 2026 12:47:12 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc01k-00000000irS-38Zk
	for linux-rockchip@lists.infradead.org;
	Fri, 11 Dec 2026 12:47:10 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f04b676219so6378265ad.0
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 04:47:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993228; cv=none;
        d=google.com; s=arc-20260327;
        b=XX1EEPyxAGaXmDTYW++nhT2GxqogwzWSiftzVzKKDzmRLY//JLst1urWK2hyxva2Mb
         MQSeNeG6QUXiCVDAq67hllctBCQRimPBAfBJPG4cFhx8tzPpERhxoheQh7fwbuV4i/pp
         U3nlF1/2BwrkdQ/Jp+tUDfdP1tVP5J4K2BFgs6bYr1KHaIcFqMYMOOg/69w00bLsiqm9
         7P9wt3wLnD3vc+we9in7qLl+heyzvSFcBJ3fXcx9CdUu0qIHeKC/4KfQbSKZ2Y0EhUFt
         qGvDTyhYol+k6eFnrWxTyyBmkGpYmY2z2sEirwZgvFjAUVXNEQ5kqYha2qlXtmM1IXhP
         1ywQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        fh=OSN4w9bMDkujFwao8RAgmAKbkj45dN/wRn34XnwhhqQ=;
        b=EUPt7SQjPniNZa7AuVrciSJklJZ8h4kjLNZvmY8eMPksjj57ZrlX9ZFNfmcMc2l5hb
         GG3V6X2bBQToCoXbqH8vs69VbLmX5uB+FEd2VHDq7b6q4fS0swFUJhgWRdl/jK3u3Mgw
         +2IT1RLBmeEwP6vvv3elkYjWroCZcn2hfLeD2h+F8gx5C9au/Y2ecl+PgeOYForTwNtU
         bRLxoBwr48Cdf8yNs3y7CAa7HeYmCTXWUv7METVVoIhsGQjwNWmKJ1vQqRtHTYdMjwlU
         mY1eilLMLdrZCCoiNAPLHefNQt7aNRy1E7jvPEFAAskMFB5QdVEsgwtcBDR6uYFmrtPT
         VIDA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993228; x=1797598028; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        b=0Q486jO33N3aFk/gr5plg/I90ykWKKPeFIAXCR6zkg632FvtZ1HZoWC7O3zpDyCxnV
         QtRlVZ2BfkgOeab+MRk5V+KypLrdroAVnzYxtHxk6Fx6dmyC1brGAARFa99RmN/3skOp
         uVKLSSH1pR6dywopD+cXAWdezmVN6Z6aJUn/bX0CiqtJQ+LqZ6B82J3s9sYK5pBi4CSv
         jaLhdh24YA/EU595Z3H5BGQn/QKqsO7NdXagUxu72pq/5Y26p1D4RFyCRHVA0qIdB36i
         28uhiwELjWwhZRtAXqYZP2Ymb8An21zny5sGeQ5p0vNAhqjW0CHH2XQS498ra3Hwqhnw
         JIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993228; x=1797598028;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        b=t8gk7WwiGky2xmsQJaRc0BihdUDAN0ZyierU0U09+WzUD2IWJS0s0G+G4zFJV3njEW
         MQ8doUf7yan2IjBxAXnwEr8rWtLG8T+hIFDGrhwzXsTYGlTJiAh6iMhWSoD7aWFxxw5I
         93iU1dKLclEjS431cMyWW+SOCoQWE7QD6MbKvPg8LdNXz/gQWRz6CDNhPC9snIGxBogd
         PRV2i9EFwcCnxmeu3nRRwGUAEKwpWHhQDhTWxPQRXVs+lP/i1mPDZlfkX/+qGBvV1BSH
         iMmTWvc76WAobA/9BLYCtN0Byri+3aUWh7p+R5FoY8jbpHI5k1qFLPJKE+EhQ+KKWAEm
         O+PA==
X-Forwarded-Encrypted: i=1; AL+hErE8eB22eqh/AzvI1vswMaYADkexF90+w2WfHVtRKkVn/b6FBVsBJcgHlvx192yOzhVcdeEQ8BomQWlQrBul/Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGufH5f+4n+J2sT6JGccGlImyf2faOYsZH2FZQgifAW1ZKKdU93
	td7TXwV4VVHxIy2dxzYjQBQDReCcS70znvSnsgw68THXd/1yj4iKgQEK8BDkrqQ4MZHO5aArAJX
	r39CIqz3YG2wW+JJ0VDMPfr6yUW+oaQA=
X-Gm-Gg: AZFdTZfJ4/FHhryyy1G90H575IJEyiT5nryKr/xVfPETGMBOHe11vj6alQvZmSLghJi
	IATjgJKrIbOakqh9DiPqlg2jzlAwdeH8bcVOon9B7XOg6QrWKpJibjmkkZp0VCVGU9+cleMPXVR
	CB9VtmKDsvl6Nb5xfdW3l8KA8o3/KJ8OYE7In41e4S6mgJAYMMUNdFNrfQd4BAEqmyhdjZJC9S9
	z8uEJZ/nwNjO5rbrG31kdLfYrlyyIa4Y8CvKGt2HYGkD30Fag9aUpOZbZVd+W1anmBTpgRdDF6q
	oUZxTXeOwlITn5N06Yqox4Wcxb7LHBE8HTGbi6QdDXgyNjaqJ9UEWL8y+t1DCCYqfB33lg956mz
	m75fPvori/ZFFSacX+1V68/4sCk4scbN4EczvDtvSxKFuuh1741rzS8oXzm8RRyaw3QbrWOpy7n
	C6NJUnWynV79cVJpFG6F1aamkxs6Fgg54iqfFWW0KTUbrI4NGNEZ4=
X-Received: by 2002:a17:903:3b8c:b0:2ed:fdb:b37a with SMTP id
 d9443c01a7336-2f47b58fe3amr27231335ad.4.1796993227542; Fri, 11 Dec 2026
 04:47:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <wvxnbkdpSfydRP5z9FGUhg@collabora.com> <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
In-Reply-To: <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 19:46:56 +0700
X-Gm-Features: Aa3M54pys_bMFiVEyfr7MWESJvawdlmRkjlMtg2EgS8l2-GMQAOiyvC6zGnMOe8
Message-ID: <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_044708_796749_E72CACE8 
X-CRM114-Status: GOOD (  13.42  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

>
> As this is untested and changes more behaviour than Arina's patch,
> I'd suggest taking hers as the fix for stable. Once the board arrives,
> I'll test her patch first and then send this as a proper patch on top.
>

I received the ArmSoM Sige5 board two days ago. After setting up the
testing environment,
I tested the patch on the board running Linux 7.4-rc6.

Before the patch, HCLK remained enabled even when the device was
runtime suspended,
so the clock state was not consistent with the runtime PM status.

-------------------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$
user@debian-rockchip-sige5-rk3576:~$ cat
/sys/bus/platform/devices/2a610000.sai/power/runtime_status
suspended
user@debian-rockchip-sige5-rk3576:~$ sudo cat
/sys/kernel/debug/clk/clk_summary | grep hclk_sai1
[sudo] password for user:
                hclk_sai1_8ch        1       2        0
198000000   0          0     50000      Y
2a610000.sai                    hclk
--------------------------------------------------------------------------------------------------------------------------------------------------


With the patch, HCLK is disabled when the device is runtime suspended
and enabled during playback.

-------------------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$
user@debian-rockchip-sige5-rk3576:~$ cat
/sys/bus/platform/devices/2a610000.sai/power/runtime_status
suspended
user@debian-rockchip-sige5-rk3576:~$ sudo cat
/sys/kernel/debug/clk/clk_summary | grep hclk_sai1
[sudo] password for user:
                hclk_sai1_8ch        0       1        0
198000000   0          0     50000      N
2a610000.sai                    hclk
--------------------------------------------------------------------------------------------------------------------------------------------------

The SAI has two clocks: HCLK and MCLK. MCLK appears to be shared with
other devices,
so I could not reliably verify its runtime PM behavior.

--------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:/sys/bus/platform/drivers/rockchip-sai$
sudo cat /sys/kernel/debug/clk/clk_summary | grep -Ei
'hclk_sai1|mclk_sai1'
                hclk_sai1_8ch        0       1        0
198000000   0          0     50000      N
2a610000.sai                    hclk
                mclk_sai1_8ch_src    1       1        0
12288000    0          0     50000      Y                  deviceless
                    no_connection_id
                   mclk_sai1_8ch     1       2        0
12288000    0          0     50000      Y
2a610000.sai                    mclk
                         mclk_sai1_to_io 1       1        0
12288000    0          0     50000      Y
3-0010                          no_connection_id
---------------------------------------------------------------------------------------------------------------------------------------


Playback through the onboard ES8388 codec works as expected. Unbind
and bind testing did
not reveal any clock count issues, although the sound card reported a
CPU DAI (null) not registered
warning after rebinding.

---------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$ echo 2a610000.sai | sudo tee
/sys/bus/platform/drivers/rockchip-sai/unbind
[sudo] password for user:
2a610000.sai
user@debian-rockchip-sige5-rk3576:~$ echo 2a610000.sai | sudo tee
/sys/bus/platform/drivers/rockchip-sai/bind
2a610000.sai
[ 1918.389672] asoc-simple-card es8388-sound: ASoC: CPU DAI (null) not
registered
user@debian-rockchip-sige5-rk3576:~$
---------------------------------------------------------------------------------------------

One limitation is that I could not build the kernel with CONFIG_PM=n,
so I was unable to test this configuration.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>

Best regards,
Phuc

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
