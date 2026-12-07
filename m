Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679287;
	b=cossiMqk2oOYUGsRuu2fREZDPh3+q+c+9Jq/Fe3Ool0qWCnUImxQE4NDGm06GnLE4d6N
	 yHEoxHbjyqLdstIgIaky2X6edXQdDNUOgJJVsM3x5maLUdkUPlxmB3xlULx9/14SYprV7
	 SogjeoRSsol0OaWNAe5wbcY0mv9BWtqs2Yi9om0XAhDbcmPW7yTPLGflxcQMBawYj1yUY
	 3V/AHLpU9HbHbe6Si70X01LiPlWJmpoFe5MO+BocC/OY+T9lppc7L3tb5x1Wc/hNkl3kg
	 Ti6zbJAW1Kj6iGrdVUTAhBkMamxk6zDBkjArzXN4opTChpDcP7TFGiklnPFLkh0uT7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OSZPZ2DWOJNbnn4o4jWBITEVlwqYTifLExIUtXQpUWQ=;
	b=3/C1pB3O5sbfgrZPVYWH6neTGD+urVft0+YHYPLFi3dN5uOGq3ezHmwRky3LM291n22m
	 0cDUX5e94Z3mX6Wlxgi4UNWHC61VXsdfC9XHizjHN+sz/O2BAXg9JZ1Jtyiv7QaTnLlx5
	 M24CSlubLplkRwenKz87kEnQzTDn2CoTykqTFS1shWm6fVw7gNrfhUWxtN3vPc3CwKEfS
	 3UTQbe/JhoYICEkBjTj9y4MoUCZztbIML4FZ97RXSh1DODsHGv3jHzKxC5QmgVvoVdeGv
	 pGkV6MJdYYtK197kzfmKopSYXBTK01ksaS+yCSsAE0Ct7vQCxQm8FjCGExkRK+mnKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em+HNhTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DA3606A31C
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em+HNhTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6EF91F00936;
	Mon,  7 Dec 2026 21:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679286;
	bh=OSZPZ2DWOJNbnn4o4jWBITEVlwqYTifLExIUtXQpUWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Em+HNhTvbXZmfs/5tpspOXXKfMHDnnExGjocQaxKd5c2xbYwdhHkRnCBl+fxwsf9p
	 sPY7k1VEL8G1Gy0jYXugdJIjhQGHi7mubHANBWBsenviEk7kSlF2UGVYN8t38Jf6RK
	 jl7T1clBscpytOr+lUoJP1q835OFczERHCHZCDwTALs1a2Z/96m08noy8ijWFVMlzm
	 uc4Mk98WMa94vqbJPLP7puphmwT5QfjukvnA6kwfG6hSudFsrOar5VVqMfH630bptK
	 fwhEnf4xDY4qmHLOSfcjqN+ZD7mK87On9paaxLxsoAY80P5CL4gXm9dUe99Q4fr/Mi
	 +aE8sbul462AA==
Message-ID: <sashiko-outbox-255177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: u_ether: Clear stale is_suspend flag on
 connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Malcolm Macdonald" <malcmacd@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-u_ether-stale-suspend-v1-1-b761db6bfda5@gmail.com>
References: <20261208-u_ether-stale-suspend-v1-1-b761db6bfda5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:34:46 +0000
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
- [Medium] usb: gadget: gether_connect() clears is_suspend during USB 3
  function suspend
--

commit aae637fb91e2f554c201400b955e62ae38cdd85d
Author: Malcolm Macdonald <malcmacd@gmail.com>

usb: gadget: u_ether: Clear stale is_suspend flag on connect

This commit clears link->is_suspend in gether_connect() so that a suspend
flag left behind by a bus suspend and reset while the data interface was
down does not persist when the host later selects alt 1.

> diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/f=
unction/u_ether.c
> index 1e93cbdfae7c7..648a202ab8e7f 100644
> --- a/drivers/usb/gadget/function/u_ether.c
> +++ b/drivers/usb/gadget/function/u_ether.c
> @@ -1179,6 +1179,12 @@ struct net_device *gether_connect(struct gether *l=
ink)
> =20
>  		spin_lock(&dev->lock);
>  		dev->port_usb =3D link;
> +		/*
> +		 * The host has just selected this link, so the bus is active:
> +		 * drop an is_suspend left by a bus suspend that came while the
> +		 * link was down and was followed by a reset, not a resume.
> +		 */
> +		link->is_suspend =3D false;

[Severity: Medium]
Can this clear link->is_suspend while the function is still in USB 3
function suspend?

On USB 3 links, SetFeature(FUNCTION_SUSPEND) with USB_INTRF_FUNC_SUSPEND_LP
suspends only the function while the link stays active in U0, so control
transfers still arrive.  composite_setup() calls f->suspend(f) (setting
link->is_suspend via gether_suspend()) and sets f->func_suspended =3D true.

If the host suspends the ECM function while the data interface is at alt 0
and then sends USB_REQ_SET_INTERFACE for alt 1, composite_setup() calls
f->set_alt() -> gether_connect() without clearing f->func_suspended.
Clearing link->is_suspend here then desynchronizes it from func_suspended.

eth_start_xmit() will then queue bulk transfers on a function-suspended
interface instead of stopping the queue and calling usb_func_wakeup(), and
later SetFeature(FUNCTION_SUSPEND) requests will skip f->suspend(f) because
f->func_suspended is already true.

Preserving link->func.func_suspended here (for example, clearing is_suspend
only when !link->func.func_suspended) would also require reset_config() in
composite.c to clear f->func_suspended on reset or disconnect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-u_ether-st=
ale-suspend-v1-1-b761db6bfda5@gmail.com?part=3D1
