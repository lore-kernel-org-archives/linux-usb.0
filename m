Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957373;
	b=43rh8Wq5ze3cs8PkySit5MYhP2sMSAICCLVR+6bMFEvIgqgEthDQoWTvooPCGzpzXXYt
	 3l6yZ3gdGWIVw8CIYsKLnbZgD8y9XRcrHEh+wVDgenbIK9RHGbJnmEKo60X1wT8WdOPN8
	 cL8J82bfxfEnk6bAJgnWRw8WdnnwM8hq41W+/vIfZDpBL5ePl9VKnsgrZm5qtmvdqKB+Y
	 piy5aFA2crD860ZNlIrKrKEfYzPeUm7y5TLaxt5tUo9xea0dA1l+HZRnjlbfxY2OYWdk0
	 K0t5W18W852w8KcmxuL4yNDkKr4fDMNZgCz4Ysxby5tzEBXze6ohJ684ronugcM1hBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=skwODOso3YhpbLLLw7B2oEgNjRG2WS1Gi2Nbd+uyCRQ=;
	b=YArzZ0+qAyyR6w64ANWMf+poMDeEI4dJFsNDX8HCmuJb88OC9M/eo25sRTsx3F9XPJ7P
	 SPzGS8R0BYmh16lAGVllM6eP8O4nJFkIUxKJvlvgDKX7SzTAMtgPEZ+IgHXcSjGxktQSb
	 M6BY+2eBpNXxlClL7/EdGrl4k48/bbzhhStl8J9nZ56VDDQxSNShcE/HIZDWvZEmHCwec
	 yJGZcG+vFAXmQs8PM8sul+Q7ErbAsiPtYKVAdPmwcco0NARsYS7Z8Y3VaerX1LeCtqNp6
	 4pFLQwFQAiYjLS874254qxqwAtQm+diFMZlkqP/KofaMXTGT0fHdvEC3sDRc4rjwkOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oYjqik/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0E8606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 16:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYjqik/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56C11F000D9;
	Tue, 22 Dec 2026 16:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957372;
	bh=skwODOso3YhpbLLLw7B2oEgNjRG2WS1Gi2Nbd+uyCRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oYjqik/hAUuFWcLT97MiQSPCiPlM7+e6PSh6J6kffmZS5naACg893em0DGDcyGHbl
	 1g4n7bNolJ7RmKGZIhT7pwz9pJfjGhvYsEQbKMmi82ISuqsrg+8SMb48vu6ezincX4
	 xCz6n74vhLoO65Cpxw4NtQzxBfzkfI92LZ6VgUGem/zJwOHR8FcmKvcYLv9nfK24Gd
	 YsbymD/xxEs5Q3pTymSfwuGgVOVs9GQPff+iOQRDxacSzl6aJsqB1wO35uKfl2/BlO
	 OtINUtg36xkKlvJIOx1nko3oI3tpBQSDgLhkFCjZ6ci88O5v/qXiFsqfLdX44UvCni
	 pc7VEfT/0q/Tw==
Message-ID: <sashiko-outbox-284619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: typec: ucsi_acpi: Correct the connector count
 on Acer Predator Atlas 8
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Melikidze" <mezigore@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222162625.500011-1-mezigore@gmail.com>
References: <20261222162625.500011-1-mezigore@gmail.com>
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
Date: Tue, 22 Dec 2026 16:36:12 +0000

> The PPM on this board reports only one connector in the response to
> the GET_CAPABILITY command even though it actually has two connectors.
>=20
> Fix the number of connectors in a DMI quirk. That makes sure both
> connectors are registered correctly, and removes the "bogus connector
> number..." error message flood.
>=20
> This patch was prepared with an LLM coding assistant (opencode with
> Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
> the device.
>=20
> Link: https://lore.kernel.org/linux-usb/CAPv=3DdGA4maJEzJ1mt6udD71WFD8Sbx=
GFfun5Hg8PpvGEb038HA@mail.gmail.com/
> Signed-off-by: David Melikidze <mezigore@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222162625.5000=
11-1-mezigore@gmail.com?part=3D1
