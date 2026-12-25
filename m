Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228296;
	b=Jo7qObrLlAaFYQK1yeaPmS3TOQao1O+yV04vLWsnAWjrP6PNlKV0oyNmY5ma/AcA7Cl3
	 KNVCtmkxbAWjyE8uvY/G9kh8RgxMlUNE1g1clkKmIwZiyu1UcmeEvtlDTQ1igdofu63U5
	 BJk3LcOsn+R3FQNEutdCbEZHDhKs/LZwyTiP63E7c+o5xcC7lyrcSOeqRjGp0feqaa0zp
	 2ExE3UxCB/+aC9Tvzs3l/JOnf6NBhxBSo+mdbYLk+xI4RiUs8s527S/R70E8djhjOzJDl
	 wO8w2YQ++1nMeISX3wCy06DM3Xkb0PXuRcIIcUdB/vTzj2uhlnjHRLNaBHiy1TdJomg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N866xPSLwqX6zEbaF28Xm5lz0crNOG6qKZNRE2/v0F0=;
	b=SVsXR4yd+5v9FN2cB+MQtQfSfSyDYTB+wbd/tbwYuah3z7gLB349SBnaa+DHhR6yq9BT
	 24a2codGWEHe2jAmOS3euHc7e2sHxGO8Y3TdTTOgig10I4Dg7H6J8kXu2YcoA0zW2GNwq
	 0JLnUo3DJEb3o8swKUnZ3tfm6n36qJWQOHc5n5f1KOdLJS2T3AxcOh6LNT0qRcMZgFdJy
	 V4Q1A/zw+ioch/f+4+nI3lbDNYpgMyFLqRiT0NBWIjpucNBJvDE/PP/ZhFzhlCD3oTTLM
	 2KTIUPKkMVtXLSjXTzGbOVx+iTEQwr6dnO4P0mV7RMdy7m1gZ5QzvBXMWY4qwYBwG+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HobFf0uo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA90E606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HobFf0uo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F801F000D9;
	Fri, 25 Dec 2026 19:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228295;
	bh=N866xPSLwqX6zEbaF28Xm5lz0crNOG6qKZNRE2/v0F0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HobFf0uoP6fD85QmPByFje+h+fMAb07IDB7e7+8/GjzDbto0EZJyLVmksXQ6REz+P
	 i4LJJ1ReqtvIcqk8jp51+yeW9ZY3xaaHXTMOfVT9shwQJCz7g6bWSVyUkxC4QezgQL
	 qYyJkumFcVDe1DuD4ypTJajK7mAUg742GbUvlh1szeiSusVDCc57ZV4tAZpxXX68/u
	 C6P2LpzLje0g6RKI+rkOnaI1bTjnO0+280/JukXXpSIeMycGkX9lYtXLu0Dccz+pP9
	 U0GfcFXkZh6Y/pOXt86kCKSODtC5IhIyP8iGR/iyCulvugYlTHIIDeiBGwMZx3pcj8
	 oTtdv6Q4nCe/w==
Message-ID: <sashiko-outbox-288414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] usb: gadget: f_printer: return the read request
 to the free list on disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798224336.5642-3-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
 <1798224336.5642-3-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 19:51:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_printer: inverted direction in printer_read()
  comment
--

commit 78d01e0526a87f0e62e92fa6603299a5d96360a4
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: return the read request to the free list on disable

This commit returns current_rx_req to dev->rx_reqs in printer_read() when
the interface is disabled during copy_to_user(), so printer_func_unbind()
can free it instead of leaking the request.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index e0df46e2ccdfb..59424ac34d9a6 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -547,8 +547,17 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		if (dev->interface < 0)
> -			goto out_disabled;
> +		/*
> +		 * The interface went away while the lock was dropped for the
> +		 * copy, so current_rx_req is on no list.  Hand it back for
> +		 * unbind to free, as the write side does above.
> +		 */

[Severity: Low]
In this file, printer_write() is defined below printer_read(), not above
it, so this comment should refer to the write side below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798224336.9820-1-z=
eroxjacks@gmail.com?part=3D2
