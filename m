Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680667;
	b=VM9gjlXZBFGHEz0dLiM5ZLQRpZQZRnoUjaF14dsWRzPX95O7ObhE2Mi6daU9WsGmnQJn
	 yJPllupowW45z+ro6WyZoZr62D8A1+9PeJ/+Pougj15G5mNUdi3SBdlRcLoVkzjLhz65e
	 qkbKYp11C+rHCmHZ8c352BOkYFfC5swI8Z+TUEgF8JledV4Md9WhGyLaC8wG1EjSlFg6v
	 RxO++oMubKcq2q4aBUnn5EQ311TRDCMZBWUKpsX1ZxltxO14vNnPDqh+xGWbMviWlE3E0
	 4yNyV7aoP4SaAzlBKt9AH1AkuQ4G2UuvW2hcpxdlTdBZQVGYLtcxooda7Ru5HfDY6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jCvCV6U04o1vHdikM9wPpDcZodt7bWptVYk7B5pFdug=;
	b=1zRrWyyvnunQ8SdWrZQDZPy0+4cGmH9WhPkKunRXAekJ3xJZZxHdvfMzrStvtzzqv4v/
	 8QQHgtPHIkhBM2dAl7jeCHg9GxML1BNmC5SOcTv12PzCOyA0hTY+aLG4I5t2wD0m3tjdJ
	 ckFanXYT2C53WrYViF+6eL1db6996FcY4t855Qk3T1wTmEuPD9iGHL0ZGRTTi2VFrDbNX
	 2D4Mvq5P7DhD7JH94trdCHNRkI3DoWfVF81t29NX3jZFTWNmsE9IZdRuxAubEHEaAHaqO
	 DO6JJULb5rSMi65Qw6XxzyLKOjcShyH5U4aDSQ631hfC8x99htQg+sXQtuci+744VEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bSsRq3JJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E04C606A32F;
	Sat, 19 Dec 2026 11:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bSsRq3JJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0943E1F000D9;
	Sat, 19 Dec 2026 11:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797680666;
	bh=jCvCV6U04o1vHdikM9wPpDcZodt7bWptVYk7B5pFdug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bSsRq3JJDsS4GW+Mpndx4HH2rx9cQwdky+6BQW9j8QUMOWgOAbj0eVmxkaddr9n0N
	 /y8roRd4rLrh+JbTjQQr3yredjeuseGNA2HnFRjleO/j+nzSvlUigMHFF3PjMP7J+O
	 tL2B8NYEyteqwKGuH4fw+dcil8pevz81KruMcuo0=
Date: Sat, 19 Dec 2026 12:40:15 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] usb: phy: twl6030-usb: disable usb3v3 before
 releasing it
Message-ID: <2026121918-clutch-setback-7f9a@gregkh>
References: <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
 <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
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
In-Reply-To: <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>

On Sat, Dec 19, 2026 at 07:32:22PM +0800, Haoran Wang wrote:
> The VBUS and ID interrupt handlers enable usb3v3 and record the state in
> twl->asleep, but both remove and the probe error path only call
> regulator_put(), which warns on the still-held enable count and leaves the
> LDO powered. Unbinding with a cable connected therefore leaks the enabled
> rail and pollutes dmesg with the enable_count warning.
> 
> Make twl->asleep track the enable state accurately and disable usb3v3 on
> teardown when it was enabled. Guard the enable with !twl->asleep, set
> twl->asleep only after regulator_enable() succeeds, and serialize the
> asleep and usb3v3 transitions with a mutex, since twl6030_status_work()
> and the threaded IRQ handlers can run concurrently while
> regulator_enable() and regulator_disable() sleep across I2C.
> 
> Fixes: 6dc2503b81a0 ("usb: otg: enable regulator only on cable/device connect")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
> ---
> Changes in v3:

Please slow down, at most, do a new patch every few days.  These are
going on the back of the review list, and might be looked at in the new
year, IF you can prove this is a real issue by testing on real hardware.
If you can, please resend then with that information as to how it was
tested and verified.

thanks,

greg k-h
