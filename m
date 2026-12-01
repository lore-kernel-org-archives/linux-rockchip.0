Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06CE606A33C
	for <linux-rockchip@archiver.kernel.org>; Tue,  1 Dec 2026 04:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b9nk2lJI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=MVMc8DLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lud6nAZ2yueoG0/EDu2F8inYQlRukKlDwO3hxB4JGo0=; b=b9nk2lJIQBHAW8fRp5xx8wF//1
	J+4Ga/Ea+l2BjkeIzrLGHU+i6tjwNDMCV9w6298yaRh6pjz/YVWiesKlVGkSB2qJlaEOH6ODhuzwx
	AmNmEwoTWGYN1g/i/7P/NW2124D1dtm/5I4OTwCjZN2btzF0NTPchx+EXMk9EWCGxt4QvgffD6rdN
	Uik8Mw5A5WvIVfCRsdVM6g4ggS4Am4NY3kOYgujFnUfRrLsqXZuKL3S4lJCVOfBfW0EVyYHimTQye
	rZiAkSWwAUb31migCFeopjLz2dSuy/bpZi06OMR/7G008TxzXd8JCRVplgxKguO1RuPcVkMEvHdLY
	4PHPdQWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFRi-00000006Z8K-3IE9;
	Tue, 01 Dec 2026 04:26:26 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFRP-00000006YuN-3uzM
	for linux-rockchip@lists.infradead.org;
	Tue, 01 Dec 2026 04:26:13 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4594548a91.0
        for <linux-rockchip@lists.infradead.org>; Mon, 30 Nov 2026 20:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099166; x=1796703966; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=MVMc8DLoo/U47rFsDc+OzEiK6JnrrAJEVD9QrFwwGRheE1Wv3gbXFUnm1hMO70tK0F
         3H6WmpqL5vKN3coX4v6ofdVtzsIA11kDXFmtUL3sOjZY6UcIu1QVlWuhmRlZTLE4Mu72
         LY7pxCjaTo4qMXuH2DOr0n3Yf2a8fyAxMt1aX7fRza6DYbq/CIZrXcYGQuCUT1nh7G9x
         BCwDz636WOz/XojrUiBrNus2v86/vCD7MHytzEjHtXO5KB2zsLwnGspx20x9by6u/3sC
         SJavSXzvElKnd0yBqBELVb5ONt5m11facvbySNYD6izwvz2uUKnRUfH13ILtq9ffYtX/
         XwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099166; x=1796703966;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=R0n170CCuchX56F+X4GnNJV2LSGkwRNdzehMX1jOuvgISl7NAO9KB2lEeL4pjVLxlO
         30+Wg5wDQ4z+axVJjdb7gm581O/BDObRtbjN92SIU2mSsIZQIBWsOa+YHWWEWJrfGFjR
         W8kNW1h94pameesNBoUStXBxiiOF8YVwEL3MQLWOCs6yXKLRpWePGUFo2aYeSkYUIDnz
         76vUh3sa1JHjFLd0z/l4i11gQte1pzvjHwpBIYvaZ50rNZRWOO6fyhudCuh9/KTj0sxe
         dkVI5Vrge1ffNOAd4cZmGsdP2gjC3KcP1c0+XQIhyv1wzM4km8FYK7ca16P3WgRqfqXl
         v0cA==
X-Forwarded-Encrypted: i=1; AL+hErFsXTEDP25p3uG1X+x9mNZhDJtoLUC09+plZrCVHK+iEy+mbS71stK2h9JXjVKo9z4NiKujz2OcjXWILVHzuw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/5NaK2+v+w7NsPdb/8OZo4orhF/mxZpMNBqbgPENd2M1aF6BEd
	Csu9n71n9eEywraj8HqH7pSlhbH2drREJ/hlb7Sn76zXXiGF0o+ekunC0bvd1m9VLHc=
X-Gm-Gg: AZFdTZflFZmDE+NSEcmNgVAThC5Sta2YIVwvVXpr4KBvB83ZDGNTuvUjsrQIS1m3VYx
	V/4vv8dwQAaEjuxQkidda2wuQ5Y+nrJvKGmTYNn9HPKdH/WBD5JNZAkptOXNRnrieGc4bB08u40
	pi1tGi8n2teeKi0bzNG8ZkI0eCg3qjE1F2MFVzkofERzvM8MnDNDgHaY5wgdPzgQQIQ/BsASp9a
	Usbfg/VZpxw8qWBCtk+Pe91/m0fNdJGSz1hzclX/cV74WjIWyNdc9hwE9NIf883KWxjlopVA/sF
	+uAFS1F+wRm1eAKQo7BoYY8DMpUNSslZ3C80rmdHxZho/Kle7cbxIFzmvvh0OhG17WKZ1Meg0Lg
	Ttc4lZSixriXDTQr+VlqGpueVFZkA98muN6+WFHwSlqZ3XgibaX6e5aaaVi2FzqOePoprzUFNV4
	HEjYPLo6qNY2UxU7k9PQpjzwjoRyZUDnxKgVvl5CCZl0pVvr0L5swgcsgxT5x518YXxhIJr4WAW
	TdopMhDLZL6/tdNftQ0b73K7NGXriwURP6GwXmxtHjI2+puCoqSHxiTGWuQL3BLtRImetkk25Y3
	rKB+MaBLJIp4qzc85zyn7siVvd/Fzr3xNbg+IF/W7WN/c/eBvsBgt1ZTVjJnUcJ8uic2vIGqA3P
	5JmFUCP39Fy1qQSl/
X-Received: by 2002:a17:90b:17d1:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b41c8e1735mr31830529a91.13.1796099166207;
        Mon, 30 Nov 2026 20:26:06 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm11978104a91.14.2026.11.30.20.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:26:05 -0800 (PST)
Message-ID: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
Subject: [PATCH] clk: rockchip: pass the mux mask, not its width, for table
 muxes
From: Dustin Lundquist <dustin@null-ptr.net>
To: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	 <jbrunet+clk@baylibre.com>, Jagan Teki <jagan@edgeble.ai>, Elaine Zhang
	 <zhangqing@rock-chips.com>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 20:26:05 -0800
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_202608_052759_1C713EA2 
X-CRM114-Status: UNSURE (   8.80  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rockchip_clk_register_branches() passes the mux width to
clk_register_mux_table(), whose argument is a mask. A 2-bit table mux
therefore gets mask 0b10, and because Rockchip muxes use HIWORD write
enables, bit 0 of the field is never written.

The only MUXTBL user is RV1126's rgmii_mode_clk (CRU_GMAC_CON[3:2],
table { 2, 3, 0, 1 }). Selecting the /5 parent for 100 Mbit/s RGMII
writes 0b11, which lands as 0b10, the /50 parent. The clock framework
reports 25 MHz while the MAC's TX clock runs at 2.5 MHz, so at
100 Mbit/s the link comes up and receives, but nothing sent arrives.
1000 Mbit/s (0b00) and 10 Mbit/s (0b10) are unaffected.

Pass BIT(width) - 1, as clk_register_mux() does.

Tested on a GL.iNet Comet (RV1126, RTL8211F): with the fix,
CRU_GMAC_CON reads 0xc at 100 Mbit/s, and traffic passes at 1000, 100
and 10 Mbit/s, full and half duplex. Before, it read 0x8 and nothing
was transmitted at 100 Mbit/s.

Fixes: 30d8b7d43c84 ("clk: rockchip: Add MUXTBL variant")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus 5.5
Signed-off-by: Dustin Lundquist <dustin@null-ptr.net>
---
 drivers/clk/rockchip/clk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 10df21178ba4..19f737722ab1 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -546,7 +546,8 @@ void rockchip_clk_register_branches(struct rockchip_clk_provider *ctx,
 					list->parent_names, list->num_parents,
 					flags,
 					ctx->reg_base + list->muxdiv_offset,
-					list->mux_shift, list->mux_width,
+					list->mux_shift,
+					BIT(list->mux_width) - 1,
 					list->mux_flags, list->mux_table,
 					&ctx->lock);
 			else
-- 
2.47.3

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
