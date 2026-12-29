Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573454;
	b=0NwCNOOmenTkzfVqT5Q2uDCA14l9CUOP0zfJK30aCit7MqRcCiKHbt9kdWm9oI8/KY7E
	 woufxPXvNcVjyevTpJFVHaBvGNLUpc1g9TrABfgSIbALLD6gVnM0BVG0ZbsKW9rgNmsZv
	 fsapwDb0CoUNHwFWgprkS2Z271jZps6fML+DNjickBOAHr2Z+4G9YZUvQh8vb/VQftJn8
	 r/G4Mco2kRxfobTxnOEx/aHU7GXNagNiLWFmDNbwaX8hSLef4ScsyMYyBw0O17jOJVRVx
	 g3LHdQMPFCHF3I4Sdic5oA2xPAUaP65Iwp886Oqs4xfWtTKPy5rNvjpGXAwZhSnWCAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rd7P2kq+7VDpPGbOabicnsw/1br9EyElAHwFtJH0e5c=;
	b=lm52JzpYf4qvCmT8YCDdB+INni1brmdGepgSpkCYJe5sG0GF+pE+wIj+mnVpI4Df7d+R
	 jGcmIpP/GZdXB6iP39sGvAm8FrSDhtW+qoboLlT9wYyYVaKpSc2VAU2xaGqrfCrucUVAn
	 p/c0H07cCVumJ7PF/hXLY43UdY1wtoxvU9Kg5Hto9JJshoi1m3afhec6olXRyE9IQJbMk
	 K54VQaTUk1ak8IEjfebln7cNtEap4+PpuQAPwGIJFZWSIrbexI5n7BeBG1/evVZ1L3BHP
	 Fvvxi+uIutKds5h+gJV+Hnr7dQC984p+Biq8T/MqIs7525XtpU4jT3JRqXRMwLxbIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzpbV562;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21804606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 19:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzpbV562
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D41A1F000DA;
	Tue, 29 Dec 2026 19:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573453;
	bh=Rd7P2kq+7VDpPGbOabicnsw/1br9EyElAHwFtJH0e5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YzpbV562NkAuTuKma7Peoh1hriQlPRw8MXJleaZfl/AoEtqf+QYth4jTD5Msk3PGZ
	 MY9fLs7OUQM5kG/vRdAaGhwp19o5+7vnkk693U1N+pQ5ECUIzGOfW+okZEBg49ig0h
	 dA/hJz/0wIm7PTPzF3PaVQ2N5RlcUbZuWriQYOfq842ldq8CWhUCocORRFs8MNX9oz
	 jIJ94tVeYmEO5KoPwgk7PIdkAiW9LMqW9kH1vyQBxLPs+oz0wGZNix+oBciSxIyxMY
	 es/WkUNUCiK1w7/eKQJDF26+0Ui4mleDMGRpyOlR60PXpELFZ72fyI8q2rQB2AvwZ/
	 vtH59HFhneu7g==
Message-ID: <sashiko-outbox-292022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_fs: fix transfer buffer leak on early
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229193910.71634-1-bugs@stellman-greene.com>
References: <20261229193910.71634-1-bugs@stellman-greene.com>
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
Date: Tue, 29 Dec 2026 19:44:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_fs: redundant io_data->buf assignments in
  ffs_epfile_io()
--

commit ab312f16cf675032f2e6f2124b8da1ce3df739d8
Author: Andrew Stellman <astellman@stellman-greene.com>

usb: gadget: f_fs: fix transfer buffer leak on early errors

This commit assigns io_data->buf right after ffs_alloc_buffer() in
ffs_epfile_io() so that ffs_free_buffer() frees the transfer buffer on
early error paths.

> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/func=
tion/f_fs.c
> index d003f85156b0e..f700ea34bc7cd 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -1101,6 +1101,7 @@ static ssize_t ffs_epfile_io(struct ffs_io_data *io=
_data)
>  			ret =3D -ENOMEM;
>  			goto error_mutex;
>  		}
> +		io_data->buf =3D data;
>  		if (!io_data->read &&
>  		    !copy_from_iter_full(data, data_len, &io_data->data)) {
>  			ret =3D -EFAULT;

[Severity: Low]
Now that io_data->buf is set right after ffs_alloc_buffer(), can the two
later io_data->buf =3D data assignments in ffs_epfile_io() be removed?

Since the if (halt) branch always exits via goto error_lock, every path
reaching either the synchronous (!io_data->aio) or asynchronous submission
path has already assigned io_data->buf, making both later stores redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229193910.7163=
4-1-bugs@stellman-greene.com?part=3D1
