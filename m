Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431197;
	b=f5vPl370pAssrh6Z2+hmmO+CF1IpirB4O2yFzvwzbo4Mj5tvIZDUpxgO38iYwoY/ShSS
	 tgE1+6PYh1X7/4lgFdoYGKBKohjf0lI6YNSW4PZl2xRCBGTVIX/LPB3eumZsx9a3y7/yK
	 KVkghlgoG+pO1pYDIQYgq2ceWMOSXIj5EPuSS/YUqx/ioKATCQtuCo4yxAnEDtHsIMSuL
	 nEe/9WkWJeXxm8kbSR/FONDtUFfVFRLQRYVn+qntTLOKzoN/S+HzCzWerD2tvNxMlHFbY
	 qWJH2WNlYc68VReGQrVOXL9Q6u1dH+z0kVlRLkKKdDuygPZpCXIagbfzhlnTX4mA1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431197;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=DDzyVVw93Py3xO0rE/l6wfmz8DLk2wjoA6OAQM87xok=;
	b=AjmbUEcw8cPtnDdUzk3dIMC+xpIZ3vNY06NWUt7tn4MBv8wwsZVluXXi66mysSJyXcO3
	 mdCC2g2MftoUNJGsyRpLshuCbvcjqMNEA+6unpe9/a9tjo+NhJxP+iHioZW5GK4J4qDa7
	 i54CqNv3ukmUZr88yEuFpP3nbmv9Xz6EzPdUtjenuHTgLefIjHdO14wmVZxhiS/+L/oMo
	 4uSCXnkVRKIHzsuybTzpqHPciM15XMNVg6LNKNKb+XOXbtiF00kqSZnI9elI5LtA41EM8
	 8sQN/Bh/KAelK6twCmd9qb4nEI5UjvPRaZNSxm8UQVILchAbA7fE/tCeEGb/NHXawGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hadess.net;
	spf=pass smtp.mailfrom=hadess.net;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FE9606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 14:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hadess.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hadess.net
Received: by mail.gandi.net (Postfix) with ESMTPSA id E669121FB1;
	Wed, 16 Dec 2026 14:26:27 +0000 (UTC)
Message-ID: <a082b07c85bdb4df351b8e803b2a17ef12569c4f.camel@hadess.net>
Subject: Re: [PATCH] USB: core: Drop wireless status interface ref when work
 is pending
From: Bastien Nocera <hadess@hadess.net>
To: Minwoo Choi <binast.c@proton.me>, Greg Kroah-Hartman
	 <gregkh@linuxfoundation.org>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Alan Stern
	 <stern@rowland.harvard.edu>, Benjamin Tissoires <bentiss@kernel.org>
Date: Wed, 16 Dec 2026 15:26:27 +0100
In-Reply-To: <WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>
References: 
	<WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-GND-Sasl: hadess@hadess.net
X-GND-Score: -100
X-GND-Cause: dmFkZTFP6rBgCh6AwE7MgEiR6KZjk+FmCr6NgoYgkCVNu5qrjeYVT8KFcjqkYuQB8HgR+iJj4TkRNQVjQy4rpnS3NTvJ/yOlKHmTPm2dj78bRGjzD0xcQYzM3o5khbv1PSI8umsvf9wtgM7ESldTz0PyoHabAQ/RFiSw5caIkwauoozhC/jPtSonx+GQ1As+b95EQGyJ027uNEyPa7rJDI7UjY1vK3xOfbkt20vuK/lBrmdPIjzyH0BWsEKwss5sSzI+ToKgtnIdBNA7bpL7R+QAFvJq16y6uRqt9LRss7YMy/BW9OhxY5SNq59FPdH6UvqgWD/EMiIxwYQ0kGqZ7Bn3vzIssdeFbIG43fYodok4AX1zHoWtNSt9WQhCG9NmGwmxHtPevUAhXJfGJ/LU4GyT/oAyvBY4Vq9Uy7izwSxvtzZ32JStoNtEuhlR+Fz+YAkg99CpTCRLLEFiuDwzg+4zOWJCkLwCs0qW3BQYKx2gvq2uyHsMhcOqWZfZ9ci4ed9rxirCrNCTttd75c20DtFc5ZQi7xu1DPkMmcpPKAEYC/Czl7SN2cUvFzQYj4Tg7mqt6a/fojCtbI3czqohLc6SlTN42o4pO/Kx1h3u96Zsy6wMIha88RIVPh3XEz+5TphPRI3Bj4saiEmfRE0D3h7FDa3ej3qVyuODUGQzQJ5EnFdZzw
X-GND-State: clean

On Wed, 2026-12-16 at 13:49 +0000, Minwoo Choi wrote:
> usb_set_wireless_status() takes an interface reference for each
> status
> change, but schedule_work() can decline to queue another instance
> when
> the status update work is already pending. In that case, the pending
> work drops only its own reference and the new one leaks.
>=20
> Drop the newly acquired reference when schedule_work() returns false.
> The status field is still updated for the pending worker to observe.
>=20
> An x86_64 QEMU KUnit test forced the no-new-work result and measured
> the interface reference count. It remained at two before this change
> and returned to one after it.
>=20
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>=20
> Fixes: 0a4db185f078 ("USB: core: Add API to change the
> wireless_status")
>=20
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

If the problem was detected by a human, well spotted :)

Reviewed-by: Bastien Nocera <hadess@hadess.net>

> ---
> =C2=A0drivers/usb/core/message.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
> index
> a738d03c23eacc3db06e4a00a08fe306a8b191a1..4a96a1e17905b838453ee535a49
> b43593ad40e06 100644
> --- a/drivers/usb/core/message.c
> +++ b/drivers/usb/core/message.c
> @@ -2008,7 +2008,8 @@ int usb_set_wireless_status(struct
> usb_interface *iface,
> =C2=A0
> =C2=A0	usb_get_intf(iface);
> =C2=A0	iface->wireless_status =3D status;
> -	schedule_work(&iface->wireless_status_work);
> +	if (!schedule_work(&iface->wireless_status_work))
> +		usb_put_intf(iface);
> =C2=A0
> =C2=A0	return 0;
> =C2=A0}
>=20
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
