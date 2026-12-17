Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517768;
	b=JA0//9R6K67wilu1M3XKKBk3NboqHA3MuEJcy0Drqepfe0dl/uJ1Q1xFI1Z5f7U5BvPU
	 C70B/FFR0BFOOdisKNAaqmthTcWlh/aPxaR/T954BPurBxlzb/yFK6pTSpNg9jCkcF1JT
	 SoiiX3CooK/gdD24ASWnQqwRKEHfQ7wDS7u/CH5BSgDFCQWfs7qAOWbLueCTPH82uEZWy
	 wmblM3D/PksXsrRs+/Dccxdktv3nn03nb7rt9PAUnX4SlC1XUyiGMwqbgtzi0Lii2eEPR
	 FqjMzAmXoev6hDdI2d9FZkrUjwjRo3pN1VcWF1j+kWhKyb6HTeFfc4ooTdHK8kkFexg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517768;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C4Q/UByd9GqxCj6cRBmsWNbx8f4DHQuTJBZbu9UyBxg=;
	b=Sb2Bw7LzB27KbSNFoBPAKu1H6Jii6HYhSQ/o69VqXlaXv8Z69bJkTv8aI64JREWxK6zL
	 M8qM1khEY4CSvLZLcmsTQt3CxAbO/ENXs73BXDIFqxpo9bNHaZ5kyRGeudNeRoNLTHfyQ
	 q8/p2+J3wI20bAnqg+CgtKAicuiL+eujWMxnEyZVpY4Og7g7BLF41Cppp1G8O7X0Hp/49
	 G+NeEMxHdjxFbJhHcUd4tapsssngr+AiI9FrzJc2tYaDvd3w0F0jtIRq9NmHx6pZmSSeL
	 QbVQEB12DZzLepP5BzPJJmbn5xH7oTlZX6wHM13N42NL3mq3CKa7VrwctEaqEonyZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MT0b1mS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008FA606A323;
	Thu, 17 Dec 2026 14:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MT0b1mS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E3B1F00936;
	Thu, 17 Dec 2026 14:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517767;
	bh=C4Q/UByd9GqxCj6cRBmsWNbx8f4DHQuTJBZbu9UyBxg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MT0b1mS3PVGaB4NDDrDr1AHnecAUrhHwJD9pqWsr4RekB1BC5IR7fCPnWpKmXevyb
	 5zDepw24guXuBZbdeofGN+GOkbAicNNGZ7zxXJVW1bGa6UKIdwzOiWSLzew/ruMEc1
	 dY/eBQFcKr6cQQXDrOFYm8FVK0k6+MeW8Snxd32Q=
Date: Thu, 17 Dec 2026 15:09:46 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] USB serial updates for 7.5-rc1
Message-ID: <2026121737-unmindful-trade-691d@gregkh>
References: <ayPC9mJ_MkcjXEwE@hovoldconsulting.com>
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
In-Reply-To: <ayPC9mJ_MkcjXEwE@hovoldconsulting.com>

On Thu, Dec 17, 2026 at 12:09:42PM +0100, Johan Hovold wrote:
> The following changes since commit f11fe7603df07fbb9fa02b0d385c1696c87a6dab:
> 
>   Merge tag 'usb-7.3-rc4' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb (2026-11-16 07:55:02 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial.git tags/usb-serial-7.5-rc1

Pulled and pushed out, thanks.

greg k-h
