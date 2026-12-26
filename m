Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286369;
	b=IgZpw90T99cvy6kCakybE8+eRmFXVMQuC44gWbvg+B9ThpueZKt2uNaxyGPBXjBBlCNG
	 eepSg06iXaCb0penCaNosmuSTRB5ete7C0csL+qc2No4zH+MXI6mTOTXxo6Fm2Q6QoMeT
	 CLzrwQbl6KpeOmSInKJtbWU/tm5pkxltwwblzEqtr0wrQai0MDOzBIhH8kxrA4qAxlBcZ
	 vdu76m4zVR8wnhYsqdmdxFVxKWIFvL6lX/D7z2H7+q/C5P7vtOGDGAmzl7Cq5l4aYCopr
	 wPUyEqZ03cLYlx7HYFcDST488bhLstwV5wgbiD0lrD+dZPcmqRYbrxzjztCCdlPos8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uijtz1HltevgreDvj6+MDqBKXry1EBf5x+6qawY+/F0=;
	b=4yFQISbRHkSOPydBPB6smxzw2sfKdqOIXlgQxeiG+nFLn6A6pEcp36FcF6F/i47Q5rO2
	 Px0o3lvz6Fjr+PjJGv5BaXod+gxEQe+d6QRK3iCdMRAEdvVzsP40Ttg322uvsSql6bNA/
	 Eo210qhZbd4BtiElqAAdmjtvXqmb+10Bd1zXRfoIevo6CFm30VDZ1ThR3nAfZRTfdcWdm
	 3uol5ffGgPFNPSL+j5LOTGFnlWg5JhsyEO3/wt9t9jCap5AgBbK28gOt2o423qICgc/yl
	 rS9Z06pd1IBKQVh0/b4eC66xzNXr1F/a4wJamGX8X6e/GEzFU9Dd1YNlbdvBbfYW9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcNDTbR0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA650606A31F
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcNDTbR0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D161F000D9;
	Sat, 26 Dec 2026 11:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286369;
	bh=uijtz1HltevgreDvj6+MDqBKXry1EBf5x+6qawY+/F0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HcNDTbR0SkkjqB3oa53iTGt1QwMGWBkm9kV06kqlzEbfVIhuqc8/QbpDxalTJyIr9
	 /nM+SFWoyseovRIAwyQ30JZY7RsXw1vmT25k+EnTLKNV2DXySQnR3F4KhXkY/5RWK3
	 vZXZ2268220jgzv/RNfh9H5deZ23PZlkpRPpcTVZio19anR7deT6JhdKOAxH25w+jy
	 jr5657QSJQxjDgEYVrruBjfMvp1eazteZsuQLYxNswLHeqiQZE0jnBjvoHracDjH6F
	 pJnFs1k3j03IAu1Zpe1a3zjA1fa869UsjKzppGDnZVbXmkFmgaR8jh4x+AB1hwLZRf
	 p42mrhE9cy1rA==
Message-ID: <sashiko-outbox-288886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: cp210x: fix GPIO get_direction return
 value
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Neftin" <sashaneftin@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226115020.16000-1-sashaneftin@gmail.com>
References: <20261226115020.16000-1-sashaneftin@gmail.com>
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
Date: Sat, 26 Dec 2026 11:59:29 +0000

> The get_direction() callback must return 0 for output or 1 for input, but
> cp210x returns the masked gpio_input bit. For input pins other than GPIO 0
> this is a value greater than 1, which gpiolib rejects with -EBADE.
> For example, BIT(2) (4) is returned when GPIO 2 is an input.
>=20
> Normalise the return value to 0 or 1.
>=20
> Fixes: c8acfe0aadbe ("USB: serial: cp210x: implement GPIO support for CP2=
102N")
> Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226115020.1600=
0-1-sashaneftin@gmail.com?part=3D1
