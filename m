Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C70606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 18:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6oAAMK0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da6KuJl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zakEvTLRJqoHqvfuHNHDqhYopDEM5zyh15PyljhRTSo=; b=J6oAAMK07YkEqoT7qxBqWm5PDX
	KlZhZGyXxoNcTpElEYteOA4H5zpHav1Mvff0AeRvzY0xhyXdLHxEQB7Pd0noj237gbYD87N3sznrP
	elXWgRYluS8VbE37aZDMpf17aMPovG1Wrz2Eh9Rc5FMMuokdYS1KMLO982eX1EjsMyP86jXjFuBww
	43h4k+xle38blx/s6Z2WY0y5Wr3Od5vxHeRRZSrTssI6tTsulyEebt8ZuJFbSzSQPnAxtgYmSokKt
	Okpz/RK4SkFT1KSvSJhM7ri24xgigYL2jfOe+XT/UF5MWqY7ug7XdH/IH3KlLVf8bI5+8+z1E4NrP
	G1LNXZXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRT6-0000000E0hG-1U5H;
	Wed, 23 Dec 2026 18:53:44 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRT0-0000000E0ft-0btj
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 18:53:42 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1217660b3a.3
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 10:53:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052017; cv=none;
        d=google.com; s=arc-20260327;
        b=fTbpfB8Ic9w2Pxz8Y0pPZ7zos0AElWK2t0gln6VM5GoJqXefk+w6Qf9H6tS68+moPG
         ecWH3YL0KfeBbJMBuSkEOGKc2QphwKdCZdgcx3pqmBBDXIjot25s0SiEybfQ52nnxgu/
         RgrcoU9sRNW4ebf1WTe89SacdDP1uQPwOkiYwUyNunw0B2/4SB2Kf68rHYseOq5DLCQc
         mwQK8Ox/HDZYXe6ODd5/EUpsb92q6n0Weqh0XT1eoOjv3JKA4jrO0IIAhQmwXYExhcim
         SLr8ULBrRNVYtidW7ZPCCz6NIPi8l+FwKYzhVaXtvKXSR+oE80I+vSJN1VovmRrnNuN5
         nXIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        fh=mR2Dz3GLI+nL+yz8DzhS6RDa2ZkFZNPts27okj09DBc=;
        b=ebXc1T3q34eRqhjGDPx3XCCVM8p0iY8wHmTS0EERGq324kgnlhqiG3fIl7ETmDUWNb
         dy1PeVwiRsYLNaI+enpJ2Dgl39ozCutzh+JPThYsAn78+5OMKT8c4d+o17actOt3LuUg
         gGCkjBJKiTVR4/naOoXwMwdd6FOXgwgG/CvHY2uhp1j3IMnwHu2+EnPsU/ND96u+9FHs
         kKsrzg0F2AL+gjmYSUm7PgoF3iKcDdwEvOhW6xN0GNROCwoyK+h4jJLiVBD9Fcb6Ta5i
         t3CwPP4ZKtbuiCrs5QYyg2xpBg6Bf6mIHuY9r3B1FbpaFjUrq5lXHGIYiurNybwFNgfA
         3fOg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052017; x=1798656817; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        b=Da6KuJl5tCvCM3Em+BMUVnt48jmkLcgc/r7/Wq3mQwxiD9SMkfUa0pL6S0Lpa/7y6i
         Als1xiobqs95Ae/quHZuxrndQxgEubGs2qgUowTW4wXN5sqjpvSUtV86LfXSUuRrKRph
         3u+ONtMO21Rh1hN5LOURl7KF0t1YrCxBAOS75YDsFoa6NU9rxrDNNkoKGeJSw7AGOYI7
         BJayUynJ2N65uLQd4sizkgq0qrIq+OyAKTP/O2WF9XcdSO5odjGEAJ8PsU4ohoiZPDBG
         wruK5d8Jr6k9BVQUlWbAE1hDxmdPm48B88NDA0PtnNMFaPt1C0eoT/AEnPLsc8o1m1ju
         eGMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052017; x=1798656817;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r88DmF9jCBfe6V4iDejz22PjnRvwrA9RzODp6w3NDFA=;
        b=Wav09e37JmGRkKmN5z65LWTPET8jg53y83mB6mYmVxjAmKrNglYGwDrlfip5vgp7cP
         pn72Th/O99Mt1mx1NU7wVq3X2vy/K1J6t3aBMiNr4x4Dck1u+Ehd5Ku8+nBwV70hbBx7
         oO6O0LpwYJ1LmXMFP9phu0lNQcffTGBqlhkKyVQnw3Wu3FGpq/X/l4Gdvm8gYddaOFxy
         I8kbHYRrRVZpRKL0QsWnhXrSVm7MokiYaOFcZCh5gNFkVBj8RTWQQzSm2RSdPzRGCA9J
         tKleJ14PAeias9t1pVKjM1LhCTsfwiK2UCI8YdJScFjtW0p+a7MJ5r1/M5h2+JKAY2rw
         45TA==
X-Forwarded-Encrypted: i=1; AL+hErGtpjtQYs6PQUQKXuJvKviEg019tNVWXr+xYEM80URTesVqc16Ua1CcmZlPKQZaQznMd2VWzI9gUUvD8RkKuQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF+6K03nsQ2zp7bvwLEmKXi6NFvHXdQ79oCBjF7WFyVpjAlQj7t
	4CTDbu7iAxx+FlKELYDQosFBAbV5hvmUDdEg9XecoVGEt6Cv3mO5TIrqWLannWjmRs1faiFkLOR
	d/C930QLBo2FDKNTx3g4T1vpTt4gQwHk=
X-Gm-Gg: AZFdTZeOEAimlRlbaYOiiyH5q2D7mmfrA7QfoJG/vb2mR1/08tK5Dwf2NcJHNohC43M
	Ypx5jAcXLnQQuM6kUtq71F6DisM8b5FQF8R2g6I+SbYHWS7P4T172yzm3Te5w8bbNAlF9IgatHD
	5UIlIYnuefnpP9qRjXf5f/mpfZBrF2QXsZ19Og34PLG8GFRhgeec42RjxxPqTf3XxOtPpa7PVo6
	S97ZIXc7lRd8gasZohJ47DhbrVVU7tt2Z/UivbZHz/DIVOoT9nxcURWbwS3EVO9BoauW+av5UZf
	mKlqrz7scHQp0S7664fi+EWew6gp8uF1NUj3ae6vHyKBdMdCO6FarHsyJnO4oZmSyUuuev4EMS9
	W9V3iK7y9gcyW9KQTQd5tkxRcIPU4EUpPeIhJ/nyxWgFRGX4VQk+omJU8TaZaal4bo64VxS605i
	NjlyrfXzauIYHXEYQEvgk8oYYtkJZSvaMeSEVluBCJW/zSx8bivBNY1eQljkt9vLa9rbmTwVfr1
	j5bE5Vbeg/VvL6y/lLkfyOs72aqKWrH+LxkPg==
X-Received: by 2002:a05:6a00:288c:b0:8f2:50bc:d284 with SMTP id
 d2e1a72fcca58-8f274dadf44mr5540357b3a.52.1798052016580; Wed, 23 Dec 2026
 10:53:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com> <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
In-Reply-To: <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:24 +0100
X-Gm-Features: Aa3M54qT83zu-G6IY9fKqgQoLIfVQu5J2Sy4ZWQExTn0mU55dQ2jjB7Zrv2wQHs
Message-ID: <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the
 bus format to the bridge input
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_105338_200552_7D9AFC23 
X-CRM114-Status: GOOD (  21.44  )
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
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, dri-devel@lists.freedesktop.org, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>, Alexey Charkov <alchark@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:07, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Propagate the output format to the input, so the negotiated format is
> > available no matter what follows the bridge.
>
> Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?

This is error I got without drm_atomic_helper_bridge_propagate_bus_fmt:

[drm:drm_atomic_helper_check_modeset] [CRTC:83:video_port0] needs all
connectors, enable: y, active: y
[drm:drm_atomic_add_affected_connectors] Adding all current connectors
for [CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_affected_planes] Adding all current planes for
[CRTC:83:video_port0] to 00000000bb6b4cd1
[drm:drm_atomic_add_encoder_bridges] Adding all bridges for
[encoder:84:TMDS-84] to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
0000000065d096b1 state 00000000558f815d to 00000000bb6b4cd1
[drm:drm_atomic_get_private_obj_state] Added new private object
00000000903ba0d9 state 00000000e0a09c87 to 00000000bb6b4cd1
[drm:drm_atomic_bridge_chain_check] Found bridge chain ending with bus
format 0x1018
[drm:drm_atomic_helper_check_modeset] [ENCODER:84:TMDS-84] check failed
[drm:drm_atomic_check_only] atomic driver check for 00000000bb6b4cd1 failed: -22
[drm:drm_atomic_commit_default_clear] Clearing atomic state 00000000bb6b4cd1
[drm:__drm_atomic_commit_free] Freeing atomic state 00000000bb6b4cd1

Note that the HDMI failure on the H96 has been resolved by fiddling the pinctrl
settings. See [1].

So if you think these patches for dw-hdmi-qp is useless, please don't spend any
time on. I know the drm maintainers are swamped with patches already.

[1] https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > There is no functional
> > change when dw-hdmi-qp is the last bridge, as the glue already uses the
> > output format in that case.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index 9842209288369..eed249aca1e23 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> > +     .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >       .atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> >       .atomic_create_state = drm_atomic_helper_bridge_create_state,
> >
> >
>
>
>
>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
