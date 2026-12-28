Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442796;
	b=XDZQakJd+O6EtZBj7C51alEjIDrl2mdU2Gk02bHx35RfbOlawu91oha0two9nXkDTRyd
	 OuG8C1/XW+uJSIKJ0rW4grcGEvO2H8mqUsyu+3YL9APDfrnAcHci2E/JqlhtDTzPzmiMY
	 SGbCSYhUKGs3GokTumrx57vqHgMNQNF8lURVtDR128bBlmtXEIQGD2P+NN1NtgTEZtVkE
	 YkEwLuxhvGlEwsjMjLYYcD+bNntLlRFpEBYwf5z2H80+YZkATGvqq0HrmQSzUYWgvochy
	 qZpFEn2OyGTDTqrLuj+Yydz/fMGZBW8M/FTPqJpwQHa4fw/PQ04yP/ijhhwwBCvrW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442796;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mXzYo5uumrhpQyF/2Xjx7AIU8tglyp7GA8SUBA/4pCc=;
	b=SfQaM2yrOGjKGuB1XtYyxWj/xc8uP5D6tmDo1uR6PfVwxt42rx2KXt8E+T2kZydqfUp+
	 HofoubCQnZLgxvJljzppnw+6hX+ftj4EeQwzrk3fEfUDst/esATXJVph0XhCFdLqJo4IR
	 n3DPrJX0xnpKzWuRdNILjDDXIApmsIMKp6kjbXDjxEwRx7jU406kOy8QwqhMKfhakxs55
	 SjutCICw1hhHW4rqJBDOF933pZHKtotlGSdl1c0DFLviUg2ZBH8TL45GDzMttE+6VaNaT
	 PLH9YG69hYK+PtbwDqSC65R7waqEbinRIhK6WuDvpbx66qZp14srTY4SjguwNU/6Kxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GwPZqXJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144C9606A31F;
	Mon, 28 Dec 2026 07:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GwPZqXJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270251F000D9;
	Mon, 28 Dec 2026 07:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798442795;
	bh=mXzYo5uumrhpQyF/2Xjx7AIU8tglyp7GA8SUBA/4pCc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GwPZqXJp3etzYMA6/KLvOamrjczepFBfEmJt/sJhNSJCNWXQvz8vx9DHGBwTVEtob
	 Qez5nn/1/8mLzCkUYBv45x8HE0pap0vgCMiP8cfnbUsE7YjljMNTLfcy/iPsgCf+wG
	 k+qxRj1ZwJRu1d8PhCUNDhKoKDkvVJ5qH/jiKjRg=
Date: Mon, 28 Dec 2026 08:22:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alan Almeida <alan241093@gmail.com>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Message-ID: <2026122841-matador-quilt-e98b@gregkh>
References: <20261227212808.836130-1-alan241093@gmail.com>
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
In-Reply-To: <20261227212808.836130-1-alan241093@gmail.com>

On Mon, Dec 28, 2026 at 02:58:08AM +0530, Alan Almeida wrote:
> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
> is a different part with its own firmware. It uses the VID and PID of the
> genuine board (2341:0043).
> 
> Its firmware passes data from the host on only after a short packet or
> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> stuck until a shorter one follows.
> 
> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> genuine firmware. The entry has to be above the generic ACM entries,
> because the first match is used.
> 
> This does not help with another bug of the chip: it stops accepting data
> when a single write is longer than 1024 bytes by a full packet or more.
> 
> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
> without this change until a shorter write follows.
> 
> Link: https://github.com/iwtga/uno-r3-fake-16u2
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Alan Almeida <alan241093@gmail.com>
> ---
>  drivers/usb/class/cdc-acm.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -2093,6 +2093,11 @@
>  	{ USB_DEVICE_INTERFACE_CLASS(0x17ef, 0x6161, USB_CLASS_COMM),
>  	  .driver_info = VENDOR_CLASS_DATA_IFACE | ALWAYS_POLL_CTRL },
>  
> +	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
> +	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
> +	.driver_info = SEND_ZERO_PACKET,
> +	},

Wrong indentation :(

And are you sure this is the proper place in the list for this?

