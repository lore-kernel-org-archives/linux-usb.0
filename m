Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311720;
	b=VvrbupiTvlMGI1FPbroZeHTnWlw6XiMWFb7ifDs6LA1jK2ZYjFpyi5bVrdvo6jLmGLrv
	 8WN5zvjq9bVk4H9l+za7mfoWVebzqi1kznw3QkFBqQUj1jd/hnaBt827oNFJJwouD9H55
	 qo3QzLVGwrdLD81Pp33tPuTdfSByFQFuN3pL7Qk5rVOi7DVqXSugBBtdC9LGOmbCXEE+Y
	 i7SM2pIf37xTOra7YOuLkvowan2e45D2RB1tlXJ1ADrbfgpN1Zk0f+pPUjvfHJI9486ps
	 3V+vo6uKfWHmEWKk76w0NFyMNu0b4Fmylvl0Y/P3DT3Vm7loTPUT9/W5bwe7OPxMYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=08PjVMpyMBnHhRcwD2eXlWI0hWbDmW3DQF4VhOmBM00=;
	b=S2PVmBW++mg4NyPAagJ1rqK90nhh4KUTGyjwPYAWwapvoSJs+9ks7yrwcTJfEUiOjN8K
	 +dBmERCO/ToavUJTElHJgj8wHdmYLx8G/wFR6cxxyodyILnBlb/MICb74HWufPNpVhutm
	 vN9umg6DALcG236F8e8JSMUF+AroOQ2eOOXOExKeOehCsS0nhVaGxvyxXwt6BCa/6+SpV
	 JzU5uqFy0XwjcOLmyesaG6ZsymHsqtrd93sCWcQhlnJRo9CaXG+3nb4mBFy6OGJOZxc0U
	 s/FdrzdxCxSdWzv/YlVYWf9e4k4HB8kF+6BPAUjcznUPZelp3Yuw/GWuVJPi1W84Xsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnvM2gpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB66606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnvM2gpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84BB41F00936;
	Tue, 15 Dec 2026 05:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311719;
	bh=08PjVMpyMBnHhRcwD2eXlWI0hWbDmW3DQF4VhOmBM00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BnvM2gpk/Sc/BX3T6OZ+1qHqtXvIcJoy0s8kCI/az5flH4z9K1zbI+nWmk+Oyhbfi
	 GYORRgKrVKV7XeNjOjyj0dq0aSavlOSqHt1GqAr9ed3WBQgVWS3jSQDlE85+p7wqyH
	 nIinTzTQQ5X4AIFLFhQDxVP4qXDOuwMl5Z0dOTHVrcPSNwaefFyUrECTnWH7ulGAVh
	 x0AbNkfj2sY2ud2sXmVy2os5gNk8sGxWoMVd9T1KB0pGVWvd+TnV0v0Up6zn57W3DN
	 +A40V/GP+lzI34OR+I3ctZ6XnAegIszlgFEWYi3Nm0UTYZhpVcWeBBl1HWC84wvMiS
	 8idQmF3fxMAug==
Message-ID: <sashiko-outbox-270003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching
 show
Reply-To: sashiko-reviews@lists.linux.dev
To: "Deepanshu Kartikey" <kartikey406@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215050653.14315-1-kartikey406@gmail.com>
References: <20261215050653.14315-1-kartikey406@gmail.com>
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
Date: Tue, 15 Dec 2026 05:15:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: uvc: incomplete frag_sem/su_mutex deadlock fix in
  uvc_configfs.c
--

commit be3c84e4261baf1cec81d1b7cde1e0be278e0866
Author: Deepanshu Kartikey <kartikey406@gmail.com>

usb: gadget: uvc: don't take su_mutex in color matching show

This commit removes su_mutex locking from uvcg_color_matching_*_show() to
avoid a circular locking dependency between configfs frag_sem and
gadget_subsys.su_mutex.

> diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gad=
get/function/uvc_configfs.c
> index a8717c95e5edf..19f9663daf8c3 100644
> --- a/drivers/usb/gadget/function/uvc_configfs.c
> +++ b/drivers/usb/gadget/function/uvc_configfs.c
> @@ -2992,11 +2992,8 @@ static ssize_t uvcg_color_matching_##cname##_show(=
			\
>  		to_uvcg_color_matching(group);				\
>  	struct f_uvc_opts *opts;					\
>  	struct config_item *opts_item;					\
> -	struct mutex *su_mutex =3D &group->cg_subsys->su_mutex;		\
>  	int result;							\
>  									\
> -	mutex_lock(su_mutex); /* for navigating configfs hierarchy */	\
> -									\
>  	opts_item =3D group->cg_item.ci_parent->ci_parent->ci_parent;	\
>  	opts =3D to_f_uvc_opts(opts_item);				\
>  									\
> @@ -3005,7 +3002,6 @@ static ssize_t uvcg_color_matching_##cname##_show(	=
		\
>  			 le##bits##_to_cpu(color_match->desc.aname));	\
>  	mutex_unlock(&opts->lock);					\
>  									\
> -	mutex_unlock(su_mutex);						\
>  	return result;							\
>  }									\
>  									\

[Severity: High]
Does dropping su_mutex only from uvcg_color_matching_*_show() actually
resolve the reported frag_sem / su_mutex ABBA deadlock?

In fs/configfs/file.c, flush_write_buffer() holds frag->frag_sem for read
across ->store(), just like fill_read_buffer() does for ->show().  Right
below this hunk, uvcg_color_matching_*_store() still takes su_mutex, so
writing the same attributes hits the same frag_sem -> su_mutex deadlock.

Dropping su_mutex in uvcg_color_matching_*_store() also needs care:
it checks color_match->refcnt before taking opts->lock, while
uvcg_format_allow_link() updates refcnt under su_mutex without opts->lock.
Protecting refcnt with opts->lock or an atomic would avoid su_mutex there.

Across uvc_configfs.c, 46 other show()/store() callbacks (for example
uvcg_control_header_*_{show,store}() and
uvcg_default_control_b_interface_number_show()) still take su_mutex under
frag_sem, so reading or writing them still hits the same ABBA deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215050653.1431=
5-1-kartikey406@gmail.com?part=3D1
