Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352135;
	b=qiUT889/O8i6E2TgECxf1F1NFPrd3ZLAxdE3dZvweyQuydeT9GgPFAEVbhBW2JRRIrlI
	 fHI78A+5r4WzegptOoEDsQdDSgOuO7/tC8DJBl2mv/r9v2+izJyOZ2xL3SIs9quGTa3AW
	 SseAQk82xd6dpGjYwn+gYbmf9DdN19EFuM6hLOUctkVvNYpumBzKEruFUMGkZloMvC0Fu
	 InPvk0zGBIyAtwwXHd+2hlVbm3thC939YVSDusPPpKmx9zq0s7VdLyGZqRNr2hkakkpHY
	 1b5vs1tstlihZZSKRmIVQY7N/XQ1X3lSsl7J9zqL/kQ9oIZclAHv8M+AaPgW01V3ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=54aWUNBZ23RU9ASZOdYVKFXUx/q2w/Wgh63BIgIIdTs=;
	b=39W+96+7dp+UvS24nA6XkbGg+ApZ7t7wPqv4h3gNkDZT3T7SYhjNw+ejuEXCaMAlqMH4
	 tYe4tFxGcxEwfi4QecVPpZg6eGYizLFOLueXByLNFxQPTxi6568bbNpSAWGkMg87rnspw
	 US8SNibOu/xWsZHFoOqDGFbWSonvOvqUkhtZ5utGVPr59z366EPnG8F5pYJf3OHWRExaQ
	 jr6HCMaWe16qs3ChJRJw6BdReIX/EVUmBV555ZWKshe2KFc37ixHjUUMH6qUqyOmU3XuA
	 W9pnidCPLsoy6b5Qqp8Kbjgn3ItMyPtXfn4TbSwuyXUGmZU2P8MWQ1BYEeL8arT+L1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxohPw4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B6F606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxohPw4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF971F000C2;
	Fri,  4 Dec 2026 02:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352134;
	bh=54aWUNBZ23RU9ASZOdYVKFXUx/q2w/Wgh63BIgIIdTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mxohPw4Mszbu3nLqjrtcmDhJ5hhlAhjSYJuhxPmCyODKBGC6BVxinG7Cq1M9whFig
	 o+jdW5FxA/DdhbbuZJFlaGv8/hpKGiqX8HdapBBoV3nJ52xj54eppNIZApRS63r4Dp
	 awFJpHoJ92bhW07nD45FPmn5PCZ8TQVEHlpUAJDMi+oACH7/9H+1mkqaPcEFixl/lm
	 SwEusiY9su7euTjfF5yOE6o44u8hD/Yf1UTvEEsd/UCgsHRPGdQXK9AGlxf7JLtRWf
	 Nj9CtQiVO60FyKPz8lonByQ92aV2Vj2VdIxgX79IfGPujt/pb8UHbygx+YVM014Jw+
	 hXrYQ+Jk8VQBw==
Message-ID: <sashiko-outbox-248999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: cdc-wdm: use IS_REACHABLE(CONFIG_WWAN) for WWAN
 integration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179635067938.74470.13828888520339747814@163.com>
References: <179635067938.74470.13828888520339747814@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:42:14 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: cdc-wdm: Fixes trailer cites 89212e160b81 instead of
  04d2b7553708
--

commit 8de670fa59d2b74b89301b5fc0288be89ca5484e
Author: Pengpeng Hou <hppiscas@163.com>

> USB: cdc-wdm: use IS_REACHABLE(CONFIG_WWAN) for WWAN integration
>
> A modular CDC WDM driver skips its WWAN port integration when the WWAN
> core is also a module. Both components are linkable in that combination.
>
> Use IS_REACHABLE so known port types can register with WWAN. Keep the
> checks for unknown types and unsuccessful registration.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 89212e160b81 ("net: wwan: Fix WWAN config symbols")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

[Severity: Low]
Should the Fixes tag cite 04d2b7553708 ("usb: cdc-wdm: Fix check for WWAN")
instead?

Commit 89212e160b81 ("net: wwan: Fix WWAN config symbols") only renamed
the Kconfig symbols and did not touch drivers/usb/class/cdc-wdm.c.  Because
#ifdef CONFIG_WWAN was introduced by the later commit, stable backports
targeting the earlier one would not match the diff context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635067938.74470.=
13828888520339747814@163.com?part=3D1
