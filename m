Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101374;
	b=wAaKRIiHFeFm0W1eZYODwFxUcLLYvJVuPgfbUcoBIfUNeXpZ82VPP9E64ausrr/YK25b
	 x5JRVZsLyORx1ogz/bqsGuvs7eCRmXeNhZdDlbNG7ucqM3AHEMIvkT8QTv941v8NCnoSj
	 ZLnMQMYpVZDyOPWSHoIo/hfvUKZTdBnPKhxAARITV9vCubbSnmGQy3G22osQfcSBekWbP
	 D0KUbXdphDq+mdLnN0sdAyjXIKqe7qaNPMvmwjOL611uIJ0f13jGKUiGrMQwnhEBSt1FJ
	 0uOigXDN7tLFCnTWn4f5Du5CnFhiTiF3WVzLysja1x1vhP2G7jeCH2YtJnydwOPVfyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yNv/JvhE0D3+9mwF8vVllA00WaO4D8wttg5vuPJNGxw=;
	b=N6yDb3P51JLmc734fpspfyBL0nofUYdLfOVF/hJ6yOeZ0mhkuniPcNmi6v//9lIqdbeJ
	 2wdH1/nzWPGP47gslqQ0/EPjWkEpyNGBobD6N2Fnl2bCEq0IC69odnNRL1As7Ewn+q0zJ
	 D+5gktqd92UW0eiHW6hHGMiD6SFiwTM40HoAtatXpKdn9c2ifpSuf3gIJxG2irJ0qY0Bq
	 efTMCps8xtw0EEsy0SEplcG2p6GdM0PJY9kLFzqtAG2D7l1W72YAAOnOBNwY1bYkeQS3N
	 SdM3gD1UL5Gd1MIPDLhJ8yG+cvAdNNY94Of8gd3opulapE8jvFpuReEhm9PYRzzK6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5YdW7Ac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55193606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5YdW7Ac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C8B1F00936;
	Sat, 12 Dec 2026 18:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101373;
	bh=yNv/JvhE0D3+9mwF8vVllA00WaO4D8wttg5vuPJNGxw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5YdW7AcSTfs6cG/HsEqV6IXLFGo6/GnOioF+GkSO7BTuDSdVq1XkJfJUK9elIhiL
	 TsBBt5xC2UKtHea6+CMo0YKvXd0MVsLbBXn38O7+P3MWs3vMkGZWkL26jiHBOgJ8GR
	 4+WivTAOmpLAB8INknvGV+zBdIbkv+Phdidi8S65fDvw6QAuoTJKdSuRVDDEnbFmXC
	 g8joM4S+8l/PAHNi8cOyk4H4YUd/8EOt0cdMRHzIUabaNquLyRMqUDHaa9XUJyD7VD
	 GeVXiS+Hib3zl+OAo8VWdZiJajHoxdKn5pS5/VLw0Jhb5Qz+YHEhV62putorZ/5Q9N
	 uM83Twt3NBuBg==
Message-ID: <sashiko-outbox-265921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/4] usbip: stub_rx: do not read priv->num_urbs
 after the last submit
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179707125195.2941208.2901291123812032930@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
 <179707125195.2941208.2901291123812032930@proton.me>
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
Date: Sat, 12 Dec 2026 18:49:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usbip: missing Signed-off-by trailer in commit message
--

commit c50d8a00953aa017fa0215062ea0ac1f224bbb92
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: stub_rx: do not read priv->num_urbs after the last submit
>
> The submit loop in stub_recv_cmd_submit() checks i < priv->num_urbs
> after each usb_submit_urb() or, for the requests handled by
> tweak_special_requests(), after calling stub_complete() directly. When
> the last URB of the request completes, stub_complete() moves priv to
> priv_tx and wakes the tx thread, which sends RET_SUBMIT and frees priv.
> The loop condition is then evaluated once more on the freed priv. For
> tweaked requests the completion runs synchronously in the rx thread, so
> only the tx thread has to run first. If the stale value is larger than
> the index, the loop goes on with priv->urbs[] of the freed object.
>
> The usbip client controls when this happens, since it chooses the
> requests.
>
> num_urbs is already a local variable with the same value, so use it.
>
> Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub dr=
iver")

[Severity: High]
This commit is missing a Signed-off-by: trailer.  Per
Documentation/process/submitting-patches.rst, every kernel patch requires a
valid Developer Certificate of Origin sign-off before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707125195.294120=
8.7396187423049414477@proton.me?part=3D2
