Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966815;
	b=XrS1F/sS6lIpP9pC/ZKDueq5oikSSFc+y1gKbPjAcqsMQQA0QZG0at6OWiKg88+fNaZb
	 mWzx0PiDuzmvtqhcR67u/P9h0CeQmHll9aXu0K6GOcGv3gnU4vN/G0q3d3uxqdmGQbcOW
	 TOL85cLhErpa01fZpQlu850oJYfkclU4ndkVk9T1fX1whdXu2KgKagxYM/Gge1HwY4Y1j
	 qV41x8jpKGIGqvX93LsOexcpHe+4s/eqfbF7Dvn9ZHlQcKwgjdodcYxtX5fjLk67wZ+OI
	 osQ/gEqDG5AKl6o2Ji8PTw10o4oEQ+SyICKv54FkUoEQyGenu7FjqhZcNdge4kybT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hNXVZf+dzDkM96K6QlkqaNMtmrlxgVBeEPf5hdMykzg=;
	b=kCjZMTdHGkdPfzmA5T7F7Qg+zroXzgM+Q6MO24EcfFtpmrdcMd4x7N88pa09txO7SX0g
	 wtRVYgM3ffQJEg23wxIz1s9zSUOX7tbUsWroGVQsFZVtoCgXIe8hlftXyIxoQ1st5ymC4
	 Uw1c2qCR5k3RVCD0Og4e9UZR6Z1TSMPwh3DFfhB/rfIJ6cvAECnUZK4LYMAlEpFk6iSpI
	 EfFdRWPKs2OALraVdIBgfti3BPBf862yGC3VxVFbdYJT9sOYg6E5Efm+WJw5OcDGe8wdE
	 dHkJfQzJ8wMeB/iz9Is9GzNsstl3q6TNIkulH0M2WrkBx/hq5DhAFF/4FnDFOjB95MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFw7RRBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E9D606A33C
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFw7RRBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB431F000D9;
	Tue, 22 Dec 2026 19:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966814;
	bh=hNXVZf+dzDkM96K6QlkqaNMtmrlxgVBeEPf5hdMykzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFw7RRBZhK7TESr+KXBsVqIeZIhOMarUmzUWEkFIwfOQp9pWGBCRdO5HHJKF9iqSH
	 khLYkSGHzfeOYznzTL4KdJRw59wSz/UR+68bLFFymeSVou2J1pMZc5uGnEnMgov+Id
	 3/SogonSPDW9Z/bCIqS0LzY2xiy7ODifSbp94tGLlmfgEl8ZogJKHakqIIQ7cq38KH
	 u78aP87aV0e7Y47f04xCnFt9G3/9A2p/aXTwZZVgzjbEku/ufcY6v92K1+Syq6kQCh
	 bIZj+ZZ8bMt16MCT3yJVqvmmXG2wZopowtnFg1ZbORvh1JoZJHJZm50n80q4tIEmSo
	 VQtNU0OmLzDjw==
Message-ID: <sashiko-outbox-284866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: typec: mux: ps883x: Fix unbalanced
 regulator disable on cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222-ps883x_probe_cleanup-v2-2-170db63202e2@oldschoolsolutions.biz>
References: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
 <20261222-ps883x_probe_cleanup-v2-2-170db63202e2@oldschoolsolutions.biz>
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
Date: Tue, 22 Dec 2026 19:13:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: ps883x: unlocked retimer->in_reset race in
  ps883x_retimer_remove()
- [Low] usb: typec: ps883x: unlocked ps883x_reset() race in
  ps883x_retimer_probe()
--

commit 4deb503c63cbf5e69bcb3ed03513ea0d89d6a98b
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

usb: typec: mux: ps883x: Fix unbalanced regulator disable on cleanup

This commit switches the probe error path in ps883x_retimer_probe() to call
ps883x_reset() and guards ps883x_disable_vregs() in ps883x_retimer_remove()
with !retimer->in_reset so already-disabled supplies are not disabled again.

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 7557905de7fa6..709172e061cef 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c
> @@ -569,8 +569,7 @@ static int ps883x_retimer_probe(struct i2c_client *cl=
ient)
>  err_clk_disable:
>  	clk_disable_unprepare(retimer->xo_clk);
>  err_vregs_disable:
> -	gpiod_set_value(retimer->reset_gpio, 1);
> -	ps883x_disable_vregs(retimer);
> +	ps883x_reset(retimer);

[Severity: Low]
Can this ps883x_reset() race on retimer->in_reset with a concurrent
ps883x_sw_set() call?

If typec_retimer_register() fails after typec_switch_register() succeeds,
typec_switch_unregister() only calls device_unregister() and does not wait
for an in-flight ps883x_sw_set() callback.

CPU0                              CPU1
ps883x_retimer_probe()
  typec_switch_register()
  typec_retimer_register() fails
                                  ps883x_sw_set()
                                    mutex_lock(&retimer->lock)
  typec_switch_unregister()
  ps883x_reset()
    !retimer->in_reset
    ps883x_disable_vregs()
                                    ps883x_reset()
                                      !retimer->in_reset
                                      ps883x_disable_vregs()
                                        <-- double disable

Because err_vregs_disable does not hold retimer->lock, a concurrent
ps883x_sw_set() can either double-disable all six regulators or issue
regmap_assign_bits() while the retimer is being powered down.  Taking
retimer->lock around ps883x_reset() here would serialize the unwind.

[ ... ]

> @@ -590,7 +589,9 @@ static void ps883x_retimer_remove(struct i2c_client *=
client)
> =20
>  	clk_disable_unprepare(retimer->xo_clk);
> =20
> -	ps883x_disable_vregs(retimer);
> +	/* Already disabled by ps883x_reset() if the retimer is powered off */
> +	if (!retimer->in_reset)
> +		ps883x_disable_vregs(retimer);

[Severity: Medium]
Can reading retimer->in_reset without retimer->lock here race with an
in-flight ps883x_retimer_set() or ps883x_sw_set() callback?

Cyclic OF-graph links between consumers such as pmic_glink_altmode and the
retimer are marked sync-state-only by fw_devlink, so consumers are not
unbound before remove(), and typec_retimer_unregister() and
typec_switch_unregister() do not wait for active callbacks to finish.

CPU0                              CPU1
                                  ps883x_retimer_set()
                                    mutex_lock(&retimer->lock)
                                    ps883x_configure()
                                      ps883x_enable_vregs()
                                      ps883x_release_reset() /* 80 ms */
ps883x_retimer_remove()
  typec_retimer_unregister()
  typec_switch_unregister()
  if (!retimer->in_reset)  <-- still true, skips ps883x_disable_vregs()
                                      retimer->in_reset =3D false

During the 80 ms sleep in ps883x_release_reset(), the six supplies are
already enabled while retimer->in_reset is still true, so remove() skips
ps883x_disable_vregs() and leaves the regulators enabled after unbind.

Conversely, racing with ps883x_reset() before it sets retimer->in_reset to
true causes remove() to disable all six supplies a second time.  Holding
retimer->lock around the reset and regulator teardown in
ps883x_retimer_remove() would serialize cleanup against active callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ps883x_pro=
be_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz?part=3D2
