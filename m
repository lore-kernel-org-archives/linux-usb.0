Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178498;
	b=T+iQ0bGB8Wa8rcsLS6nDTvkQVB9mW9X1mvUCqr4WFxe2fOqs+WyWt3V+gw/y/MPC8uff
	 NL0GlazNw7d1sxHBxdSgwq6zmn+zc+dM9RtvDmZ1QEK1LWW5PMVUx50ldfCR3BwZjUDTh
	 YKVnKFWILSLrqPTDEhaA84C8vgrT94BdvbZFVoGdVDmpXvoOpnRi7kHy1GH1s8r1/ylUE
	 ezAJEj1JlwhyNQeHk9JuXuAQ3l9dTNTX6QaWS+gBctZr/fddn6NITaVcFz0FeVwL6gJK6
	 xjEKue9iysk+qkGju8TxraXHD+en/rkhvzqt9EuzJiRH/zFJzEQ5et2QByprtmDBAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xHkUIq7TbZo9A8UwJG07UX0Zlbpi3fv/cyPXcj1+pZE=;
	b=K9OpKWUwesx9HHzIITrlQRhAcbh1i4OEGS8+aMQFfyBDP3GHZx/D2XMEkaQuLYFDVh3o
	 FPW8vX1x7PGXkpydsHHNNA6DTrXHQgnZ/qqCTFC0Wtu2ndBh/08EnCHpsAC0j4N6hhdWN
	 S9zaT3MplsCOBFOdxKVn3OFjijxrIIHGgcAr2EH7hOU9qqDLb3V3oVvMPuDB9l54CBRRz
	 TTVyXLCrFTTs8XTynUxTzfXvtMg5lVzAZmJ+/HcwDOvfzgjxldSRiNbLRQqEm5+AwbHyx
	 T8DDaB667TV0AXZWBt2+GErNRUwx18R14j36afz6g/5RzbAKw47QDIMf1UWzXjY1UkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHWJhxm3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07B9606A32C
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHWJhxm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212DE1F01562;
	Sun, 13 Dec 2026 16:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178498;
	bh=xHkUIq7TbZo9A8UwJG07UX0Zlbpi3fv/cyPXcj1+pZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OHWJhxm3fg3KDbYsaUnMfGbZqZaewFTVPkyASO9OwQKYwpgYNPPzBr/WQVpi/XaRK
	 tsWmTlyuHIovTV1TWwxKfPlqgcvBL6GxqjrjXN8dFE/gh/A62pvmrDAWhL5PTV0Tpq
	 V4N/LV/7w0X5GRhURxgoTOke/sQzB2j0HinQL1jtxe28T7uRRyOW1NxCuAPqXOrRXW
	 f92pptmM6PuMxryNQMCnxt3qhMqYJebYQUoHqGLX3f4SnebTmvEHn/EOFSShHpF3D+
	 W7tVDI1bRjFFUaEaNRWfP8lnW96bEEVtbAWP+SnavOEy0X0Pn9qN0u6dzhLs3L375/
	 sJNXiAqfs76jA==
Message-ID: <sashiko-outbox-266935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: typec: mux: ps883x: Fix unbalanced regulator
 disable on cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-2-83df7f615fa8@oldschoolsolutions.biz>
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
Date: Sun, 13 Dec 2026 16:14:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: ps883x: unlocked retimer->in_reset race in
  ps883x_retimer_remove()
- [Low] usb: typec: ps883x: unlocked ps883x_reset() race in
  ps883x_retimer_probe()
--

commit 9ebffe9a23d88a0fc47bfa9e3bb0be2cfa7ecb8d
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

usb: typec: mux: ps883x: Fix unbalanced regulator disable on cleanup

This commit uses ps883x_reset() in the ps883x_retimer_probe() error path and
checks retimer->in_reset before calling ps883x_disable_vregs() in
ps883x_retimer_remove(), avoiding a second regulator disable when the retim=
er
is already powered off.

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 5c5ab3b26b80c..94e57eb4b208f 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c
> @@ -532,8 +532,7 @@ static int ps883x_retimer_probe(struct i2c_client *cl=
ient)
>  err_clk_disable:
>  	clk_disable_unprepare(retimer->xo_clk);
>  err_vregs_disable:
> -	gpiod_set_value(retimer->reset_gpio, 1);
> -	ps883x_disable_vregs(retimer);
> +	ps883x_reset(retimer);
>  err_mux_put:
>  	typec_mux_put(retimer->typec_mux);
>  err_switch_put:

[Severity: Low]
Can ps883x_reset() here race on retimer->in_reset with an in-flight
ps883x_sw_set() callback?

If typec_retimer_register() fails after typec_switch_register() succeeded,
typec_switch_unregister() only calls device_unregister() and does not wait
for an active typec_switch_set() call to finish:

CPU0                              CPU1
ps883x_retimer_probe()
  typec_switch_register()
                                  ps883x_sw_set()
                                    guard(mutex)(&retimer->lock)
                                    if (retimer->in_reset) // false
  typec_retimer_register() fails
  typec_switch_unregister()
  ps883x_reset()  // unlocked
    ps883x_disable_vregs()
    retimer->in_reset =3D true
                                    regmap_assign_bits(...)
                                      <-- I2C to powered-off retimer

Because err_vregs_disable calls ps883x_reset() without holding
retimer->lock, ps883x_sw_set() can observe retimer->in_reset as false and
issue regmap_assign_bits() while the retimer is being reset and powered
down.  Taking retimer->lock around ps883x_reset() would serialize this
against any concurrent ps883x_sw_set().

> @@ -553,7 +552,9 @@ static void ps883x_retimer_remove(struct i2c_client *=
client)
> =20
>  	clk_disable_unprepare(retimer->xo_clk);
> =20
> -	ps883x_disable_vregs(retimer);
> +	/* Already disabled by ps883x_reset() if the retimer is powered off */
> +	if (!retimer->in_reset)
> +		ps883x_disable_vregs(retimer);

[Severity: Medium]
Does this unlocked check of retimer->in_reset race with a concurrent
ps883x_retimer_set()?

All other transitions of retimer->in_reset and the regulators run under
retimer->lock, and consumers such as pmic_glink_altmode are not
automatically unbound before ps883x_retimer_remove() because cyclic
OF-graph remote-endpoint links are skipped by
device_links_unbind_consumers().  typec_retimer_unregister() also only
calls device_unregister() without waiting for active typec_retimer_set()
calls to complete:

CPU0                              CPU1
                                  ps883x_retimer_set()
                                    guard(mutex)(&retimer->lock)
                                    ps883x_configure()
                                      ps883x_enable_vregs()
                                      msleep(60)
ps883x_retimer_remove()
  typec_retimer_unregister()
  if (!retimer->in_reset)
    <-- sees true, skips disable
                                      retimer->in_reset =3D false

Because ps883x_configure() sleeps for 60 ms after enabling the regulators
and before clearing retimer->in_reset, ps883x_retimer_remove() can skip
ps883x_disable_vregs() and leave all six supplies enabled after unbind.
Conversely, if ps883x_reset() has just disabled the supplies but not yet
set retimer->in_reset to true, remove() sees false and disables them a
second time.

Holding retimer->lock around the reset, clock and regulator teardown, and
retimer->in_reset update in ps883x_retimer_remove() would serialize
cleanup against in-flight callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-ps883x_pro=
be_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz?part=3D2
