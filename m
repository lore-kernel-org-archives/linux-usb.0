Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565110;
	b=aAt0aiEICbhj3d0BqT1jtJSZnTo6lR/Vnb1M+eTiYk+WXryappq8pCzTc2JMMbeFRV61
	 Q4UqRNVuPW6Ckq3+pi1y+6nt7P1mvr7ENZ1U4lwimTINCC/OL2mSPEoPaf23W5uoNa67Y
	 JLMWAVMHoT5kCRbhKjDNdOE9xt2dPld4I+F9deGgKS/ZAF64QHuqF0PXmRT1hHCyQC+9O
	 RFp92M9ZsucpwNCKl/CL+b48816Gk/N9a7mfI8hS7xeOojP11fY8h+S9JvQqgNE7kib+u
	 2AnB0bTr9jvVb/F8kufeUMUpWaGqs6PhFJkNShcSSKaH1LWgU6fB24Xyglq6YcWJHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=elgdvWUaLC0fTnM0FKbPZKLR3V5bZns86dgdHc8qmWA=;
	b=LjwfEbAzrjSOo/Cske1+YbcUOGg7QA8Zab5K6gyPLGJAgROS6iL9+DbkMgF27BcfYxt5
	 f75qP23TcPb98VCwTB/6n58O9crFawZLWm2pJESL6ccuOT6Ccdg/KW+bnASwKHkqVZ1dW
	 tnX+WdKeEXyeUcgy9uy238JV7E1gJt61ttlPjy0oriBOIOakdyB86J8NlhK3TrHInQ0SQ
	 7JGxSnXLV5REbp7r0tVC4DyOQ9ZV2z4pTrhlKLyHUuT6IkPlAI0UNjVUvDu93rZZA3Tv+
	 vRAl6aO7g863zcwQ+2XD7T4NNujSsBy27dc3vWmWS04q8d4bo91QfrPL36P5uBsAVxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbYaMvNY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6347A606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 13:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbYaMvNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFDC11F0092B;
	Sun,  6 Dec 2026 13:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796565110;
	bh=elgdvWUaLC0fTnM0FKbPZKLR3V5bZns86dgdHc8qmWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BbYaMvNYytyqMIpsoT4uckS1GMtFQzoEHT/HyAnahHDinJHm0it2L899Xdg8ZcfNc
	 XHth/7C8G0Qt/IQhzcup4DmoEBDnYvnUzkIq7wAf2PnDN7pf+k0glS99zk2ZJX6yCP
	 rFmV6kwqju3j078Q9FE9v/CvA7FM9ghKx5ZlQMKlV7jfyWyEZL6O/vRvS3blRXzq4R
	 W1b1IiRhKPmuXnnqAMUzbO+8MO/lm/iDd1V5lu6r8F6O5w0JBSoBO7gAeCZXuis3Ay
	 1KogFBmBV/v6K0XV8epZQ0F4v1ejsYnxbnq19Fnx0c3SlU74C1Q+dlEofghjlQSJT6
	 vpKdB917HjDfA==
Message-ID: <sashiko-outbox-252461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: don't hold opts->lock
 across unregister_gadget_item()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206134139.2079100-1-zhangjiayi1014@gmail.com>
References: <20261206134139.2079100-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:51:49 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> fsg_lun_drop() takes fsg_opts->lock and, when the function is linked
> into a configuration, calls unregister_gadget_item(), which takes
> gi->lock. config_usb_cfg_link() and config_usb_cfg_unlink() take the
> two locks in the opposite order: they hold gi->lock across
> usb_get_function() and usb_put_function(), which end in fsg_alloc() and
> fsg_free(), and both take fsg_opts->lock:
>=20
>   CPU0 (rmdir lun.1)                  CPU1 (rm c.1/mass_storage.0)
>   fsg_lun_drop()                      config_usb_cfg_unlink()
>     mutex_lock(&fsg_opts->lock)         mutex_lock(&gi->lock)
>                                         usb_put_function()
>                                           fsg_free()
>                                             mutex_lock(&fsg_opts->lock)
>     unregister_gadget_item()
>       mutex_lock(&gi->lock)
> [ ... ]
> Fixes: cee51c33f52e ("usb: gadget: configfs: add mutex lock before unregi=
ster gadget")
> Cc: stable@vger.kernel.org
> Reported-by: syzbot+4d1ffdc8360c3ce80fea@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D4d1ffdc8360c3ce80fea
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206134139.2079=
100-1-zhangjiayi1014@gmail.com?part=3D1
