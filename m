Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702817;
	b=PQu8eYg7dnviEFHPSNVLtRdLJFcBSQ0K1DQfLN01CsiJZhJgJZxMIjeD1YiS4WuE2AMa
	 lpmU06MkVWGE2gSTEzWFFn6TuXPOBYfChdnqHGgBKjCM3JsYI+9eI2zjgGFGF+p1cXYzO
	 tyRO4RY1bYQc+Mwkg6vY4C08SZTsG/ajVYyOW6IsLRakkvdKVm0Z9xYJQAWuzeR4+EyAU
	 7XMFYphJ4oNS2wH3gb+JGCLM0Wnxkh4Ew5V9V5HiW7gRg6+Fvqvd1A+uxk6mv/YGa5+aj
	 /rUwYvvG57itveRXCe7vkWGYV9cVkPDuUyfZ7ShjmrJOd/nZM2q1lnOUQz/g3GHM8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sMvVdEuR5Qh+Ek84yOpo5/qWwpA7y6fQ1ZWE72FOAF0=;
	b=tfgSwjbnqPy41d8ffR5awdUye99AT+cRJTGhuFT/+V1QyrBvJvraXFQ4O/oRxLiv9k1F
	 Oh3fos7o9o+w1V54iiF+rhWJP6KjzFbZIUp+odUYfTmwQ9BQ4aa/o8Uv4AeWNYtOsPP2b
	 ln6P5hx5dPb3StEoZEQz2Qw1dHP0Y2Cvb96hv6WcCvCvgT7aJX5oRGji2RnEtwfwB8e93
	 +9Ioqqzb5+A/R1jzxg7lkpBPseCkWsguXtc2NhF0flNStiWb7CSqerTVc4zulAbsLJABO
	 R1i7dWqwERycVn3xE7HGgg6nUsOGkTOmuOoqqTYIdlVfKGz7d1yZnqzMnb3bB+3VNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biFG83MO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B277606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 17:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biFG83MO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5CD91F000D9;
	Sat, 19 Dec 2026 17:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702816;
	bh=sMvVdEuR5Qh+Ek84yOpo5/qWwpA7y6fQ1ZWE72FOAF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=biFG83MODEL83NGZTrRPw7Ik0QevRux/CIsCo8Ba3+6WoPHZwwigK7QYpxS6kkvM6
	 KygIiVFTto5Ak0EKlo/fr9fBHUybp5ceEgOFkNnCzjUzfcRLHielmqAZ/v7bOpLlVq
	 Vdaa7FxHLyNQek5CQD0H0LiuRjhY0EgjrSWolwh1gZrFK+42f9/ttd47/pnjWn3Y/v
	 FOwQMMeSuv4u4CzhprnTsthW9chAYA9fNjjj7XMbI7hUagt6K0vnB/M6KCcAA5z7W6
	 Zn2HP1fs5/2hHfQR50eJzUbVJ9UJCZYl3H7T1w7HMOCUiVWNuIaVEYQIfYNuGEMtbh
	 wkQLDxRCAhhLA==
Message-ID: <sashiko-outbox-279716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] driver core: bind an already claimed device even if
 drivers_autoprobe is 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219174243.288845-1-vineet789thakran@gmail.com>
References: <20261219174243.288845-1-vineet789thakran@gmail.com>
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
Date: Sat, 19 Dec 2026 17:53:36 +0000

> usb_driver_claim_interface() can be called on an interface that has not
> been registered yet. cdc_ncm does this for the data interface from the
> probe of the control interface. In that case it only sets dev->driver
> and leaves the bind to the later device_add() of that interface.
>=20
> device_add() ends in device_initial_probe(), which does nothing at all
> when drivers_autoprobe of the bus is 0. device_bind_driver() is then
> never called for the claimed interface: it has dev->driver set, but it
> is not on the klist of the driver and has no sysfs links. When the
> device is disconnected, cdc_ncm_unbind() releases the interface with
> usb_driver_release_interface(), klist_remove() is called for a
> knode_driver that was never added, and klist_put() dereferences the
> NULL n_klist.
>=20
> A device that already has a driver was chosen explicitly, not matched by
> [ ... ]
> Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding=
")
> Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dcea0030a649d7f1f8039
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219174243.2888=
45-1-vineet789thakran@gmail.com?part=3D1
