Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702543;
	b=iPCM0Kb9Dek9dkI7zARMQM/M5CGcEmM6IkBzbAyS48XAC/CJAJC8KNP9UcCr7tnsTif2
	 VUZaMq+mndMu35hVhN3s6Y8y4FGYPQy5dboTNPwPKwQAgMP3f7pI9W95w1ULpFiAJymyh
	 KqRXuGJX4yZFm4Lt+LpssbCCzu/M8fLss9lKQYg3YOVeFsw7fhCKWFawD3DiYmdNXL+gN
	 9+9qpYKmoCo9yldiP4npC2lq8oHRGrti8hk3v9OfjuSyfiv4m2OXp1HtCx3Fwrgev1Dsx
	 TKuh/sYDQiBl0q804RCZoyhKYUk+QtoK5zLOIK+iEaJi4wgc1RZmk+NxA5cuGu5AmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ais1criNWCnPMj86UE+83PTC8kDgfzipuDTZ82v7e5g=;
	b=DKlbs0dE9MIfMv9RzFzDtIcCbsvImiEZzZc3SUSNmjEifeElATevewz+Eku0Hjhw/ztv
	 Qtv/NKv+3fmRMJt+1dYsrjqVS+6lqJMpQZRPmztbZ8K7kbQkSyWiExjlvtTnjGM5IiSHf
	 j/6OIfVqgn7UQ19imFwj7w1eyEfOnQVRvQ4BRGQgqie8GdNUZSvqfY84WEjYpOj8+QFt7
	 ErJTHYjaT71Lj2ESaCB4IagI7wi/zNJKQPHH/tIz3HqjCNVq+WwWiUBjSChBZuKEe8zfH
	 94L4JynSCQLjrEicqHCqE3D7cmQzPfyxKLrWOh5u4DueaJOJnSNB4O5zjFe4eNw1yJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CEJ34ilO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE60606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CEJ34ilO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B841F000DB;
	Thu, 31 Dec 2026 07:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798702543;
	bh=ais1criNWCnPMj86UE+83PTC8kDgfzipuDTZ82v7e5g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CEJ34ilOg1gjICRE40IOxMM9HSg74dgZDVlIF6Tqw/lvHF+rzmqpgl3uXZ6F0SP55
	 DbLZC0hAZKTg/0jsdXz5dGFkuY1yNtImFzuXHoa+BiBWzwKN8j/bjCZte5HX8s1ADH
	 ruPu9qYZJBquT76K2RNjZYTFv/QY7tV+jZD5Fj2A=
Date: Thu, 31 Dec 2026 08:35:29 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yuanye Ma <yuanye.ma20@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: Re: [PATCH v6] USB: serial: fix port use-after-free and probe races
 on tty open
Message-ID: <2026123159-rickety-bubbly-8df8@gregkh>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231070328.508403-1-yuanye.ma20@gmail.com>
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
In-Reply-To: <20261231070328.508403-1-yuanye.ma20@gmail.com>

On Thu, Dec 31, 2026 at 03:03:28PM +0800, Yuanye Ma wrote:
> diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
> index 85003b847794..41b797d39d51 100644
> --- a/include/linux/usb/serial.h
> +++ b/include/linux/usb/serial.h
> @@ -70,6 +70,7 @@ struct usb_serial_port {
>  	spinlock_t		lock;
>  	u32			minor;
>  	u8			port_number;
> +	bool			tty_registered;

LLMs love to add new boolean flags for random state values.  Please do
not do that.
