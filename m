Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773512;
	b=gJ7ardmFkQGTexzWEWFEAhTu8BLD/y6z+PseECgjoxjOPaV6aRJEywKYSF0XHAE5iIpu
	 x2qghflmYgvLN2qT3hsFTz3TG0SU+2j2Lf/ythgbj092jPKZricvqowlsXX5dpakZjhc/
	 ywIUvYFmSLG8yBKt1j4G/4d3PDeR3z5TPcsigVZHrtVK7Qk+V+iIbPJf96SLWz9JQF/DQ
	 NQxhLal/47QXIjmkrAyqLwbZiLE/O5TTeXQqnkqAK1OQyj9t7bvurzvxxBFr6UT1EPCbU
	 Lt29+mV/O7DIbk2xAYfozY7x4xBW1XczTh7mSx86AKZEnqyznK8z9Z5kWHaQZzgkJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EfRVD8FPLFyDLBmHyjQSoTNzfDI5rSbbPw/hxXHawCU=;
	b=Vu0+rPjExkbCi9qIA+ZVSzODymvZeKTZbyxLrPv2hrIO7f0cc60DLitSkCle5yy99tT1
	 qZX4b7Ml9HF8px8BDohhVVAESOq5CpOOWrKWnFRmK0KFLogGv+Isli2Ht4Csko+B9ruHC
	 BMokCnlg6gQguKJPty/+RrkWtR9mba2R1y/xXrdUh0eALJjMnHmwRwUrOk0QTFSkQ/ZKt
	 H4TkTcohxVkL8WTSqLn9jT+dLq1reHNlLCKwiunNuWzveSAc/epHIXqR7uWFkxTW8bvkH
	 V+R3wyGSETC2EFAl7wsIOwpWKmjZbXoQq1CPv+fg/Ukr1MwMmG51sPLwJwJ+K64kAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3sQ3MCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C52D606A33F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3sQ3MCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28041F00936;
	Tue,  8 Dec 2026 23:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773511;
	bh=EfRVD8FPLFyDLBmHyjQSoTNzfDI5rSbbPw/hxXHawCU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k3sQ3MCKBmCtJtLjG8belAXXxOQdlZYn/dt7+r4yJELoceKQE2s8fYeB1JWz5QglE
	 vTvwISXrx6wBzTnc8NzmuRA+jWHzY0Q6CDoDMu0VvDdOR1FkkOkyNNfbBo6aLAFBeh
	 r3gVzaOaXPVxVAeUwlo9OSXYYvYB09lmbOuhyQARD5JqBcvZXqAqw8fBVc0W66RTfg
	 VCFpOSDPma7lCb+f4F3AqOooO96168fUpv2GURyP8bh6pWpHQ9A/GttvLH68RgLWYH
	 UOWcIn82vkt1HBfT0F9Pq5ju+fTJAHZmaWOuvj/fv/KINkEdYO9zhuMQMlCk1Z9tgR
	 4MjZoSAcAaGzw==
Message-ID: <sashiko-outbox-257682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] usb: typec: ucsi: acpi: fix use-after-free on
 remove
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXbDoW4gRXplcXVpZWwgUm9kcmlndWV6?= <ivanrwcm25@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261208233109.1134380-2-ivanrwcm25@gmail.com>
References: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
 <20261208233109.1134380-2-ivanrwcm25@gmail.com>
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
Date: Tue, 08 Dec 2026 23:45:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: ucsi: acpi: ucsi_init() race defeats remove UAF
  gate
- [Medium] usb: typec: ucsi: ucsi_acpi_remove() mutates core-owned
  ucsi->ntfy
--

commit 2aa6830b9dfb93f01d29deab4632d1a9a3e05da1
Author: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>

usb: typec: ucsi: acpi: fix use-after-free on remove

This commit adds a notify_lock mutex to struct ucsi_acpi and clears
UCSI_ENABLE_NTFY_CONNECTOR_CHANGE in ua->ucsi->ntfy before calling
ucsi_unregister(), moving acpi_remove_notify_handler() after ucsi_unregiste=
r()
and ucsi_destroy() after removing the notify handler.

Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.=
cn/

> diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/=
ucsi_acpi.c
> index e685b65d06abd..8f7c7b14cf5d2 100644
> --- a/drivers/usb/typec/ucsi/ucsi_acpi.c
> +++ b/drivers/usb/typec/ucsi/ucsi_acpi.c

[ ... ]

> @@ -373,11 +383,18 @@ static void ucsi_acpi_remove(struct platform_device=
 *pdev)
>  {
>  	struct ucsi_acpi *ua =3D platform_get_drvdata(pdev);
> =20
> -	ucsi_unregister(ua->ucsi);
> -	ucsi_destroy(ua->ucsi);
> +	/*
> +	 * ucsi_connector_change() bails out without touching the connector
> +	 * array when this bit is clear. Leave the handler installed so
> +	 * command completions still reach ucsi_unregister().
> +	 */
> +	scoped_guard(mutex, &ua->notify_lock)
> +		ua->ucsi->ntfy &=3D ~UCSI_ENABLE_NTFY_CONNECTOR_CHANGE;

[Severity: Medium]
Should ucsi_acpi_remove() mutate ucsi->ntfy directly?

ucsi->ntfy is internal state owned by ucsi.c and no other transport backend
touches it.  Other UCSI backends (ucsi_ccg, ucsi_stm32g0) also call
ucsi_unregister() before freeing their IRQ, so gating connector changes
belongs in ucsi_unregister() or behind a driver-private flag in ucsi_acpi.

> =20
> +	ucsi_unregister(ua->ucsi);
>  	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
>  				   ucsi_acpi_notify);
> +	ucsi_destroy(ua->ucsi);
>  }

[Severity: High]
Can ucsi_init() re-set UCSI_ENABLE_NTFY_CONNECTOR_CHANGE after
ucsi_acpi_remove() clears it and still trigger a use-after-free on
ucsi->connector?

ucsi_register() schedules ucsi_init_work() asynchronously on ucsi->work.  If
ucsi_acpi_remove() runs while ucsi_init() is in flight, ucsi_unregister()
waits in cancel_delayed_work_sync(&ucsi->work) while ucsi_init() overwrites
ucsi->ntfy without ua->notify_lock:

CPU0                               CPU1
ucsi_acpi_remove()                 ucsi_init_work() -> ucsi_init()
  ucsi->ntfy &=3D ~CONNECTOR_CHANGE
  ucsi_unregister()
    cancel_delayed_work_sync(...)
                                     ucsi->connector =3D connector
                                     ucsi->ntfy =3D ntfy
    cancel_work_sync(&con->work)
    kfree(ucsi->connector)
                                   ucsi_acpi_notify()
                                     ...
                                     ucsi_connector_change()
                                       con =3D &ucsi->connector[num - 1]
                                       schedule_work(&con->work)
                                         <-- use-after-free

ucsi_unregister() never clears ucsi->ntfy or NULLs ucsi->connector after
freeing it, so a late ACPI notify before acpi_remove_notify_handler() drains
can still index freed ucsi->connector or re-queue con->work after
cancel_work_sync().

Separately, clearing ua->ucsi->ntfy before ucsi_unregister() stops concurre=
nt
workers also introduces a data race with plain ucsi->ntfy accesses in
ucsi_init(), ucsi_resume_work(), and ucsi_role_cmd(), none of which take
ua->notify_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208233109.1134=
380-1-ivanrwcm25@gmail.com?part=3D1
