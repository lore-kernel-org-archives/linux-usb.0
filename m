Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223683;
	b=gK1ZSIETfLBmV6xO+eY2Grlj4o2bbbe/BBJab65cNFQk9o/VnwV6gzAFbWdFlEkCDkrc
	 mPMF22i4mqbGjjKWfIpCUUhrEAzkQ1GGWVBYpLUVAPGvbp0S5sR9CogNeGAmXD9FGwEJy
	 wEwir+4TfShIqVgazgyn0gZoV1MMdYuRV7TpN2YG0JkcrJXYJrXhUfS1VdwGl2SSs3DIs
	 TgVwGkqe5jVkV/uyL/KD/pzMiRLjYbrqK06HdnNRZAposv7W5ZoZzqW8WJhuBncSFTTg8
	 xdJWUTq9f4ehczeNl++HxzrSbQoP1oRp9VGRH5NKlr3xkoE2XskKlxG0ECXSkgW6GYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=30ueBodV05UAYhPB7BylvKzWueICYsN4r7GBkqxTd38=;
	b=AwcskC3xIvmcf+p4Yjy9r/ICGJSFsz3Y88b7rkzbNRkEYl8tZNiGlk9s5LikGYrEBpeL
	 UsJ1IxDdTWIsPZMpykV1/Yc8Z1fneI7qHYyi0UfQR3/Wz4FBF2jYJPiF09Tf4JDJTVJZg
	 Z5nKWam08NX1vr/xWQODU0Z+YULppOvIGWWik6nm5yoPsUD8Nyr8zQ4CADDy1NtqwDdEn
	 TS78Lx7l7hq1SsVSkOrRGfRU+1+EkRpvJtQmlUMJ6zilPkYI41ttGvh8lfRT6+C5ie07o
	 lQdgmHE9/5UZvlPVkU5aQEojVKIlAMSrv2UEqI0yObMGLwztRDJ/mmunAGzXQg0NS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noFtNOKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C4606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 04:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noFtNOKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AD81F00936;
	Mon, 14 Dec 2026 04:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223683;
	bh=30ueBodV05UAYhPB7BylvKzWueICYsN4r7GBkqxTd38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=noFtNOKxdXxTV1jiSqO4Ipe387wSrHDh9DPnPKmkKEIpQXWr6iptSNSAXCmDNyFU/
	 lVrzhQfcGVUGohxNMFIjQ5KjbjI5/56WfERc3UjkQOtj/y7MRyu7Ra7T/paf3RKP07
	 zqs+bpmXZLUayfXt6DlobcOUhRu+1CUNWuPr/enGtmHaIpYjpj1j1UsFEbpY8Zypcw
	 CVZ7V3QgExZeQPl8fvT1+OYoy8udtQezukmHZbtupbpD75KnE1D304CptXce4leSZm
	 d4otWZpee6w2b34k7DkrACK/gjHRA4dkEapF1GeCURThvfoO3BQppdNYb5/gJQDnGZ
	 RiPI1yYGC6L4g==
Message-ID: <sashiko-outbox-267808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: configfs: unbind before dropping strings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214043325.3007547-1-26031212468@stu.xidian.edu.cn>
References: <20261214043325.3007547-1-26031212468@stu.xidian.edu.cn>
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
Date: Mon, 14 Dec 2026 04:48:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: configfs: -EBUSY on string stores while bound
  breaks userspace
- [Low] usb: gadget: configfs: missing Fixes trailer on syzbot UAF fix
--

commit ddf84005dbe2f337260a7693d7cc5e8ab671cbc3
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

> usb: gadget: configfs: unbind before dropping strings
>
> usb_gstrings_attach() copies the string tables but keeps pointers to the
> string data owned by configfs. If userspace removes a language or
> configuration string group while the gadget is bound, the group release
> frees data that a later USB string-descriptor request can still read.
>
> Serialize string and configuration list updates with gi->lock. Before
> dropping a string group or configuration, unbind the gadget; this stops
> new setup callbacks, and gi->spinlock makes unbind wait for any setup
> callback already reading a string. Remove list entries in the drop
> callbacks before releasing the configfs item.
>
> Reject adding configurations or strings, and changing string contents,
> while the gadget is bound. Reset cdev's cached string pointer and the
> assigned descriptor string IDs after bind cleanup so a later bind cannot
> reuse stale state.
>
> Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D87802e8946bb3ca6c325
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>

[Severity: Low]
This fixes a syzbot-reported use-after-free in configfs gadget string
handling.  Should it include:

  Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")

and optionally for the arbitrary string descriptor paths:

  Fixes: 15a7cf8caabe ("usb: gadget: configfs: Support arbitrary string des=
criptors")

[ ... ]

> diff --git a/include/linux/usb/gadget_configfs.h b/include/linux/usb/gadg=
et_configfs.h
> index 23c1091e88c05..9fd62960a98f5 100644
> --- a/include/linux/usb/gadget_configfs.h
> +++ b/include/linux/usb/gadget_configfs.h
> @@ -9,9 +9,16 @@ static ssize_t __struct##_##__name##_store(struct config=
_item *item, \
>  		const char *page, size_t len)		\
>  {							\
>  	struct __struct *gs =3D to_##__struct(item);	\
> +	struct gadget_info *gi =3D gs->gi;		\
>  	int ret;					\
>  							\
> +	mutex_lock(&gi->lock);				\
> +	if (gi->composite.gadget_driver.udc_name) {	\
> +		mutex_unlock(&gi->lock);			\
> +		return -EBUSY;				\
> +	}						\
>  	ret =3D usb_string_copy(page, &gs->__name);	\
> +	mutex_unlock(&gi->lock);				\
>  	if (ret)					\
>  		return ret;				\
>  	return len;					\

[Severity: High]
Will returning -EBUSY here (and in gadget_string_s_store()) break
userspace that updates string attributes while the gadget is bound?

Production userspace relies on writing attributes such as configuration
before unbinding the UDC, which is why 98f153a10da4 ("usb: gadget:
configfs: Fix KASAN use-after-free") changed usb_string_copy() to reuse a
fixed-size buffer in place rather than freeing it.

In addition, dynamic UDC removal via usb_del_gadget() unbinds the gadget
without clearing gi->composite.gadget_driver.udc_name, leaving subsequent
string writes failing with -EBUSY even when unbound.

Copying the string contents in copy_gadget_strings() into the per-bind
usb_gadget_string_container would decouple string lifetimes without
rejecting in-place updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214043325.3007=
547-1-26031212468@stu.xidian.edu.cn?part=3D1
