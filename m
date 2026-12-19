Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662031;
	b=fFczd32+RTpVAlnAvrxNbistSkeNKEaRAfe5HHvOB0gO2kiSpuhEpdka5zPGg5ysHtAb
	 Ofk6pyGZL3Ymb5qnrloCf/03XAU/c/LRCgE84kzQ2QeM78qs6yov+rvfeln00HoRa4GVB
	 ng7t3/O+xWbaxMdiHRrPhTFwcWeMBaBxzTq3J+ZYW8ks9URnx52KWjisbQjE9an00G+ri
	 7Z/VYpAyeLhd0MYhVRyLMm9q++xriCOvYQ98js/c2YEL3kIQpIDK7AxYTXOMacOJ8kCYa
	 tlJokJ0u8HzfoUkDFvt1AfRmFZubqJslHmjAU1DmAT1sc6i7m4dEPXXrZlXLH/lDoFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rqTfM81q/9DVgMbxP060BQqhwrZjzfLDkiCNeROKjc4=;
	b=MM8jwcHAc1izeqSYicdagEsQnj44hdYmqQUCgrZpEnQfgZODximC19fXgE15iZ7gatVt
	 ZOMkGQfr0vR7T/ad9Gm7wkAjwfyhLYW3Dc8tlppRrForaC/TkHUMR3JIYoz9hiiC2dMJq
	 /hheqgWWGK9ctZrORXQiubCAdqUHJBtFl/+kr+F+DaHhOHNx+nBYgj+I9N8ReqwNIZmCA
	 23HmqVKx81W/ypAPj4LcS1s+lawrYYNHMNF13IXFjc4XrFyQ+W6YwdRfJoKsniwQRC4EY
	 7MVvxK6lh7fE0AEemdOzig1wOXidRETsEGTUUuOt4cG0jaQRfdKdiXXUwGL/b+6814A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npUqPmom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C10606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npUqPmom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18D01F000D9;
	Sat, 19 Dec 2026 06:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662031;
	bh=rqTfM81q/9DVgMbxP060BQqhwrZjzfLDkiCNeROKjc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=npUqPmomekHNygqAgh2bsE8Ug0O7AapUaRe+4mbMw5lkunJN+0iY4ubdi58/4P86C
	 wNr+AcA9pv7HEiOX52E+Q6W3YnLHJwtKsa4LoeGqwtgD8fTF3ptE9U+jHMgN+NGluW
	 LVka6JDMAAeHWTrun53bS4mF6cU3tw4moy2ADQDINJDKN9YYEnZqpq/1GhUIfClICp
	 Q0VFuihAXTPBN1LteRS12dEIpXuYCfyFyqLNEMe1B/i5IUvt52dyC7FA0UTDox83e8
	 MnmHrZzzPvTQbzCvbW1T7vQaYAJ0M+41QYflxwPHdeo6rGMpc3gtuqHlwSazQcIumz
	 RR6oQ3Gz3TtWA==
Message-ID: <sashiko-outbox-279112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] usb: typec: ucsi: recover from silent PPM
 completion in sync_control
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219062051.2858761-2-acelan@gmail.com>
References: <20261219062051.2858761-1-acelan@gmail.com>
 <20261219062051.2858761-2-acelan@gmail.com>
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
Date: Sat, 19 Dec 2026 06:33:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ucsi: missing barrier between reinit_completion() and
  set_bit()
--

commit bf42b76fef27cc13d26b3f37ac521cabfefc46f8
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

usb: typec: ucsi: recover from silent PPM completion in sync_control

This commit polls CCI after a timeout in ucsi_sync_control_common() to
recover from lost PPM completion notifications, and uses
test_and_clear_bit() with a fallback wait_for_completion() to arbitrate
timeouts against concurrent notifications.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index ce9c640317a5c..f3d6d2126f29f 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -67,14 +67,12 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 c=
ommand, u32 *cci,
>  			     size_t msg_out_size)
>  {
>  	bool ack =3D UCSI_COMMAND(command) =3D=3D UCSI_ACK_CC_CI;
> +	int pending =3D ack ? ACK_PENDING : COMMAND_PENDING;
> +	bool prev_unacked =3D false;
>  	int ret;
> =20
> -	if (ack)
> -		set_bit(ACK_PENDING, &ucsi->flags);
> -	else
> -		set_bit(COMMAND_PENDING, &ucsi->flags);
> -
>  	reinit_completion(&ucsi->complete);
> +	set_bit(pending, &ucsi->flags);

[Severity: Medium]
Does this need an smp_mb__before_atomic() between
reinit_completion(&ucsi->complete) and set_bit(pending, &ucsi->flags)?

reinit_completion() is a plain store (x->done =3D 0) with no barrier, and
set_bit() is unordered (on arm64 it has neither release semantics nor a
compiler barrier).  If the store to done is reordered after set_bit(), a
concurrent ucsi_notify_common() with a stale completion bit can race:

CPU0                              CPU1
ucsi_sync_control_common()
  set_bit(pending, &ucsi->flags)
    (reordered before done =3D 0)
                                  ucsi_notify_common()
                                    test_and_clear_bit(pending, ...)
                                    complete(&ucsi->complete)
  reinit_completion(...)
    done =3D 0
  wait_for_completion_timeout(...)
  test_and_clear_bit(pending, ...)
    (returns false)
  wait_for_completion(...)        <-- blocks forever

When wait_for_completion_timeout() expires, test_and_clear_bit() sees
pending already cleared and enters wait_for_completion(&ucsi->complete)
with done =3D=3D 0 and pending =3D=3D 0.  No later notification will call
complete(), permanently deadlocking with ucsi->ppm_lock held.

Adding smp_mb__before_atomic() before set_bit() orders x->done =3D 0 before
pending becomes visible and pairs with test_and_clear_bit() in
ucsi_notify_common().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062051.2858=
761-1-acelan@gmail.com?part=3D2
