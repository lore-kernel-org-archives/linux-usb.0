Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176875;
	b=A5Q+rOwtyl+3CgHmrNiWCM0yWhnILp34tYF3t1fOqKuYGM5PScflX66j7eIKLecB05Js
	 975neWlMsoC1nhfqGqJAIUoxFyY7AX1Tz2y/m8f2GNPSKHUIGe/E54wT2f7oAfp7q39Eb
	 1VEgqifKR67IbHult2HPNs4fGUXvNuFzVr0iDO/u8Z1n2PLIVnJZQWnhwcqjrxSfsWyZb
	 OBns9sUxZ2ZjhFtV2+O6YBtykfiYk9jKpAbsmQva6Wv/6MxWaD9Pb9TKVvzgc2l1dIN5w
	 N8wNfARxXyBsBFA6U2b1r00DeAlNRxgKbxsLG8Ld74ki1Ia+nC2W6bk6pkNqL6XFrbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176875;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LBKFTRVVLo+033xVmYyMXJLZn5oG3tqViBbj3fHqJMg=;
	b=pe8DvbGhtsFd6CfV8w1Xa9Lo4FZVcYZ+3gyfLbBWBi6NoCYfikgHFdRrO1ryIKt61MM+
	 q6JNLgDApOb8CtEpnyAeRk/wP1DUqtCmaHYncvPEmVxsGVqNmfBeTU9lU7IEwKH1Yv8+V
	 G2xlZRk9DERdmoGPciFb+Y4Ghn2REWqx86ndyurDmBv9dFNBU5e4HgRTyFlh3MPC19ssx
	 uqer5z8RwcPlZnSjt+bdjt/KavEVKZSJovKOIvBdTPP6XXjXbvbh6x6pswwch8hQFo/Q6
	 3LOBWSLF/uSXl+qOzAB12WDnBsb/W0V0zhRPy9IgnMA8bpq9ll8WpIf/l9xs/RG0JLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fceiHOqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CBB606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 15:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fceiHOqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E8B1F00936;
	Sun, 13 Dec 2026 15:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797176874;
	bh=LBKFTRVVLo+033xVmYyMXJLZn5oG3tqViBbj3fHqJMg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fceiHOqGVmomyItzoYOZMRCZQUckDr79NACsX52gLQCbJwLcrrVzQPScrMKfJbPHD
	 qjSfOH4EQ44liDBRxuRjXrwYlU+2N96l18svYuD2WvOjTSDqUO0EUTcWmJfOQm97j/
	 Su6hE+OKvzI7yVobYxVFrrUsHnoHR7wkSIoPwNp8=
Date: Sun, 13 Dec 2026 16:47:31 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: T Saha <tsaha231003@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [BUG/QUIRK] USB: add USB_QUIRK_DISCONNECT_SUSPEND for
 YSPRINGTECH Optical Mouse (10c4:0005)
Message-ID: <2026121312-battle-osmosis-35ac@gregkh>
References: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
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
In-Reply-To: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>

On Sun, Dec 13, 2026 at 08:10:50PM +0530, T Saha wrote:
> Hi,
> 
> I would like to report a suspend regression and request adding
> USB_QUIRK_DISCONNECT_SUSPEND for the following USB optical mouse:
> 
>   Vendor/Product: 10c4:0005 (Silicon Labs / YSPRINGTECH)
>   Manufacturer:   YSPRINGTECH
>   Product:        USB OPTICAL MOUSE
>   bcdDevice:      0.00
> 
> Environment:
>   - Working kernel: Ubuntu 24.04 (Linux 6.8)
>   - Failing kernel: Ubuntu 26.04 (Linux 7.0.0-48-generic)
>   - Host controller: AMD 400-series PTXH (0000:02:00.0, PCI ID 1022:43d5)
> 
> Symptom:
> When this mouse is connected to the AMD PTXH xHCI controller (with PTXH
> ACPI wakeup enabled for keyboard wake), S3 suspend (and s2idle fallback)
> consistently aborts with error -16 (EBUSY):
> 
>   xhci_hcd 0000:02:00.0: PM: pci_pm_suspend(): hcd_pci_suspend returns -16
>   xhci_hcd 0000:02:00.0: PM: dpm_run_callback(): pci_pm_suspend returns -16
>   xhci_hcd 0000:02:00.0: PM: failed to suspend async: error -16
>   PM: Some devices failed to suspend, or early wake event detected
>   usb 3-6: reset low-speed USB device number 5 using xhci_hcd
> 
> Disabling power/wakeup on the mouse, unbinding the driver, and setting
> authorized=0 before suspend do not resolve the issue. Physically
> unplugging the mouse allows S3 suspend and keyboard wake to succeed
> cleanly.
> 
> Verified Fix:
> Applying the kernel parameter:
> 
>   usbcore.quirks=10c4:0005:m
> 
> (USB_QUIRK_DISCONNECT_SUSPEND) completely resolves the issue. With this
> quirk active, the system enters S3 deep sleep cleanly, wakes via keyboard
> on the same PTXH controller, and re-enumerates the mouse properly on
> resume.
> 
> Could 10c4:0005 be added to drivers/usb/core/quirks.c with
> USB_QUIRK_DISCONNECT_SUSPEND?

Can you send a patch for this to get full credit for resolving the
issue?

thanks,

greg k-h
