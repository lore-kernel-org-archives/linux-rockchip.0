Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC237606A683
	for <linux-rockchip@archiver.kernel.org>; Fri,  1 Jan 2027 09:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a7AEQVqC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLi3gWCX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nfCfh5YLj1wXkmJdW9Tl5UYopOZPyCio47Vzosr6h1E=; b=a7AEQVqCz78CFVM1xiRZEGETjH
	2vFuBEtivGAV92jwPoLVMT1HXL7vWOj+MjhuBL7CEy1FQnlOejxzNli/fSb5RDbEXsdt2j0jbmR/w
	9DQaevNcCe1pcoWrBWpALo2MZcRrfcZGQhz+GH/eMH7+B2D1IwQQ6mDOtbBLx2OuYT2LP7ZRW4rVw
	r6NP++nD5St4DdbVE9+KLrTwUsYAnFYvJXK/9ronIw2W1gK9lRmaRksrWTlFmJEMHSztHzPBpq4Oo
	2CjvZTcAr1Ng3twpKjsW2AorEWBR61a10X1SLZCzGveWlmKhEufxEDRiaWQJ0xclDDodLrtBA7gtc
	Qfjs41Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZ7z-000000013ci-0x7z;
	Fri, 01 Jan 2027 09:40:51 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZ7x-000000013c3-0FF7
	for linux-rockchip@lists.infradead.org;
	Fri, 01 Jan 2027 09:40:50 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33fb4680717so18017509eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 01 Jan 2027 01:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796448; x=1799401248; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
        b=fLi3gWCXDyekjwKOj8kUTcgZBtrKvwdjSXPUKF1hfcb3GjJfnNmGMaQp26G8alaFc7
         /MeFqSjrQX1pbO3L6/ky5YIQMkXQXZyihJXS5rNHYIhLVg4e0jBgPrmFsg2ZmewlBsfS
         BorfFo0sGRZdhT++2M8QBRmA8RqSXF6QX4+C0PTWQsz36L/rr6PrP4TAQAA3Mr6rZgc9
         A0PgBZcclJhFwo2JnURTpqcz7FqDduhoG26ZUExGPw+OkyAy+klzcuQ+0aO5En0W9Pox
         ReDUy35tEvClcbcn47LDYMmimx7xTDgjdMu5fSK2L5bI9M4B0Mc1dincoThkgMmfaqLh
         /cEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796448; x=1799401248;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
        b=wJ8VNjfw7PkOi0iXfOOMSvT4FZcwmXUypMjwtZHt30zSunxRgFNFTm5UWzXMPRcakl
         UfXigHExe80JO9GVDvPhLU/ss8hs2/gUqrRrOPD2HR3qRck4gk/kT2DwxKYx4Ku+pmIU
         10VZr8GsXwOmjizOG3JcPhWWDjOc8G9Y0bU6bTs6m9lcbh1gSgZTsZhVYpr12WWqvwHX
         AeeJ2cFYsDVUO5v7+6YU9OrtWLKdZjyKAU002kzaEI4HXik2LpzJA0XG46SC5UehXKTT
         LLLsRgaypjkdnxkJRMYNIeZZ4hviJssiCKwuFoyLbkmlIg7vZ8NRwSCpuVgirEj85Eib
         hH/w==
X-Forwarded-Encrypted: i=1; AL+hErH42mXbkm7DZhh/std5yywHOM0lZ6sYZi/7IUYDP6Oz7bprEY9lnP0LCRZ/MMFgPthCjgVtI4vvA3ppTMxMbA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEp+25v5JGfPsqqyPT6aulF2t4N5ScMSD8xaQZmKyKRfoqJrcFK
	idG0g7IBhEoLkgEufQpUWznXzXPPuYsYZommtYrud50uEaw3xu2uS+ri
X-Gm-Gg: AZFdTZc2cWSNi9QXJi8qKxZmnYLybnu1TaFNnJ19oROIhhg5degur+b1G9oVFTYYNlo
	n+8g0KITllGjAxjaXuwHFSjhx44pTUBwAKB8s5eVyu/KaZA0iQwH0qyLIeVhze9VKk+twmRHwOZ
	mX33zMkF7KZ4tLWGFcYocI3RfrBeKrG7d0wiBMfpPuCdNCTP0+No8PBzqO+xvSaPU8ym9iaP+Q/
	5HzFz+MfU34S5zjb37oG1S3wFYxcOl4CHuYck2aOCD+ujlDyw+nwHnfQaMVxiWviT2yBgSschyx
	2yph6SywZradMS8BS3dGgyi0Ao9zdWR0rcW1POHVg90qmtu0cdvOFzcIlSn3xD+4zmPzsTJj7rZ
	aRXAckX15DFOuNOTF2Gud1k8/n1cKLXVb0AqESWGPCR+23Nzh3h5SNktTKc9n5sjgBFmamCQtMi
	YUSteDlJkIchCxOfF1eejVlNS59e69kRadNmmNk3VpCIdE8HUwq4tSLX1+mEbeXrD+Qk+M8m8IK
	aiwYG6/ucPCjVX2cLE4+7kWv7+MHh7j0isH+9K2rjzXIjXEI3w0hEcTGg8+YUPu7vNuAD8yuM0m
	1xqcAKhGgtzvx8ObzqLfnWf78EtcnxRhs6lZ63IiSq9sFam/GUEvpS15Zl9nKVT4KsxkHTR7AX3
	DvoQ=
X-Received: by 2002:a05:7300:538c:b0:38d:9c17:f085 with SMTP id 5a478bee46e88-38d9c17f51amr3843135eec.26.1798796447921;
        Fri, 01 Jan 2027 01:40:47 -0800 (PST)
Received: from sinistersix ([2402:a00:163:2ce9:e956:f84a:5439:4d87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm55086573eec.17.2027.01.01.01.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:40:47 -0800 (PST)
From: Shail Parmar <shailparmar26@gmail.com>
To: andy.yan@rock-chips.com,
	sebastian.reichel@collabora.com
Cc: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
	Daniel Stone <daniels@collabora.com>,
	Alexey Charkov <alchark@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com
Subject: Re: [PATCH RFC v2] drm/rockchip: vop2: Add clock rate mode check
Date: Fri,  1 Jan 2027 15:10:16 +0530
Message-ID: <20270101094016.590344-1-shailparmar26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
References: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_014049_104117_3EDF8D48 
X-CRM114-Status: UNSURE (   8.45  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5keSBhbmQgU2ViYXN0aWFuLAoKVGhhbmsgeW91IGZvciB0aGUgY2xhcmlmaWNhdGlvbi4K
Ckkgd2VudCB0aHJvdWdoIHRoZSBSSzM1ODggVFJNIFYxLjAsIFBhcnQgMiwgcGFydGljdWxhcmx5
IFNlY3Rpb25zIDcuMy4xLAo3LjMuNiBhbmQgNy42LjEuNy4KCk15IHVuZGVyc3RhbmRpbmcgaXMg
dGhhdCB3ZSBuZWVkIHRvIGRpc3Rpbmd1aXNoIHRoZSBsb2dpY2FsIHBpeGVsIHJhdGUKZnJvbSB0
aGUgcGh5c2ljYWwgVk9QIERDTEsuIEluIGR1YWwgY2hhbm5lbCBNSVBJIG9wZXJhdGlvbiwgdGhl
IGhhcmR3YXJlCmNsb2NrIHJlbGF0aW9uc2hpcHMgYWNjb3VudCBmb3IgcGl4ZWwgcGFyYWxsZWxp
c20sIGFsbG93aW5nIHRoZSBwaHlzaWNhbApEQ0xLIHRvIHJlbWFpbiB3aXRoaW4gaXRzIHNwZWNp
ZmllZCBsaW1pdCBldmVuIHdoZW4gdGhlIGxvZ2ljYWwgcGl4ZWwKcmF0ZSBpcyBoaWdoZXIuCgpP
biBteSBSSzM1ODggc2V0dXAgcnVubmluZyB0aGUgUm9ja2NoaXAgNi4xLjc1IEJTUCBrZXJuZWws
IEkgdGVzdGVkCjY0MMOXMjQwIGF0IDIwMDAgRlBTIHVzaW5nIGR1YWwgY2hhbm5lbCBNSVBJIERT
SSAobGVmdC9yaWdodCBzcGxpdCkuClRvIGVuYWJsZSB0aGlzIG1vZGUsIEkgdGVtcG9yYXJpbHkg
cmVsYXhlZCB0aGUgcGl4ZWwgcmF0ZSBjaGVjayBpbgp0aGUgVk9QMiBkcml2ZXIuCgpUaGUgbG9n
aWNhbCBwaXhlbCBjbG9jayB3YXMgMzk2IE1Ieiwgd2hpbGUgdGhlIHBoeXNpY2FsIFZQMyBEQ0xL
IHdhcwoxOTggTUh6LiBCb3RoIE1JUEkgaW50ZXJmYWNlcyByYW4gYXQgdGhlIGV4cGVjdGVkIGNs
b2NrIHJhdGUsIGFuZApib3RoIEZQR0EgcmVjZWl2ZXJzIHBhc3NlZCB0aGUgcGF5bG9hZCBhbmQg
ZnJhbWluZyBjaGVja3MgZHVyaW5nIGEKY29udGludW91cyAxNSBtaW51dGUgZGF0YSB0cmFuc2Zl
ciB0ZXN0LgoKT25lIHBvaW50IEkgd291bGQgYXBwcmVjaWF0ZSBjbGFyaWZpY2F0aW9uIG9uIGlz
IHRoZSBWUDMgc3BlY2lmaWNhdGlvbgppbiBTZWN0aW9uIDcuMy42LCB3aGljaCBsaXN0cyBhIG1h
eGltdW0gcGl4ZWwgcmF0ZSBvZiAyMDBNLgoKRG9lcyB0aGlzIDIwME0gZmlndXJlIHJlcHJlc2Vu
dCB0aGUgbWF4aW11bSBwaHlzaWNhbCBEQ0xLLCBvciBpcyBpdCBhbHNvCmludGVuZGVkIHRvIGNv
bnN0cmFpbiB0aGUgYWdncmVnYXRlIGxvZ2ljYWwgcGl4ZWwgcmF0ZSBpbiBkdWFsIGNoYW5uZWwK
b3BlcmF0aW9uPwoKVGhhbmtzIGZvciB5b3VyIHRpbWUuCgpCZXN0IHJlZ2FyZHMsClNoYWlsIFBh
cm1hcgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtcm9ja2NoaXAgbWFpbGluZyBsaXN0CkxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yb2Nr
Y2hpcAo=
