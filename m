Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959010;
	b=hWUG6jGQQ9u+I/x5O3fmOxL8NDHrcgeg1GWOtB57k2t1zYKuNxiPmqB2WqKxX4ndaVcM
	 vWZYCoDYTfmZhLXdgI9UjB7+zP0k2S8fkVQEx54qoGTJ/JjN8NtN7XgWp5KuD2eWujvyw
	 mjXjiNFTc8k8OkAKvQzyiWjM9Vzb0bhLTcYKM79MqqGiue5ONCHuDX8NUkJhHGmSs1157
	 q8X16bNb0WrvsO0oNEjzOzKtRpBq50YbXIJi0K+Q63JOuv4ZdDPzdQIn9CqFK7c64Mu7s
	 CAEsrEZkNe27dmLvOfXaHy890lDR7odZJodtp15+IWgFCPGENWdPyt8U61ftt7y3wqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=E8Mu7qa+mgv/YWzPbIRhNCAI7z4W13an4AbeDGPfv/4=;
	b=BfqxJfAFLkBeGOMZ0V6TnleIBq0413sell1Fe5z+mmoRuDuhgUHaGqfERPLQQyLSy82X
	 AhuCYvJIcGQzdZ8QdBCGDFXPKfK3yNWB/JhrMCzE1PKGd4U0qyXlN9f7x71OaNb5hammz
	 O5SOx2/MY4a8UDmd+GeupJCnie/Vixr+kVQwpNhO37LLpoxrUvnsX3laRduWXF4OnzLV8
	 Xedn8kvKgqyD7Jzf0jMbiKge/GudxpTDA39d5UUf7/8wJ7QuXQhunBNVyguLbz3gMX258
	 DdomyE8OOL1V0Nz/n8KntXev9e/ntvi7waNhV+6oOz7UDEAgJ7J7v/FOuoe3RRiW/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsMdJi1y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56EF606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsMdJi1y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F111F000C1;
	Sun, 29 Nov 2026 13:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959010;
	bh=E8Mu7qa+mgv/YWzPbIRhNCAI7z4W13an4AbeDGPfv/4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RsMdJi1yQOrB2huz4Nv1/+clMX+jxAB0epi/F4eDfW+PrctOxgeUrZamgpLlTyfJ3
	 yic7/1F/XTJMYb9Q0Om0ASxKjTOJMcNE9vB6F8fLvKv/1vLZxhie/Z20gg0vk+8MfB
	 6AIVORiHi+4zzpebSx5WBqCxMYd5UWEVCFQKtKMVXthLwgjBdZOUCTQU0/mdp/2DY/
	 eFmT0105u1SMTIidDJKUWDqnr2W3CP3kJ4ooTySGX/zCTdvNtJXA50ONeS8hiz0XW9
	 K9uMezHf6HQh/qer63zg3fjS4aDez6CaoycIJiBv1F0SmhB3JRKwQZeOlLmft4z7O5
	 LKIlpULTsV1pQ==
Message-ID: <sashiko-outbox-239627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: core: Add quirk for HyperX Cloud III S Wireless
 dongle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lennard Kittner" <lennard@kittner.dev>, linux-usb@vger.kernel.org
In-Reply-To: <20261129132659.1193398-1-lennard@kittner.dev>
References: <20261129132659.1193398-1-lennard@kittner.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:30:09 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> Add USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE for the HyperX Cloud III S
> Wireless dongle (03f0:02cc, 03f0:06be). The quirk was introduced in
> commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial
> config read"). It makes the dongle see the same initial request as
> on Windows.
>=20
> The dongle changes its firmware mode depending on the wLength of
> the first GET_DESCRIPTOR(CONFIGURATION) request after power-up.
> Windows requests 255 bytes, while Linux requests 9 bytes.
>=20
> With 9 bytes, everything coming from the headset (replies to state
> queries and state change notifications) is dropped until the next
> power cycle. Audio and commands to the headset still work, but
> userspace tools are unable to query information such as the battery
> level.
> [ ... ]
> with 03f0:06be confirmed that it works with the quirk on 7.3.
>=20
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lennard Kittner <lennard@kittner.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129132659.1193=
398-1-lennard@kittner.dev?part=3D1
