Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327292;
	b=vGFWO6h34fqAXDeeuzCsSzro9B+2tVOyE/7qgr5aKxR8OwSDzUDEmQPMY+mgvudHivCC
	 xtUzWERgX/mGVc7LRaqjt1oxugT2f8cmCjOi7R/m+aWii3UMslzah94RgZMY8j2sufHH4
	 oVfctkEQ9WkPQLs3J8sPHfQxARx+Yo1EX/KT//aRDpwQU4RGo12lddghhr73dZLP/faj9
	 iJAe1mugeYdq+K+slV1omsCxBk7qiDdQEC5i98DnMZ/Txx+xOyDzUBT0XI4zIb/T/StnE
	 80c2qB/kfD/O6lPuCpYr8f72p8tiYI38sUQwT0wtj/iJf8Oiwwto5bZTh2TbNd/Pdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327292;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8hQbdGpc0bkuInUf57/MpdvgGm7RemsI597/d51Zp2Q=;
	b=O0oE8wZOC8GpXjZfjNNwysMe8yPofHS9qtTwlV7uFGlGHIO3mfkN6EyaFw72+vf9q8a3
	 HYppF2iAk9buxVkX4BEy3BXO984JVeNUt6z7oH6Cofj2dJVNMwy4ryAN8dLg9HNfQjD5b
	 Ef2ne8ULgE4Z1PXLvSlacA1WYjYseD8kwcKh+kEDs752jsFNDjpQN1qlz52LlFHnfa1Ys
	 hQIkJ3cMaXf2xgz7yU2JVjwhWTvSBiHFTg94x3dXX6RzGmyGP0tOM09S9Ckf7JBIfGQrj
	 hfZhZJ7ZGepLFAeI+bVE/UFFJ7/ed3IvHrPBnHEom8SeWpCQWXLKKC629odkd41VWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIWvK1bM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1126606A31A;
	Sat, 26 Dec 2026 23:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIWvK1bM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FCF1F000D9;
	Sat, 26 Dec 2026 23:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327292;
	bh=8hQbdGpc0bkuInUf57/MpdvgGm7RemsI597/d51Zp2Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KIWvK1bMZnbom6W4BV1ue49NrCjWWKe0KjTYaXz/xhT/b6ByqfqgtEb3kdRYl54vl
	 OzfaOQsX7MQLK7Ycn+KMYyWUVlpiSLPCRkVIqO0WH8RNtz3HpOQkOvd6bkFkfIgZYt
	 Tt68+lSysi9VwpmcmH/R0we31pEod4eCSkaVHrfVZpt6yQDXt4bI7keq/JYVWHuY/R
	 iGsO1gBB0o5PBdMTtwFUdpEEyuqh0nDChR/NedcOBzyQ/SnzViuRBRBDxFLTYu2X5k
	 e4v+ODhbdI3PL7tKZ23eKtuxmTj8ILP0M7kkWSmDx6hMIWm2WHOWt4kHH9G2iv0cfz
	 2vDIuYzZC2cFA==
Date: Sat, 26 Dec 2026 15:21:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: guard usbnet_start_xmit() against
 close/unplug
Message-ID: <20261226152131.560e732b@kernel.org>
In-Reply-To: <20261218085735.3906298-1-william@wkennington.com>
References: <20261218085735.3906298-1-william@wkennington.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 08:57:35 +0000 William A. Kennington III wrote:
> usbnet_start_xmit() currently calls usb_autopm_get_interface_async()
> before checking netif_queue_stopped(net) and does not check
> EVENT_DEV_OPEN or usbnet_going_away(dev). A direct caller such as
> cdc_ncm_txpath_bh() racing with usbnet_stop() (between
> clear_bit(EVENT_DEV_OPEN) and netif_stop_queue()) or usbnet_disconnect()
> (between usbnet_mark_going_away() and unregister_netdev()) can therefore
> submit a TX URB while the device is closing or unplugging.
> 
> Check netif_queue_stopped(net), !test_bit(EVENT_DEV_OPEN, &dev->flags),
> and usbnet_going_away(dev) under dev->txq.lock before calling
> usb_autopm_get_interface_async(), matching the EVENT_DEV_OPEN and unplug
> checks in rx_submit() and avoiding a redundant runtime PM get/put pair
> when the TX queue is already stopped.

While commit doesn't seem to introduce any bugs netdev sashiko
says it can't find any bug this is fixing either. Please spell
out in the commit message what bug you're fixing. Avoiding the
PM calls alone does not deserve the Fixes tag.
-- 
pw-bot: cr
