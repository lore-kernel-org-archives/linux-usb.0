Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797387308;
	b=TEf86DLdmD2cL4cXb+syVKVkmtUo7ckix/WGSN63+yVonq9w3xF4LvxRKlTs9FYKrET1
	 PKq0b0vTiWzFIuCABkh+Qs/R4KhXliZ90FgnFQaDc/4sl2R2Y0WXiK4UPeeYNq5RUrlZ6
	 6+y9P+/V3PeRlnmH+T0IuuL3xnEuhXgSUFps/ECqbGhHBjisZJ0qCMIXZqCxIjBFJ5lZo
	 SLiQ03hStG4vsaV8NAFG4Pjscp5eziiDmmBNPMBZSAUnotbswqlxIqrQ15u2Qhoy5nGKk
	 SmXtQ6eF8wkp0Mx5E0anqS10lsYBX8tzYey3xampyLKQEBLDMWc5fKsAyBl3yLXe73Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
	b=ZFPwG2JY4ZIBYPCryRdWpYEKxx1iISpPwkzJF1Us7NBqenyZIp5cfRduPoIBBtyIIbqj
	 bNqBkeiOZYBRo5xqO2F3uMoXklwnocpCPXv36i82QlnXArwCRr8qZkDI6if0j7Qt8Q3xV
	 +SxsZJLPttKy+pBHIhqNwhGBx2WDDhh/GXbQ2wbJCnp0kZ+aTyVDq7+nZRq+SmY8H59Ws
	 V/6ghTei7NoHz6cEZv246AjNUlMJrgRj/tPsqiXALlXBvyNh3k+Yn4SDMikyIhGJpRm/x
	 XwbI2emjmrQ5fpt4AtgoUBNspIL9PjKZzOoGAkzdeXadJDS9hhLL1Qa9y9yzrCVihLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuvmeWhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006D8606A68F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006D8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuvmeWhL
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2efddf749e5so9104355ad.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797387305; cv=none;
        d=google.com; s=arc-20260327;
        b=cShwiUhlGoFLXdOv9zrY2CjRGoUY5XqUHk27xd9WELqkwEQq1b69L8cR4FBbCJUr6+
         XNYsJG43vbjcS1rQBfTwFajW1ONZgNW81qvtU6Cz6hsdVzbyJFpgtJA9j1EOWfXxn4AV
         eOv/hRxfTJIyK8Evt2O0x7i178gcT7TdFYySxkZdLUMOAyNDFLVsvneKmMNX+QHc6yCP
         5KOQcPDXDzyhqa2SeaZj1yfQHBiS6Nochajeqeb6sDz1XCkyb2pBL3RXfXfJz83b1Z0j
         r8ThLQjzXVS99RN9FXOGkT9Mq4MR6sAtqIFmwc3SaO7MaWgJfKa20YQdqQj9h7PPv4Ca
         xaNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
        fh=IQi6W3yb0cMcMDkdAMUA+kH5NdkMCf6uhSi1Ql2/E0A=;
        b=nvZtOEac/e1ZwkDzPmi0j/hTUHsRJj0U47NWmtjNFMHL6+nqh8WOzNbVH6Wvl1hViy
         R6FfkBpr9COcsfNkufNsCi7gLIAQtg8nnlJCClWuvSE8nLl8n8L8HdH7saf3yItZNwEL
         EGFSaANt6tr+qZCLQjBXt4aIqbaU+dR3ymCqd+zYRCVqjTqvYIeSoOIJ7lXsAdtLjJpt
         qi+LldNbBvGl6+gt7R0ydJZ97gax//A9pXkWzyEiywmZ5s+syR2HIGuEE00vkf+YRBLg
         CexTxZjBomFl241vDUGL1DiivyxIeSWXBjj2PKR72g9dwUq0ojZMFlSeSwVnMqtFSwdp
         XceQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387305; x=1797992105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
        b=iuvmeWhL9lrrISUYvtFUDN1Vif+5HlBG0kBUw5uKj/nP03OQT3ujyPuoWZhQs8sAcc
         2AZX+ww3tpf55HqJhMRNTgjA3NHR+aLRW3evGB6Yjry4wMZndiPq0KuLJ3xiLMupd2FW
         7eyibEA2Q7OmfmSlYc1p+m+fDklxiN9Dt/mSQk4+MO3h9fRTIqfuXyjOwIqTMXY7Fh+N
         GooerT9ZWH/Yiz7X0sq3N31Vl1jKw1p8gPQ5rhzOvEuWeAa/fB/tQfHF7nnTGoa1FkYX
         1twNDbrZ+ujYRlmUThFYRl8+8bnBpOEHAIL7CJ3rCRZEUpgYKHjzss7LbGFWQPjCWt1w
         LmMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387305; x=1797992105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6MTHSKBok/bmiFfiuGsJglKSLHo952rPVrtAjI3IjE=;
        b=r8n+Z8LBzCaiUcDwR7YswdmyGsJnDAalZxLa4h/gGeFp3oqP8pLdiF64hMZ5bu7350
         nSApkVkAen31WKcZAI96AqVSaui1kDgboMkLWQQAW7TTj1vB1XeQQxBrFJMAiYmJinkv
         XxQdOLObBhmfwiiTEIaimyrov08D2xOy7W4zUN38Z8wWcmxmmSrVZN5aT9AxVdP8jUC9
         IEYpQP9rq9oFBuHyX0xxEKetFpj58NVSBIx5YGX8LI986mJUJO5Q92+sIjbhoqN/khdC
         zJ4YV+zlONMbyNORe/qcyjbeHCkXDZKeJP9R1gsZ1MGC8Lafvp0SByomTVOPjjj8spBL
         pg9g==
X-Forwarded-Encrypted: i=1; AL+hErGh1D8dNh/s/3aevA84Qp6O1IN9MCFZLiztJ0k2RQ81jp3TY9vU+nFpzXcGZN6M/wjH4UQvjY9svnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUzk7YQZswJubuAhU2/COK0X3/fKMG8gsbgtpKYTtEdT8LnBik
	ZCXk2IfqGSYdjMiIc/QiJxvf99qYCTxNMIMfk8VkPvpR0rKcT9NFm2JUac3cLalVeS6RPki74g0
	JyNW1VE92GwxybsXnQdrg+x8we4AXfRo=
X-Gm-Gg: AZFdTZeExeKDQmyN8WotNzUAbCR2lH2rvVgIjBxPcUNeJc7EtWPiwszXMiuf+VX/IxW
	VmwC14BdrXrMXeXDpqVMradnJY+EOIxYp0Eo+2eYdXMyeu+70qSID6ZFud2OkBONsUFoFVqRT+9
	E5BZCDvp60eK/CgoeAOtBIzvT+7G4uqKHbGck4Nmvn2Wba/rEkBeLPXmynBJQeNKnIMyrmqVvz8
	F9BH66a3FPQoc7R9cUXjiboo96GOEbRrnh/qdQRL9XFiGIVJvhHB5AYtiGaabxHb+BPXHCVIWIp
	/NULUdu1Qvqmt+/VetzmTDGRiOJgek/+PKjgIXLdkhqix+EA+t+dumIGHIXRjpmV7+XST1phlBf
	WMoGWctYkPJ9NRpBCkIWu97CMbZN4vTdzJSfCCQFwObk0h6pFDVHOUePAVY4=
X-Received: by 2002:a17:903:110c:b0:2ef:db5d:59a6 with SMTP id
 d9443c01a7336-2f5213a9928mr5772815ad.23.1797387305188; Tue, 15 Dec 2026
 18:15:05 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
 <20261215233634.1433248-6-derekjohn.clark@gmail.com> <sashiko-outbox-271638@kernel.org>
In-Reply-To: <sashiko-outbox-271638@kernel.org>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Tue, 15 Dec 2026 18:14:53 -0800
X-Gm-Features: Aa3M54pTnVw6czkNd1m_-hXh1a20wSYcWRN5R1s4SOKsZfdgi4mZaXs-UOdLZkI
Message-ID: <CAFqHKTkLRp3ebacho_xorXKt6kgGVYG_+-L9-9YS+VvY8G=-mA@mail.gmail.com>
Subject: Re: [PATCH v2 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking
 for the RGB LED
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	dmitry.torokhov@gmail.com, Jiri Kosina <jikos@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:50=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] HID: hid-lenovo-go-s: deadlock on led_access in
>   brightness_set_blocking()
> - [Medium] HID: hid-lenovo-go-s: UAF on set_brightness_work during
>   hid_gos_cfg_remove()
> - [Medium] HID: hid-lenovo-go-s: hid_gos_cfg_suspend() bypasses LED
>   suspend API
> - [Medium] HID: hid-lenovo-go-s: TOCTOU race on suspended in
>   mcu_property_out()
> - [Medium] HID: hid-lenovo-go-s: unlocked RGB state races with
>   brightness_set_blocking()
> - [Low] HID: hid-lenovo-go-s: -EBUSY on suspend causes LED dev_err()
>   spam
> --

Jiri,

I'll tackle these first thing tomorrow and send a v3. Should have
caught the deadlock. Sorry about the churn

- Derek
>
> commit 13194ab7504ef4d6314272ecb619f3754676208f
> Author: Derek J. Clark <derekjohn.clark@gmail.com>
>
> HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
>
> This patch switches the RGB LED callback from brightness_set to
> brightness_set_blocking, guards profile updates with led_access, blocks
> MCU writes while suspended, and unregisters the LED classdev before
> closing HID on removal.
>
> > diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-=
s.c
> > index 3692d6d5d23b8..70b94649f7db3 100644
> > --- a/drivers/hid/hid-lenovo-go-s.c
> > +++ b/drivers/hid/hid-lenovo-go-s.c
>
> [ ... ]
>
> > @@ -472,6 +473,12 @@ static int mcu_property_out(struct hid_device *hde=
v, u8 command, u8 index,
> >       if (header_size + len > GO_S_PACKET_SIZE)
> >               return -EINVAL;
> >
> > +     /* The transport is closed while suspended and writes are not rep=
layed.
> > +      * Pairs with smp_store_release from hid_gos_cfg_suspend
> > +      */
> > +     if (smp_load_acquire(&drvdata->suspended))
> > +             return -EBUSY;
> > +
> >       guard(mutex)(&drvdata->cfg_mutex);
>
> [Severity: Medium]
> Can a sysfs caller slip past this suspended check and send a USB output
> report after hid_gos_cfg_suspend() returns?
>
> mcu_property_out() reads drvdata->suspended before taking cfg_mutex, and
> hid_gos_cfg_suspend() sets drvdata->suspended without taking cfg_mutex
> either.  Because suspend only drains gos_cfg_setup and
> set_brightness_work, a direct sysfs caller can still be in flight:
>
> CPU0                              CPU1
> rgb_effect_show()
>   mcu_property_out()
>     load(drvdata->suspended) =3D=3D 0
>                                   hid_gos_cfg_suspend()
>                                     store(drvdata->suspended, true)
>                                     cancel/flush works
>                                   hid_cease_io(usbhid)
>     lock(&drvdata->cfg_mutex)
>     hid_hw_output_report()
>       usb_interrupt_msg()  <-- I/O on suspended interface
>
> usbhid_output_report() does not check HID_SUSPENDED, so this submits a
> URB to a suspended interface after urbin is stopped, causing transfer
> errors or timeouts that arm orphan_ack_pending.  Checking and updating
> drvdata->suspended under cfg_mutex would close the window and drain
> in-flight sysfs calls before suspend returns.
>
> [ ... ]
>
> > @@ -1256,8 +1270,8 @@ static ssize_t rgb_profile_range_show(struct devi=
ce *dev,
> >       return sysfs_emit(buf, "1-3\n");
> >  }
> >
> > -static void hid_gos_brightness_set(struct led_classdev *led_cdev,
> > -                                enum led_brightness brightness)
> > +static int hid_gos_brightness_set_blocking(struct led_classdev *led_cd=
ev,
> > +                                        enum led_brightness brightness=
)
> >  {
> >       struct led_classdev_mc *led_mc =3D lcdev_to_mccdev(led_cdev);
> >       struct gos_cfg_drvdata *drvdata =3D container_of(led_mc, struct g=
os_cfg_drvdata, led_mc);
> > @@ -1268,34 +1282,34 @@ static void hid_gos_brightness_set(struct led_c=
lassdev *led_cdev,
> >  /* Pairs with smp_store_release from gos_cfg_setup */
> >       rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> >       if (!rgb_registered)
> > -             return;
> > -
> > -     if (brightness > led_cdev->max_brightness) {
> > -             dev_err(led_cdev->dev, "Invalid argument\n");
> > -             return;
> > -     }
> > +             return 0;
> >
> > -     index =3D drvdata->rgb_profile + 2;
> > -     u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> > -                           led_mc->subled_info[0].intensity,
> > -                           led_mc->subled_info[1].intensity,
> > -                           led_mc->subled_info[2].intensity,
> > -                           brightness,
> > -                           drvdata->rgb_speed };
> > -
> > -     ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profi=
le, 6);
> > -     switch (ret) {
> > -     case 0:
> > -             led_cdev->brightness =3D brightness;
> > -             break;
> > -     case -ENODEV: /* during switch to IAP -ENODEV is expected */
> > -     case -ENOSYS: /* during rmmod -ENOSYS is expected */
> > -             dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n=
",
> > -                     ret);
> > -             break;
> > -     default:
> > -             dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n=
",
> > -                     ret);
> > +     /* The early-return path of led_set_brightness queues an unclampe=
d value. */
> > +     brightness =3D min_t(enum led_brightness, brightness,
> > +                        led_cdev->max_brightness);
> > +
> > +     /* Compose and write as one step against multi_intensity stores. =
*/
> > +     scoped_guard(mutex, &led_cdev->led_access) {
>
> [Severity: High]
> Does taking led_cdev->led_access inside hid_gos_brightness_set_blocking()
> cause an ABBA deadlock with the LED core?
>
> Because brightness_set_blocking runs asynchronously from
> set_brightness_work on leds_wq, acquiring led_access here inverts the
> LED core's lock order whenever trigger_write() or brightness_store()
> flushes or cancels set_brightness_work while holding led_access:
>
> CPU0                              kworker (leds_wq)
> ----                              -----------------
> lock(&led_cdev->led_access)
>                                   set_brightness_delayed()
>                                     hid_gos_brightness_set_blocking()
> flush_work(&set_brightness_work)
>                                       lock(&led_cdev->led_access)
>
>  *** DEADLOCK ***
>
> CPU0: trigger_write() -> led_trigger_set() -> __led_trigger_set()
> kworker: set_brightness_delayed() -> hid_gos_brightness_set_blocking()
>
> Switching from one active trigger to another queues LED_OFF and
> immediately calls flush_work() under led_access, deterministically
> wedging both the caller and the ordered leds_wq workqueue system-wide.
>
> > +             index =3D drvdata->rgb_profile + 2;
> > +             u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> > +                                   led_mc->subled_info[0].intensity,
> > +                                   led_mc->subled_info[1].intensity,
> > +                                   led_mc->subled_info[2].intensity,
> > +                                   brightness,
> > +                                   drvdata->rgb_speed };
>
> [Severity: Medium]
> Does composing rgb_profile here still race with rgb_profile_store() and
> hid_gos_light_event()?
>
> Now that brightness_store() and multi_intensity_store() return
> immediately after queuing set_brightness_work, a sequential userspace
> write followed by a profile change or attribute read runs concurrently
> with hid_gos_brightness_set_blocking() on leds_wq:
>
> CPU0                              kworker (leds_wq)
> rgb_effect_show()
>   rgb_cfg_call(GET_RGB_CFG, ...)
>                                   hid_gos_brightness_set_blocking()
>                                     read drvdata->rgb_effect
>   <irq> hid_gos_light_event()
>     overwrite all 6 RGB fields
>                                     read subled_info[] / rgb_speed
>                                     rgb_cfg_call(SET_RGB_CFG, ...)  <-- t=
orn
>
> Similarly, rgb_profile_store() updates drvdata->rgb_profile without
> synchronization against the profile writers.  Either race can send a
> torn 6-byte tuple or wrong profile slot index to the MCU and leave the
> driver's cached state out of sync with the device.
>
> > +             ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, r=
gb_profile, 6);
> > +             switch (ret) {
> > +             case -ENODEV: /* during switch to IAP -ENODEV is expected=
 */
> > +             case -ENOSYS: /* during rmmod -ENOSYS is expected */
> > +                     dev_dbg(led_cdev->dev, "Failed to write RGB profi=
le: %i\n",
> > +                             ret);
> > +                     return 0;
> > +             default:
> > +                     if (!ret)
> > +                             led_cdev->brightness =3D brightness;
> > +                     return ret;
> > +             }
> >       }
> >  }
>
> [Severity: Low]
> Will returning -EBUSY from mcu_property_out() while suspended cause the
> LED core to log errors for intentionally dropped writes?
>
> hid_gos_cfg_suspend() sets drvdata->suspended before flushing
> set_brightness_work, so any drained write returns -EBUSY here and
> triggers dev_err() in set_brightness_delayed_set_brightness().  -EBUSY
> also collides with the MCU reply timeout return in mcu_property_out(),
> so the two cases cannot be told apart here.
>
> [ ... ]
>
> > @@ -1673,6 +1687,12 @@ static void hid_gos_cfg_remove(struct hid_device=
 *hdev)
> >
> >       disable_delayed_work_sync(&drvdata->gos_cfg_setup);
> >       sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
> > +     /* Drain queued LED work while the transport is still open. */
> > +     if (smp_load_acquire(&drvdata->rgb_registered)) {
> > +             /* Pairs with smp_load_acquire in hid_gos_brightness_set_=
blocking */
> > +             smp_store_release(&drvdata->rgb_registered, false);
> > +             devm_led_classdev_multicolor_unregister(&hdev->dev, &drvd=
ata->led_mc);
> > +     }
> >       hid_hw_close(hdev);
> >       hid_hw_stop(hdev);
> >       hid_set_drvdata(hdev, NULL);
>
> [Severity: Medium]
> Can a concurrent sysfs write re-queue set_brightness_work during
> devm_led_classdev_multicolor_unregister() and cause a use-after-free on
> drvdata?
>
> In led_classdev_unregister(), flush_work(&led_cdev->set_brightness_work)
> runs before device_unregister(led_cdev->dev), and multi_intensity_store()
> does not check LED_UNREGISTERING:
>
> CPU0                              CPU1
> hid_gos_cfg_remove()
>   led_classdev_unregister()
>     flush_work(set_brightness_work)
>                                   multi_intensity_store()
>                                     led_set_brightness()
>                                       queue_work(set_brightness_work)
>     device_unregister()
> hid_device_remove()
>   devres_release_group()  /* frees drvdata */
>                                   set_brightness_delayed()
>                                     test_and_clear_bit(work_flags)
>                                       <-- use-after-free
>
> Because brightness_set_blocking now queues work asynchronously,
> multi_intensity_store() returns immediately and devres frees drvdata
> before leds_wq executes set_brightness_delayed().
>
> [ ... ]
>
> > @@ -1830,7 +1856,17 @@ static int hid_gos_cfg_suspend(struct hid_device=
 *hdev)
> >       if (!drvdata)
> >               return -ENODEV;
> >
> > +     /* Drop queued LED writes before the USB core ceases I/O. There i=
s no
> > +      * replay protocol, so a write lost here stays out of the MCU unt=
il
> > +      * userspace writes it again.
> > +      */
> > +     smp_store_release(&drvdata->suspended, true);
> >       cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
> > +     /* Not initialized until the LED is registered. Pairs with
> > +      * smp_store_release in cfg_setup.
> > +      */
> > +     if (smp_load_acquire(&drvdata->rgb_registered))
> > +             flush_work(&drvdata->led_mc.led_cdev.set_brightness_work)=
;
> >
> >       return 0;
> >  }
>
> [Severity: Medium]
> Should hid_gos_cfg_suspend() use led_classdev_suspend() (or set
> LED_CORE_SUSPENDRESUME) instead of flushing the private
> set_brightness_work field directly?
>
> Because LED_SUSPENDED is never set on led_cdev->flags, active software
> blinking via led_timer_function() or an attached LED trigger keeps
> re-queuing set_brightness_work after flush_work() returns, defeating the
> drain and causing repeated -EBUSY wakeups throughout suspend.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215233634.14=
33248-1-derekjohn.clark@gmail.com?part=3D5
