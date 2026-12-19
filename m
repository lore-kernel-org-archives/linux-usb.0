Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674392;
	b=pDjn9MsqDgd17Prm6mLH9VKsX8vLsbCEdBuasBJwSZRoGyOEiReYitev5udWgE4toZ9I
	 SFZxDa64Svs0UenoVzSNVmDzjvjbGJtcnDeTypP18lO7mZGvNrQ5OPIg/5yDuEgEDEH0t
	 ovIoY6c6JtmwQ28WYCdIKBYKbiobabDg49QDalNK9Didnayanyit8J/+ovCtT+Z4PQFCf
	 cosxdNcUW9CBE/BhVlJNDmYO3hvNVBhNQe0WeJvrcRvXiV1niR4pWUdVOLbL0b5CX/LWE
	 t7DbgSbrqd3uXqSFAOnh/iAvoXhZrIkA2hGDwQakvKzCYfwvWZhmZATv/pogs7584fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0nEQmQ7eSsX8j4zHqXbLp3lcVHaKimpDp5HDma1ZXYo=;
	b=W2VMxP0uUYVmQYK+8OskkFbkDUQGz7XLUSQ8XYu9EfSv4y/p/1j8n+e/jcFbJtmnTB2T
	 GP9XldUfyQh6v18JOr3zXSw4MIhOcX0+DhBTcnM6Bx5x12U3sGzqRZn4U7wDC4Bi/v0KK
	 Atlak2823Wp7Im1cJ85u/tG8uS7nYwPWT7wO1+FSRwxKnx3MFTWkB7lTyupN+gNnbC8tj
	 IOrKqHxD4ARyFNyu4uDcPL9QDr5oQvNmJdvfcZstXHWaMM/tWyJGeg7UTCsNn3GPFIqEC
	 2slg4PuzzcqVviWr89fcopODqZME/DUgaHFIc3qAYz65R3XaKg8XP+fXN7F6BsF2pRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkVrickO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80382606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkVrickO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493571F000D9;
	Sat, 19 Dec 2026 09:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674392;
	bh=0nEQmQ7eSsX8j4zHqXbLp3lcVHaKimpDp5HDma1ZXYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nkVrickOIeuvt3ifBOObCg7mj1Gb57cHQv3XANwY/9ngQ3rvLlcFBtGXC6AMSmlg2
	 8kfh117L8Qqr0X+AkyoDiDmbB8zOMSqRH7DR7c/gJJVQShu3RhfHTgbjTiB98JIoRh
	 esYptXnS6EDYdZ2VXBVK7oai7SIoxA41nbLmic97kLAtbXMafeOzDrnxj5epK52XRt
	 4a+/KYHDoHhIPB0sJSg0wkWD9m5XW1cxK05BwrID9CaNCUAhd71h1f6Kp0qIRz3WeH
	 PWWhtF8+V+qjyqo8EEeeTGd7Sr+BAtjih8OYBpyx/2CwtTgv+kJGRztM7FSDcVQjnd
	 F/HpfdXA6QnpA==
Message-ID: <sashiko-outbox-279312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: Wait for SinkTxOk instead of polling
 for it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Derkach" <gabin278@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219094902.2250467-1-gabin278@gmail.com>
References: <20261219094902.2250467-1-gabin278@gmail.com>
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
Date: Sat, 19 Dec 2026 09:59:51 +0000

> A Sink that finds Rp at SinkTxNG cannot start Discover Identity, and the
> discovery work is re-armed to try again 100 ms later. Nothing ends this
> if the Source keeps Rp at SinkTxNG for the whole contract. One USB-C hub
> that offers only 5 V does, and the port then logs "Sink TX No Go" and
> gives up again ten times a second until it is detached.
>=20
> Remember instead that Discover Identity waits for SinkTxOk, and arm the
> discovery work when the CC change to SinkTxOk is reported in SNK_READY.
> Arming or cancelling the work clears the wait, so detach, hard reset and
> a return to SNK_READY work as before.
>=20
> Fixes: c34e85fa69b9 ("usb: typec: tcpm: Send DISCOVER_IDENTITY from dedic=
ated work")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219094902.2250=
467-1-gabin278@gmail.com?part=3D1
