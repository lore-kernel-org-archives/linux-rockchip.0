Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4FB606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 01:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2lgcjybg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnrBJ9jD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=StdSPVHkfs8ZSQyMuF3XEL2m7e6lPG3OWK9LLrIcrbA=; b=2lgcjybghEocad3fBiBHf8asLP
	La97PRtb5KPR/JNcLMd5rUF45akq3BdX/DhCOyroei02k43U4QryE6OtKhgMV/Crv9FkFjDROo4b5
	p4fyfcbGuBgavS1xBC9eYgBFZbHz4nJzvSWsBnkc9jH/W+9E0k8Rn7tO7YW5N9ikFiwYmE/5GppOM
	VlcSzI/3Nb8sQIq9nKT3NIrrbtqDBKg2fQiLiF7l2hZr1rwsgUWL9NI6BJ1bdvV1xTLYqWyg+Ct3y
	51YiwPwbjzMv7pV7q9J2u9SM2u6necB3f6TU6G0w8LFZAOiQTVwB+kdtoHcOeCGX+S/XYgd1Jt8F+
	w8cwqPlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcC3k-00000002JGO-36PA;
	Sat, 12 Dec 2026 01:38:00 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcC3i-00000002JFh-2Rdq
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 01:37:59 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1aefd1bf74aso966277c88.1
        for <linux-rockchip@lists.infradead.org>; Fri, 11 Dec 2026 17:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039477; x=1797644277; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
        b=HnrBJ9jDN+YFXjOc7nW7tV3SawJieNHN7PubQZraZnkCd24iv/e/uzDG8UCPVnSPa9
         1Jp0zNG6+GferVbaAqz8+BqlD/wzH1ESMdhUr9Ujee9N2weMs368LcFWHhTArxovm85k
         b4Us4qwtyeXoDC9cRAJBdU619B/wWN7X7rsmkPd9avY4hcOeBinwdHI6rEvk7+dD0W7O
         F0Cqpa0dnOiguJfLB4jLJ+/v+6eUg97NYqsM56Tw8nCzH1CDK8iWvEH/pQiQapHJ1Zx6
         LG3A6xCgXvtGZBMZO+LhAfbLt+FNBKmxAoQFkaatxlxmJwGjCx4mN9EvcSQ9gM4TPGMN
         hNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039477; x=1797644277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
        b=d/ofMtAFScPq4K8gssypJ2F4diEvjWkWdQ06EQ1JiPJ/pWml6mWrUWeTRWmnZC0+is
         mArAK3zLFwIkaakMnWlcCzhXKHbScykmKgG2MZiHpmMMGW0JxMz8aD+YvfDKXGHL0zoD
         0zc7Uk76LIB1KNnACK3dnVqCiuIlp1N1lmXwGgC7XwxvnwlIZOB93KzFzcUrTycWSUjI
         HOygh0yeQOBBwSw+ErRJYs0nmbU0DkITrnF7CINXnkxbas5xWIxUu6338/ZmJ5WnoOhJ
         No8DUpsO1pwJfo0wBMRD+5EnzXs5ZMDH/9qYbITt4pB5vP/ZhX0dpXzDXVHSz8DnzKKQ
         7+hQ==
X-Forwarded-Encrypted: i=1; AL+hErGD/wB2Q8/8gMVfOVIMST20V9JJkrBVDmCd71zMsX0zhQadZrEZ3KZEPK+H+QgdP+YMaL9EiIv4MLTZHvVSHA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+JWd3aWbA0eoIZZogAoMGnxbIzjXmi1kIw1g86lccSh32PnGuh
	mjrdYYwzvXTBjhoPrjE473Z4EEmgaw79EIYOc4n2r3dvl6gRmI5xzS6h
X-Gm-Gg: AZFdTZep8mfgtn7urs21Qs1gPXOFdGJ4RpsEncPVxX60xH3rYyitTLS5Wi0R/2LVUxa
	93AEgjVmjCWZc9PgTvt1RefmtIpl+VduvBkqnbhpWC4cVZWC5fBUbV09Ota6DkAN+x0q2CFpYsD
	yLJxX3KjmHlV0MvhPLHAIcEBTo6uAeDIfFIr0buFdF6q7mPrIb9DZS32HeByKPugJNDZalOwuyF
	pYmXs4+Y0x0f56SJPaTJszb/W5j3Dx3vnqQFP63Vq/+GGA9BPAMkaX7G2XWmqUC8OW6q3o8PJAt
	3+lVD8H6Hdj7SzyKbAKLQ+0hcJs00rPskifImJPsi2xh8sf6s3sMPN20iKDegBJySvSC7SlSXTo
	WtuCC9Xbsf8/FUa80rHZiApdl48sVRxnX6FZ4k861a281WSvqhuO2GYAVnUu7RIY4SIM21WJC9b
	doKZ6gxg9K1BBHzz2ZpzNKjbpFA0WJwuBlE+E0tp0x9CB756NxRAypTYBSob34p5ERgvb1SaDFI
	uaoua0L5c9oSRGFhuqDa8DjqgCfHK9sPPImPmD+udHRm/0LsLQLGWam58T3whDnqSCsx35h/X4s
	h3I/WVOWVLqFhRTZaF2yfcAiYKG87Espt67e7r1vSAfjnke7suQy2/T9hB8WkZub/XUcRP9HmOA
	=
X-Received: by 2002:a05:701a:cc03:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b621657455mr421735c88.7.1797039477288;
        Fri, 11 Dec 2026 17:37:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm1119983c88.3.2026.12.11.17.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:37:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] media: rkvdec: vdpu381: refuse HEVC jobs without RPS sets
Date: Sat, 12 Dec 2026 01:37:40 +0000
Message-ID: <20261212013742.1736179-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172839.1695733-1-weihong.guan@gmail.com>
References: <cover.1795217229.git.daniel@makrotopia.org> <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org> <20261211172839.1695733-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_173758_626316_165EDAF7 
X-CRM114-Status: GOOD (  17.53  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

A follow-up on the nine streams, with what I found since.

The difference from GStreamer is use_delta_flag. GStreamer sets it to
0xffff in every set (7.4.8 infers 1 for an absent flag); my FFmpeg
patch left it at 0, so an empty, explicitly coded
set from FFmpeg was all zeros, the control's initial value. I'll
change FFmpeg to match. With that, JCT-VC-HEVC_V1 is at 143/147 here
on next, on next with your series, and on plain 7.4-rc6
(DELTAQP_A_BRCM_4 included: its set 0 no longer matches the zeroed
cache, the case your 6/7 fixes).

An all-zero set is still valid input, though: the uAPI doesn't ask
userspace to fill use_delta_flag for an explicitly coded set. So I
tried V4L2_CTRL_FLAG_EXECUTE_ON_WRITE on the two RPS controls:
cluster_changed() then marks them changed on every write, whatever the
value, so rkvdec_s_ctrl() sets has_sps_*_rps. It has to be set after
creation, as v4l2_ctrl_fill() clears cfg->flags for these controls. On
top of your series:

--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1261,10 +1261,16 @@ static int rkvdec_add_ctrls(struct rkvdec_ctx *ctx,
 
 	for (i = 0; i < ctrls->num_ctrls; i++) {
 		const struct v4l2_ctrl_config *cfg = &ctrls->ctrls[i].cfg;
+		struct v4l2_ctrl *ctrl;
 
-		v4l2_ctrl_new_custom(&ctx->ctrl_hdl, cfg, ctx);
+		ctrl = v4l2_ctrl_new_custom(&ctx->ctrl_hdl, cfg, ctx);
 		if (ctx->ctrl_hdl.error)
 			return ctx->ctrl_hdl.error;
+
+		/* Count them as set even when written with their current value */
+		if (cfg->id == V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS ||
+		    cfg->id == V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS)
+			ctrl->flags |= V4L2_CTRL_FLAG_EXECUTE_ON_WRITE;
 	}
 
 	return 0;

With that, and FFmpeg still sending all-zero sets:

- JCT-VC-HEVC_V1 143/147: the nine pass again, and DELTAQP_A_BRCM_4
  still passes.
- Without the RPS controls: 3/147, the other jobs refused, no
  "Frame processing timed out!".
- RPS_A_docomo_5 with / without / with / with the controls: 0, 44
  (refused), 0, 0 of 44 frames differ.
- GStreamer: 146/147, the same as on next.

The four streams FFmpeg still fails are NUT_A_ericsson_5,
RPS_D_ericsson_6 and VPSSPSPPS_A_MainConcept_1, which pass with
GStreamer on the same kernel, so I take them to be FFmpeg-side, and
TSUNEQBD_A_MAIN10_Technicolor_2, which GStreamer fails too.

I also tried counting the controls as set when the request carries
them (v4l2_ctrl_request_hdl_ctrl_find() in the HEVC run preamble),
with the same results; the flag is smaller and also covers controls
set outside a request. It does show in QUERY_EXT_CTRL and sends a
value-change event on each write. Fold it in or do it differently,
as you prefer. With the FFmpeg fix the series is a net gain here (143
vs 142 on next), so I'm fine with v2 as is; I'll send my Tested-by on
v3, with or without the flag.

The snippet was written with an AI assistant (Claude:claude-opus-5.5).

Thanks,
Weihong

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
