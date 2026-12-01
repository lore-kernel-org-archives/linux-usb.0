Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115454;
	b=jVVA+TQPuB7pE2JJnaNRTnQCltBjuaywRS6dWByIiuF77Cyj19IEIbCo+evaaWtIzB9s
	 DIvQbax6P4ebWx41FS6eepwRRRP3ss8B/1yC2MY8rlqQv8uGpgybJH/kjvl5ewr4sRUzT
	 pAiON3v77PrZZWjiHSxDG1N3rnDHQbuFLdDvLIhH7hpgQI9VBlgt5lkKSpKZgGlhjhUzG
	 fIIR4MxMvhBoSPCjjLZbAJJ1UL6adwGF+ms10ax8lYyFH0hnMTW2CtOWnUAoUTqc3k/Tx
	 N9VYv86TjySWiJ3nkD4fdTEiL4FdmhEAZtqHU1N9OInOVxnfhs6SSDXwchNpXSXo2cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115454;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hXB5C9b2DG/juvvmmF22gt125huwQd6KVEYdidO/dN0=;
	b=hIWR64LGmB0Wwxq/Ms8eyKvAPko/OCNCBDU4SdoFstoNGTvOkmbIR+e5aNy28kRRib/w
	 2XvCpuA3KK8CziqUzU1R++4XeFqaLMh2dfsVJVY7y/uLdOwC/9mlBcKDkoa8n4rLY1fxG
	 cqtSvBvasWxLEOKmpwr9wc8LiZo2GT+ykr7pROhRBztzB5ONLgHjKIJaBaW8ULlPiWv3+
	 5zz7Yg6grF2ngmvWNfc2E6b+sQHE1nvLHCJAN8WQ0qIb9fJzhM7i2dKw2Z6okGV5p2UW3
	 Wv6/4APwWCR7mReMnAEerxf2m7j21ErQ/QSc6xYEAECFfWz2XWkwDPsM9Oj6k0ERX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9M206oE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67AF606A31A;
	Tue,  1 Dec 2026 08:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9M206oE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885621F00925;
	Tue,  1 Dec 2026 08:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115454;
	bh=hXB5C9b2DG/juvvmmF22gt125huwQd6KVEYdidO/dN0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A9M206oELlRdvCZotebzno0cZN6nD0SxkONVeWQ1ZGcqtZ+zsWFPTDQiYUYmI518p
	 KOJoadIWxeSQDBdcQx80MZ7jdGRDF/rLXZtUEbXTYxRrxzcIkcC9o7KcNCS1Zc9ezO
	 FgldeAuR1H+T96kZAB6erMkjEjMcEcnsKQ2mzWMKg680mdZkeeq50cpKEYk6TVeSwU
	 JvIPp41nIsdSQJbyN+LcLMZFK0xFKCrL11KC65lZlMI4/4B4sMA/Rmk4AdOOautXdv
	 U9lEwFOCkP2f6biPciJd9ERvEKA+sL3gyxNVspk+S2fKchpmPum1EEHGlKekgj2Vx7
	 Eq+vWkfmTOUWQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJg4-00000003l8B-1DoB;
	Tue, 01 Dec 2026 09:57:32 +0100
Date: Tue, 1 Dec 2026 09:57:32 +0100
From: Johan Hovold <johan@kernel.org>
To: Adam Simonelli <adamsimonelli@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] USB: serial: visor: add vendor/device IDs for
 PalmSource devices from inf file
Message-ID: <aw6L_BO--MXECwbp@hovoldconsulting.com>
References: <20261128001557.452362-1-adamsimonelli@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128001557.452362-1-adamsimonelli@gmail.com>

On Fri, Nov 27, 2026 at 07:15:57PM -0500, Adam Simonelli wrote:
> PalmUSBD.inf from Palm Desktop 6.2's driver defines two PalmSource 'devices'.
> 
> Vendor ID 0x13e8 in the inf file indicates PalmSource as the vendor.
> 
> PALMSOURCE_DEVICE_1_ID (0x0600) appears to indicate PalmOS 6.0 Cobalt. No
> devices were actually released with PalmOS Cobalt, but a development ROM from
> a Tungsten T3 made its way onto the Internet. This ROM can now be loaded and
> booted into RAM on a T3, which once loaded, the T3 now presents this deviceid.
> 
> PALMSOURCE_DEVICE_2_ID (0xff00) is also defined in the .inf file, but there is
> no known device or ROM with this id for PalmSource.
> 
> Signed-off-by: Adam Simonelli <adamsimonelli@gmail.com>
> ---
> Changes since v1:
>  * Fix compile error when changing from 
>    PALMSOURCE_DEVICES_2_ID to PALMSOURCE_DEVICE_2_ID
> Changes since v2:
>  * Add note for what changed in v2
> Changes since v3:
>  * Fix up commit message
> Changes since v4:
>  * Don't handle PALMSOURCE_DEVICE_2_ID

Applied with a slightly edited commit message.

Johan
