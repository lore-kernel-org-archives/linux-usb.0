Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765698;
	b=shp52wbEGi85wcZuunCYovEuhvMa8X8jxm8Y2ggkYrejTq6dSVDuRy7ZvXRZ6t9L3v1F
	 tjjpwLFUD4CuEqVA/iXo25+Uh7fVzupW5BABANh41cAj7j/0qO6a2lqzY6EqupsLUgflA
	 Jv3FKYFUqUqNStFr5/rkY5akzo0FsS1jClW7mq1lOM63Ia71SzAAL3G6JezINJA0uZf5r
	 LyrSDXruXaXwjnXE2Zcf6MH5TKV8az7++ARkxXLSZpv/5wJcIhkBV8QnIZLHEGCmH2kh1
	 SKAW1rmvLkBSl5Dlruq0h0lT2YVGsXFZI1FRihEshkLwHKEnlfvnUqnG7g3y+x5pw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=criem2JY3hVqXpIGUXV4XcjcZStSJ1ElVetoMcVQaGI=;
	b=3uXnLtJOHaZHVFEK+fuzdTkVefkqQIUmfYzf4ktRYIvzI22GL20dxYZn7kXGKCBKbze3
	 ijRPgANj/GaRwbcj9r+Y6g40qF7b7WWYuKWYLx0allGJBs9t2gBlEZwODMBnYbrnhChAJ
	 a62fo1pn7dsMN0skQqXUMxuStYcnWSoCp5k22M1xE7PPhe+TOXBXCGPUjVz6u/YRb5KVz
	 QJu5MlEzxXyAgKBHTf6/6XLak5pHtsCRQPjvmSwFcwjcvOtstdrdNI1t2MUAbm5F3G0PM
	 pupQMQTjLqaNH3k5CaA6sK+BqNazUxZ8jsY1pmpF39wskTl5uUB6RazrWcVkaxNJXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8ns217y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A61606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 21:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8ns217y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AF61F00936;
	Tue,  8 Dec 2026 21:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765697;
	bh=criem2JY3hVqXpIGUXV4XcjcZStSJ1ElVetoMcVQaGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T8ns217yiwQhITjBRED/XBy5ikG8No5sKvyG5zCsRSxE59Aj2o+hy3OF82zsaEMbM
	 4O77cUpX7sRjvtFyaH+ir9Hi556VOOvs1O8z6OFCYO/5UH32v40j9OWB5d5xlGrnKb
	 b0AzLYpcsbO+3aH6qh9weHfk9vssfuVTQP3sahxksDugd83Z5OXl5VlD/9c2qKBQBq
	 C3cWbLjIfJurp33U5uIssOFK+A2DIWp00QGf0ZGvV/u2rjHceKS7+XB3Zq9xC7Gjcg
	 A3uXRFBekLsWMEOkI6zVu+UWVwpHhH7flk3MyMZSnATsFDkXC4Fuj+r4VUP1Ty5lTm
	 jc+QnX6qlE7Ew==
Message-ID: <sashiko-outbox-257519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usbip: Stop tracking work context in event_handler()
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Ernberg" <j@j-ernberg.se>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208212209.3537871-1-j@j-ernberg.se>
References: <20261208212209.3537871-1-j@j-ernberg.se>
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
Date: Tue, 08 Dec 2026 21:34:57 +0000

> From: John Ernberg <john.ernberg@actia.se>
>=20
> From: Wiliam Puranen <wiliam.puranen@actia.se>
>=20
> The work queue used by usbip is not pinned to a specific context.
>=20
> When usbip_in_eh() evaluates if the call comes from the event handler
> it doesn't actually check if the call comes from the event handler but
> if the call comes from the same context as the event handler was first
> called from.
>=20
> This can result in "sticky" devices on the client side, due to the
> teardown path in stub_disconnect() being lied to, and thus skipping
> the teardown when it shouldn't, or vice versa.
>=20
> Fixes: bb7871ad99ea ("usbip: event handler as one thread")
> Cc: stable@vger.kernel.org # v4.6+
> Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
> Signed-off-by: John Ernberg <john.ernberg@actia.se>
> Signed-off-by: John Ernberg <j@j-ernberg.se>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212209.3537=
871-1-j@j-ernberg.se?part=3D1
