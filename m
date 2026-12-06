Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575346;
	b=XyeG9Ikc9q7ocV4isDgdWnDf+ypqPD8ak3SwPnOi5PbE6QdyzS+HjPuhPGRmBPXSM7Bb
	 wm+zl6LuDP+4BDIP26zqyIXoMYh2PMvXYztSbJQ7WhphfNGhYfRasZQU2MauYw49KqyDi
	 ojSM2AGqZu8VjPAKQnjg2DyuuB24z/pxNRoVFoax67QFOkms9aRn8nWaFLopJPV/nfGd4
	 pLpdsE9CCycgLNzWi2Q6h3tfrV1vlizuPSXsJ/QEma0xM3+Jd5P39gBMeHGIs3REpXOni
	 +a4CVr2fK/4MAcgLKiSp+xC957bCZ5kIhtYJWW4eECwwaXdFthMsZbzmY+21nT165oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uk+sWC2WtNXg+W6G1hxWBlLM1Onn7acxxu4l1Acbkb8=;
	b=NcnQ+Va1QOmknv7CKYXlAbJ34TP85aUNrlcPn6FY4mNqb5O0i9/C42rsAMAiDZ/zrB2c
	 UrONruJO2SAat0C5h/XOUN7rHkdseZkMKCbv11gA6HI7t5wrkzcI2/i3Jcgu8olR0Ltwf
	 b+sk849eswrK9l0gegsEVJruQWB+1JVxbX/lW36r0YGrlXKPOCSgPc7Yf00u5lev8PNFP
	 ieENqMVkbGvUpXZftMAPGpoxMyvM3sHf61SbxdsMnpeILLSwNWi1b7iyd4itWqnM6LobG
	 0DboS/6P3y9uHZW++9MD7II+wLUEFYLpSRzLWVQbE6Y2s+d81t+wZFhpwqtlx6jm9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geB70ANr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E2D606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geB70ANr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16DF1F0092B;
	Sun,  6 Dec 2026 16:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575345;
	bh=uk+sWC2WtNXg+W6G1hxWBlLM1Onn7acxxu4l1Acbkb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=geB70ANreDE1M94+9mtF8NeUuO7rTyg7SkEorO+sMMXEuUWbzln/Wp5+Ot9nSmrjc
	 eDtLBOq1MW5qeLJqItebh1e29gK/6/7z9jANbTc3cXPVFshqixOqi3AvLsFHCF86I0
	 he44JJk3cytS2e9tHUvZB2mCKRdd6JKrKHKMT+4bZlSQEbSaYN9s76AIs/J1I7IQf6
	 /Hz9y6ip+ZdGL35BRnYkm655vgE2CVlWJQe0V8BpTJLJSo0T00fh82FiBqu1dCK2hI
	 f4BOJr18dS9K3m4wUsL6CJtWz+lj18ZFkTHhRxiGfgRQXkCO/BOdJTg+tN86uYQQY5
	 ha1AUoSTGqveQ==
Message-ID: <sashiko-outbox-252551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: serial: mos7720: fix use-after-free in write
 paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "YuanZhe Liu" <25031212351@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206162150.18405-1-25031212351@stu.xidian.edu.cn>
References: <20261206162150.18405-1-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:42:25 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: serial: mos7720: unsynchronized open check leaves close
  UAF race
- [Medium] usb: serial: mos7720: data race on open flag and dangling
  write_urb_pool
- [Low] usb: serial: mos7720: read_urb submitted before open=3D1 stalls
  early echo
--

commit 13335c5dd7f8d79f5a7cc5e82aef825171cc6deb
Author: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

USB: serial: mos7720: fix use-after-free in write paths

This commit clears mos7720_port->open earlier in mos7720_close(), before
killing and freeing write_urb_pool[], and returns 0 when the port is not
open in mos7720_chars_in_buffer(), mos7720_write_room(), and
mos7720_write().

> diff --git a/drivers/usb/serial/mos7720.c b/drivers/usb/serial/mos7720.c
> index 312fa11cea952..12306e5b945dc 100644
> --- a/drivers/usb/serial/mos7720.c
> +++ b/drivers/usb/serial/mos7720.c
> @@ -954,6 +954,9 @@ static unsigned int mos7720_chars_in_buffer(struct tt=
y_struct *tty)
>  	int i;
>  	unsigned int chars =3D 0;
> =20
> +	if (!mos7720_port->open)
> +		return 0;
> +
>  	for (i =3D 0; i < NUM_URBS; ++i) {
>  		if (mos7720_port->write_urb_pool[i] &&
>  		    mos7720_port->write_urb_pool[i]->status =3D=3D -EINPROGRESS)

[Severity: Medium]
Does this unlocked read of mos7720_port->open allow a data race and, on
weakly ordered architectures, a use-after-free of dangling write_urb_pool[]
pointers on reopen?

mos7720_close() frees each URB in write_urb_pool[] without clearing the
slots to NULL.  On reopen after a hangup, tty_reopen() re-installs N_TTY
before calling mos7720_open(), so a leftover flush_to_ldisc() or in-flight
tty_ioctl() can enter mos7720_chars_in_buffer(), mos7720_write_room(), or
mos7720_write() while mos7720_open() is running.

CPU0 (mos7720_open)               CPU1 (flush_to_ldisc)
write_urb_pool[i] =3D new_urb;
...
                                  urb =3D write_urb_pool[i]; /* speculative=
 */
mos7720_port->open =3D 1;
                                  if (!mos7720_port->open) /* sees 1 */
                                  urb->status;  <-- use-after-free

Because mos7720_open() publishes mos7720_port->open =3D 1 with a plain store
and the readers rely only on a load-load control dependency, a weakly
ordered CPU can speculatively load a stale dangling pointer from
write_urb_pool[i] before observing open =3D=3D 1.  On all architectures, the
plain loads also race with the plain stores in mos7720_open() and
mos7720_close().

> @@ -975,6 +978,8 @@ static void mos7720_close(struct usb_serial_port *por=
t)
>  	if (mos7720_port =3D=3D NULL)
>  		return;
> =20
> +	mos7720_port->open =3D 0;
> +
>  	for (j =3D 0; j < NUM_URBS; ++j)
>  		usb_kill_urb(mos7720_port->write_urb_pool[j]);

[Severity: High]
Can mos7720_close() still race with mos7720_write() and mos7720_write_room()
and free write_urb_pool[] while they are in use?

mos7720_port->open is cleared and checked without any shared lock.
flush_to_ldisc() runs on a workqueue holding only buf->lock and
ldata->output_lock (not tty_lock or port->mutex), and mos7720_close() does
not kill port->read_urb until after write_urb_pool[] has been freed.

CPU0 (mos7720_close)              CPU1 (flush_to_ldisc -> mos7720_write)
                                  if (!mos7720_port->open) /* sees 1 */
mos7720_port->open =3D 0;
usb_kill_urb(write_urb_pool[j]);
kfree(urb->transfer_buffer);
usb_free_urb(write_urb_pool[j]);
                                  urb =3D write_urb_pool[i];
                                  memcpy(urb->transfer_buffer, ...);
                                    <-- use-after-free

In addition, usb_kill_urb() returns immediately for never-submitted URBs
and decrements urb->reject back to 0 on return, so a racing mos7720_write()
can submit an URB after usb_kill_urb() passes that slot.  mos7720_close()
then frees transfer_buffer while DMA is in flight, and the live URB can
survive past serial_port_shutdown() calling usb_autopm_put_interface().

Protecting open and write_urb_pool[] with a spinlock (and clearing freed
pointers to NULL), as io_edgeport.c does with ep_lock, or keeping the write
URBs allocated for the port lifetime in port_probe()/port_remove() would
avoid the race.

[ ... ]

> @@ -1033,6 +1036,9 @@ static unsigned int mos7720_write_room(struct tty_s=
truct *tty)
>  	unsigned int room =3D 0;
>  	int i;
> =20
> +	if (!mos7720_port->open)
> +		return 0;
> +
>  	/* FIXME: Locking */
>  	for (i =3D 0; i < NUM_URBS; ++i) {
>  		if (mos7720_port->write_urb_pool[i] &&

[Severity: Low]
Is there an early echo stall regression when mos7720_write_room() checks
mos7720_port->open before mos7720_open() sets it?

mos7720_open() submits port->read_urb before marking the port open:

drivers/usb/serial/mos7720.c:mos7720_open() {
	...
	response =3D usb_submit_urb(port->read_urb, GFP_KERNEL);
	...
	mos7720_port->open =3D 1;
}

tty_port_open() links the tty before calling mos7720_open(), so if
port->read_urb completes and flush_to_ldisc() runs __process_echoes()
before mos7720_port->open =3D 1 is set, mos7720_write_room() returns 0 and
leaves the echo bytes stranded in echo_buf with no in-flight write URB to
trigger a later wakeup.  Setting mos7720_port->open =3D 1 before submitting
port->read_urb would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206162150.1840=
5-1-25031212351@stu.xidian.edu.cn?part=3D1
