Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2A1606A325
	for <linux-rockchip@archiver.kernel.org>; Sun, 20 Dec 2026 04:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hpRfGg+v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=R8fD7zS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hzjS6Q8CKJxjCPr6GpAwmQpxR1qDJrPqXyvfi0FYxcY=; b=hpRfGg+vCfboKi5LEbsJTiKWz/
	5CF6ZhiAZECTEo/7fMG4tG8FaDVZc7X6ydsMJNYXZy2avewtk3/pb2REtT/6yVVY6iHnfZAUMDIv4
	Zn1OQk+wIfTMtSqUkIvnA8IlxCGUjAclNAhzXnpg7MzFUTqne/LzDSq+6Gi93c8Qo4M6RRpwtxxO0
	ydvngbW3m5V2OyklxZysaQHEqE1mSz0v1njBrBeieJbQ7Qn3IuESldNmT1SLBwxt9NhjFjJwYfXIL
	rPpocW9C3Kg1RYqPPMY9jqxAN/d8HaB07p86j2J5yIxx0QQH7Z4K2SvSb7/pBU3Gt9dJPfDnDP3Td
	9hVLo9GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8WU-00000005hGy-46Sn;
	Sun, 20 Dec 2026 04:27:50 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf8WS-00000005hG7-0Exl
	for linux-rockchip@lists.infradead.org;
	Sun, 20 Dec 2026 04:27:49 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c598d65ffddso204590366b.2
        for <linux-rockchip@lists.infradead.org>; Sat, 19 Dec 2026 20:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797740865; cv=none;
        d=google.com; s=arc-20260327;
        b=k3uvKJ7iVTh/+7rCZkgIcr+B/Ixo3xS32HNzk3URZGvY9EtthDLX0N3/bdRn72x4RL
         50DmZqKtdKp6wT5+pzp1QfpI/DE0jj9TGqgKcGfDKejK097A162F3S0fM5QazTUVEQj4
         geROC4DviCspPMi+TkF7to+0S1ntKP3X+d0Gvd51BaXivnvjlYPQrwlMdSk0cwQZBSIK
         OwmWX/Ma7v9LAZqGnqQE1RMybIVIGPacS64cGuZVB5uCcnum0kGzDMb3iWK3l74Ah0BE
         KVIMq8BNax7L/f9WsIpky/3FkeBhNBaMn8pyU+rVaODikf+JIQ/0a8/7mdNuHMtUZIBx
         2eyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        fh=g/rJTUZ6MXGZ1nbxweyfGb3crTC8UPe6aapHCakfxuQ=;
        b=NdNIfeioxP+Zorh8X9nSMM6VHDZhORUeSUWQgDwXB1CYFDjObDpYcQS6S25+fNkrOh
         lw6lwR+PCASU4dZl6alEkWbDkuTka+FYJXbJmz4+aH8+VW5qZ7RdQaWD1+EqfzfY5cy2
         bcAhSfIWIbntR52gRL+90GgrbRP+J/0PBnpnfP9DXP3nj/ZG7+fU+M4hebhzzytTA/n2
         Nf3zr9jUSpRd00TcG2f7juowEUwBKnT00xBDYFGdEgq+se/DTAWoJj4orgnmFmsjJLM9
         FgrgQY6CfH9lPrZ+bSlaJqwnSFOW67wZCeG1Lv9Mwtq7LprgYcljTKbcqQsnQ0nagOm6
         IgzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797740865; x=1798345665; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        b=R8fD7zS0sj7QnO3Cp5bNIz9A9FifTecbhCizy6zKb+MwVKmfVksxy4efWw8VChBrga
         wXaz7ytmu033czOw4Flxb+kqli5Csp5nLjEilFkkjOr7kGbgxpNoakueRBuO9dE7fXue
         WSMj2pDyx6x+RimcR6cvKZI8GoqPXVLS4untmJdivEeYNyjEZy8qDpcwCy1wyhWh62wT
         kXmQiZ1BG4DGQ+0ZFtiv4hW7N+0zgsyZNY5jstt8Zb4poeFsK62IsRWTvTQxkTdn+MSz
         7HHnYJD54p464ShH/PQWYctyXQiXPupIkYK7TRpvOHsuL00oIk/8SYowu+NIri75afFA
         HQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740865; x=1798345665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        b=RIteDlwurHG5pObbrFPQJEIMUe7y9h7Zkv1eCYrB00DHuBUqWUvdCzmCbFHo4Xn4cO
         HR4YUeYuKLgUFD1OQdiEM6BtwOgD/xzQbYpmP0Ix6GcxyDmPzWxvFa9fp+s3CWFuKoZO
         /RmptqPurayiD0VGX4P/IxY1oBMcgmi9eJHAZvKdLtgNntC6KoLa52PJJblmmto/Ki8u
         7zrSznoK7MvJ0pAUlfNNtCIptZctPCAGYsMnPaVphFRBoESanVNAY3B4bVSnQSehMbF2
         kKu+cfQtjqUrbB9eN0VE2Blt5fjs5ReCu3b+9DA0ATAVlXwiRpTudQ1SGgai/Dr79Y1r
         djow==
X-Forwarded-Encrypted: i=1; AL+hErEFwVS05KQ7xfRlf8mKjA39jMmw+u46Kfe5JQbkaPEVg3AXbmEFhHaIBi0NLePBCx5J7m0RRT9KDfYySQG2RQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGPn9LA4pia3ParAuaV0a6TGEpDVZg9zq73r884HhYhgUSsJqG5
	xArBSPzk4zIlFHMw3y6xtE9Tfb1eIA9A/DIjJiHqOSBPwbVPjl56YU06g0FIO82k8QeiGo1fSsb
	e8dsobjoK0vBXVMfIpRPg7Dw/CNyXFUyFDBseOIMtAA==
X-Gm-Gg: AZFdTZfmn+zX0vS8isRPvXC+GQSDpenSznRyr0ksXZiCjTh9nVa+3CLaT/Lgf0k+FN1
	I1G0IoU1Fml0Hzz2PmnuJcIcRcwNjUDShRYWQZBm/a4BKmY36cQuvJKyTR2/HWtV68+WCUI7Ew7
	KhEqzGalqsQTK6sHk/APBU1a7Jel+TdsTUZGa95kH6J7cgAXIQ0CastP02UoSn4KohDthlKHK/D
	NTyqcqTOldZ4wIPdy4Dlu2NI84R0/pQzk6wVLPfEy7yMoO2zelkIUphvTAX2QTolSq6vuJShnQ0
	Q+GZyjKo4Pz9tS8cDrsu4unMorSp0NrK+fTzdsUlITc9yiFm12Qp2LDlsXNL6Y/e7681tOqmPkd
	P1vJJPErB+ST4L44njChEYxMYRIoUxVmrEiQoaBSiDYhjiGFZ9xjbIMXJu/7TmqrkM9HFI8kjUm
	ANxJKpjpsgpWSF
X-Received: by 2002:a17:907:3d88:b0:c55:f4e3:8485 with SMTP id
 a640c23a62f3a-c599c6d9aa5mr145210066b.24.1797740865150; Sat, 19 Dec 2026
 20:27:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:27:34 +0400
X-Gm-Features: Aa3M54o7ppAPojOfurmZG_gv1W74jKcpKS8wTWXrTyTq8jdvkZx_ZdUF_Eze3TI
Message-ID: <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_202748_165657_7362B202 
X-CRM114-Status: GOOD (  19.96  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2hhb3lpLAoKT24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMTE6MzPigK9BTSBDaGFveWkgQ2hl
biA8a2VybmVsQGFpcmt5aS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogQ2hhb3lpIENoZW4gPGNoYW95
aS5jaGVuQHJvY2stY2hpcHMuY29tPgo+Cj4gQWRkIGEgZ2V0X2RjbGtfcmF0ZSgpIG9wZXJhdGlv
biBzbyBlYWNoIFZPUDIgdmFyaWFudCBjYW4gY2FsY3VsYXRlCj4gaXRzIGRjbGsgcmF0ZSBzZXBh
cmF0ZWx5IGZyb20gc2V0dXBfaW50Zl9tdXgoKS4KPgo+IFNpZ25lZC1vZmYtYnk6IENoYW95aSBD
aGVuIDxjaGFveWkuY2hlbkByb2NrLWNoaXBzLmNvbT4KPiAtLS0KPiAgZHJpdmVycy9ncHUvZHJt
L3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmggfCAgMiArKwo+ICBkcml2ZXJzL2dwdS9kcm0v
cm9ja2NoaXAvcm9ja2NoaXBfdm9wMl9yZWcuYyB8IDQ0ICsrKysrKysrKysrKysrKysrKysrKysr
Ky0tLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygt
KQo+Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1f
dm9wMi5oIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX2RybV92b3AyLmgKPiBp
bmRleCAxYzJkN2Q5N2E2YzIuLmEyOTA5ODk2YWIyOCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2dw
dS9kcm0vcm9ja2NoaXAvcm9ja2NoaXBfZHJtX3ZvcDIuaAo+ICsrKyBiL2RyaXZlcnMvZ3B1L2Ry
bS9yb2NrY2hpcC9yb2NrY2hpcF9kcm1fdm9wMi5oCj4gQEAgLTI3MCw2ICsyNzAsOCBAQCBzdHJ1
Y3Qgdm9wMl92aWRlb19wb3J0IHsKPiAgICogaW1wbGVtZW50IHRoZSBwcm9wZXIgYmVoYXZpb3Vy
IG9mIGRpZmZlcmVudCB2YXJpYW50cy4KPiAgICovCj4gIHN0cnVjdCB2b3AyX29wcyB7Cj4gKyAg
ICAgICB1bnNpZ25lZCBsb25nICgqZ2V0X2RjbGtfcmF0ZSkoc3RydWN0IHZvcDJfdmlkZW9fcG9y
dCAqdnAsIGludCBlcF9pZCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBzdHJ1Y3QgZHJtX2NydGNfc3RhdGUgKmNydGNfc3RhdGUpOwo+ICAgICAgICAgdW5zaWduZWQg
bG9uZyAoKnNldHVwX2ludGZfbXV4KShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwgaW50IGVw
X2lkLCB1MzIgcG9sZmxhZ3MpOwo+ICAgICAgICAgdm9pZCAoKnNldHVwX2JnX2RseSkoc3RydWN0
IHZvcDJfdmlkZW9fcG9ydCAqdnApOwo+ICAgICAgICAgdm9pZCAoKnNldHVwX292ZXJsYXkpKHN0
cnVjdCB2b3AyX3ZpZGVvX3BvcnQgKnZwKTsKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJt
L3JvY2tjaGlwL3JvY2tjaGlwX3ZvcDJfcmVnLmMgYi9kcml2ZXJzL2dwdS9kcm0vcm9ja2NoaXAv
cm9ja2NoaXBfdm9wMl9yZWcuYwo+IGluZGV4IGM0NDY0OGUxYmMwZC4uZDE3YmZhNTRiNTE2IDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9yb2NrY2hpcC9yb2NrY2hpcF92b3AyX3JlZy5j
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3JvY2tjaGlwL3JvY2tjaGlwX3ZvcDJfcmVnLmMKPiBA
QCAtMTU2NCwxMyArMTU2NCwxMyBAQCBzdGF0aWMgdW5zaWduZWQgbG9uZyByazM1ODhfY2FsY19k
Y2xrKHVuc2lnbmVkIGxvbmcgY2hpbGRfY2xrLCB1bnNpZ25lZCBsb25nIG1heAo+ICAgKiBEU0k6
IG1pcGlfcGl4Y2xrIDw9IGRjbGtfb3V0IDw9IGRjbGtfY29yZQo+ICAgKi8KPiAgc3RhdGljIHVu
c2lnbmVkIGxvbmcgcmszNTg4X2NhbGNfY3J1X2NmZyhzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2
cCwgaW50IGlkLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3Ry
dWN0IGRybV9jcnRjX3N0YXRlICpjcnRjX3N0YXRlLAo+ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgaW50ICpkY2xrX2NvcmVfZGl2LCBpbnQgKmRjbGtfb3V0X2RpdiwK
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGludCAqaWZfcGl4Y2xr
X2RpdiwgaW50ICppZl9kY2xrX2RpdikKPiAgewo+ICAgICAgICAgc3RydWN0IHZvcDIgKnZvcDIg
PSB2cC0+dm9wMjsKPiAtICAgICAgIHN0cnVjdCBkcm1fY3J0YyAqY3J0YyA9ICZ2cC0+Y3J0YzsK
PiAtICAgICAgIHN0cnVjdCBkcm1fZGlzcGxheV9tb2RlICphZGp1c3RlZF9tb2RlID0gJmNydGMt
PnN0YXRlLT5hZGp1c3RlZF9tb2RlOwo+IC0gICAgICAgc3RydWN0IHJvY2tjaGlwX2NydGNfc3Rh
dGUgKnZjc3RhdGUgPSB0b19yb2NrY2hpcF9jcnRjX3N0YXRlKGNydGMtPnN0YXRlKTsKPiArICAg
ICAgIHN0cnVjdCBkcm1fZGlzcGxheV9tb2RlICphZGp1c3RlZF9tb2RlID0gJmNydGNfc3RhdGUt
PmFkanVzdGVkX21vZGU7Cj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0ZSAqdmNz
dGF0ZSA9IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4gICAgICAgICBpbnQg
b3V0cHV0X21vZGUgPSB2Y3N0YXRlLT5vdXRwdXRfbW9kZTsKPiAgICAgICAgIHVuc2lnbmVkIGxv
bmcgdl9waXhjbGsgPSBhZGp1c3RlZF9tb2RlLT5jcnRjX2Nsb2NrICogMTAwMExMOyAvKiB2aWRl
byB0aW1pbmcgcGl4Y2xrICovCj4gICAgICAgICB1bnNpZ25lZCBsb25nIGRjbGtfY29yZV9yYXRl
ID0gdl9waXhjbGsgPj4gMjsKPiBAQCAtMTY5Miw4ICsxNjkyLDggQEAgc3RhdGljIHVuc2lnbmVk
IGxvbmcgcmszNTg4X3NldF9pbnRmX211eChzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwgaW50
IGlkLCB1MzIKPiAgICAgICAgIHVuc2lnbmVkIGxvbmcgY2xvY2s7Cj4gICAgICAgICB1MzIgZGll
LCBkaXAsIGRpdiwgdnBfY2xrX2RpdiwgdmFsOwo+Cj4gLSAgICAgICBjbG9jayA9IHJrMzU4OF9j
YWxjX2NydV9jZmcodnAsIGlkLCAmZGNsa19jb3JlX2RpdiwgJmRjbGtfb3V0X2RpdiwKPiAtICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmaWZfcGl4Y2xrX2RpdiwgJmlmX2RjbGtf
ZGl2KTsKPiArICAgICAgIGNsb2NrID0gcmszNTg4X2NhbGNfY3J1X2NmZyh2cCwgaWQsIHZwLT5j
cnRjLnN0YXRlLCAmZGNsa19jb3JlX2RpdiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmZGNsa19vdXRfZGl2LCAmaWZfcGl4Y2xrX2RpdiwgJmlmX2RjbGtfZGl2KTsKPiAg
ICAgICAgIGlmICghY2xvY2spCj4gICAgICAgICAgICAgICAgIHJldHVybiAwOwo+Cj4gQEAgLTI0
ODMsMTkgKzI0ODMsNTMgQEAgc3RhdGljIHZvaWQgcmszNTc2X3ZvcDJfc2V0dXBfYmdfZGx5KHN0
cnVjdCB2b3AyX3ZpZGVvX3BvcnQgKnZwKQo+ICAgICAgICAgdm9wMl92cF93cml0ZSh2cCwgUksz
NTY4X1ZQX1BSRV9TQ0FOX0hUSU1JTkcsIHByZV9zY2FuX2RseSk7Cj4gIH0KPgo+ICtzdGF0aWMg
dW5zaWduZWQgbG9uZyByazM1NjhfZ2V0X2RjbGtfcmF0ZShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0
ICp2cCwgaW50IGVwX2lkLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHN0cnVjdCBkcm1fY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSkKPiArewo+ICsgICAgICAgcmV0
dXJuIGNydGNfc3RhdGUtPmFkanVzdGVkX21vZGUuY3J0Y19jbG9jayAqIDEwMDBMTDsKPiArfQo+
ICsKPiArc3RhdGljIHVuc2lnbmVkIGxvbmcgcmszNTc2X2dldF9kY2xrX3JhdGUoc3RydWN0IHZv
cDJfdmlkZW9fcG9ydCAqdnAsIGludCBlcF9pZCwKPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJtX2NydGNfc3RhdGUgKmNydGNfc3RhdGUpCj4gK3sK
PiArICAgICAgIHN0cnVjdCBkcm1fZGlzcGxheV9tb2RlICphZGp1c3RlZF9tb2RlID0gJmNydGNf
c3RhdGUtPmFkanVzdGVkX21vZGU7Cj4gKyAgICAgICBzdHJ1Y3Qgcm9ja2NoaXBfY3J0Y19zdGF0
ZSAqdmNzdGF0ZSA9IHRvX3JvY2tjaGlwX2NydGNfc3RhdGUoY3J0Y19zdGF0ZSk7Cj4gKyAgICAg
ICBpbnQgZGNsa19kaXY7Cj4gKwo+ICsgICAgICAgaWYgKHZjc3RhdGUtPm91dHB1dF9tb2RlID09
IFJPQ0tDSElQX09VVF9NT0RFX1lVVjQyMCB8fAo+ICsgICAgICAgICAgIGFkanVzdGVkX21vZGUt
PmNydGNfY2xvY2sgPiA2MDAwMDApCj4gKyAgICAgICAgICAgICAgIGRjbGtfZGl2ID0gMjsKPiAr
ICAgICAgIGVsc2UKPiArICAgICAgICAgICAgICAgZGNsa19kaXYgPSAxOwoKVGhpcyBsb29rcyBs
aWtlIGEgYmVoYXZpb3IgY2hhbmdlIG9uIFJLMzU3NiAtIHNob3VsZCBpdCBiZSBhIHNlcGFyYXRl
CnBhdGNoLCBzbyB0aGF0IHRoaXMgb25lIGNhbiBzdGF5IGFzIGEgcHVyZSByZWZhY3Rvcj8KCj4g
KyAgICAgICByZXR1cm4gYWRqdXN0ZWRfbW9kZS0+Y3J0Y19jbG9jayAvIGRjbGtfZGl2ICogMTAw
MExMOwo+ICt9Cj4gKwo+ICtzdGF0aWMgdW5zaWduZWQgbG9uZyByazM1ODhfZ2V0X2RjbGtfcmF0
ZShzdHJ1Y3Qgdm9wMl92aWRlb19wb3J0ICp2cCwgaW50IGVwX2lkLAo+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fY3J0Y19zdGF0ZSAqY3J0Y19z
dGF0ZSkKPiArewo+ICsgICAgICAgaW50IGRjbGtfY29yZV9kaXYsIGRjbGtfb3V0X2RpdiwgaWZf
cGl4Y2xrX2RpdiwgaWZfZGNsa19kaXY7Cj4gKwo+ICsgICAgICAgcmV0dXJuIHJrMzU4OF9jYWxj
X2NydV9jZmcodnAsIGVwX2lkLCBjcnRjX3N0YXRlLCAmZGNsa19jb3JlX2RpdiwKPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICZkY2xrX291dF9kaXYsICZpZl9waXhjbGtfZGl2
LCAmaWZfZGNsa19kaXYpOwo+ICt9Cj4gKwoKQmVzdCByZWdhcmRzLApBbGV4ZXkKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LXJvY2tjaGlwIG1h
aWxpbmcgbGlzdApMaW51eC1yb2NrY2hpcEBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcm9ja2NoaXAK
