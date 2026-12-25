Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218929;
	b=b2+zKEnl1cmEjlTnDeHL1eAcXH+8JcAXl2+xzBxfsOpHi8iCV5loiZAznXWPqRtQ01yl
	 4mA2tVCx/hXaefLfiyZYbBNyKooJFEaYd5KxxRIqe1yyIPweFukY5OlxF1jLjiJmMwLEc
	 GBFxE2UMmQMzAbkPHK8ASHFI7woX9Y/FkPmT9BrDouOcJMg2vFcvxnttD4zdLdtjOiN5H
	 2I4/ealgI3G+3pKtFmBnbaqhRVSIl6Zi1OL8PUGk2G098Gw26vmLrHNnufsSyQqJbJdZU
	 m55L38UNQa4rIiKxGNZphtkx+188nOWjBFuS8Fhu1I2LAXdjKXXqYRZeB2kUU5qxegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LxRUYvDvETTZxAlG3GTu6zvqbT8ok87wxn55zRxcgB8=;
	b=GINOEedMkM8tmjXR4U7HMYy16gf8VxVNeLqwefKPyrW5kyWlkTue91YIc+jujvjVry9B
	 NEVnk4D2lWI0mD27qmkbmqlpf0irwCPpz7Dw3lWnQh1NfmO8qBuAvSWFYi3jlQ0g4+BZa
	 etLVdhX8PZQyxc7I4xUdNM6wUh2n+W1lss4EhKK0Ma5tek5TR6C79RpFW8Lzdsuc5hmI9
	 eIE8PCTPUA2VehvJPzgQE9j62201kOSvhNYiwqH5FduuoT79CB8btBIG1S062fEDRRTyR
	 iL2aZrv1SEiKe8r++DEIra47CeHdwHSZfd8tVwJ6LkkmZq/I6F2A2zKpmpsnTRxCv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b06todJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3583606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b06todJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5282E1F000D9;
	Fri, 25 Dec 2026 17:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798218929;
	bh=LxRUYvDvETTZxAlG3GTu6zvqbT8ok87wxn55zRxcgB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b06todJxBKZQaBxzEsn8nPHR26XRI1Y2uqGxSKaIN6ZNG4ztbp/u23d/bk3iyallt
	 mRnWtUZYZYw6Pfft0eMwiYGac+h+oWTUQJqEhb6Ubd0PHLqN6baTylUyiYxMjMs1ac
	 O+VgPR4rEE2T4NEuHJBBjR9d+56eKU0V2IWVkzOnnjoT7sWTbbciZ7/nwivjxGb0sk
	 svOLbt69vj0OPStaK7EU3094/mEodqQLEHbBS6iuDFi2PoCTEhiHsPgiAwiSs06qci
	 1tj173S0zY/xw1EYMdB38mBJ+BGZ8UZ4WhxBbGtul4PTjhfkRXGyIt/cfNcqwMdjoi
	 OECJECm6eo75g==
Message-ID: <sashiko-outbox-288363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: gadget: f_printer: return the read request
 to the free list on disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225170335.1019-3-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
 <20261225170335.1019-3-zeroxjacks@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 17:15:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_printer: dead requeue after rx_wait in
  printer_read()
--

commit 36826d0d4db5774b17069c7ff846ea73e398ca57
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: return the read request to the free list on disable

This commit returns the local current_rx_req to dev->rx_reqs when
printer_read() exits via out_disabled after waiting on dev->rx_wait or
during the copy-to-user loop.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index cafad1d7c0769..cce3d76556ce5 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -495,8 +495,11 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  				(likely(!list_empty(&dev->rx_buffers)) ||
>  				 unlikely(dev->interface < 0)));
>  		spin_lock_irqsave(&dev->lock, flags);
> -		if (dev->interface < 0)
> +		if (dev->interface < 0) {
> +			if (current_rx_req)
> +				list_add(&current_rx_req->list, &dev->rx_reqs);
>  			goto out_disabled;
> +		}
>  	}
> =20
>  	/* We have data to return then copy it to the caller's buffer.*/
> @@ -542,8 +545,11 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		if (dev->interface < 0)
> +		if (dev->interface < 0) {
> +			if (current_rx_req)
> +				list_add(&current_rx_req->list, &dev->rx_reqs);
>  			goto out_disabled;
> +		}
> =20
>  		if (!copied) {
>  			dev->current_rx_req =3D current_rx_req;

[Severity: Low]
Can current_rx_req ever be non-NULL after waiting on dev->rx_wait?

The wait block is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL when current_rx_bytes is non-zero.  That
makes the first requeue dead code and contradicts the commit message's
claim that dev->current_rx_req can be held in the local across rx_wait.

In the copy loop hunk, current_rx_req is always non-NULL, just as the
dev->reset_printer check above assumes, so the if (current_rx_req) guard
is redundant there as well.  Also, the commit message states that
printer_func_unbind() frees only requests on a list, whereas it also
frees dev->current_rx_req directly (it only misses the local copy because
printer_read() cleared dev->current_rx_req).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225170335.1019=
-1-zeroxjacks@gmail.com?part=3D2
