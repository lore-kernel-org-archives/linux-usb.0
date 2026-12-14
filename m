Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242042;
	b=NJsvNLWsCjPMQYF7Alow64/cEIQr3ZQLaxb76G4TlglTD6FNkDvIfj6S7PvS3W2ImS6o
	 NtzKtq8ONoiwp+Tx7ITV6yVv/wGmZxhIECLeVzymwvBbqxsb+ZozOkyiSjOvbepsN/sfW
	 Kqr9gblXKBc3zD2kKkIaHFQMhC6lo+MAaC+yUKUM8YaTvdR6js84ay8DDhriUDDm54ONo
	 xup8jXO5n2TZ2HbRhe06V7hRyW4xQ32AW+TSZJC5O/ijfdkkhZecBgMrlDXDrkhdFiEzj
	 kQrYK1r0qFghxJJJ29peUuro9wWJM4ODq+Z5ocsLa+Lq4bAUAU+yh/w+xncc6gYDKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PR4qvwhGXxvjGCvqAyaFQc9XOWBC4krRZe07UWEKAZM=;
	b=utPDB/bEhytoaLBBBzBf9lo4Z7Kd2BrdOm/IUVKkH6iQapKi1J23tN2UkH79kxmPXzAV
	 PP2nDpsI1O3ZcIcDeUko/BbNU4LgxF0JLNIIDVo3IRR5YFQAJlsxrI3Titmt8IMv6bOYO
	 RRbi/Kn92z+FiyUWmXRxoazBPs6JBpk1NOorM5isVP78nd9CEgvMI4g/y/tTnQn4WxFJi
	 nt/5Y7rFCdnenbKOhAbht1ZYADV2JAD6IGE0Of/IdV/CU+ntdoAnOdKdr0PyGvEeCpXna
	 P7EhRFCzRfEOm6trko5ozYXn7etQeao+9lq7jJrzqZkSpBt9x+5OZA0qN46hiSIjEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifJrIyCm;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB189606A338
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 09:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB189606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifJrIyCm
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1734837f8f.3
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242040; x=1797846840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR4qvwhGXxvjGCvqAyaFQc9XOWBC4krRZe07UWEKAZM=;
        b=ifJrIyCmnB0woN8ICuEAQeuZalFoZ+NO8EwAb9BcUhastDzvvi+aHrCB6sNb82Zn7e
         9Hv62YZEN/+KAInrhCrbZwAQHGJ+DpiFBMtLWrNdNqxayi53n3DhuhfkqOqALOG8ADYl
         c6qoPLCd6MuSbAlaSiKgFyCJlb6OtelbeZZ5NE1NUo3l49S2E7CqVHyNY7hLefDlsfV8
         t1FUhebict5/Ww+J/Q5mwL1VGwyA/AO8NxNREYB+K6XGLYW1qupa87IVfXmc4vccG4LR
         eASjmN7rLwUDHKYQUWpzF9w5u7k8msb42NK/YjKmB4CbXeKXLYCImBkZklTQfNC1ZXGX
         CMPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242040; x=1797846840;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR4qvwhGXxvjGCvqAyaFQc9XOWBC4krRZe07UWEKAZM=;
        b=oU5nSHwK8+VUjV1uZL7umZ+QM7pw3WMacpyBOcqB2gFEUwIMg91jl5H7ovpJyv3rIQ
         wZkBxz0Gm2QXJld8O399FYw8RmQps/BXqFkhxTx4ryCbLXfumusuQTrWxwfKbsnGnCHL
         gmD/Pp+QabWixyTsPfmfd0gmkfqPsrAuN74NFESzfeTWozDAyRZhbRSidfbOKLMj0NDD
         0JhcCOc0yjTMS5AQOA6cz9YsdZSBtKf1MTGUDdnZ7UVmLuxfQbNqiMqnFDgK+HIN9x+n
         QBhroNLJSOTmbIPjOVNqngNkoc4GTcj1jqy+Ew+cUnQYO35ESAB2BqSipw2bvZi6NVaO
         h3gw==
X-Forwarded-Encrypted: i=1; AL+hErFJC0ZvFqSpcOE3oAgzNZNb6qEJI/Ig1n5qwBrebMkbIwsuF9Dn3dDBMWUGecw/e0HlVQhzT7uRYsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEodkquklS9i2QHyUhQkba/39uPsWFrBbzdnspHNrnGjY0Iqpdr
	X97QujMlhRgRnXJyFDXeQ+O5u7q3/oce51oMaSaRUZnrWw3M6QD7+QJz
X-Gm-Gg: AZFdTZeUL+5s+mMZcZTMK1KZYGI8rKZ5ZPtTSWVmZeCPmBh6nYkoDXb0uhdKxLsmJMc
	exkH2YGZhCvXemzP+vrB3Bsk7Xiic73H3ga0xu/YPrZS5FSrRvGpe+Y/6p+XeYd9X1Md7w6iMOG
	Pm3/EgxgkcwqY4ROyuSHBrvDdrkMfE3NkmulcpxPKIzKL43d8S1RnEykcSTKlrVbHs5MoyTGLOx
	cwIWO+s8rcNH9YJykaI3NnlaXMEN4fVemeov8SwjafCEB/IhmkC22qbIbxUMLBX/YGo69GPHjc7
	WyMXb1WFNywlSS1jWD4F67YFwT/+fJcUvjgodOcwGKI2aBclMIPLzZyoYSyQKzwTkOVYAj4bSlx
	L72V0cqVRKruy63PcqQqA6d4v1+ggUF0zkCpaVmgiAzjfHylxx9dmaArCB1vHOwEN7lqifqDQs8
	Y+M1H7JpX5Wn3PHs/LIuksy7k/5u8xCBmOkN0VT1lglfePwWQ21bdnjzn9zNmjwRkJJ5UO9ba2J
	klqAw8+lfdsmFDh5b/Y4nT/RnjCU/OFk+aOwZIWMY7L8ZbSlzkUu2GmkbiLdTSehDn/6oE1ZiEV
	EeapUX1sPAVCg+3l5l5PUSSn2uMbQJLaz0R2IPk7
X-Received: by 2002:adf:eb48:0:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4e4e894188cmr8994200f8f.54.1797242040075;
        Mon, 14 Dec 2026 01:54:00 -0800 (PST)
Received: from foxbook (bez183.neoplus.adsl.tpnet.pl. [83.28.37.183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm10280115f8f.56.2026.12.14.01.53.59
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 14 Dec 2026 01:53:59 -0800 (PST)
Date: Mon, 14 Dec 2026 10:54:09 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>, Alan Stern
 <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison
 several urbs at once
Message-ID: <20261214105409.60cc0af2.michal.pecio@gmail.com>
In-Reply-To: <20261211163351.63686-3-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
	<20261211163351.63686-3-ms1qaz@gmail.com>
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

On Fri, 11 Dec 2026 17:33:47 +0100, Mateusz Sikora wrote:
> Drivers that keep several urbs queued, such as cdc-acm with its 16
> read urbs, kill or poison them one at a time. usb_kill_urb() and
> usb_poison_urb() wait for the host controller to give back each urb

Technically, they wait for the host controller *driver* to give back
the URB, which waits for the host controller to guarantee in some way
that the unlinked URB can't execute anymore.

> before the next one is cancelled, so stopping them takes one round
> trip per urb, which on OHCI is a 1 ms frame each.

And on xHCI it's undocumented internal race conditions in some HW,
particularly with periodic endpoints. Not a bad idea to avoid that.

> Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
> array, unlink them all with -ENOENT as usb_kill_urb() does, and only
> then wait for each of them, so that the host controller can give them
> back together.

I would say: so that all unlinks can be handled together efficiently.

> Blocking first keeps an urb that completes while the
> others are being unlinked from being resubmitted and then waited for on
> its own. usb_kill_urbs() unblocks the urbs only once all of them are
> idle.
> 
> The urbs are unlinked from the last one in the array to the first, as
> usb_kill_anchored_urbs() does, so that urbs submitted in array order
> are not cancelled while a later one can still transfer data.

That's behavior change for every caller you are about to add.
Is it correct? Is it necessary? It it a bugfix?

The "correct" order will not be achieved anyway in most cases, unless
you also add a "begin at this index" argument. So drivers using this
either don't care about the order (seems to be the case today) or they
must build the array dynamically in correct order, and then they can
handle the reversal too (my bet: no one will ever do that).

> 
> The following patches use the helpers in cdc-acm and usb-serial.
> 
> This patch and its description were drafted with an AI assistant
> (Claude) and reviewed and tested by me.
> 
> Suggested-by: Oliver Neukum <oneukum@suse.com>
> Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
> ---
>  Documentation/driver-api/usb/URB.rst | 11 ++++
>  drivers/usb/core/urb.c               | 88 ++++++++++++++++++++++++++++
>  include/linux/usb.h                  |  2 +
>  3 files changed, 101 insertions(+)
> 
> diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
> index a182c0f5e..e08c2e66f 100644
> --- a/Documentation/driver-api/usb/URB.rst
> +++ b/Documentation/driver-api/usb/URB.rst
> @@ -185,6 +185,17 @@ that if the completion handler or anyone else tries to resubmit it
>  they will get a ``-EPERM`` error.  Thus you can be sure that when
>  :c:func:`usb_kill_urb` returns, the URB is totally idle.
>  
> +To cancel several URBs at once, for example all the bulk-in URBs a driver
> +keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
> +
> +	void usb_kill_urbs(struct urb **urbs, unsigned int count)
> +
> +It blocks and unlinks all of them before waiting for any, so that the host
> +controller can give them back together instead of one after another.  It
> +unlinks them from the last one in the array to the first, so URBs submitted
> +in array order are cancelled from the back of the queue.
> +:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
> +
>  There is a lifetime issue to consider.  An URB may complete at any
>  time, and the completion handler may free the URB.  If this happens
>  while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
> index ec302a61c..a3d4a4308 100644
> --- a/drivers/usb/core/urb.c
> +++ b/drivers/usb/core/urb.c
> @@ -815,6 +815,94 @@ void usb_block_urb(struct urb *urb)
>  }
>  EXPORT_SYMBOL_GPL(usb_block_urb);
>  
> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
> +{
> +	unsigned int i;
> +
> +	might_sleep();
> +
> +	for (i = 0; i < count; i++)
> +		usb_block_urb(urbs[i]);
> +	/*
> +	 * Order the writes of urb->reject above before the reads of
> +	 * urb->use_count below, as in usb_kill_urb().
> +	 */
> +	smp_mb__after_atomic();
> +
> +	/*
> +	 * Unlink from the last URB to the first, as usb_kill_anchored_urbs()
> +	 * does, so that URBs submitted in array order are not cancelled
> +	 * while a later one can still transfer data.
> +	 */
> +	for (i = count; i > 0; i--) {
> +		struct urb *urb = urbs[i - 1];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_hcd_unlink_urb(urb, -ENOENT);

These checks seem redundant; usb_hcd_unlink_urb() performs them.

> +	}
> +
> +	for (i = 0; i < count; i++) {
> +		struct urb *urb = urbs[i];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_wait_urb_idle(urb);
> +	}
> +
> +	if (!poison) {
> +		for (i = 0; i < count; i++)
> +			usb_unblock_urb(urbs[i]);
> +	}
> +}
> +
> +/**
> + * usb_kill_urbs - cancel several transfer requests and wait for them to finish
> + * @urbs: array of pointers to URBs describing previously submitted requests,
> + *	entries may be NULL
> + * @count: number of entries in @urbs
> + *
> + * This routine does what usb_kill_urb() does for each URB, but it blocks
> + * and unlinks all of them before waiting for any, so that the host
> + * controller can give them back together instead of one after another.
> + * The URBs are unlinked from the last one in @urbs to the first, so if
> + * they were submitted in array order, none is cancelled while a later
> + * one can still transfer data.
> + *
> + * When the routine returns, all completion handlers will have finished
> + * and the URBs will be totally idle and available for reuse.
> + *
> + * The same restrictions apply as for usb_kill_urb().
> + */
> +void usb_kill_urbs(struct urb **urbs, unsigned int count)
> +{
> +	usb_stop_urbs(urbs, count, false);
> +}
> +EXPORT_SYMBOL_GPL(usb_kill_urbs);
> +
> +/**
> + * usb_poison_urbs - reliably kill several transfer requests
> + * @urbs: array of pointers to URBs describing previously submitted requests,
> + *	entries may be NULL
> + * @count: number of entries in @urbs
> + *
> + * This routine does what usb_poison_urb() does for each URB, but it blocks
> + * and unlinks all of them before waiting for any, so that the host
> + * controller can give them back together instead of one after another.
> + * The URBs are unlinked from the last one in @urbs to the first, so if
> + * they were submitted in array order, none is cancelled while a later
> + * one can still transfer data.
> + *
> + * When the routine returns, all completion handlers will have finished
> + * and the URBs will be totally idle, and attempts to resubmit them will
> + * fail with error -EPERM until usb_unpoison_urb() is called for each.
> + *
> + * The same restrictions apply as for usb_poison_urb().
> + */
> +void usb_poison_urbs(struct urb **urbs, unsigned int count)
> +{
> +	usb_stop_urbs(urbs, count, true);
> +}
> +EXPORT_SYMBOL_GPL(usb_poison_urbs);
> +
>  /**
>   * usb_kill_anchored_urbs - kill all URBs associated with an anchor
>   * @anchor: anchor the requests are bound to
> diff --git a/include/linux/usb.h b/include/linux/usb.h
> index 825f03b29..98d701d07 100644
> --- a/include/linux/usb.h
> +++ b/include/linux/usb.h
> @@ -1816,6 +1816,8 @@ extern void usb_kill_urb(struct urb *urb);
>  extern void usb_poison_urb(struct urb *urb);
>  extern void usb_unpoison_urb(struct urb *urb);
>  extern void usb_block_urb(struct urb *urb);
> +extern void usb_kill_urbs(struct urb **urbs, unsigned int count);
> +extern void usb_poison_urbs(struct urb **urbs, unsigned int count);
>  extern void usb_kill_anchored_urbs(struct usb_anchor *anchor);
>  extern void usb_poison_anchored_urbs(struct usb_anchor *anchor);
>  extern void usb_unpoison_anchored_urbs(struct usb_anchor *anchor);
> -- 
> 2.54.0 (Apple Git-157)
> 
