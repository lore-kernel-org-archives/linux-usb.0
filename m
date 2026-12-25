Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197373;
	b=ZMNJV+5x25lejQnA370idD8Px/fdpT8nf1SV7qSzyl0YAWcGFU4SgjRWhL6C8E8fugHa
	 kQsUKwmsSuy3IKWvb7yJhtuQi48BYi02CODe9Ix99ujhcHUvulxPFI7oAmN7HnZaJFLgU
	 EJPq4X8vvIXw8yUrWIRUkVWW+DYtpH0Xk+Kwt5qw3yib47ws1d1Fs8on0Xu6Sk6P5vpoc
	 5BMnpzWebTCkUNbQxeUy7c6fCXZ5jQlBhOEx0aVFJK/zkSXtWCkkARdYumo+i6UPCJfXh
	 lJXbRGZqc4JUcbeCJgoQq8/UQF3thEjv+KLwNosD0E25xtQGjZJ3ODSgqwZAyMr11eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bbyZiHtW8hBfI0mYCKGa1ck2gWa9rkMxyBzD8I18y8I=;
	b=DwpnGF5OMxXINY41xouMGwfSccp2WTcAOvtfm2zvcFLy7h04dft0MF//qAo9zVWcC4Ar
	 lXrOg3zJzDKnHBDoeX8HyHBqq/HjT9yaqZDt86Dv/OxaRWQ/7NiWYEqm8uOGuDsslAQkR
	 AhLSVAXfebvycmIL3yn1Sy886V0l6XYi1uPLstF69u6EnL/zI02AWUcI4zhotnS84ePDW
	 BHXwkkUTW1f+wciWgBobxz75H8QWbrLoA8xtYgRTJBnMZPqnY52MmfvNXiEFjFnP8DcqX
	 Vj0iGdbQC/M/vL7mjD9nRfbH2IA/5xQb9rjvJC0Glx/KB/adA1zPaftEcqoM0Ksramg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZgGzUzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A575F606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 11:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZgGzUzA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273B11F000D9;
	Fri, 25 Dec 2026 11:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197373;
	bh=bbyZiHtW8hBfI0mYCKGa1ck2gWa9rkMxyBzD8I18y8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RZgGzUzA8wn1dLp4PtgkRVkAfRIO3nCOl4UyXh4/jHTifZlcCH72E63yKsywv4KUp
	 HzethOfzeBVMoAAOG4VokZ+Hez0TmPY4NzTie0BgzYb9JdliJ8HTZ0MbZiPTHKiZdC
	 et/Z/LM4lXRbqXZTfsII9oI5S+LeIS2ue8mmR0KYw0jyPAwhUA0gmFJcsOT8JDKhY/
	 Z0Ax5vMJZJzvRdBowtqdjvZjV4g53ZH7AwaazQtB9kSdtq5pHvqd6p9S21yGO1Xoll
	 J6BJAuKC0H8MIHI4K73nxyhbK0NQvydLHgUQOQL+A3vLglCZ5/vGqWp/sFnVkG1Unr
	 ve/j1ZlNU5HCw==
Message-ID: <sashiko-outbox-288182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: u_ether: Clear stale is_suspend flag on
 connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Malcolm Macdonald" <malcmacd@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
References: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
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
Date: Fri, 25 Dec 2026 11:16:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: stale func_suspended across reset defeats
  gether_connect() guard
- [Medium] usb: gadget: u_ether: gether_connect() clobbers concurrent
  suspend flag
--

commit 746d686ebcba8aa6e2bab00c4cb1e15ee1cdd58e
Author: Malcolm Macdonald <malcmacd@gmail.com>

usb: gadget: u_ether: Clear stale is_suspend flag on connect

This commit clears link->is_suspend in gether_connect() when the function is
not in USB 3 function suspend, so a stale suspend flag left by a bus suspend
followed by a reset does not leave the link unable to transmit.

> diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/f=
unction/u_ether.c
> index 1e93cbdfae7c7..9b63661fbc315 100644
> --- a/drivers/usb/gadget/function/u_ether.c
> +++ b/drivers/usb/gadget/function/u_ether.c
> @@ -1179,6 +1179,14 @@ struct net_device *gether_connect(struct gether *l=
ink)
> =20
>  		spin_lock(&dev->lock);
>  		dev->port_usb =3D link;
> +		/*
> +		 * The host has just selected this link, so the bus is active:
> +		 * drop an is_suspend left by a bus suspend that came while the
> +		 * link was down and was followed by a reset, not a resume. A
> +		 * USB 3 function suspend keeps it: its resume will clear it.
> +		 */
> +		if (!link->func.func_suspended)
> +			link->is_suspend =3D false;

[Severity: High]
Can a stale link->func.func_suspended flag defeat this check on USB 3?

When a SuperSpeed host suspends the gadget with remote wakeup enabled,
composite_setup() handles SetFeature(FUNCTION_SUSPEND) by calling
f->suspend() (setting link->is_suspend) and setting f->func_suspended.

If the host then resets the device at alt 0, reset_config() in
drivers/usb/gadget/composite.c clears f->func_wakeup_armed but never clears
f->func_suspended, while ecm_disable() skips gether_disconnect() because the
data endpoints are not enabled.

After re-enumeration, gether_connect() leaves link->is_suspend true.  On the
first packet, eth_start_xmit() stops the queue and calls usb_func_wakeup(),
which fails with -EINVAL because func_wakeup_armed was cleared.

Subsequent bus resumes in composite_resume() also skip f->resume() while
f->func_suspended is set, leaving TX permanently wedged.  Should
reset_config() clear f->func_suspended as well?

[Severity: Medium]
Can clearing link->is_suspend here clobber a concurrent bus suspend?

composite_setup() holds cdev->lock across f->set_alt() -> gether_connect(),
whereas composite_suspend() calls f->suspend() -> gether_suspend() without
taking cdev->lock.  On a UDC that drops its controller lock around setup()
and suspend() without serializing them, such as dummy_hcd, the two can race:

CPU0                                CPU1
composite_setup()
  ...
  gether_connect()
    alloc_requests()
                                    composite_suspend()
                                      ...
                                      gether_suspend()
                                        spin_lock_irqsave(&dev->lock, ...)
                                        link->is_suspend =3D true
                                        spin_unlock_irqrestore(...)
                                      cdev->suspended =3D 1
    spin_lock(&dev->lock)
    if (!link->func.func_suspended)
      link->is_suspend =3D false      <-- clobbers suspend state
    spin_unlock(&dev->lock)

This leaves link->is_suspend false while cdev->suspended is 1, so later
eth_start_xmit() calls skip ether_wakeup_host() and queue transfers onto a
suspended bus until the host resumes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-u_ether-st=
ale-suspend-v2-1-4704321614a5@gmail.com?part=3D1
