Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979323;
	b=GpVprb6WnAHU/rBzRMFICxq+HWalG/HZRU+IRK0bA3h/hLd1Udy0ajgMskXKsxWcaKEi
	 SoefW6Xzs1D5GE4p9VQiiIFc4mNSWxM58hjI4viawCEHBwVTUTDBPnfhmlEddkgBcM0im
	 QwP1HS6563dRnqqe1yQg/iJ7z45dwmxKk77jKWB1k/maVPjP7+0+QQqvdIhsaKMe3AiE1
	 uokCScq8sl/UfHf7K2eTpB1BNiwbFrlg1I8yLys6ofsCn+fc6pQ48zdra9H/WwOo3U2Zb
	 14cpTZxa/0Sb6rtgC89smwPLdH3m4ChIs2kxxY74AH5G9d1C64/I7mNXK1oVL8bCBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MjCs1L7Y5kuJTA5peRInsYtpP6xzJeXiRMlH13hrIKU=;
	b=LjVGNexr+a6M9CSV6AhVxy0gO5f/5qTZ8jUkTMwW3FZmPoGgbukHJXVXCsFnvxZsMtsw
	 k0cBkOEtR4KDCIVPAVQh+CgmXEiECeBh5z6x+yGZ4A/Xs41YrQ5SFblWlroc8OO7YmDyU
	 zIojbE0JNTkGq6lDJlep0tlx2OqLfQccqI+gHL+aeg7wljff3WVHgz//NBqYS/AQyV/cJ
	 6Fg2YvYMRkPZcEKxhVKIOa/vsalb3Fcku5A9reLHdhjevGqPk+2lXlsNpQpPpXyUqrWdC
	 FAYEZUQpDhcNXTQffUyyZZzA+Bntdk9BBZcChq01dGvdmAV6573eEW/oMVRAq0CFA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGgLgumY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B0A606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 22:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGgLgumY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C271F000D9;
	Tue, 22 Dec 2026 22:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979322;
	bh=MjCs1L7Y5kuJTA5peRInsYtpP6xzJeXiRMlH13hrIKU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OGgLgumYvG1X0zgty1MqaOGwQOPSZFGgf+hDevg+3FSEV4u7P9wQIYBTWhGpV1Jnf
	 mXUSaNY1eO4szdbUjBC80w6wwMwXk0kz5FtBypW7LqXxsPUER+U2rGy2nR/3yi/CpW
	 3LH6JGxJSIHQWZBzm+92o3v69dYgqsdaeOePAzbN6L/9YXlQ2S5lVa8U4zXgQcdTyg
	 OiWfR1oDD5sLxSxBewiY6Yvy5Hgi97+CsP8pN5Fr0hl/I7GKddLtOSnetUn1sfDwxg
	 ZFWZdtmBn6mBBg5qrV/spPCZDO8hQrj7lWCNXF79/LEXSq9dT/gTHJraCQQzM9ukE+
	 FIGdQHi0yhmjA==
Message-ID: <sashiko-outbox-285116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: ldusb: fix hang on disconnect with a blocked
 reader
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222222932.3525213-1-zhenwenliang@google.com>
References: <20261222222932.3525213-1-zhenwenliang@google.com>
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
Date: Tue, 22 Dec 2026 22:42:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: ldusb: 3-way deadlock in ld_usb_disconnect() via
  usb_deregister_dev()
- [Medium] usb: ldusb: lockless data race on bitfield dev->disconnected
--

commit 6aae7c67bc8182ad6f7e174811ce02d8c25d5fcf
Author: Zhenwen Liang <zhenwenliang@google.com>

USB: ldusb: fix hang on disconnect with a blocked reader

This commit sets dev->disconnected and wakes read_wait before acquiring
dev->mutex in ld_usb_disconnect(), and updates ld_usb_read() to wake up
and return -ENODEV when dev->disconnected is set.

> diff --git a/drivers/usb/misc/ldusb.c b/drivers/usb/misc/ldusb.c
> index 1072abab9659a..ee88fea25841b 100644
> --- a/drivers/usb/misc/ldusb.c
> +++ b/drivers/usb/misc/ldusb.c
> @@ -466,9 +466,15 @@ static ssize_t ld_usb_read(struct file *file, char _=
_user *buffer, size_t count,
>  			retval =3D -EAGAIN;
>  			goto unlock_exit;
>  		}
> -		retval =3D wait_event_interruptible(dev->read_wait, dev->interrupt_in_=
done);
> +		retval =3D wait_event_interruptible(dev->read_wait,
> +						  dev->interrupt_in_done ||
> +						  dev->disconnected);
>  		if (retval < 0)
>  			goto unlock_exit;
> +		if (dev->disconnected) {
> +			retval =3D -ENODEV;
> +			goto unlock_exit;
> +		}

[Severity: Medium]
Does reading dev->disconnected here introduce a data race with
ld_usb_disconnect()?

ld_usb_disconnect() now sets dev->disconnected =3D 1 outside dev->mutex,
racing with these plain reads in ld_usb_read() and the other file
operations.  Since disconnected is a 1-bit bitfield in struct ld_usb, this
triggers KCSAN data-race reports and cannot use READ_ONCE()/WRITE_ONCE().

Changing disconnected to a bool (or an atomic flag) and accessing it with
READ_ONCE()/WRITE_ONCE() would make the lockless signaling race-free.

[ ... ]

> @@ -761,13 +767,18 @@ static void ld_usb_disconnect(struct usb_interface =
*intf)
>  	/* give back our minor */
>  	usb_deregister_dev(intf, &ld_usb_class);
> =20
> +	/*
> +	 * A blocked reader sleeps with dev->mutex held until it sees this,
> +	 * so set it and wake the reader up before taking the mutex.
> +	 */
> +	dev->disconnected =3D 1;
> +	wake_up_interruptible_all(&dev->read_wait);
> +
>  	usb_poison_urb(dev->interrupt_in_urb);
>  	usb_poison_urb(dev->interrupt_out_urb);
> =20
>  	mutex_lock(&dev->mutex);
> =20
> -	dev->disconnected =3D 1;

[Severity: High]
Can ld_usb_disconnect() still deadlock if a concurrent open() races with
disconnect while a reader is blocked?

usb_deregister_dev() runs before dev->disconnected is set and acquires
minor_rwsem for writing, while usb_open() holds minor_rwsem for reading
across ld_usb_open():

Task A                  Task B                  hub_wq
------                  ------                  ------
ld_usb_read()
  mutex_lock(&dev->mutex)
  wait_event_...()
                        usb_open()
                          down_read(&minor_rwsem)
                          ld_usb_open()
                            mutex_lock(&dev->mutex)
                                                ld_usb_disconnect()
                                                  usb_deregister_dev()
                                                    down_write(&minor_rwsem)

 *** DEADLOCK ***

hub_wq waits uninterruptibly on minor_rwsem for Task B, Task B waits on
dev->mutex held by Task A, and Task A sleeps until dev->disconnected is
set.  This hangs hub_wq and stalls minor_rwsem for all USB misc character
devices until one of the userspace tasks is signalled.

Moving dev->disconnected =3D 1 and the wake-up before usb_deregister_dev()
also requires checking dev->disconnected under dev->mutex in ld_usb_open()
so a racing open cannot submit URBs after disconnect starts; alternatively,
ld_usb_read() could drop dev->mutex while sleeping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222222932.3525=
213-1-zhenwenliang@google.com?part=3D1
