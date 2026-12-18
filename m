Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584992;
	b=iS0jLrZFHJq55EV3tc/ty/tYpnRIS3ZL4olz7wau9ka+Boeayxi7DdyLe1m4Og+/Nr+N
	 CVe9DifoiRZQJNoq9ybsYqEZBok/cAd0fkpiByAx8ZF2lCt8htwRqWNJSyMBwGqXSVV7u
	 +wufsDPjdaP1xPmGO5TfLGCQtb9pqgovXCWtfgVrh2l5bstrsSCE0eEZE60D3+wpj/KnC
	 etYeezVWm1D4U/SGaOhIYRlsHcZT0FhJ8iINk3dXLtNJOVTkCCZMerz6BPVK5Hp+BMmsf
	 foQY5Kgpna3QJIA0GN3ppKH2HZx/dNskmcd84N93lzxNeLqqa7mEPR9xTTRXylRRV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SckxbbEUFM/+E7CwDUZ7au0R1BfMXVurDqaTMofm5Hk=;
	b=TqmvYDU/HI3QYUE37K97uJv5ugeutpD5XqwbLt6mkBAkh5FVCol16cMVEvkomOOcXBka
	 BRH/Luifly+n6iEEhvXdLA+LFTF5ebGEO27qC8JLMYWFRIDGYFXIznSxWCddqzZUrpidC
	 JdXa5IciUn7b8kmP5ngkJNhitGc1v/AmyKyEAP7EfHvdPbICZ6Tkd/efz8v5JUnKLwyuy
	 2hB1XPlnP6n1m9HUIir8iwbDNk1knrmLkgjCl+7YGP+O3Cc0nYthMaOSqw+qPC68GVB5E
	 nJw2I+orhr/F2AlBmrTKR1F3aFs3/tYCXkzB5omhSqedt5Jm/dnziz20EWfimIzImzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BofzPCB7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4098A606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BofzPCB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08AD11F000D9;
	Fri, 18 Dec 2026 09:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584992;
	bh=SckxbbEUFM/+E7CwDUZ7au0R1BfMXVurDqaTMofm5Hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BofzPCB7JvH4wMC4OH/ZUR4oXXCCyQqWE3DIisXECeDDFRohXnl1Eu2aExrdLeTcC
	 1bVn0/10OgMjDbnkafatrA06zQMOC51r0eg5uS0/ALBAQoXgPak/IkPSxoW/SdqNku
	 SwYqgKDJIHS3RS/QkIs94+Z2KVU/pa3ae37s7bEgEnwnDA7Yq7oSZn2ZHtCbVA4MQW
	 wMKHGStIcyjrNfY+SLn0xHJpzEtGxgqkQm2Q5aCmX5R8JgjFM47uaRIvKa5/w8hYLP
	 1fiYlGsE131X3/Y7UG5iW4RrjhO2FjtZHI392G/dBo5SefqQNXzJvobKWwjHLOng0R
	 5lIP17caQQ4sA==
Message-ID: <sashiko-outbox-277110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: clear EVENT_LINK_CHANGE before
 reading carrier
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218085733.3906240-1-william@wkennington.com>
References: <20261218085733.3906240-1-william@wkennington.com>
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
Date: Fri, 18 Dec 2026 09:09:51 +0000

> __handle_link_change() clears EVENT_LINK_CHANGE at function exit rather
> than before checking carrier state. If usbnet_link_change() updates
> carrier state, sets EVENT_LINK_CHANGE, and re-queues dev->kevent while a
> prior pass is already running, the trailing clear_bit() erases the new
> flag and skips the follow-up carrier handling (such as RX URB unlinking or
> carrier-on recovery).
>=20
> Clear EVENT_LINK_CHANGE with smp_mb__after_atomic() at the start of
> __handle_link_change() (after checking EVENT_DEV_OPEN) before reading
> carrier state. Add the pairing smp_mb__before_atomic() before
> usbnet_defer_kevent() in usbnet_link_change(), matching
> usbnet_set_rx_mode(), because the link-up path uses unordered
> set_bit(EVENT_LINK_CARRIER_ON, ...) without netif_carrier_off().
>=20
> Fixes: 4b49f58fff00 ("usbnet: handle link change")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085733.3906=
240-1-william@wkennington.com?part=3D1
