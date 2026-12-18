Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597553;
	b=KY+WRHEOCu05BtP+8SeAdEr4hHsxRieJFCInAfN2dF0Oj5bq7eqIw/axLscVemYLVI+0
	 NNkyNJ5d3Cj9p3VgixdTku7UveDzKHqqVjmH8NTz9mrQs2uC1ZD4MnUmRCsz2zOoaCl/8
	 AYgxSowOUNeB12IzTpzl97cn9aIbMwYZCJpgI2AOjQJDFmpWG/UlMosDZUl3kZW6It8sx
	 PbWSut1q6RuzCjP60lvrB0sikSr9Njq1izrGakmnxHCWL8Ob2AzqcL+5JYJPs+668+laH
	 UjCe48oA/h+LA4SWrj5MOsBJSFa3ev7XOHSh2murvvqo5SO4o7/wpkeHq6ZjwH4bF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kGGzwvv7CT61o1KD5ex49mvfdCef6YvUOnS/ihe91iI=;
	b=oZe/jMOq57JvNFyjy4+kDjPjH+z1zO5WvptnGArbXJ9+WpRzukjNoEbWm3htGBqZZsJu
	 hRqs510ppU072WFp8zOJBP8IaSP9xKjdCkckOeo78Yu7AI74ilsslXmmpEmY82qADevGJ
	 Xf9564KXRPxAuQjA3hwXQ6EwKipA9RaqNKqSbsnBwm5Xp7bPFcIVLeXf7godGWGA56i8b
	 y7wZ6GO/tBWiB2L+Cw67FzkSNaRoEe5V0Do7hl7O7gbcjfpV3hM/EkF3KtY58/CL4gK9K
	 w4ixKEZAasqfb7rZ11DBliXylAzGgFwoU7aFJIqGCVAlHRWgtgCO0o393CmUgm+kWgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr5hYQx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78523606A6A2
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr5hYQx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56D11F000D9;
	Fri, 18 Dec 2026 12:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597553;
	bh=kGGzwvv7CT61o1KD5ex49mvfdCef6YvUOnS/ihe91iI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fr5hYQx4TLPg1q0JD6P/rbG8BE82/4yhDoyUScXJ4aaxysrS7j7Mjq7iXhqYqDhhp
	 DlHWmdqEU4QCHgAuu0UVs1rvuwHMlP6vGtSGvOOdnh6gtOU3sVC+6LZKOJVCpnwXlv
	 fXYb4OS6inFsTBIq/J4GChNlYKPFeAoHuSxpOvOGwEnRnNDmMHwFDV0Yfg4H+QQwTa
	 lzhwzfmbXWwIFeZWcLrRqHs7Zr7ouLILtbSAG4HsCPeQ034TO/ToNRNjNL0dgpMhUJ
	 NMmt8sCNDuo5inoohXPTXqWyCfe0Im1/4duU/1lEQVzWaxviw9Fvc+cZLk4jxA896q
	 7Ty3nN291CpYQ==
Message-ID: <sashiko-outbox-277643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: musb: shut down USB PHY before platform exit in
 musb_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-usb-uaf-fix-v3-1-020a7993d4a8@kernel.org>
References: <20261218-usb-uaf-fix-v3-1-020a7993d4a8@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:39:12 +0000

> Currently in musb_remove(), musb_platform_exit() can drop the PHY refcount
> before usb_phy_shutdown() is called. While this could lead to a
> use-after-free if the PHY driver is concurrently unbound while removing
> the controller, it is unlikely to be a real issue in practice.
>=20
> Still, reorder the function so that usb_phy_shutdown() is called before
> musb_platform_exit(), the same way as musb_init_controller() does in the
> error path.
>=20
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-d180c2b9-0006-4638-a22b-13df8c201=
235
> Fixes: 39cee200c23e ("usb: musb: core: call init and shutdown for the usb=
 phy")
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-usb-uaf-fi=
x-v3-1-020a7993d4a8@kernel.org?part=3D1
