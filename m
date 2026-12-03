Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354739;
	b=OD4cv3YhDbLBYZ4kvQXLdI7d2lt9j5OPLLD6fEgsPM2WuXohVvI5C5x3UjNDoiPZDfxQ
	 qfDcD536jnYTlS733VkVV6jFTvC7Injcf6n2PH2jcmDsWVh6PjhrFWVBAEdGxD2BNc4W4
	 /hVnI6XAUOOqUK7lfypA1GakDcxWMMk0krpyrck5XEgN+bq0LpsNwwyzjcAaovcqEn78Y
	 lTTT6wXdCqOMLbRNe+cJon6XZtijrA1cZ1ZycKfmZzEWAK5E+az5xlOVhQUU4BiitGsXu
	 u4QiXY+VMn7sxylERlIC70YaNrRJrq9ThhvyX6zhx93T+vwzms0z49ExT2F0Aw1hDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3i/HsSoeRITL4pD/jMs3bip5tVNEcncakLAGYpn9c/k=;
	b=oqJObuD6s8xNXqIOnBdb9h/6K+TpOH4Hy0x9Bh+cvjfkTu7YUemvNiA57T8vUPuV6JB6
	 +jF6uomv4LZ3UXSnkGjgINBHzuy673U8GgWtztzS2wEscueC9OUnCI9t4+AVfycvPR0UM
	 RCAsxqE40a3kvpGNXEVaI/V3ZMOuclT0vSErFNarAUVYgbLsBaH7PiLxrup6Enzhb6pqp
	 EQ6pfnzKzW7P1VnDhcEHRa6Rg7uaCbh5IZXX3s+YBv7ihzSobEKDdMwwrdH8TSrBx2Qrf
	 Sk1lam9+C6ZupuCVnt/ks0uFk1vTlMONrPlyD+RTUUSv5YkJdn/4P/KRLjwHyz3kTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wcHVoZWa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AB2606A322;
	Fri,  4 Dec 2026 03:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wcHVoZWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849891F000C2;
	Fri,  4 Dec 2026 03:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354738;
	bh=3i/HsSoeRITL4pD/jMs3bip5tVNEcncakLAGYpn9c/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wcHVoZWaoyuu/VqkLh50lFuRUWy0/aZokpDUBHP+kmsNMR4hf99KQrNRBQkQu3nKz
	 1tocCwjR6MN/WP+btJRB6tvn9oz6tzBUAryzd1l6Z3fN5e9rLF5sZukcpL0QzE7o0h
	 XnL1Idz6IjwEEL8p4G6TorDOzPrqiwZQEOi6ZJdo=
Date: Thu, 3 Dec 2026 20:09:56 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] usb: phy: twl6030: clear comparator on probe
 failure and remove
Message-ID: <2026120350-freeing-marine-3e31@gregkh>
References: <20261127133923.1452-1-luob87709@gmail.com>
 <20261127133923.1452-3-luob87709@gmail.com>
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
In-Reply-To: <20261127133923.1452-3-luob87709@gmail.com>

On Fri, Nov 27, 2026 at 09:39:23PM +0800, Bin Luo (University of Electronic Science and Technology of China) wrote:
> Neither the probe error paths after omap_usb2_set_comparator() nor
> twl6030_usb_remove() clears the registered comparator pointer. Because
> twl is devm-allocated, a subsequent VBUS or SRP callback from the OMAP
> USB2 PHY dereferences freed twl memory and may schedule set_vbus_work
> after teardown.
> 
> Clear the comparator with omap_usb2_set_comparator(NULL) and cancel
> set_vbus_work on probe failure paths, and clear the comparator at the
> start of twl6030_usb_remove().
> 
> Found by static code audit.
> 
> Fixes: 0e98de67bacb ("usb: otg: make twl6030_usb as a comparator driver to omap_usb2")
> Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
> ---
>  drivers/usb/phy/phy-twl6030-usb.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6030-usb.c
> index b28a94b..5ea0bfc 100644
> --- a/drivers/usb/phy/phy-twl6030-usb.c
> +++ b/drivers/usb/phy/phy-twl6030-usb.c
> @@ -368,7 +368,8 @@ static int twl6030_usb_probe(struct platform_device *pdev)
>  	err = twl6030_usb_ldo_init(twl);
>  	if (err) {
>  		dev_err(&pdev->dev, "ldo init failed\n");
> -		return err;
> +		status = err;
> +		goto err_clear_comparator;
>  	}
>  
>  	platform_set_drvdata(pdev, twl);
> @@ -402,6 +403,9 @@ err_free_irq1:
>  	free_irq(twl->irq1, twl);
>  err_put_regulator:
>  	regulator_put(twl->usb3v3);
> +err_clear_comparator:
> +	omap_usb2_set_comparator(NULL);
> +	cancel_work_sync(&twl->set_vbus_work);
>  
>  	return status;
>  }
> @@ -410,6 +414,7 @@ static void twl6030_usb_remove(struct platform_device *pdev)
>  {
>  	struct twl6030_usb *twl = platform_get_drvdata(pdev);
>  
> +	omap_usb2_set_comparator(NULL);
>  	cancel_delayed_work_sync(&twl->get_status_work);
>  	twl6030_interrupt_mask(TWL6030_USBOTG_INT_MASK,
>  		REG_INT_MSK_LINE_C);
> -- 
> 2.51.0.windows.1
> 
> 

Please test on the real hardware.
