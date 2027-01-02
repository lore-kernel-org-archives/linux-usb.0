Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876243;
	b=g8RvjyKu2gyszR5yY/54wk8Vu1xry7TOf9yu+zrTztpd19Attq+8qvHAYXlJjMsBPrqw
	 25mieGORKtubHHvLx5WwCf4expt0jbxYQdTD/LjvFxkOuBAo9Epk6LTzdWI+BoZUmq2mG
	 z/ENDAkmpYN8wdo0soYccJcBF7swfz++QSw+dN9KNpFnsyMpd4uUm0mgj6Ii6vp4QV0sj
	 LepSH9nwx+IK91hoKTCzQSyCju5JTLWqn6ZQGqCMJYDa4vFcC+41sGp2ieR0Nu+oQ4NRU
	 upwSinZtJrbEkrkjVbGKuiAB6oonUKsd62mI+L2FwhSpuBnzBg/0Bo38xZvZTgjgAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876243;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XDXDw3fV4x76WUa8lO0aDH6oyCgexGOOCn1th8ozIos=;
	b=fMBt04YwBPYbEchk8GMtf1D1v8+GmdEP25PDHn7/qE3rcsKaGug4bH8hMotX/z431Icq
	 LcRRM6XiskPxKbIQrZhER3qXzHZwQbBLjvbSJ5++BMt3tPfjKCuoJcA1FwJ7sIsva9KVy
	 eJRDC/vbY5tsaGj+66r/1R3MSf+6V5A/s67gi46cTGQRC5UCKKVAw3aibuUX0fj9Ih7xE
	 d9LaiAvJooEagUl/l6cvwVSB1sv5z64w5+l0zU+ZLM72CCp7Xr4mcbuyUfoJopInE0vri
	 95EqrNF4fMPX1HE/TRzoxgMHd6WAKBZiledZ0G32wm6A8zpbkPoc9Ynf2EM+vX+ia5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zIJKkUwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5ACB606A31F;
	Sat,  2 Jan 2027 07:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zIJKkUwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31551F000C4;
	Sat,  2 Jan 2027 07:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798876243;
	bh=XDXDw3fV4x76WUa8lO0aDH6oyCgexGOOCn1th8ozIos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zIJKkUwtIEIOpYZUqdEOp2d3oZ1Cif/59i9p3eF8j3+TlXVPW9iZyOs5Jyi3663u5
	 T+qZEPBPz4bMOZYSXzmizcVuSPn80X3LF/nqC3NlGBWC3ugsKsC8pkt9AZvN33i/yn
	 +6fIn2HXULd2rReDxMgzrGpHTS+mysPDjx1riZgk=
Date: Sat, 2 Jan 2027 08:34:19 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: f_eem: limit pending echo responses
Message-ID: <2027010235-slacked-reckless-5691@gregkh>
References: <20270101204142.16902-1-bugs@stellman-greene.com>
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
In-Reply-To: <20270101204142.16902-1-bugs@stellman-greene.com>

On Fri, Jan 01, 2027 at 03:41:42PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> eem_unwrap() queues an IN request for every EEM echo command, so a host
> that sends echoes without reading bulk IN makes the allocations pile up.
> Limit pending echo responses to eight. Echo commands received while eight
> are pending get no response.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with Claude Opus 5.5 and OpenAI GPT-6 (Codex), and
> this changelog with OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I
> reviewed both of them.
> 
> Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response issue")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline f69035c81d74 in arm64 QEMU with KASAN and dummy_hcd:
> 16 unread echo transfers added 12,089 skb heads before, 93 with the fix.
> A reproducer is available on request.
> 
>  drivers/usb/gadget/function/f_eem.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/drivers/usb/gadget/function/f_eem.c b/drivers/usb/gadget/function/f_eem.c
> index aec8c89fb122d..c3a0744a067c8 100644
> --- a/drivers/usb/gadget/function/f_eem.c
> +++ b/drivers/usb/gadget/function/f_eem.c
> @@ -7,6 +7,7 @@
>   * Copyright (C) 2009 EF Johnson Technologies
>   */
>  
> +#include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> @@ -26,14 +27,19 @@
>   * Ethernet link.
>   */
>  
> +/* Maximum echo responses awaiting bulk IN completion. */
> +#define EEM_MAX_ECHO_PENDING	8
> +
>  struct f_eem {
>  	struct gether			port;
>  	u8				ctrl_id;
> +	atomic_t			echo_pending;

LLMs love to add random "flags" to attempt to hold state instead of
properly working out the logic involved, which means this is almost
always not the correct solution.  See you can resolve this on your own
without adding random atomic variables which is almost never a good
thing to have...

If you insist on using this way, then please justify it properly.

thanks,

greg k-h
