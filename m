Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966945;
	b=PKYVpuoJor04yt4pZjQpa+iaCQQtnSHnog3Sdyq03FmuK1TMk/CnvyD3sfk29kVX1mWe
	 q2B3jvs6A+c0M3TsVo0DwStkIWBS8QRNp/epOj5Y5hHxuX22o01nUEJLsbsgnvmoTdYO0
	 v+4NrR+km00WIjnknmmbQUsGQ/eKKs/vyvf4XblMY4PQYTCtS2id6DCVzLFXPKOHULg9h
	 sSoA6tDjzy/KoiWY9u9Xy5EHpb3F6xZSZOx0qfebeEZzqo2qGvhd8h1Ytom7G9FPiogrj
	 AXJT4mylEM49yA0y27KxQnmM2uAX13UfG3c81YCl4I2/lID2yMPvyvFmGl3rrs89gqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K7NMqvKMzqQR2iv4FuW9yyYd65tZrBGnH3ZQBDW8mLM=;
	b=LWBbt8z9/dqbg/MN8Zffdkn4iy1g+Xeyn4mEXnso+GGakVx6SajE8j/z3wUzvPE45KwH
	 6L8+ToOZS7op0BXsYC2tvnB8bVpP0sZDyPy5JKjrSFtn0C3lYd42PF9Fns6Vs47AhpYgo
	 ojBjpCA7cfjCf84n6PhCAzDWylJWeYFtH5dmqBy4YgO2goGMiJ9L2PqeqwficbR+4EyXI
	 F//VafJmXTGM/gWJxEqbuCRfczkkqjPupdgyFqxnaO5LIt1ds13W9eD4mB6B5vOCHxN3M
	 oUpydTovLZPsPIqODpzICU6NTw7o6xoglZfl+uz0vEM1ME/6akDt5924uArCQc9k1kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XrrG/vvW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB037606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrrG/vvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DBA1F000DA;
	Tue, 22 Dec 2026 19:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966944;
	bh=K7NMqvKMzqQR2iv4FuW9yyYd65tZrBGnH3ZQBDW8mLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XrrG/vvWMi1lbOIOjKYQh8X6t5BnR91Nt79+X3fuaS6dX/2CaA7SGHerWs9cpSPni
	 ExoTOrWC2wRIXZa1991Jl7LrzSc5U7lJ/RSkuzVDE/qAPfE7hluA/mLRFd9sHCNkmc
	 9LD5YUesVWKDH7pko18GMVyyrHX/N/QaTEGLqvwp8nXoQEJtI1CC761EdXCySuq8B/
	 9YdKJdMI9riLemcBxlX8Hrl6WYEIWZpoGnote4xb5EKitjqT0ViZ9EXcw25XDTMfNd
	 NU13PXEsUplSI5X6mnikNpkIHnQ+2Qf6G+DxmgI7n7zYDINXPwj2o+JasbiP83Iq7h
	 5HvE6wt2bt/Fw==
Message-ID: <sashiko-outbox-284867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222-ps883x_probe_cleanup-v2-1-170db63202e2@oldschoolsolutions.biz>
References: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
 <20261222-ps883x_probe_cleanup-v2-1-170db63202e2@oldschoolsolutions.biz>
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
Date: Tue, 22 Dec 2026 19:15:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: typec: ps883x: unchecked regmap_test_bits() in
  ps883x_retimer_probe()
--

commit f86dd8388c37f4de7d156b42dbc31184d43c2a4e
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

usb: typec: mux: ps883x: Don't reset a retimer configured by firmware

This commit skips resetting a firmware-configured ps883x retimer at the end
of probe, initializes its orientation from REG_USB_PORT_CONN_STATUS_0, and
resets it when orientation changes to TYPEC_ORIENTATION_NONE.

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 988c7a6b259ef..7557905de7fa6 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c

[ ... ]

> @@ -503,6 +513,13 @@ static int ps883x_retimer_probe(struct i2c_client *c=
lient)
>  	if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
>  			     CONN_STATUS_0_CONNECTION_PRESENT) =3D=3D 1) {
>  		gpiod_direction_output(retimer->reset_gpio, 0);
> +
> +		/* Track the orientation the firmware configured */
> +		if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
> +				     CONN_STATUS_0_ORIENTATION_REVERSED) =3D=3D 1)
> +			retimer->orientation =3D TYPEC_ORIENTATION_REVERSE;
> +		else
> +			retimer->orientation =3D TYPEC_ORIENTATION_NORMAL;

[Severity: Low]
Can this regmap_test_bits() call silently swallow an I2C read error?

ps883x_retimer_regmap is uncached, so this issues a second I2C read of
REG_USB_PORT_CONN_STATUS_0.  A negative error falls into the else branch and
caches TYPEC_ORIENTATION_NORMAL, so a later ps883x_sw_set() for normal
orientation skips writing the register if firmware configured it reversed.

Reading REG_USB_PORT_CONN_STATUS_0 once with regmap_read() into val and
testing both bits against val avoids both the unchecked error and the extra
I2C transaction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ps883x_pro=
be_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz?part=3D1
