Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484209;
	b=s6COzspIwl8CNhqKlOd4pJtbuV9jPrXe4V0jCTyjLzW45p83KkgDHZWmCQ5HN2t8GxxR
	 lViayLM5bqAdvqGmW1ViZmKx4kk5In6VWdyDCTqVcF/ASdoMCU/hNFu4dkRnPgTQtphfZ
	 YSRRWJfLFxCVAOtCj/0uNtviGAJFqfkx+CXg2wyJaWYDzFgpCxyuyiL49d8QfPsup6CUG
	 JnGJYg4AEswSHxESY5holKy8u9swIibhK/IoBwX5cuwFRxNKtSN8uY1twfPZ+HysoWiRL
	 cje36v06h/dsZcnYwtNJ1Vs7/ORBhEDcVDk176CsxQgzoskLaqstR4okq26yTpJN84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IwHl3xE4e1V/Rlq+BF1eW64AfMpnsdRfhHWQ07gj+qk=;
	b=4Uh1rHDWnIp1bM1ygMPiDQ2FPX0XFNiWHutLEs9eX7fPtUSVGxq92WAnFyW3sWdabUxw
	 n0o33M7SqQvFBwjxcNM8mYRDFvDn2EYMgSEqTpmjaJglTjIiyzt/eC/ZIdRZXLpHUhfYj
	 S8e8LbnIwMrk9VObK2SpPsvyHaW+Ha7Rz7X9Kr+R3676a5fTQOfOXuXCtILB4H3iG26jG
	 N+zzx2FLGHAwzJzderSqIsSgQcDfq7prpz7ZYmBLYyZhFlNpY+Sb5yOFgcashEWugGaiR
	 FaSNxyP0DS2gnzudeZC469SYJEr6LSqhcKyHgD0QLqcNOTtDELlCcPIwebPkZMbyfYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRrEzzVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E7606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRrEzzVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316691F000DA;
	Mon, 28 Dec 2026 18:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484209;
	bh=IwHl3xE4e1V/Rlq+BF1eW64AfMpnsdRfhHWQ07gj+qk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRrEzzVPcVRtaUEzKTDNIChcN6iGeK5Akasm0FnautdmnyhJ+zMve+Fpk9cc5mCw9
	 SYNbPQBzsBQ9Gky0/Y/ImqSi+Mm8hR8lUwjbt9jCmB9mB7SRB7aFgP5HhRPVHgKhhA
	 mbtYaoInXrAaK5PKsinEPpFNIJF2md7Vpz3NIrB3sAI4ATJVnfIAn1wFFWsdZoVCGs
	 +kka/jbYRdVjWZi6+Gk1CFgufHfaozhpfhNgxDc2zX5nMNPG9wgkUZl1X5hmD+g2np
	 2b9KiPE8pYlndzEbTkfevPInXvNbIYxuc2IL5zafXxfKu+ATMHXz0S4+Rs/tecaAoe
	 zqz+d3j0qNbTA==
Message-ID: <sashiko-outbox-290722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] USB: serial: xr: add reset-resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: Roxy.li <lee.lockhey@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228184031.1527560-3-lee.lockhey@gmail.com>
References: <20261228184031.1527560-1-lee.lockhey@gmail.com>
 <20261228184031.1527560-3-lee.lockhey@gmail.com>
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
Date: Mon, 28 Dec 2026 18:56:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] USB: serial: xr: xr_reset_resume() mutates usbcore private
  needs_binding field
--

commit 7704a0f2c9a5ead24912ba40f2d696e2bf0cf61d
Author: Roxy.li <liluoxi.llx@alibaba-inc.com>

USB: serial: xr: add reset-resume support

This commit adds a reset_resume() callback to xr_serial to reinitialise
ports and restore cached UART settings of open ports after a USB reset
during resume.

> diff --git a/drivers/usb/serial/xr_serial.c b/drivers/usb/serial/xr_seria=
l.c
> index 1d5fc72ff1fe1..d58e2312e592d 100644
> --- a/drivers/usb/serial/xr_serial.c
> +++ b/drivers/usb/serial/xr_serial.c

[ ... ]

> +static int xr_reset_resume(struct usb_serial *serial)
> +{

[ ... ]

> +	xr_uart_disable(port);
> +err_rebind:
> +	/*
> +	 * Returning an error alone does not trigger a reprobe. Rebind the
> +	 * control interface, which owns the data interface, so that an open
> +	 * tty is hung up if the UART cannot be restored.
> +	 */
> +	serial->interface->needs_binding =3D 1;
> +	return ret;
> +}

[Severity: Low]
Should xr_reset_resume() be setting serial->interface->needs_binding
directly?

needs_binding is an internal usbcore flag (only set by usbcore and by
usb_serial_reset_resume() when a subdriver lacks reset_resume), not a
driver API.  Using it couples xr_serial to system-PM rebind handling
and forces a full reprobe on error, causing ttyUSB minor-number churn.

If an open tty only needs a hangup on restore failure, calling
tty_port_tty_hangup() (with data->needs_init =3D true and any submitted
URBs stopped) preserves the port minor without touching usbcore
internals; rebinding on error belongs in usb-serial core or usbcore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228184031.1527=
560-1-lee.lockhey@gmail.com?part=3D2
