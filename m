Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575875;
	b=xrtmRsCliBL/Js1Y+TYEpzjxoqVw+4XMTwCfE2FIfR/YVvyj4XtWG7VCDOrs6Fyn92aS
	 SmAu1BHsc/Ki0BUGhhanvmpoMjZEbJuOrJOL0KuuSTg1BGiDS/1WZo6nL/jYmzHHP6w6E
	 ZjfGUHdBoimKwvDjbP5dgftNZCddtpoIS+b2OfuyA5LZdnFcSZoY7ELa3KNUaBphocK4W
	 8WwO4OOScuVNjNXD5TERHQ6IbTOlOgEFmyZGASVVYvvYY08qVfIZRAwp+rFvz/Ooohw5J
	 or6J+kDLiFGdcM3gDdz5iqjEvbwt+6rH+Fst1tkPs65SqJeH68OvpAtQxBFS3iQwsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Lr7hFZke8h/1IZtoaDv1CqJZAcPFnkFgkfDsswkDC1I=;
	b=Ui/9eYgEsMlawxwnoolyy8ZkBsiUAM37r4I82+FbKbp5AWR/FUNbKwExVxJDliiYrFZB
	 GSX6ML0MujLakCqNG5ZNPbVtUvPZZyfFa7azKm2NT9pMD18LzzH1DOZrvJ/SnxfxcCzLy
	 eaIDsswIIq78IF1MrmyyGvQGQVCN+XlKg0MJLJH9rddY/A/ZRa3zDcUcC6OZZJ/Jy/CLA
	 D/KGJyob3PKyQpamlV5LaaDc0OKmVTCizMN8R1FErf93CqrmMdd9eOsvw5O8CdSmLOyFX
	 oh5taIOarlAJ5cIH6KuwdD5J+iOb+iHCKXBgLpFsK4Xq4Tr1oVnFAD7YVg4SvrQl5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls2H4okS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2B1606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 16:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls2H4okS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44061F00A07;
	Sun,  6 Dec 2026 16:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575874;
	bh=Lr7hFZke8h/1IZtoaDv1CqJZAcPFnkFgkfDsswkDC1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ls2H4okSUpk9RPhuzUBInR6dhjnNqWWs9m6pUx0gDMtqcJR+vclJKj9dR6UAl9BxK
	 KWqLBG8+LJ1oLfnZPZTYnYFyoIWu8afuJq52G6bcYxi0VIv/6KEsYkws8d+XUph9Yu
	 o/lW7YVhVXu0bbQsHE4gY2VINS6/IgzLA/RVXq0IhvPhDlo5E2p8QJdR8CVO4qZeCv
	 ONKmIO6u3ZJ7iJsSMoXN6FN3Rr3a54GqNm7erZc5jpUGUgEVePNmPi1i6qKr6dXqrz
	 TmVUkYa2aVV4tY/yKdqMRfQZXe0Y0Xnhqdzzsx2x+jnF7YKBepwD/oBU+JGK0C/B4Z
	 ZsQMaBSFToZnw==
Message-ID: <sashiko-outbox-252564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: serial: cypress_m8: fix write URB
 double-submission race
Reply-To: sashiko-reviews@lists.linux.dev
To: "YuanZhe Liu" <25031212351@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206163605.3589-1-25031212351@stu.xidian.edu.cn>
References: <20261206163605.3589-1-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:51:14 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: serial: cypress_m8: commit message misstates line-control
  locking
--

commit 80fcd0a3d7351f30a7c5313fe49e6e60b5e4a778
Author: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

USB: serial: cypress_m8: fix write URB double-submission race

This commit extends priv->lock in cypress_send() across the in-use
check, buffer setup, and write FIFO drain, and only sets
write_urb_in_use when a transfer will be submitted.

> Keep priv->lock across the in-use check, buffer setup, and draining of
> the write FIFO, and only set write_urb_in_use when a transfer is going
> to be submitted.  Data and line-control updates are queued under the
> same lock, so a concurrent cypress_send() either makes it into this
> transfer or sees the flag clear and submits the data itself; no wakeup
> is lost, and the URB can no longer be submitted twice.

[Severity: Low]
Is the commit message accurate about line-control updates being queued
under priv->lock without losing updates?

cypress_set_termios() sets priv->cmd_ctrl =3D 1 after releasing
priv->lock, so termios line-control updates are not queued under the
lock.

Also, cypress_send() releases priv->lock after setting write_urb_in_use
and clears priv->cmd_ctrl after usb_submit_urb().  A concurrent
cypress_tiocmset() setting priv->cmd_ctrl in that window sees
write_urb_in_use set and returns, and cypress_send() then drops it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163605.3589=
-1-25031212351@stu.xidian.edu.cn?part=3D1
