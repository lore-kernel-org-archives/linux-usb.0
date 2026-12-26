Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304797;
	b=OfQn4NB+k+h8ZZh8SQcFOnH7WRTHoCgg552eiUKoKU08epwo91AEmVuezKO/CEwsDqIR
	 tfdgT6jp9YAajoKOC0wlnp5kidNVn1Di1pk8BOBwmQ/DqqLtCCQCpALqlUxLtx8KX1E4s
	 6oAuXy4Om0LQ54R4EOgXp+9XexNpkYtgCSQ79mX8ZoHebU4EpumxXwgfpsPm3BNNQ+SbF
	 ua+R3lg+Vw0QDSt3N3M7/CJ0j5eJSOWgqSreFVhZRnT/N1CLJB1byqUNT75eOrpjwiudK
	 btIzMbCsL36GDy7I9bQJ5TcekplLk8v4zDfJt/cJ2i5mGZbI6fQuOazESeJRe1BdbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kD//KPa8NZEZVXVxvCFvhS29GXcBySFA8TZ6saiMEUw=;
	b=s/j/yABMpe2u6D6UuYw+ezGl9YVxIlBZ8DoUecu9qHXNXsMTpfNKp9th0jdxg2YoQ8+L
	 HSGI4Vv5FiqnYoKmvnLlCEDU5pyB1HDLExvmZ4fZLhhrbjvU0nynosBVb6mO8gFImb34d
	 ZRRZcLtZ8Ie1vBIhtP2sotBAi6jkd910g2VlLWnLnXVuz2uJG+feZiW2WcjN58mLa7piW
	 gl4CJtOX1UYEXh9hm3LguNnhf6pdkIjAbm4srsZ4SOPBFWgWlJQ9T2CkInxh6cprSHus6
	 j3osFEJbYargifWPb4P45ICf3nXv7IIrE9LqqcD4QOCNnxCt1l+6wkAKi+VoWJDdXBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSVkoOl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFC1606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 17:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSVkoOl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A1E61F000DA;
	Sat, 26 Dec 2026 17:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304797;
	bh=kD//KPa8NZEZVXVxvCFvhS29GXcBySFA8TZ6saiMEUw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TSVkoOl4HpWdfM3Ad0icw0IBZZrkJosEYsU2XfmBK2RImUEmSoPmPyY/WP1E9gLr3
	 x+1tEEWyf98mN78YNCepFw7Lgp2R+G8BR7ACTmPAZu63xdkYux1QGgM0j/nR6Nsoum
	 8xX7L1bEy37vRocWVPamJTnIIIRnG0Q8PNAblQahXaJ+M6TIHZVr4PZmrosh/k8uQy
	 z8tQaEOEwyelkMtoopFrCaw7wxI3AvJZwn6rjgy57uwmC96bDq5XTxxqkuiOE0Hwds
	 oXmAkvyTJKySIuB+O0Wce/piwpSlkOUfYjF4luZNw08zEcy8T/OdcQhF3usbtawZ4w
	 mZBfn43xsRS9Q==
Message-ID: <sashiko-outbox-289110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: mtu3: Fix unterminated strings in debugfs writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aryan Sinha" <sinha.aryan03@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261226165919.2901-1-sinha.aryan03@gmail.com>
References: <20261226165919.2901-1-sinha.aryan03@gmail.com>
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
Date: Sat, 26 Dec 2026 17:06:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: mtu3: open-coded user buffer parsing instead of
  kstrto*_from_user()
- [Low] usb: mtu3: Fixes trailer for ssusb_vbus_write() cites file-move
  commit
--

commit b46071a616bccd21d504b1d1bebc5f6708225ab3
Author: Aryan Sinha <sinha.aryan03@gmail.com>

> usb: mtu3: Fix unterminated strings in debugfs writes
>
> mtu3_probe_write() and ssusb_vbus_write() funnctions copy the user data t=
o a buffer
> on the stack and then parses it as an string, but nothing adds the NUL
> terminator. Depending on what is it on the stack, a valid value can get
> rejected or read wrong.
>
> hence to fix this issue, lets zero the buffers, the copy already leaves t=
he last byte alone.
>
> Fixes: ae07809255d3 ("usb: mtu3: add debugfs interface files")
> Fixes: 4aab6ad24a10 ("usb: mtu3: move vbus and mode debugfs interfaces in=
to mtu3_debugfs.c")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>

[Severity: Low]
Commit 4aab6ad24a10 ("usb: mtu3: move vbus and mode debugfs interfaces into
mtu3_debugfs.c") only moved ssusb_vbus_write() verbatim from mtu3_dr.c.
Should the second Fixes tag cite the commit that originally introduced it?

  Fixes: e97d2a396860 ("usb: mtu3: add a vbus debugfs interface")

> diff --git a/drivers/usb/mtu3/mtu3_debugfs.c b/drivers/usb/mtu3/mtu3_debu=
gfs.c
> index 1651614231c72..def1b7dc60025 100644
> --- a/drivers/usb/mtu3/mtu3_debugfs.c
> +++ b/drivers/usb/mtu3/mtu3_debugfs.c
> @@ -300,7 +300,7 @@ static ssize_t mtu3_probe_write(struct file *file, co=
nst char __user *ubuf,
>  	struct seq_file *sf =3D file->private_data;
>  	struct mtu3 *mtu =3D sf->private;
>  	const struct debugfs_reg32 *regs =3D debugfs_get_aux(file);
> -	char buf[32];
> +	char buf[32] =3D {};
>  	u32 val;
> =20
>  	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
> @@ -470,7 +470,7 @@ static ssize_t ssusb_vbus_write(struct file *file, co=
nst char __user *ubuf,
>  	struct seq_file *sf =3D file->private_data;
>  	struct ssusb_mtk *ssusb =3D sf->private;
>  	struct otg_switch_mtk *otg_sx =3D &ssusb->otg_switch;
> -	char buf[16];
> +	char buf[16] =3D {};
>  	bool enable;
> =20
>  	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))

[Severity: Low]
Can mtu3_probe_write() and ssusb_vbus_write() use kstrtou32_from_user() and
kstrtobool_from_user() instead of open-coding the stack buffers and
copy_from_user() calls?

Those helpers already handle the bounded copy and NUL termination directly,
and using kstrtou32_from_user() would also avoid turning -ERANGE into -EINV=
AL
in mtu3_probe_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226165919.2901=
-1-sinha.aryan03@gmail.com?part=3D1
