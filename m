Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587540;
	b=OiTfpqRDTyn24iwPZAQz4ds+54GTL1TfL/h3lbPR2Ql+jOjQzE4x7UhdqavoVuyVD8/m
	 geXGlN0LlLpQ4yEFvhQ7HV+JLQCDzTAiJSGmLCMkKCyws1mwh5k0qomnxlhynNjPl9hnR
	 1iV1iIhDktda7l9YtrdA9Bkvm5IbA5Jpl5PmI9nT08Rux05u1+MoZotcuuktcPjrn8zyb
	 lHFk10OQ+1VE46OMSmidprRSEOWJ6mGN35RN/f+1KtoUDxbQCmrvhGYijFcIaKOu+Zqoo
	 1VOfh2tAi7tbQ5/EHgM5/TsF4hutbK4QrWYoV9nw5NQkXJbZX1Jj53cWP8xUrei/45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rsbUJoplgx1xhQ/oGN1Pu1K+qY8z0Wq8HlB5zveiQbs=;
	b=jPI0P/YIBOeupu8s+qhb2RSlflDfZyWUbXhcBzYjbdp2aGoFMxfcFiqjGrUst6K/4AGU
	 2yDLJTHRzJoFW0S976pmwWmyKmoh3WrRI7Xjk44Ch6adwrxHxIpHqffwStINnxCuZJsTx
	 9va92QKnhq7dPQX4wGTRWqQhS3o+tXByC4PrWUflqnkq7y9rImjpmhrJ5cnoHG7foA5O8
	 BTAVQRiMUIQPQv1NlrOzcCvQeuM7HZRP0qgM9fI4JTSn0er6vJA3lGgNi1Iufkzvlib9n
	 Aqn3DnasxrsHcUUn0vfu1Sov7EwBqJmXtzrqoSORc6U06LrthLmaGW8cUiY19lKfJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLiIMUPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DBC606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLiIMUPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1331F000D9;
	Fri, 18 Dec 2026 09:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587540;
	bh=rsbUJoplgx1xhQ/oGN1Pu1K+qY8z0Wq8HlB5zveiQbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MLiIMUPYsJrq4nPh1c3+Fe7GFjwNfFGnd2FGZWev5SD4v3PTTk6zfrQID/hu1WRA5
	 rtBuVVBLkQ3uYjxnXegSBLkxbjwEe0hyzY4re1ooHV2OVoV9THpAXdgYz3QIHi8RKP
	 bnxkij+AvRwSP4Yq+cH4aLo1kI+gj/VL5OPHtzAA/FA4tBBeh1jAbshykd/GvTXOp+
	 W+FVhuL17PdheJEkIgUm47bgbb48mIGKOChNWghIq//28E5W/5zkBODT0jBMt/1t/8
	 QMK4RVHyMXHJZ5tCobXlhZuyhLCKBQoSbgP6R3rejNC57mD0HD/7C9UwCQ0k4Lhns+
	 zCTO4Y2o4B8dg==
Message-ID: <sashiko-outbox-277237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mt76 1/3] wifi: mt76: mt792x: limit the USB resets of a
 device that keeps failing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-b4-disp-1d164c1d-v1-1-3e4a4e9c9e3a@proton.me>
References: <20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me>
 <20261218-b4-disp-1d164c1d-v1-1-3e4a4e9c9e3a@proton.me>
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
Date: Fri, 18 Dec 2026 09:52:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] wifi: mt76: disconnect waits on works before
  mt792xu_reset_work_cleanup()
- [Low] wifi: mt76: mt792xu_reset_work() races with USB_DEVICE_REMOVE
  notifier
- [Low] wifi: mt76: unconditional giving-up dev_err() in
  mt792xu_queue_usb_reset()
--

commit 0ec34bb1cdd72231d7fd225b03979aaf0b1e551d
Author: Bryam Vargas <hexlabsecurity@proton.me>

wifi: mt76: mt792x: limit the USB resets of a device that keeps failing

This commit limits consecutive USB resets of a failing mt792x-usb device
by tracking reset counts per USB device name across unbinds, delaying
resets before giving up after three attempts, and shutting down the
wireless interfaces when it stops retrying.

> diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/ne=
t/wireless/mediatek/mt76/mt792x_usb.c
> index 32ab9139527d9..e30caa3f7773b 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c

[ ... ]

> @@ -25,25 +156,72 @@ static int mt792xu_read32(struct mt76_dev *dev, u32 =
addr, void *buf)
>  static void mt792xu_reset_work(struct work_struct *work)
>  {
>  	struct mt792x_dev *dev =3D
> -		container_of(work, struct mt792x_dev, usb_reset_work);
> +		container_of(work, struct mt792x_dev, usb_reset_work.work);
>  	struct usb_interface *usb_intf =3D to_usb_interface(dev->mt76.dev);

[ ... ]

> +	if (usb_intf && usb_get_intfdata(usb_intf) =3D=3D dev) {
> +		if (dev->usb_reset_rec) {
> +			mutex_lock(&mt792xu_reset_lock);
> +			dev->usb_reset_rec->reset_time =3D
> +				ktime_get_boottime_seconds();
> +			dev->usb_reset_rec->issued =3D true;
> +			mutex_unlock(&mt792xu_reset_lock);
> +		}
>  		usb_queue_reset_device(usb_intf);
> +	}

[Severity: Low]
Can mt792xu_reset_work() set rec->issued back to true after
mt792xu_usb_notify() has already cleared it?

When the USB generic driver is unbound without a physical disconnect
(for example via sysfs unbind), usb_generic_driver_disconnect() sends
USB_DEVICE_REMOVE before calling usb_set_configuration(udev, -1) to
unbind the interface driver:

CPU0                              CPU1
usb_generic_driver_disconnect()
  usb_notify_remove_device()
    mt792xu_usb_notify()
      rec->count =3D 0
      rec->issued =3D false
                                  mt792xu_reset_work()
                                    rec->issued =3D true  <-- stale flag
  usb_set_configuration(udev, -1)
    ... -> mt792xu_disconnect()
      mt792xu_reset_work_cleanup()

Because usb_get_intfdata(usb_intf) =3D=3D dev is still true until
mt792xu_disconnect() finishes, a queued reset work firing in that window
leaves rec->issued set without another USB_DEVICE_REMOVE to clear it.
The next device bound under the same USB device name then starts with
rec->count =3D=3D 1 instead of 0.

[ ... ]

>  static void mt792xu_queue_usb_reset(struct mt792x_dev *dev, int err)
>  {

[ ... ]

> +	count =3D mt792xu_reset_count(dev);
> +	if (count >=3D ARRAY_SIZE(mt792xu_reset_wait)) {
> +		dev_err(dev->mt76.dev,
> +			"USB transport access failed (%d) after %u device resets, giving up; =
replug the device to try again\n",
> +			err, count);
> +		/* Close the interfaces from the work: this caller may hold
> +		 * the wiphy lock or the device mutex.
> +		 */
> +		dev->usb_reset_stop =3D true;
> +		queue_delayed_work(system_freezable_wq, &dev->usb_reset_work,
> +				   0);
> +		return;
> +	}

[Severity: Low]
Should this dev_err() be gated on queue_delayed_work() succeeding, like
the dev_warn() below?

mt792xu_reset_work_cleanup() disables usb_reset_work before setting
usb_reset_pending to 1.  A control timeout racing in that window while
usb_reset_pending is 0 passes atomic_xchg() and logs the giving-up error
for a device that is already disconnecting, even though
queue_delayed_work() rejects the work.

[ ... ]

> @@ -512,6 +696,12 @@ void mt792xu_disconnect(struct usb_interface *usb_in=
tf)
>  	if (!dev)
>  		return;
> =20
> +	/* The USB reset may still be waiting to run. Do not let it run while
> +	 * this function waits for the other works: it could reset the device
> +	 * that is probed next.
> +	 */
> +	mt792xu_reset_work_cleanup(dev);

[Severity: Medium]
Does calling mt792xu_reset_work_cleanup() here still leave a window
where a delayed reset fires during disconnect?

Both mt7921u_disconnect() and mt7925u_disconnect() synchronously wait on
other works (scan_work, roc_timer, and roc_work in mt7921u;
nan_deferred_work and clear_airtime_work in mt7925u) before calling
mt792xu_disconnect().  While they wait, usb_reset_work is still armed
and usb_get_intfdata(usb_intf) =3D=3D dev is still true:

CPU0                              CPU1
mt7921u_disconnect()
  cancel_delayed_work_sync(...)
                                  mt792xu_reset_work()
                                    rec->issued =3D true
                                    usb_queue_reset_device(usb_intf)
  mt792xu_disconnect()
    mt792xu_reset_work_cleanup()
... interface rebound ...
                                  __usb_queue_reset_device()
                                    usb_reset_device()  <-- resets new bind

usb_unbind_interface() does not cancel iface->reset_ws, so if the
interface is rebound before __usb_queue_reset_device() runs, it resets
the newly probed device (and its combo Bluetooth function).  Calling
mt792xu_reset_work_cleanup() before those work waits in
mt7921u_disconnect() and mt7925u_disconnect() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-disp-1d=
164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=3D1
