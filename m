Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E7D606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 06:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vsgXKHyf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+B7/2NmfTQ6YPW53yAb+wD4ZI6ybsGGoVwMjpSJx2N0=; b=vsgXKHyfDtufnB10MCvY9CMa5I
	cNSF/zAhOgQdxrdP0XKJzjXniiXUw+zXOGEw6UriwEe/nadhg5nlZ/uiacsTb186+MwaDDskEV+if
	fKvNLvbnvo0EvgExpByAje5PbxMPw2vnbowGCYTHiMDThFAyxzUVfhFpk4dXdxzRVxeRqzlLjgfg+
	TGc5jHRgh5BxqIfwMqzn+QphCSRkpbW2MNboyb4BMlhqdJ+770B+pa8VkpGO2sA8HyNxEuX15zf+8
	VbuRYdSmadEiBZWztVKonm4hF+wc0Qo2sZuu9JyaCKDgnVW0wz3t97RZPgTEtelH31/4E2S0t0jUT
	I00daTfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhL1z-0000000H4I7-0VqQ;
	Sat, 26 Dec 2026 06:13:27 +0000
Received: from mail-yw1-f173.google.com ([209.85.128.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhL1v-0000000H4HO-3U4u
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 06:13:25 +0000
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b922b10020so30521317b3.1
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 22:13:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265602; x=1798870402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
        b=VmrOFlJg0nsXYPfA82DNKX1aYRnFkrfmOLfCbFnlu254p+r/eUsmroIPkeh7QPUxRJ
         KDZC5uCB6W/4WSIEbCp4sz7xjpV5CUKFp0SCT0Jr9/okHvvwpVt5ZX/sKBEhh15M6CLY
         vCpTl9WEeBy9H96zhBeR+bLKpUkQxcoOmLV7x9HgwaKEBRWbwXr00q9cOC30HHZe4S53
         /YtCppFXaslm0JJPL/K4N9/VQj9c7C8G+h0TdlU3BTkhiI+LZS0exAzjdSct66uagHPi
         +gbZAEHOSo2X3OnZa21kYFYmjCJEcY3RZv3KKjmbh8cNAe3N98kR/5UULnKTk7XnOoXZ
         x7og==
X-Forwarded-Encrypted: i=1; AL+hErEeOkelNAdukSMOgfXc7Gy7Seg29269eCGgHEDfPrx2cuGczh7bakCxQ0hU9shcUEhd3LtvhHkDZhWQz5rwXQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH0gvOty0vwN3VnvNef+oh0pWYb8dUsUPOWP8T1zmiW6wfJsBLv
	ZAtqYDrVdI1b01mpuSBt1zAtH7grre9u+5NfsOjNlDe0/T6L128jv/kJ
X-Gm-Gg: AZFdTZc/YSKsIjxTt1ucUmydc/XvxengwsCr6b2SWgDEWJ4Mm8P+A+UOHHeoRB8DrgB
	aotf/OJCaHBgev8I6konJXQNSyJM6cCQvUeRkyqdiHvcG21Qtz/rM9WoAw/X+KaCBEB7qBe7qyL
	YelinjW6/mbAmQla+4+GC/yLuNoBS5DTpY2Ad3VhsUQUOAs+a4mTAY+OwIp2gLF7+iQgOunnAky
	ZYH56AbOuwNM3cfXCzOsk0fbAPM7xmVzmwrCXZxxHhLJkdmGAE65kYne62JBOVGINKdtHzkY7mU
	Zi4Yt+jcm3+jTNTne8riltGBYDUncPu87odGPsmKbQ4lcXndnezLFNc7dXtTF5qFTmjAfyHPlzH
	WBvR+nxICL25W9+/RzEF4W0CkdEnAS9QVM5guhE3+h7jpQeUF/0dTrvTg3LzdNhfGDJic1uL86n
	Ta3D78Vi1iomxzWbbj0+qi+BaR8YAwRM8hXnjOs5JtGXwfjS9dvEagDaIeEW5EUxheprul+daPW
	+dGLIMAEArqBxazCun7/IgcyV/TGJ0a7cBbzYl4f5GRC0+r6ZnHWpnhakhbycN8aYNBoXtgChK1
	C8/W/4Ul8MK5cQf4SARmzJl6RJDxwSLTurs5jvLfnLpMELR9lmsNRZseCnQrZVVQZLUW2R9lQ5x
	2W9SwfVpLgqzMtSla6Df/HwhwUrY77ikatG5gMRhBUBMSGN0oFoM0
X-Received: by 2002:a05:690c:e213:20b0:8b3:90df:3952 with SMTP id 00721157ae682-8b91925e1acmr26661017b3.30.1798265602238;
        Fri, 25 Dec 2026 22:13:22 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm82221827b3.27.2026.12.25.22.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:21 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a unique ID NVMEM cell
Date: Sat, 26 Dec 2026 01:13:19 -0500
Message-ID: <20261226061319.76832-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_221323_993500_13F2ADCF 
X-CRM114-Status: UNSURE (   6.26  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. It conflicts with this patch. In your respin,
"unique-id" would probably go into rockchip-dwmac.yaml instead, which
now allows only "mac-address".

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
