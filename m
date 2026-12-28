Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527758;
	b=OYkp+rduudvPgcf4FfpfOYX0PMBE24gbhjeDYNgT1MZisUX1s1ZYuMk4T6aeR07xHTzd
	 Hc3MEEO6Ibc5PsWqGHQzusAJWjqM7NLIGygUCniWgyL96Qm/GwNOI9F4AmHQ5+3wKXQmM
	 iYbr8gUxmytUKDD5AUOF2mulx2WcnlB7IO7ovmJLMoSJ8qZYtu/BgaIMICdRzm5ulaq8L
	 45XyoExV7A5/6xh6puFj8OYiOtqUPGF3r4sCQ9qf6RtTLcxW+PNhKCTLrWPtYP/oZ6ksd
	 V6MTlCNaNgX3VMYDGKnt0YfgNBf6NQtnNqs7iPiwfDlXJaX7KWAr1Cv8fDAoRRL25cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0+aX7Rkq5FWI00wmk/7jj0FVichimqIvp7RQ+USOyCM=;
	b=u8IFZhdQMtOkxAcJvnVvc7SPG1eEDQAl9FFFK1vyjrWRaX7Rskw6wzHUKDdLXOgF91v7
	 stfHQTVFvxEiaLbO4gXntbKz2HTbpoLPZ4ReHWzYzGcPj56C49l9mme8aCKT8r4SDFLHF
	 TU3ePz7ebBGjhaEDLv/45yV39h4UJhYmc36lDDoSDjGUMDO3yeoClY85TXhlv9wMmwvrR
	 Z1Qx6LNRno03KU0hvtc1d8sV/ceKqArEjlYOXirJXTEnXPP2XRxW/5c21kkFQ7ygQ78xX
	 gJKMN9rZYWJk5Z/ikhyZLc1fWXXjKwyzl8HLzGztpDCKOF0RxutAReJ3kxfNaauXb6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPT5Xep6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC408606A31F;
	Tue, 29 Dec 2026 07:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPT5Xep6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B4E1F000DB;
	Tue, 29 Dec 2026 07:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798527758;
	bh=0+aX7Rkq5FWI00wmk/7jj0FVichimqIvp7RQ+USOyCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MPT5Xep60vb0YiJ5cyfUQstmTmIFATLYnGksaN1Z42xZvgOhI4AZC5dZnaJhLZKFL
	 PB/QaavK90O5WzAxBBwfsaDFGKduEvw8qirVNVm/wUZsmdsonSSINC5Sv6k0QGE4PO
	 8WLXOFBO3REuyEqG1vGmsh/3lHVQAYZsDN7yTlNc=
Date: Mon, 28 Dec 2026 09:20:14 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alan Almeida <alan241093@gmail.com>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
Message-ID: <2026122802-culminate-cried-a658@gregkh>
References: <20261228081024.3703-1-alan241093@gmail.com>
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
In-Reply-To: <20261228081024.3703-1-alan241093@gmail.com>

On Mon, Dec 28, 2026 at 01:40:24PM +0530, Alan Almeida wrote:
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
> genuine firmware.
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
> Changes in v2:
> - fix the indentation
> - move the entry next to the other SEND_ZERO_PACKET devices
> 
>  drivers/usb/class/cdc-acm.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -2071,6 +2071,9 @@
>  	.driver_info = IGNORE_DEVICE,
>  	},
>  
> +	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
> +	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
> +	  .driver_info = SEND_ZERO_PACKET, },

Shouldn't there be a blank line here?

>  	{ USB_DEVICE(0x1bc7, 0x0021), /* Telit 3G ACM only composition */
>  	.driver_info = SEND_ZERO_PACKET,
>  	},
> 
