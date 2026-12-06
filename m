Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525905;
	b=hFTVbS7iBdmrPWbQuLfbtVrurMd5prFdjJyXg6A4wU/676CIQq+S8WtkEVCmwzKT8p/s
	 E9UXWLqRLLoveXH5tOgMwpKf35IXy3BX9bNoREAJ4sPfo3tId1SwZdYwjmkh2DbzagCNN
	 dbDzG6fZQwCeItvGBzRzYXJV3ub+HiCQeri4pnmCHICymj4iDzV8hzqVYbd6Npe1EfWUt
	 NV2hux8odhpf3cwTawWhfXU5WanLx0yed4b7Q8eln1VVnU7p8fvl7abOly0qFNdLSXAJq
	 mEHNxQmoZ2szMc3Ywn9tSVE/SdQY3f3d+cFHFuVSD3e0x3apgXSrtWJEhqCaxQ1e02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ubh4oADYmHXx5zVDqOr8ygObVoZo0gTtHxn7HREETy8=;
	b=EF7bBbQV8I/NWgQLBM1SWpjJVGYFgCiY/Nv3/92oat25P29MUPwf26JuZojPX/p193E/
	 nE2FVVci+ONdou6JxV8hpu86KA4boI+HKKBoywKyKOv+m7kjet4lejZpnV4jKENN/QoCi
	 ClPAz6brCJKOByRBmlaMdyOobigmItReI6OEcs7eyJomQJoH3bA5etuFMUxGr3tYFAAcJ
	 7HuN2CHFa2Thojis/ZwH+4ZcRAKobLC6iH8pur8VcXPMXayC29g4/48sYIa0UDctGJhXD
	 ZASN5HCY3DvJL4sb9B0HXXhfQRJ6I9wNgQ0NiM6LbzNNJ7Z08RmNvEv78JetFUUkEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSU3CziX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6A6606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSU3CziX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F87C1F0092B;
	Sun,  6 Dec 2026 02:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525904;
	bh=Ubh4oADYmHXx5zVDqOr8ygObVoZo0gTtHxn7HREETy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QSU3CziXDO5KxVZV46lznDIW3wkJCYF7nkqa1VyudLuxf5BrzB8yetTJ4SxlVoc+y
	 F63kIiBTSkAazrQeja+D1u10rhzoO1WBaaD+bqES4cO6Y4R+y8aWK6ecAqbiu/lU02
	 kC8EZeOr0OdCRIJ3aplmppcYlPknES1tMrk1ahk57ARz5O0NTSUVWN8AbJI+kpT5ZV
	 ynuhvOgx/lRZf+G9SpPX7sWR96CHtPmLUJpCzLrFhJUyo6L/aqxtoamD6Jod3OjKo0
	 YC6DNHI8mHKucXirgxa2Xb8tfjV+UH5Wp7mc4Dg9LZ/0ggH3eId60U59vOi+ncG5ax
	 h4WYB+dQLgq+Q==
Message-ID: <sashiko-outbox-252095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] usb: apple-mfi-fastcharge: Rename battery
 variables to psy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <2ccb008252a1b2f6916edc9bf3cbb1876139511d.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
 <2ccb008252a1b2f6916edc9bf3cbb1876139511d.1796524906.git.rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:58:24 +0000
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
- [High] usb: apple-mfi-fastcharge: NULL deref in mfi_fc_resume() during
  probe
--

commit 4d0b06a77285f110f6866355c9ab47b9f51b4b31
Author: Rosen Penev <rosenp@gmail.com>

usb: apple-mfi-fastcharge: Rename battery variables to psy

This commit renames battery, battery_desc, and battery_cfg to psy,
psy_desc, and psy_cfg in apple-mfi-fastcharge to match its
POWER_SUPPLY_TYPE_USB registration.

> diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/a=
pple-mfi-fastcharge.c
> index 71dcf5f0bdc45..f6355db6ec99d 100644
> --- a/drivers/usb/misc/apple-mfi-fastcharge.c
> +++ b/drivers/usb/misc/apple-mfi-fastcharge.c

[ ... ]

> @@ -192,27 +192,27 @@ static int mfi_fc_probe(struct usb_device *udev)

[ ... ]

> -	battery =3D devm_power_supply_register(&udev->dev, battery_desc, &batte=
ry_cfg);
> -	if (IS_ERR(battery))
> -		return PTR_ERR(battery);
> +	psy =3D devm_power_supply_register(&udev->dev, psy_desc, &psy_cfg);
> +	if (IS_ERR(psy))
> +		return PTR_ERR(psy);
> =20
>  	dev_set_drvdata(&udev->dev, mfi);
>  	usb_enable_autosuspend(udev);

[Severity: High]
Can mfi_fc_resume() dereference a NULL mfi pointer during probe?

mfi_fc_probe() enables autosuspend without disabling it on disconnect.
After unbinding the driver (e.g. rmmod or sysfs unbind), dev->driver_data
is cleared to NULL while runtime PM stays enabled, so the unbound device
can autosuspend.

On rebind, really_probe() sets dev->driver before usb_probe_device().
With generic_subclass =3D 1, usb_probe_device() calls
usb_generic_driver_probe() -> usb_set_configuration() ->
usb_autoresume_device() -> mfi_fc_resume() before mfi_fc_probe() runs:

drivers/usb/misc/apple-mfi-fastcharge.c:mfi_fc_resume() {
	struct mfi_device *mfi =3D dev_get_drvdata(&udev->dev);

	guard(mutex)(&mfi->lock);
	...
}

At that point dev_get_drvdata(&udev->dev) returns NULL, causing a NULL
pointer dereference when locking &mfi->lock.

Separately, mfi_fc_probe() registers the power supply before calling
dev_set_drvdata(&udev->dev, mfi), so a concurrent write to charge_type on
a suspended device in that window triggers the same NULL pointer
dereference via apple_mfi_fc_set_property() -> pm_runtime_resume_and_get().

Checking if (!mfi) return 0 in mfi_fc_resume() and moving
dev_set_drvdata(&udev->dev, mfi) before devm_power_supply_register()
avoids both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796524906.gi=
t.rosenp@gmail.com?part=3D11
